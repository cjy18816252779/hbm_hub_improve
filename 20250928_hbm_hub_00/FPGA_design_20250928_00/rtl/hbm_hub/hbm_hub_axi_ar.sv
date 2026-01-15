// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_axi_ar.v
// Module           :   hbm_hub_axi_ar
// Function         :   hbm_hub_axi_ar
// Type             :   RTL
// -------------------------------------------------------------------------------------------------
// Update History   :
// -------------------------------------------------------------------------------------------------
// Rev.Level    Date            Coded by            Contents
// 0.0.1        2025/08/13      chen.jy       		 Create new
// =================================================================================================
// End Revision
// =================================================================================================
//
// =================================================================================================
// RTL Header
// =================================================================================================
`timescale 1 ps/1 ps
module hbm_hub_axi_ar #(
    parameter                               p_axi4_channel                      = 16                 ,
    parameter                               p_ar_fifo_width                     = 44+8+7             ,//fixed
    parameter                               p_ar_fifo_depth                     = 64                 ,
    parameter                               p_ar_fifo_pfull_thr                 = p_ar_fifo_depth - 32
)(
    input                                   axi4_clk                            ,//(i)
    input                                   axi4_arestn                         ,//(i)

    input                                   ar_rr_vld                           ,//(i)
    input   [p_ar_fifo_width-1:0]           ar_rr_data                          ,//(i)
    output                                  ar_fifo_wready                      ,//(o)
    //noc
    output  [  6:0]                         hbmchx_axi4_arid                    ,//(o)[6:0]
    output  [ 43:0]                         hbmchx_axi4_araddr                  ,//(o)[43:0]
    output  [  7:0]                         hbmchx_axi4_arlen                   ,//(o)[7:0]
    output  [  2:0]                         hbmchx_axi4_arsize                  ,//(o)[2:0]
    output  [  1:0]                         hbmchx_axi4_arburst                 ,//(o)[1:0]
    output                                  hbmchx_axi4_arlock                  ,//(o)
    output  [  2:0]                         hbmchx_axi4_arprot                  ,//(o)[2:0]
    output  [  3:0]                         hbmchx_axi4_arqos                   ,//(o)[3:0]
    output  [ 10:0]                         hbmchx_axi4_aruser                  ,//(o)[10:0]
    input                                   hbmchx_axi4_arready                 ,//(i)
    output                                  hbmchx_axi4_arvalid                  //(o)
);
    //--------------------------------------------------------------------------
    // Internal	Parameter	Declare
    //--------------------------------------------------------------------------



    // --------------------------------------------------------------------------
    // Internal  Signal	Declare
    // --------------------------------------------------------------------------
    wire                                    s_ar_fifo_pfull                     ;
    wire                                    s_ar_fifo_empty                     ;

    wire    [p_ar_fifo_width-1:0]           s_ar_fifo_rdata                     ;

    reg                                     r_0ff_ar_fifo_npfull                = 1'b0;
    reg                                     r_1ff_ar_fifo_npfull                = 1'b0;
    reg                                     r_2ff_ar_fifo_npfull                = 1'b0;
    reg                                     r_3ff_ar_fifo_npfull                = 1'b0;
    reg                                     r_4ff_ar_fifo_npfull                = 1'b0;
    // reg                                     r_4ff_ar_fifo_npfull_dup            = 1'b0;

    reg                                     r_ar_fifo_wren                      = 1'b0 ;
    reg     [p_ar_fifo_width-1:0]           r_ar_fifo_wdata                     = {p_ar_fifo_width{1'b0}};

    reg                                     r_0ff_ar_fifo_wren                  = 1'b0 ;
    reg     [p_ar_fifo_width-1:0]           r_0ff_ar_fifo_wdata                 = {p_ar_fifo_width{1'b0}};

    wire                                    s_ar_fifo_rden                      ;
// =============================================================================
// RTL Body
// =============================================================================
    
    assign  axi4x_chx_arready               = r_4ff_ar_fifo_npfull              ;

    always @( posedge axi4_clk ) begin
        r_0ff_ar_fifo_npfull        <= ~s_ar_fifo_pfull ;
        r_1ff_ar_fifo_npfull        <= r_0ff_ar_fifo_npfull ;
        r_2ff_ar_fifo_npfull        <= r_1ff_ar_fifo_npfull ;
        r_3ff_ar_fifo_npfull        <= r_2ff_ar_fifo_npfull ;
        r_4ff_ar_fifo_npfull        <= r_3ff_ar_fifo_npfull ;
        // r_4ff_ar_fifo_npfull_dup    <= r_3ff_ar_fifo_npfull ;
    end

    assign  ar_fifo_wready                  = r_4ff_ar_fifo_npfull              ;

    // latch data
    always @( posedge axi4_clk ) begin
        r_ar_fifo_wren  <= ar_rr_vld ;
        r_ar_fifo_wdata <= ar_rr_data ;

        r_0ff_ar_fifo_wren  <= r_ar_fifo_wren ;
        r_0ff_ar_fifo_wdata <= r_ar_fifo_wdata ;
    end

    //[58:52]   : id[6:0]
    //[51:44]   : len[7:0]
    //[43:00]   : addr[47:4]
    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        // .p_output_reg_en                    ( 1                                 ),
        // .p_pipe_type                        ( 2                                 ),

        .p_width                            ( p_ar_fifo_width                   ),
        .p_depth                            ( p_ar_fifo_depth                   ),
        .p_pfull_thr                        ( p_ar_fifo_pfull_thr               ),
        .p_rd_latency                       ( 0                                 )
    ) u_fifo_ar(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_0ff_ar_fifo_wren                ), // (i)
        .wdat                               ( r_0ff_ar_fifo_wdata               ), // (i)
        .rden                               ( s_ar_fifo_rden                    ), // (i)
        .rdat                               ( s_ar_fifo_rdata                   ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_ar_fifo_pfull                   ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_ar_fifo_empty                   )  // (o) not empty latency is 2 clock
    );

    assign  s_ar_fifo_rden                  = hbmchx_axi4_arvalid  & hbmchx_axi4_arready ;

    assign  hbmchx_axi4_arsize              = $clog2(256/8)                     ;
    assign  hbmchx_axi4_arburst             = 2'b01                             ;
    assign  hbmchx_axi4_arlock              = 1'b0                              ;
    assign  hbmchx_axi4_arprot              = 3'b000                            ;
    assign  hbmchx_axi4_arqos               = 4'b0000                           ;
    assign  hbmchx_axi4_aruser              = 11'b0                             ;
    assign  hbmchx_axi4_arvalid             = ~s_ar_fifo_empty                  ;
    assign  hbmchx_axi4_arid                = /*s_ar_fifo_rdata[58:52]*/7'h0    ;
    assign  hbmchx_axi4_araddr              = s_ar_fifo_rdata[43:0]             ;

    generate
        if ( p_axi4_channel == 4  ) begin

            assign  hbmchx_axi4_arlen               = s_ar_fifo_rdata[51:44]        ;

        end else if ( p_axi4_channel ==  8  ) begin

            assign  hbmchx_axi4_arlen               = {1'b0,s_ar_fifo_rdata[51:45]} ;

        end else if ( p_axi4_channel == 16 ) begin

            assign  hbmchx_axi4_arlen               = {2'b0,s_ar_fifo_rdata[51:46]} ;

        end else if ( p_axi4_channel == 32 ) begin

            assign  hbmchx_axi4_arlen               = {3'b0,s_ar_fifo_rdata[51:47]} ;

        end else if ( p_axi4_channel == 64 ) begin

            assign  hbmchx_axi4_arlen               = {4'b0,s_ar_fifo_rdata[51:48]} ;

        end

    endgenerate

endmodule