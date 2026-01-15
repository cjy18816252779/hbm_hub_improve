// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_axi_aw.sv
// Module           :   hbm_hub_axi_aw
// Function         :   hbm_hub_axi_aw
// Type             :   RTL
// -------------------------------------------------------------------------------------------------
// Update History   :
// -------------------------------------------------------------------------------------------------
// Rev.Level    Date            Coded by            Contents
// 0.0.1        2025/08/13      chen.jy             Create new
// =================================================================================================
// End Revision
// =================================================================================================
//
// =================================================================================================
// RTL Header
// =================================================================================================
`timescale 1 ps/1 ps
module hbm_hub_axi_aw # (
    parameter                               p_axi4_channel                      = 16        ,
    parameter                               p_aw_fifo_width                     = 44+6+7    ,
    parameter                               p_aw_fifo_depth                     = 64        ,
    parameter                               p_aw_fifo_pfull_thr                 = p_aw_fifo_depth - 32
    )(
    input                                   axi4_clk                            ,//(i)
    input                                   axi4_arestn                         ,//(i)

    input                                   aw_rr_vld                           ,//(i)
    input   [p_aw_fifo_width-1:0]           aw_rr_data                          ,//(i)
    output                                  aw_fifo_wready                      ,//(o)
    // to noc
    output  [  6:0]                         hbmchx_axi4_awid                    ,//(o)[6:0]
    output  [ 43:0]                         hbmchx_axi4_awaddr                  ,//(o)[43:0]
    output  [  7:0]                         hbmchx_axi4_awlen                   ,//(o)[7:0]
    output  [  2:0]                         hbmchx_axi4_awsize                  ,//(o)[2:0]
    output  [  1:0]                         hbmchx_axi4_awburst                 ,//(o)[1:0]
    output                                  hbmchx_axi4_awlock                  ,//(o)
    output  [  2:0]                         hbmchx_axi4_awprot                  ,//(o)[2:0]
    output  [  3:0]                         hbmchx_axi4_awqos                   ,//(o)[3:0]
    output  [ 10:0]                         hbmchx_axi4_awuser                  ,//(o)[10:0]
    input                                   hbmchx_axi4_awready                 ,//(i)
    output                                  hbmchx_axi4_awvalid                  //(o)
);
    //--------------------------------------------------------------------------
    // Internal	Parameter	Declare
    //--------------------------------------------------------------------------

    // --------------------------------------------------------------------------
    // Internal  Signal	Declare
    // --------------------------------------------------------------------------
    wire                                    s_aw_fifo_pfull                     ;
    reg     [p_aw_fifo_width-1:0]           r_aw_fifo_wdat                      = {p_aw_fifo_width{1'b0}};
    reg                                     r_aw_fifo_wren                      = 1'b0;
    wire                                    s_aw_fifo_rden                      ;
    wire    [p_aw_fifo_width-1:0]           s_aw_fifo_rdat                      ;
    wire                                    s_aw_fifo_empty                     ;

    reg                                     r_0ff_aw_fifo_npfull                = 1'b0 ;
    reg                                     r_1ff_aw_fifo_npfull                = 1'b0 ;
    reg                                     r_2ff_aw_fifo_npfull                = 1'b0 ;
    reg                                     r_3ff_aw_fifo_npfull                = 1'b0 ;
    reg                                     r_4ff_aw_fifo_npfull                = 1'b0 ;
    // reg                                     r_4ff_aw_fifo_npfull_dup            = 1'b0 ;

    reg     [  6:0]                         r_0ff_axi4x_chx_awid                = 7'h0;
    reg     [ 63:0]                         r_0ff_axi4x_chx_awaddr              = 64'h0;
    reg     [  7:0]                         r_0ff_axi4x_chx_awlen               = 8'h0;
    reg     [  2:0]                         r_0ff_axi4x_chx_awsize              = 3'd0;
    reg     [  1:0]                         r_0ff_axi4x_chx_awburst             = 2'd0;
    reg                                     r_0ff_axi4x_chx_vld                 = 1'b0 ;

    reg     [4:0]                           r_aw_fifo_left                      = 5'h0 ;
// =============================================================================
// RTL Body
// =============================================================================

    always @( posedge axi4_clk ) begin
        r_0ff_aw_fifo_npfull        <=~s_aw_fifo_pfull ;
        r_1ff_aw_fifo_npfull        <= r_0ff_aw_fifo_npfull ;
        r_2ff_aw_fifo_npfull        <= r_1ff_aw_fifo_npfull ;
        r_3ff_aw_fifo_npfull        <= r_2ff_aw_fifo_npfull ;
        r_4ff_aw_fifo_npfull        <= r_3ff_aw_fifo_npfull ;
        // r_4ff_aw_fifo_npfull_dup    <= r_3ff_aw_fifo_npfull ;

    end
    // aw sync
    always @( posedge axi4_clk ) begin
            r_aw_fifo_wren      <= aw_rr_vld ;
            r_aw_fifo_wdat      <= aw_rr_data ;
    end

    assign  aw_fifo_wready                  =  r_4ff_aw_fifo_npfull             ;

    //[56:50]   : id[6:0]
    //[49:44]   : len[7:2]
    //[43:00]   : addr[47:4]
    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        // .p_output_reg_en                    ( 1                                 ),
        // .p_pipe_type                        ( 2                                 ),

        .p_width                            ( p_aw_fifo_width                   ),
        .p_depth                            ( p_aw_fifo_depth                   ),
        .p_pfull_thr                        ( p_aw_fifo_pfull_thr               ),
        .p_rd_latency                       ( 0                                 )
    ) u_fifo_aw(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_aw_fifo_wren                    ), // (i)
        .wdat                               ( r_aw_fifo_wdat                    ), // (i)
        .rden                               ( s_aw_fifo_rden                    ), // (i)
        .rdat                               ( s_aw_fifo_rdat                    ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_aw_fifo_pfull                   ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_aw_fifo_empty                   )  // (o) not empty latency is 2 clock
    );

    assign  s_aw_fifo_rden                  = hbmchx_axi4_awvalid & hbmchx_axi4_awready ;

    generate
        if ( p_axi4_channel == 4 ) begin

            assign  hbmchx_axi4_awid                = s_aw_fifo_rdat[60:54]             ;
            assign  hbmchx_axi4_awaddr              = s_aw_fifo_rdat[43:0]              ;
            assign  hbmchx_axi4_awlen               = s_aw_fifo_rdat[53:46]             ;

        end else if ( p_axi4_channel == 8 ) begin

            assign  hbmchx_axi4_awid                = s_aw_fifo_rdat[58:52]             ;
            assign  hbmchx_axi4_awaddr              = s_aw_fifo_rdat[43:0]              ;
            assign  hbmchx_axi4_awlen               ={1'b0,s_aw_fifo_rdat[51:45]}       ;

        end else if ( p_axi4_channel == 16 ) begin

            assign  hbmchx_axi4_awid                = s_aw_fifo_rdat[56:50]             ;
            assign  hbmchx_axi4_awaddr              = s_aw_fifo_rdat[43:0]              ;
            assign  hbmchx_axi4_awlen               ={2'b00,s_aw_fifo_rdat[49:44]}      ;

        end else if ( p_axi4_channel == 32 ) begin

            assign  hbmchx_axi4_awid                = s_aw_fifo_rdat[54:48]             ;
            assign  hbmchx_axi4_awaddr              = {1'b0,s_aw_fifo_rdat[42: 0] }     ;
            assign  hbmchx_axi4_awlen               = {3'b0,s_aw_fifo_rdat[47:43] }     ;

        end else if ( p_axi4_channel == 64 ) begin

            assign  hbmchx_axi4_awid                = s_aw_fifo_rdat[52:46]             ;
            assign  hbmchx_axi4_awaddr              = {2'b0,s_aw_fifo_rdat[41: 0] }     ;
            assign  hbmchx_axi4_awlen               = {4'b0,s_aw_fifo_rdat[45:42] }     ;

        end
    endgenerate

    assign  hbmchx_axi4_awsize              = $clog2(256/8)                     ;// 256/8=32 ;2^5= 32 ;5=3'b101
    assign  hbmchx_axi4_awburst             = 2'b01                             ;// INCR
    assign  hbmchx_axi4_awlock              = 1'b0                              ;
    assign  hbmchx_axi4_awprot              = 3'b000                            ;
    assign  hbmchx_axi4_awqos               = 4'b0000                           ;
    assign  hbmchx_axi4_awuser              = 11'b0                             ;
    assign  hbmchx_axi4_awvalid             =~s_aw_fifo_empty                   ;


endmodule