// =============================================================================
// File Name      : pd_afifo.v
// Module         : pd_afifo
// Function       : Asynchronous FIFO
// Type           : RTL
// -----------------------------------------------------------------------------
// Update History :
// -----------------------------------------------------------------------------
// Rev.Level  Date         Coded by         Contents
// 0.0.1      2024/05/13   zhang.h          Create new
//
// =============================================================================
// End Revision
// =============================================================================
//
// =============================================================================
// RTL Header
// =============================================================================
`timescale 1ps / 1ps

`include "common_define.vh"

module pd_afifo #(
    parameter                           p_mem_type                              = "AUTO"                , // altera(AUTO, M20K, MLAB)
    parameter                           p_output_reg_en                         = 0                     , // if set 1, don't use rcnt
    parameter                           p_pipe_type                             = 1                     , // if set 1, data add reg

    parameter                           p_width                                 = 32                    ,
    parameter                           p_depth                                 = 1024                  ,
    parameter                           p_cnt_w                                 = $clog2(p_depth) + 1   ,
    parameter                           p_pfull_thr                             = p_depth - 24          , // latency is 3 clock
    parameter                           p_rd_latency                            = 1                       // 0 or 1
    ) (
    input                               rst                                     , // (i) async. reset (high active)

    input                               wclk                                    , // (i) clock
    input                               wren                                    , // (i)
    input   [p_width-1:0]               wdat                                    , // (i)
    output  [p_cnt_w-1:0]               wcnt                                    , // (i)
    output                              full                                    , // (o)
    output                              pfull                                   , // (o)

    input                               rclk                                    , // (i) clock
    input                               rden                                    , // (i)
    output  [p_width-1:0]               rdat                                    , // (o)
    output  [p_cnt_w-1:0]               rcnt                                    , // (o)
    output                              empt                                      // (o) not empty latency is 2 clock
) ;

    // -------------------------------------------------------------
    // Parameter definition
    // -------------------------------------------------------------

    // -------------------------------------------------------------
    // Internal signal definition
    // -------------------------------------------------------------

// =============================================================================
// RTL Body
// =============================================================================

    localparam                          p_intel_read_mode               = ( p_rd_latency == 0 ) ? "ON" : "OFF"    ;

    wire    [p_cnt_w-1:0]               s_wcnt                          ;
    reg     [p_cnt_w-1:0]               r_wcnt                          = {p_cnt_w{1'b0}} ;
    reg                                 r_pfull                         = 1'b0 ;

    wire                                s_rden                          ;
    wire    [p_width-1:0]               s_rdat                          ;
    wire                                s_empt                          ;

    always @( posedge wclk ) begin
        r_wcnt  <= s_wcnt   ;
    end

    always @( posedge wclk ) begin
        r_pfull <=  ( p_pfull_thr == p_depth/2  ) ? |r_wcnt[p_cnt_w-1:p_cnt_w-2]    :
                    ( r_wcnt >= p_pfull_thr     ) ? 1'b1                            : 1'b0  ;
    end

    assign wcnt                         = s_wcnt                        ;
    assign pfull                        = r_pfull                       ;

    dcfifo u_afifo (
        .aclr                           ( rst                           ) ,
        .data                           ( wdat                          ) ,
        .rdclk                          ( rclk                          ) ,
        .rdreq                          ( s_rden                        ) ,
        .wrclk                          ( wclk                          ) ,
        .wrreq                          ( wren                          ) ,
        .q                              ( s_rdat                        ) ,
        .rdempty                        ( s_empt                        ) ,
        .rdusedw                        ( rcnt                          ) ,
        .wrfull                         ( full                          ) ,
        .wrusedw                        ( s_wcnt                        ) ,
        .eccstatus                      (                               ) ,
        .rdfull                         (                               ) ,
        .wrempty                        (                               )
    ) ;
    defparam
        u_afifo.add_usedw_msb_bit      = "ON"                   ,
        u_afifo.enable_ecc             = "FALSE"                ,
        u_afifo.intended_device_family = "Agilex 7"             ,
        u_afifo.lpm_hint               = "DISABLE_DCFIFO_EMBEDDED_TIMING_CONSTRAINT=TRUE, RAM_BLOCK_TYPE=AUTO",
        u_afifo.lpm_numwords           = p_depth                ,
        u_afifo.lpm_showahead          = p_intel_read_mode      ,
        u_afifo.lpm_type               = "dcfifo"               ,
        u_afifo.lpm_width              = p_width                ,
        u_afifo.lpm_widthu             = p_cnt_w                ,
        u_afifo.overflow_checking      = "ON"                   ,
        u_afifo.rdsync_delaypipe       = 5                      ,
        u_afifo.read_aclr_synch        = "OFF"                  ,
        u_afifo.underflow_checking     = "ON"                   ,
        u_afifo.use_eab                = "ON"                   ,
        u_afifo.write_aclr_synch       = "OFF"                  ,
        u_afifo.wrsync_delaypipe       = 5                      ;

    generate
        if ( p_output_reg_en == 1'b1 ) begin
            wire                        s_s_ready                       ;

            assign s_rden               = ~s_empt & s_s_ready           ;

            reg_pipe #(
                .p_data_width           ( p_width                       ) ,
                .p_pipe_type            ( p_pipe_type                   )
                )
            u_u_afifo_pipe (
                .clk                    ( rclk                          ) ,
                .rst                    ( rst                           ) ,
                .s_valid                ( ~s_empt                       ) ,
                .s_ready                ( s_s_ready                     ) ,
                .s_data                 ( s_rdat                        ),
                .m_valid                ( s_m_valid                     ) ,
                .m_ready                ( rden                          ) ,
                .m_data                 ( rdat                          )
            ) ;

            assign empt                 = ~s_m_valid                    ;

        end else begin

            assign empt                 = s_empt                        ;
            assign s_rden               = rden                          ;
            assign rdat                 = s_rdat                        ;
        end
    endgenerate

endmodule