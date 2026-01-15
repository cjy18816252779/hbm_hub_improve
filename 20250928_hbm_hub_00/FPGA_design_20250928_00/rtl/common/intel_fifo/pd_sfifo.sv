// =============================================================================
// File Name      : pd_sfifo.v
// Module         : pd_sfifo
// Function       : Synchronous FIFO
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

`include "./common_define.vh"

module pd_sfifo #(
    parameter                           p_mem_type                              = "AUTO"                , // altera(AUTO, M20K, MLAB, logic_cells)
    parameter                           p_output_reg_en                         = 0                     , // if set 1, don't use rcnt
    parameter                           p_pipe_type                             = 1                     , // if set 1, data add reg

    parameter                           p_width                                 = 32                    ,
    parameter                           p_depth                                 = 1024                  ,
    parameter                           p_cnt_w                                 = $clog2(p_depth)       ,
    parameter                           p_pfull_thr                             = p_depth - 8           ,
    parameter                           p_pfull_dup                             = 1                     ,
    parameter                           p_pempty_thr                            = 1                     ,
    parameter                           p_rd_latency                            = 1
    ) (
    input                               clk                                     , // (i) clock
    input                               rst                                     , // (i) async. reset (high active)
    input                               wren                                    , // (i)
    input   [p_width-1:0]               wdat                                    , // (i)
    input                               rden                                    , // (i)
    output  [p_width-1:0]               rdat                                    , // (o)
    output  [p_cnt_w:0]                 dcnt                                    , // (o)
    output                              pempty                                  , // (o)
    output  [p_pfull_dup-1:0]           pfull                                   , // (o) latency is 2 clock
    output                              full                                    , // (o)
    output                              empt                                      // (o) not empty latency is 2 clock
) ;

    // -------------------------------------------------------------
    // Parameter definition
    // -------------------------------------------------------------
    localparam                          p_adr_w                                 = $clog2(p_depth)       ;

    // -------------------------------------------------------------
    // Internal signal definition
    // -------------------------------------------------------------
        wire                                s_empt                          ;
        wire                                s_rden                          ;
        wire    [p_width-1:0]               s_rdat                          ;
// =============================================================================
// RTL Body
// =============================================================================

genvar i;
generate
    if ( p_mem_type == "AUTO" || p_mem_type == "auto"  ) begin

        localparam                          p_intel_read_mode               = ( p_rd_latency == 0 ) ? "ON" : "OFF"    ;

        wire    [p_cnt_w-1:0]               s_dcnt                          ;
        wire                                s_pfull                         ;
        reg     [p_pfull_dup-1:0]           r_pfull                         ;
        wire                                s_pempty                        ;
        reg                                 r_pempty                        ;


        always @( posedge clk or posedge rst) begin
            if (rst) begin
                r_pfull     <= 1'b0                                 ;
                r_pempty    <= 1'b1                                 ;
            end else begin
                // r_pfull <= ( s_dcnt >= p_pfull_thr ) ? 1'b1 : 1'b0  ;
                // r_pfull <=  ( p_pfull_thr == p_depth/2  ) ? s_dcnt[p_cnt_w-1]   :
                            // ( s_dcnt >= p_pfull_thr     ) ? 1'b1                : 1'b0  ;
                r_pfull <= {p_pfull_dup{s_pfull}}                   ;
                r_pempty<= s_pempty                                 ;
            end
        end

        assign dcnt                         = { full, s_dcnt }              ;
        assign pfull                        = r_pfull                       ;
        assign pempty                       = r_pempty                      ;

        scfifo u_sfifo (
            .aclr                           ( rst                           ) ,
            .clock                          ( clk                           ) ,
            .data                           ( wdat                          ) ,
            .rdreq                          ( rden                          ) ,
            .wrreq                          ( wren                          ) ,
            .empty                          ( empt                          ) ,
            .full                           ( full                          ) ,
            .q                              ( rdat                          ) ,
            .usedw                          ( s_dcnt                        ) ,
            .almost_empty                   ( s_pempty                      ) ,
            .almost_full                    ( s_pfull                       ) ,
            .eccstatus                      (                               ) ,
            .sclr                           ( 1'b0                          )
        ) ;
        defparam
            u_sfifo.add_ram_output_register     = "ON"                  ,
            u_sfifo.almost_empty_value          = p_pempty_thr          ,
            u_sfifo.almost_full_value           = p_pfull_thr           ,
            u_sfifo.enable_ecc                  = "FALSE"               ,
            u_sfifo.intended_device_family      = "Agilex 7"            ,
            u_sfifo.lpm_numwords                = p_depth               ,
            u_sfifo.lpm_showahead               = p_intel_read_mode     ,
            u_sfifo.lpm_type                    = "scfifo"              ,
            u_sfifo.lpm_width                   = p_width               ,
            u_sfifo.lpm_widthu                  = p_cnt_w               ,
            u_sfifo.overflow_checking           = "ON"                  ,
            u_sfifo.underflow_checking          = "ON"                  ,
            u_sfifo.use_eab                     = "ON"                  ;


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

    end else if ( p_mem_type == "M20K" ) begin

        localparam                          p_sfifo_num                     = ((p_width%40) == 6'd0) ? (p_width/40) : ((p_width/40) + 1);
        localparam                          p_intel_read_mode               = ( p_rd_latency == 0 ) ? "ON" : "OFF"    ;


        wire    [40*p_sfifo_num-1:0]        s_wdat                          ;
        wire    [40*p_sfifo_num-1:0]        s_rdat                          ;
        wire    [p_sfifo_num-1:0]           s_empt                          ;
        wire    [p_sfifo_num-1:0]           s_full                          ;
        wire    [p_cnt_w*p_sfifo_num-1:0]   s_dcnt                          ;
        wire    [p_sfifo_num-1:0]           s_pfull                         ;
        reg                                 r_pfull                         ;
        wire    [p_sfifo_num-1:0]           s_pempty                        ;
        reg                                 r_pempty                        ;

        assign  s_wdat  = {{(40*p_sfifo_num-p_width){1'b0}},wdat};
        assign  rdat    = s_rdat[p_width-1:0];
        assign  empt    = s_empt[0];
        assign  full    = s_full[0];

        always @( posedge clk or posedge rst) begin
            if (rst) begin
                r_pfull     <= 1'b0                                 ;
                r_pempty    <= 1'b1                                 ;
            end else begin
                // r_pfull <= ( s_dcnt >= p_pfull_thr ) ? 1'b1 : 1'b0  ;
                // r_pfull <=  ( p_pfull_thr == p_depth/2  ) ? s_dcnt[p_cnt_w-1]   :
                            // ( s_dcnt >= p_pfull_thr     ) ? 1'b1                : 1'b0  ;
                r_pfull <= s_pfull[0]                           ;
                r_pempty<= s_pempty[0]                          ;
            end
        end

        assign dcnt                         = { full, s_dcnt[p_cnt_w-1:0] } ;
        assign pfull                        = r_pfull                       ;
        assign pempty                       = r_pempty                      ;

        for(i=0; i<p_sfifo_num; i=i+1)begin
            scfifo u_sfifo (
                .aclr                           ( rst                               ) ,
                .clock                          ( clk                               ) ,
                .wrreq                          ( wren                              ) ,
                .data                           ( s_wdat[40*(i+1)-1:40*i]           ) ,
                .rdreq                          ( rden                              ) ,
                .q                              ( s_rdat[40*(i+1)-1:40*i]           ) ,
                .empty                          ( s_empt[i]                         ) ,
                .full                           ( s_full[i]                         ) ,
                .usedw                          ( s_dcnt[p_cnt_w*(i+1)-1:p_cnt_w*i] ) ,
                .almost_empty                   ( s_pempty[i]                       ) ,
                .almost_full                    ( s_pfull[i]                        ) ,
                .eccstatus                      (                                   ) ,
                .sclr                           ( 1'b0                              )
            ) ;
            defparam
                u_sfifo.add_ram_output_register     = "ON"                  ,
                u_sfifo.almost_empty_value          = p_pempty_thr          ,
                u_sfifo.almost_full_value           = p_pfull_thr           ,
                u_sfifo.enable_ecc                  = "FALSE"               ,
                u_sfifo.intended_device_family      = "Agilex 7"            ,
                u_sfifo.lpm_hint                    = "RAM_BLOCK_TYPE=M20K" ,
                u_sfifo.lpm_numwords                = p_depth               ,
                u_sfifo.lpm_showahead               = p_intel_read_mode     ,
                u_sfifo.lpm_type                    = "scfifo"              ,
                u_sfifo.lpm_width                   = 6'd40                 ,
                u_sfifo.lpm_widthu                  = p_cnt_w               ,
                u_sfifo.overflow_checking           = "ON"                  ,
                u_sfifo.underflow_checking          = "ON"                  ,
                u_sfifo.use_eab                     = "ON"                  ;
        end

    end else if ( p_mem_type == "MLAB" ) begin

        localparam                          p_intel_read_mode               = ( p_rd_latency == 0 ) ? "ON" : "OFF"    ;

        wire    [p_cnt_w-1:0]               s_dcnt                          ;
        wire                                s_pfull                         ;
        reg                                 r_pfull                         ;
        wire                                s_pempty                        ;
        reg                                 r_pempty                        ;

        always @( posedge clk or posedge rst) begin
            if (rst) begin
                r_pfull     <= 1'b0                                 ;
                r_pempty    <= 1'b1                                 ;
            end else begin
                // r_pfull <= ( s_dcnt >= p_pfull_thr ) ? 1'b1 : 1'b0  ;
                // r_pfull <=  ( p_pfull_thr == p_depth/2  ) ? s_dcnt[p_cnt_w-1]   :
                            // ( s_dcnt >= p_pfull_thr     ) ? 1'b1                : 1'b0  ;
                r_pfull <= s_pfull                                  ;
                r_pempty<= s_pempty                                 ;
            end
        end

        assign dcnt                         = { full, s_dcnt }              ;
        assign pfull                        = r_pfull                       ;
        assign pempty                       = r_pempty                      ;

        scfifo u_sfifo (
            .aclr                           ( rst                           ) ,
            .clock                          ( clk                           ) ,
            .data                           ( wdat                          ) ,
            .rdreq                          ( rden                          ) ,
            .wrreq                          ( wren                          ) ,
            .empty                          ( empt                          ) ,
            .full                           ( full                          ) ,
            .q                              ( rdat                          ) ,
            .usedw                          ( s_dcnt                        ) ,
            .almost_empty                   ( s_pempty                      ) ,
            .almost_full                    ( s_pfull                       ) ,
            .eccstatus                      (                               ) ,
            .sclr                           ( 1'b0                          )
        ) ;
        defparam
            u_sfifo.add_ram_output_register     = "ON"                  ,
            u_sfifo.almost_empty_value          = p_pempty_thr          ,
            u_sfifo.almost_full_value           = p_pfull_thr           ,
            u_sfifo.enable_ecc                  = "FALSE"               ,
            u_sfifo.intended_device_family      = "Agilex 7"            ,
            u_sfifo.lpm_hint                    = "RAM_BLOCK_TYPE=MLAB" ,
            u_sfifo.lpm_numwords                = p_depth               ,
            u_sfifo.lpm_showahead               = p_intel_read_mode     ,
            u_sfifo.lpm_type                    = "scfifo"              ,
            u_sfifo.lpm_width                   = p_width               ,
            u_sfifo.lpm_widthu                  = p_cnt_w - 1           ,
            u_sfifo.overflow_checking           = "ON"                  ,
            u_sfifo.underflow_checking          = "ON"                  ,
            u_sfifo.use_eab                     = "ON"                  ;

    end

endgenerate

endmodule
