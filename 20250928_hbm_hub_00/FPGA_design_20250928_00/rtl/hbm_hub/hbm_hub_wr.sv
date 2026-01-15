// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_wr.v
// Module           :   hbm_hub_wr
// Function         :   hbm_hub_wr
// Type             :   RTL
// -------------------------------------------------------------------------------------------------
// Update History   :
// -------------------------------------------------------------------------------------------------
// Rev.Level    Date            Coded by            Contents
// 0.0.1        2025/08/15      chen.jy       		 Create new
// =================================================================================================
// End Revision
// =================================================================================================
//
// =================================================================================================
// RTL Header
// =================================================================================================
`timescale 1 ps/1 ps
module hbm_hub_wr #(
    parameter                               p_axi4_channel                      = 16    ,
    parameter                               p_axi4_width                        = 1024  ,
    parameter                               p_hbm_channel_width                 = 256   ,//no open
    parameter                               p_num_axim                          = 4     ,
    parameter                               p_wr_fifo_depth                     = 256
    )(
    input                                   axi4_clk                            ,//(i)
    input                                   axi4_reset_n                        ,//(i)
    // slave 0 wr
    input   [  6:0]                         s0_axi4_awid                        ,//(i)[6:0]
    input   [ 63:0]                         s0_axi4_awaddr                      ,//(i)[63:0]
    input   [  7:0]                         s0_axi4_awlen                       ,//(i)[7:0]
    input   [  2:0]                         s0_axi4_awsize                      ,//(i)[2:0]
    input   [  1:0]                         s0_axi4_awburst                     ,//(i)[1:0]
    input                                   s0_axi4_awvalid                     ,//(i)
    output                                  s0_axi4_awready                     ,//(o)
    input   [1023:0]                        s0_axi4_wdata                       ,//(i)[1023:0]
    input   [127:0]                         s0_axi4_wstrb                       ,//(i)[127:0]
    input                                   s0_axi4_wlast                       ,//(i)
    input   [127:0]                         s0_axi4_wuser                       ,//(i)[127:0]
    input                                   s0_axi4_wvalid                      ,//(i)
    output                                  s0_axi4_wready                      ,//(o)
    output  [  6:0]                         s0_axi4_bid                         ,//(o)[6:0]
    output  [  1:0]                         s0_axi4_bresp                       ,//(o)[1:0]
    output                                  s0_axi4_bvalid                      ,//(o)
    input                                   s0_axi4_bready                      ,//(i)
    // slave 1 wr
    input   [  6:0]                         s1_axi4_awid                        ,//(i)[6:0]
    input   [ 63:0]                         s1_axi4_awaddr                      ,//(i)[63:0]
    input   [  7:0]                         s1_axi4_awlen                       ,//(i)[7:0]
    input   [  2:0]                         s1_axi4_awsize                      ,//(i)[2:0]
    input   [  1:0]                         s1_axi4_awburst                     ,//(i)[1:0]
    input                                   s1_axi4_awvalid                     ,//(i)
    output                                  s1_axi4_awready                     ,//(o)
    input   [1023:0]                        s1_axi4_wdata                       ,//(i)[1023:0]
    input   [127:0]                         s1_axi4_wstrb                       ,//(i)[127:0]
    input                                   s1_axi4_wlast                       ,//(i)
    input   [127:0]                         s1_axi4_wuser                       ,//(i)[127:0]
    input                                   s1_axi4_wvalid                      ,//(i)
    output                                  s1_axi4_wready                      ,//(o)
    output  [  6:0]                         s1_axi4_bid                         ,//(o)[6:0]
    output  [  1:0]                         s1_axi4_bresp                       ,//(o)[1:0]
    output                                  s1_axi4_bvalid                      ,//(o)
    input                                   s1_axi4_bready                      ,//(i)
    // slave 2 wr
    input   [  6:0]                         s2_axi4_awid                        ,//(i)[6:0]
    input   [ 63:0]                         s2_axi4_awaddr                      ,//(i)[63:0]
    input   [  7:0]                         s2_axi4_awlen                       ,//(i)[7:0]
    input   [  2:0]                         s2_axi4_awsize                      ,//(i)[2:0]
    input   [  1:0]                         s2_axi4_awburst                     ,//(i)[1:0]
    input                                   s2_axi4_awvalid                     ,//(i)
    output                                  s2_axi4_awready                     ,//(o)
    input   [1023:0]                        s2_axi4_wdata                       ,//(i)[1023:0]
    input   [127:0]                         s2_axi4_wstrb                       ,//(i)[127:0]
    input                                   s2_axi4_wlast                       ,//(i)
    input   [127:0]                         s2_axi4_wuser                       ,//(i)[127:0]
    input                                   s2_axi4_wvalid                      ,//(i)
    output                                  s2_axi4_wready                      ,//(o)
    output  [  6:0]                         s2_axi4_bid                         ,//(o)[6:0]
    output  [  1:0]                         s2_axi4_bresp                       ,//(o)[1:0]
    output                                  s2_axi4_bvalid                      ,//(o)
    input                                   s2_axi4_bready                      ,//(i)
    // slave 2
    input   [  6:0]                         s3_axi4_awid                        ,//(i)[6:0]
    input   [ 63:0]                         s3_axi4_awaddr                      ,//(i)[63:0]
    input   [  7:0]                         s3_axi4_awlen                       ,//(i)[7:0]
    input   [  2:0]                         s3_axi4_awsize                      ,//(i)[2:0]
    input   [  1:0]                         s3_axi4_awburst                     ,//(i)[1:0]
    input                                   s3_axi4_awvalid                     ,//(i)
    output                                  s3_axi4_awready                     ,//(o)
    input   [1023:0]                        s3_axi4_wdata                       ,//(i)[1023:0]
    input   [127:0]                         s3_axi4_wstrb                       ,//(i)[127:0]
    input                                   s3_axi4_wlast                       ,//(i)
    input   [127:0]                         s3_axi4_wuser                       ,//(i)[127:0]
    input                                   s3_axi4_wvalid                      ,//(i)
    output  [  6:0]                         s3_axi4_bid                         ,//(o)[6:0]
    output                                  s3_axi4_wready                      ,//(o)
    output  [  1:0]                         s3_axi4_bresp                       ,//(o)[1:0]
    output                                  s3_axi4_bvalid                      ,//(o)
    input                                   s3_axi4_bready                      ,//(i)
    // to noc
    output  [  7*p_axi4_channel-1:0]        noc_axi4_awid                       ,//(o)
    output  [ 44*p_axi4_channel-1:0]        noc_axi4_awaddr                     ,//(o)
    output  [  8*p_axi4_channel-1:0]        noc_axi4_awlen                      ,//(o)
    output  [  3*p_axi4_channel-1:0]        noc_axi4_awsize                     ,//(o)
    output  [  2*p_axi4_channel-1:0]        noc_axi4_awburst                    ,//(o)
    output  [  1*p_axi4_channel-1:0]        noc_axi4_awlock                     ,//(o)
    output  [  3*p_axi4_channel-1:0]        noc_axi4_awprot                     ,//(o)
    output  [  4*p_axi4_channel-1:0]        noc_axi4_awqos                      ,//(o)
    output  [ 11*p_axi4_channel-1:0]        noc_axi4_awuser                     ,//(o)
    output  [  1*p_axi4_channel-1:0]        noc_axi4_awvalid                    ,//(o)
    input   [  1*p_axi4_channel-1:0]        noc_axi4_awready                    ,//(i)

    output  [256*p_axi4_channel-1:0]        noc_axi4_wdata                      ,//(o)
    output  [ 32*p_axi4_channel-1:0]        noc_axi4_wstrb                      ,//(o)
    output  [  1*p_axi4_channel-1:0]        noc_axi4_wlast                      ,//(o)
    output  [ 32*p_axi4_channel-1:0]        noc_axi4_wuser                      ,//(o)
    output  [  1*p_axi4_channel-1:0]        noc_axi4_wvalid                     ,//(o)
    input   [  1*p_axi4_channel-1:0]        noc_axi4_wready                     ,//(i)

    input   [  7*p_axi4_channel-1:0]        noc_axi4_bid                        ,//(i)
    input   [  2*p_axi4_channel-1:0]        noc_axi4_bresp                      ,//(i)
    input   [  1*p_axi4_channel-1:0]        noc_axi4_bvalid                     ,//(o)
    output  [  1*p_axi4_channel-1:0]        noc_axi4_bready

);
    //--------------------------------------------------------------------------
    // Internal	Parameter	Declare
    //--------------------------------------------------------------------------
    localparam                              p_axi4_channel_width                = p_axi4_width/p_axi4_channel   ;//no open

    localparam                              p_axi4_channel_wrstb                = p_axi4_channel_width/8        ;//no open

    localparam                              p_hbm_channel_wrstb                 = p_hbm_channel_width/8         ;

    localparam                              p_dw_fifo_width                     = p_hbm_channel_width
                                                                                + p_hbm_channel_wrstb
                                                                                + 1                             ;

    localparam                              p_aw_fifo_width                     = p_axi4_channel ==  4 ? 46 + 8 + 7 :
                                                                                  p_axi4_channel ==  8 ? 45 + 7 + 7 :
                                                                                  p_axi4_channel == 16 ? 44 + 6 + 7 :
                                                                                  p_axi4_channel == 32 ? 43 + 5 + 7 :
                                                                                  p_axi4_channel == 64 ? 42 + 4 + 7 : 44 + 6 + 7 ;

    localparam                              p_br_fifo_width                     = 7 + 2                         ; // id[6:0] + bresp[1:0]

    // --------------------------------------------------------------------------
    // Internal  Signal	Declare
    // --------------------------------------------------------------------------
    genvar i ;

    wire    [p_axi4_channel-1:0]            s_dw0_fifo_wready                   ;
    wire    [p_axi4_channel-1:0]            s_dw1_fifo_wready                   ;
    wire    [p_axi4_channel-1:0]            s_dw2_fifo_wready                   ;
    wire    [p_axi4_channel-1:0]            s_dw3_fifo_wready                   ;

    wire    [6:0]                           s_0_hbmchx_axi4_awid                ;
    wire    [43:0]                          s_0_hbmchx_axi4_awaddr              ;
    wire    [7:0]                           s_0_hbmchx_axi4_awlen               ;
    wire    [2:0]                           s_0_hbmchx_axi4_awsize              ;
    wire    [1:0]                           s_0_hbmchx_axi4_awburst             ;
    wire                                    s_0_hbmchx_axi4_awlock              ;
    wire    [2:0]                           s_0_hbmchx_axi4_awprot              ;
    wire    [3:0]                           s_0_hbmchx_axi4_awqos               ;
    wire    [10:0]                          s_0_hbmchx_axi4_awuser              ;

    wire    [6:0]                           s_1_hbmchx_axi4_awid                ;
    wire    [43:0]                          s_1_hbmchx_axi4_awaddr              ;
    wire    [7:0]                           s_1_hbmchx_axi4_awlen               ;
    wire    [2:0]                           s_1_hbmchx_axi4_awsize              ;
    wire    [1:0]                           s_1_hbmchx_axi4_awburst             ;
    wire                                    s_1_hbmchx_axi4_awlock              ;
    wire    [2:0]                           s_1_hbmchx_axi4_awprot              ;
    wire    [3:0]                           s_1_hbmchx_axi4_awqos               ;
    wire    [10:0]                          s_1_hbmchx_axi4_awuser              ;

    wire    [6:0]                           s_2_hbmchx_axi4_awid                ;
    wire    [43:0]                          s_2_hbmchx_axi4_awaddr              ;
    wire    [7:0]                           s_2_hbmchx_axi4_awlen               ;
    wire    [2:0]                           s_2_hbmchx_axi4_awsize              ;
    wire    [1:0]                           s_2_hbmchx_axi4_awburst             ;
    wire                                    s_2_hbmchx_axi4_awlock              ;
    wire    [2:0]                           s_2_hbmchx_axi4_awprot              ;
    wire    [3:0]                           s_2_hbmchx_axi4_awqos               ;
    wire    [10:0]                          s_2_hbmchx_axi4_awuser              ;

    wire    [6:0]                           s_3_hbmchx_axi4_awid                ;
    wire    [43:0]                          s_3_hbmchx_axi4_awaddr              ;
    wire    [7:0]                           s_3_hbmchx_axi4_awlen               ;
    wire    [2:0]                           s_3_hbmchx_axi4_awsize              ;
    wire    [1:0]                           s_3_hbmchx_axi4_awburst             ;
    wire                                    s_3_hbmchx_axi4_awlock              ;
    wire    [2:0]                           s_3_hbmchx_axi4_awprot              ;
    wire    [3:0]                           s_3_hbmchx_axi4_awqos               ;
    wire    [10:0]                          s_3_hbmchx_axi4_awuser              ;

    wire    [p_axi4_channel-1:0]            s_aw0_fifo_rden                     ;
    wire    [p_axi4_channel-1:0]            s_aw1_fifo_rden                     ;
    wire    [p_axi4_channel-1:0]            s_aw2_fifo_rden                     ;
    wire    [p_axi4_channel-1:0]            s_aw3_fifo_rden                     ;


    wire                                    s_aw0_fifo_rready                   ;
    wire                                    s_aw1_fifo_rready                   ;
    wire                                    s_aw2_fifo_rready                   ;
    wire                                    s_aw3_fifo_rready                   ;

    wire    [p_axi4_channel-1:0]            s_dw0_fifo_rready                   ;
    wire    [p_axi4_channel-1:0]            s_dw1_fifo_rready                   ;
    wire    [p_axi4_channel-1:0]            s_dw2_fifo_rready                   ;
    wire    [p_axi4_channel-1:0]            s_dw3_fifo_rready                   ;

    wire    [p_axi4_channel-1:0]            s_upd_warb                          ;
    wire    [p_num_axim-1:0]                s_wgrant                            [p_axi4_channel-1:0];

    wire    [p_dw_fifo_width-1:0]           s_dw0_fifo_dout                     [p_axi4_channel-1:0];
    wire    [p_axi4_channel-1:0]            s_dw0_fifo_rden                     ;
    wire    [p_dw_fifo_width-1:0]           s_dw1_fifo_dout                     [p_axi4_channel-1:0];
    wire    [p_axi4_channel-1:0]            s_dw1_fifo_rden                     ;
    wire    [p_dw_fifo_width-1:0]           s_dw2_fifo_dout                     [p_axi4_channel-1:0];
    wire    [p_axi4_channel-1:0]            s_dw2_fifo_rden                     ;
    wire    [p_dw_fifo_width-1:0]           s_dw3_fifo_dout                     [p_axi4_channel-1:0];
    wire    [p_axi4_channel-1:0]            s_dw3_fifo_rden                     ;

    wire    [p_axi4_channel-1:0]            s_wr_channel_ready                  ;
    // wire                                    s_wr_channelx16_ready               ;

    wire    [6:0]                           s_axi4x_bid                         [p_axi4_channel-1:0] ;
    wire    [1:0]                           s_axi4x_bresp                       [p_axi4_channel-1:0] ;

    wire    [p_axi4_channel-1:0]            s_fifo_br_rready                    ;
    wire                                    s_fifo_brx16_rready                 ;
    wire                                    s_axi4x_bready                      ;

    reg                                     r_0ff_dw0_fifo_wready               = 1'b0 ;
    reg                                     r_0ff_dw1_fifo_wready               = 1'b0 ;
    reg                                     r_0ff_dw2_fifo_wready               = 1'b0 ;
    reg                                     r_0ff_dw3_fifo_wready               = 1'b0 ;

    wire    [p_axi4_channel-1:0]            s_aw_fifo_wready                    ;
    reg                                     r_0ff_aw_fifo_wready                = 1'b0;/*synthesis noprune*/

    wire    [p_axi4_channel-1:0]            s_wr_index_fifo_wready              ;
    reg                                     r_0ff_wr_index_fifo_wready          =1'b0;/*synthesis noprune*/

    reg                                     r_1ff_aw_wr_fifo_ready              =1'b0;
    wire                                    s_result_aw_fifo_rready             ;
    wire    [p_aw_fifo_width-1:0]           s_result_aw_fifo_dout               ;

    reg                                     r_0ff_aw_rr_vld                     = 1'b0;
    reg     [p_aw_fifo_width-1:0]           r_0ff_aw_rr_data                    = {p_aw_fifo_width{1'b0}};

    reg                                     r_0ff_wr_index_vld                  = 1'b0;
    reg     [$clog2(p_num_axim)-1:0]        r_0ff_wr_index                      = {$clog2(p_num_axim){1'b0}};
// =============================================================================
// RTL Body
// =============================================================================

    // --------------------------------------------------------------------------
    // aw rr  inst
    // --------------------------------------------------------------------------

    hbm_hub_axi_aw_rr # (
        .p_axi4_num                         ( p_num_axim                        ),
        .p_axi4_channel                     ( p_axi4_channel                    ),
        .p_aw_fifo_width                    ( p_aw_fifo_width                   ),
        .p_aw_fifo_depth                    ( 32                                ))
    u_hbm_hub_axi_aw_rr(
        //mst_axi0
        .axi4_clk                            ( axi4_clk                         ),//(i)
        .axi4_arestn                         ( axi4_reset_n                     ),//(i) low active
        .axi4_0_awid                         ( s0_axi4_awid                     ),//(i)[6:0]
        .axi4_0_awaddr                       ( s0_axi4_awaddr                   ),//(i)[63:0]
        .axi4_0_awlen                        ( s0_axi4_awlen                    ),//(i)[7:0]
        .axi4_0_awsize                       ( s0_axi4_awsize                   ),//(i)[2:0]
        .axi4_0_awburst                      ( s0_axi4_awburst                  ),//(i)[1:0]
        .axi4_0_awvalid                      ( s0_axi4_awvalid                  ),//(i)
        .axi4_0_awready                      ( s0_axi4_awready                  ),//(o)
        //mst_axi1
        .axi4_1_awid                         ( s1_axi4_awid                     ),//(i)[6:0]
        .axi4_1_awaddr                       ( s1_axi4_awaddr                   ),//(i)[63:0]
        .axi4_1_awlen                        ( s1_axi4_awlen                    ),//(i)[7:0]
        .axi4_1_awsize                       ( s1_axi4_awsize                   ),//(i)[2:0]
        .axi4_1_awburst                      ( s1_axi4_awburst                  ),//(i)[1:0]
        .axi4_1_awvalid                      ( s1_axi4_awvalid                  ),//(i)
        .axi4_1_awready                      ( s1_axi4_awready                  ),//(o)
        //mst_axi2
        .axi4_2_awid                         ( s2_axi4_awid                     ),//(i)[6:0]
        .axi4_2_awaddr                       ( s2_axi4_awaddr                   ),//(i)[63:0]
        .axi4_2_awlen                        ( s2_axi4_awlen                    ),//(i)[7:0]
        .axi4_2_awsize                       ( s2_axi4_awsize                   ),//(i)[2:0]
        .axi4_2_awburst                      ( s2_axi4_awburst                  ),//(i)[1:0]
        .axi4_2_awvalid                      ( s2_axi4_awvalid                  ),//(i)
        .axi4_2_awready                      ( s2_axi4_awready                  ),//(o)
        //mst_axi3
        .axi4_3_awid                         ( s3_axi4_awid                     ),//(i)[6:0]
        .axi4_3_awaddr                       ( s3_axi4_awaddr                   ),//(i)[63:0]
        .axi4_3_awlen                        ( s3_axi4_awlen                    ),//(i)[7:0]
        .axi4_3_awsize                       ( s3_axi4_awsize                   ),//(i)[2:0]
        .axi4_3_awburst                      ( s3_axi4_awburst                  ),//(i)[1:0]
        .axi4_3_awvalid                      ( s3_axi4_awvalid                  ),//(i)
        .axi4_3_awready                      ( s3_axi4_awready                  ),//(o)
        // aw arb result
        .result_aw_fifo_rden                 ( s_result_aw_fifo_rden            ),//(i)
        .result_aw_fifo_rready               ( s_result_aw_fifo_rready          ),//(o)
        .result_aw_fifo_dout                 ( s_result_aw_fifo_dout            ) //(o)
    );
    // latch aw signal to wr & aw
    always @( posedge axi4_clk ) begin
        r_0ff_aw_fifo_wready <= &s_aw_fifo_wready   ;
        r_0ff_wr_index_fifo_wready <= &s_wr_index_fifo_wready ;

        r_1ff_aw_wr_fifo_ready <= r_0ff_aw_fifo_wready & r_0ff_wr_index_fifo_wready ;
    end
    assign  s_result_aw_fifo_rden       = s_result_aw_fifo_rready & r_1ff_aw_wr_fifo_ready ;

    always @( posedge axi4_clk ) begin
        r_0ff_aw_rr_vld  <= s_result_aw_fifo_rden ;
        r_0ff_aw_rr_data <= s_result_aw_fifo_dout ;
    end
    //for timing r_1ff_aw_rr_vld/r_1ff_aw_rr_data dup
    // always @( posedge axi4_clk  ) begin


    // end

    always @( posedge axi4_clk )begin
        r_0ff_wr_index_vld <= s_result_aw_fifo_rden ;
        r_0ff_wr_index     <= s_result_aw_fifo_dout[p_aw_fifo_width-1:p_aw_fifo_width-2];//high 2 bit
    end

    generate
        for ( i = 0 ; i < p_axi4_channel ; i = i +1 ) begin : axi4_0_channel
    // --------------------------------------------------------------------------
    // wd inst
    // --------------------------------------------------------------------------
            hbm_hub_axi_aw # (
                .p_axi4_channel                     ( p_axi4_channel                    ),
                .p_aw_fifo_width                    ( p_aw_fifo_width                   ),
                .p_aw_fifo_depth                    ( 64                                ))
            u_hbm_hub_axi_aw(
                .axi4_clk                           ( axi4_clk                          ),//(i)
                .axi4_arestn                        ( axi4_reset_n                      ),//(i)

                .aw_rr_vld                          ( r_0ff_aw_rr_vld                   ),//(i)
                .aw_rr_data                         ( r_0ff_aw_rr_data                  ),//(i)
                .aw_fifo_wready                     ( s_aw_fifo_wready  [    i      ]   ),//(o)
                // to noc
                .hbmchx_axi4_awid                   ( noc_axi4_awid     [  7*i+:   7]   ),//(o)[6:0]
                .hbmchx_axi4_awaddr                 ( noc_axi4_awaddr   [ 44*i+:  44]   ),//(o)[43:0]
                .hbmchx_axi4_awlen                  ( noc_axi4_awlen    [  8*i+:   8]   ),//(o)[7:0]
                .hbmchx_axi4_awsize                 ( noc_axi4_awsize   [  3*i+:   3]   ),//(o)[2:0]
                .hbmchx_axi4_awburst                ( noc_axi4_awburst  [  2*i+:   2]   ),//(o)[1:0]
                .hbmchx_axi4_awlock                 ( noc_axi4_awlock   [    i      ]   ),//(o)
                .hbmchx_axi4_awprot                 ( noc_axi4_awprot   [  3*i+:   3]   ),//(o)[2:0]
                .hbmchx_axi4_awqos                  ( noc_axi4_awqos    [  4*i+:   4]   ),//(o)[3:0]
                .hbmchx_axi4_awuser                 ( noc_axi4_awuser   [ 11*i+:  11]   ),//(o)[10:0]
                .hbmchx_axi4_awready                ( noc_axi4_awready  [    i      ]   ),//(i)
                .hbmchx_axi4_awvalid                ( noc_axi4_awvalid  [    i      ]   ) //(o)
            );

    //dw0 16 channel
            hbm_hub_axi_wd #(
                .p_axi4_channel                     ( p_axi4_channel                    ),
                .p_dw_fifo_width                    ( p_dw_fifo_width                   ),//256data+32wrstb+1wlast
                .p_dw_fifo_depth                    ( p_wr_fifo_depth                   )) //4KB/16ch/256 =8
            u_hbm_hub_axi_wd0(
                .axi4_clk                           ( axi4_clk                          ),//(i)
                .axi4_arestn                        ( axi4_reset_n                      ),//(i)

                .axi4_chx_wdata                     ( s0_axi4_wdata     [ p_axi4_channel_width*i +: p_axi4_channel_width]   ),//(i)[63:0]
                .axi4_chx_wstrb                     ( s0_axi4_wstrb     [ p_axi4_channel_wrstb*i +: p_axi4_channel_wrstb]   ),//(i)[7:0]
                .axi4_chx_wlast                     ( s0_axi4_wlast                     ),//(i)
                .axi4_chx_wuser                     ( s0_axi4_wuser     [ p_axi4_channel_wrstb*i +: p_axi4_channel_wrstb]   ),//(i)[7:0]
                .axi4_chx_wvalid                    ( s0_axi4_wvalid                    ),//(i)
                .axi4_chx_wready                    ( s0_axi4_wready                    ),//(i) 16 fifo dw channel ready

                .dw_fifo_wready                     ( s_dw0_fifo_wready [    i      ]   ),//(o) only one channel ready
                .dw_fifo_dout                       ( s_dw0_fifo_dout   [    i      ]   ),//(o)[288:0]
                .dw_fifo_rden                       ( s_dw0_fifo_rden   [    i      ]   ),//(i)
                .dw_fifo_rready                     ( s_dw0_fifo_rready [    i      ]   ) //(o)
            );
    //dw1 16 channel
            hbm_hub_axi_wd #(
                .p_axi4_channel                     ( p_axi4_channel                    ),
                .p_dw_fifo_width                    ( p_dw_fifo_width                   ),//256data+32wrstb+1wlast
                .p_dw_fifo_depth                    ( p_wr_fifo_depth                   )) //4KB/16ch/256 =8
            u_hbm_hub_axi_wd1(
                .axi4_clk                           ( axi4_clk                          ),//(i)
                .axi4_arestn                        ( axi4_reset_n                      ),//(i)

                .axi4_chx_wdata                     ( s1_axi4_wdata     [ p_axi4_channel_width*i +: p_axi4_channel_width]   ),//(i)[63:0]
                .axi4_chx_wstrb                     ( s1_axi4_wstrb     [ p_axi4_channel_wrstb*i +: p_axi4_channel_wrstb]   ),//(i)[7:0]
                .axi4_chx_wlast                     ( s1_axi4_wlast                     ),//(i)
                .axi4_chx_wuser                     ( s1_axi4_wuser     [ p_axi4_channel_wrstb*i +: p_axi4_channel_wrstb]   ),//(i)[7:0]
                .axi4_chx_wvalid                    ( s1_axi4_wvalid                    ),//(i)
                .axi4_chx_wready                    ( s1_axi4_wready                    ),//(i) 16 fifo dw channel ready

                .dw_fifo_wready                     ( s_dw1_fifo_wready [    i      ]   ),//(o) only one channel ready
                .dw_fifo_dout                       ( s_dw1_fifo_dout   [    i      ]   ),//(o)[288:0]
                .dw_fifo_rden                       ( s_dw1_fifo_rden   [    i      ]   ),//(i)
                .dw_fifo_rready                     ( s_dw1_fifo_rready [    i      ]   ) //(o)
            );
    //dw2 16 channel
            hbm_hub_axi_wd #(
                .p_axi4_channel                     ( p_axi4_channel                    ),
                .p_dw_fifo_width                    ( p_dw_fifo_width                   ),//256data+32wrstb+1wlast
                .p_dw_fifo_depth                    ( p_wr_fifo_depth                   )) //4KB/16ch/256 =8
            u_hbm_hub_axi_wd2(
                .axi4_clk                           ( axi4_clk                          ),//(i)
                .axi4_arestn                        ( axi4_reset_n                      ),//(i)

                .axi4_chx_wdata                     ( s2_axi4_wdata     [ p_axi4_channel_width*i +: p_axi4_channel_width]   ),//(i)[63:0]
                .axi4_chx_wstrb                     ( s2_axi4_wstrb     [ p_axi4_channel_wrstb*i +: p_axi4_channel_wrstb]   ),//(i)[7:0]
                .axi4_chx_wlast                     ( s2_axi4_wlast                     ),//(i)
                .axi4_chx_wuser                     ( s2_axi4_wuser     [ p_axi4_channel_wrstb*i +: p_axi4_channel_wrstb]   ),//(i)[7:0]
                .axi4_chx_wvalid                    ( s2_axi4_wvalid                    ),//(i)
                .axi4_chx_wready                    ( s2_axi4_wready                    ),//(i) 16 fifo dw channel ready

                .dw_fifo_wready                     ( s_dw2_fifo_wready [    i      ]   ),//(o) only one channel ready
                .dw_fifo_dout                       ( s_dw2_fifo_dout   [    i      ]   ),//(o)[288:0]
                .dw_fifo_rden                       ( s_dw2_fifo_rden   [    i      ]   ),//(i)
                .dw_fifo_rready                     ( s_dw2_fifo_rready [    i      ]   ) //(o)
            );
    //dw3 16 channel
            hbm_hub_axi_wd #(
                .p_axi4_channel                     ( p_axi4_channel                    ),
                .p_dw_fifo_width                    ( p_dw_fifo_width                   ),//256data+32wrstb+1wlast
                .p_dw_fifo_depth                    ( p_wr_fifo_depth                   )) //4KB/16ch/256 =8
            u_hbm_hub_axi_wd3(
                .axi4_clk                           ( axi4_clk                          ),//(i)
                .axi4_arestn                        ( axi4_reset_n                      ),//(i)

                .axi4_chx_wdata                     ( s3_axi4_wdata     [ p_axi4_channel_width*i +: p_axi4_channel_width]   ),//(i)[63:0]
                .axi4_chx_wstrb                     ( s3_axi4_wstrb     [ p_axi4_channel_wrstb*i +: p_axi4_channel_wrstb]   ),//(i)[7:0]
                .axi4_chx_wlast                     ( s3_axi4_wlast                     ),//(i)
                .axi4_chx_wuser                     ( s3_axi4_wuser     [ p_axi4_channel_wrstb*i +: p_axi4_channel_wrstb]   ),//(i)[7:0]
                .axi4_chx_wvalid                    ( s3_axi4_wvalid                    ),//(i)
                .axi4_chx_wready                    ( s3_axi4_wready                    ),//(i) 16 fifo dw channel ready

                .dw_fifo_wready                     ( s_dw3_fifo_wready [    i      ]   ),//(o) only one channel ready
                .dw_fifo_dout                       ( s_dw3_fifo_dout   [    i      ]   ),//(o)[288:0]
                .dw_fifo_rden                       ( s_dw3_fifo_rden   [    i      ]   ),//(i)
                .dw_fifo_rready                     ( s_dw3_fifo_rready [    i      ]   ) //(o)
            );

    // --------------------------------------------------------------------------
    // wr inst
    // --------------------------------------------------------------------------
        //hbm wr
            hbm_hub_axi_wr #(
                .p_num_axim                          ( p_num_axim                       ),
                .p_hbm_channel_width                 ( p_hbm_channel_width              ),
                .p_dw_fifo_width                     ( p_dw_fifo_width                  ))
            u_hbm_hub_axi_wr(
                .axi4_clk                            ( axi4_clk                         ),//(i)
                .axi4_arestn                         ( axi4_reset_n                     ),//(i)
                // aw rr index
                .wr_index_fifo_wready                ( s_wr_index_fifo_wready   [i]     ),//(o)
                .wr_index_vld                        ( r_0ff_wr_index_vld               ),//(i)
                .wr_index                            ( r_0ff_wr_index                   ),//(i)
                // wd 0
                .dw_fifo_0_rready                    (s_dw0_fifo_rready [    i      ]   ),//(i)
                .dw_fifo_0_dout                      (s_dw0_fifo_dout   [    i      ]   ),//(i)
                .dw_fifo_0_rden                      (s_dw0_fifo_rden   [    i      ]   ),//(o)
                // wd 1
                .dw_fifo_1_rready                    (s_dw1_fifo_rready [    i      ]   ),//(i)
                .dw_fifo_1_dout                      (s_dw1_fifo_dout   [    i      ]  ),//(i)
                .dw_fifo_1_rden                      (s_dw1_fifo_rden   [    i      ]   ),//(o)
                // wd 2
                .dw_fifo_2_rready                    (s_dw2_fifo_rready [    i      ]   ),//(i)
                .dw_fifo_2_dout                      (s_dw2_fifo_dout   [    i      ]   ),//(i)
                .dw_fifo_2_rden                      (s_dw2_fifo_rden   [    i      ]   ),//(o)
                // wd 3
                .dw_fifo_3_rready                    (s_dw3_fifo_rready [    i      ]   ),//(i)
                .dw_fifo_3_dout                      (s_dw3_fifo_dout   [    i      ]   ),//(i)
                .dw_fifo_3_rden                      (s_dw3_fifo_rden   [    i      ]   ),//(o)
                // hbm channel
                .s0_noc_axi4_wdata                   ( noc_axi4_wdata    [256*i+: 256]  ),//(o)
                .s0_noc_axi4_wstrb                   ( noc_axi4_wstrb    [ 32*i+:  32]  ),//(o)
                .s0_noc_axi4_wlast                   ( noc_axi4_wlast    [    i      ]  ),//(o)
                .s0_noc_axi4_wuser                   ( noc_axi4_wuser    [ 32*i+:  32]  ),//(o)[31:0]
                .s0_noc_axi4_wvalid                  ( noc_axi4_wvalid   [    i      ]  ),//(o)
                .s0_noc_axi4_wready                  ( noc_axi4_wready   [    i      ]  ) //(i)
            );
    // axi br 0
            // hbm_hub_axi_br # (
            //     .p_br_fifo_width                    ( p_br_fifo_width                   ),
            //     .p_br_fifo_depth                    ( 32                                ))
            // u_hbm_hub_axi_br(
            //     // axi wr
            //     .axi4_clk                           ( axi4_clk                          ),//(i)
            //     .axi4_arestn                        ( axi4_reset_n                      ),//(i) low active

            //     .axi4x_bid                          ( s_axi4x_bid       [     i      ]  ),//(o)[6:0]
            //     .axi4x_bresp                        ( s_axi4x_bresp     [     i      ]  ),//(o)[1:0]
            //     .fifo_brx16_rready                  ( s_fifo_brx16_rready               ),//(i)16 channel channel bvalid
            //     .fifo_br_rready                     ( s_fifo_br_rready  [     i      ]  ),//(o)only one channel
            //     .axi4x_bready                       ( s_axi4x_bready                    ),//(i)
            //     // noc
            //     .hbm_chx_axi4_bid                   ( noc_axi4_bid      [   7*i+:   7]  ),//(i)[6:0]
            //     .hbm_chx_axi4_bresp                 ( noc_axi4_bresp    [   2*i+:   2]  ),//(i)[1:0]
            //     .hbm_chx_axi4_bvalid                ( noc_axi4_bvalid   [     i      ]  ),//(i)
            //     .hbm_chx_axi4_bready                ( noc_axi4_bready   [     i      ]  ) //(o)
            // );
        end
    endgenerate
    // --------------------------------------------------------------------------
    // arb wrr rr inst
    // --------------------------------------------------------------------------

    // assign  s_fifo_brx16_rready             =&s_fifo_br_rready                  ;

    // // bid
    // assign  s0_axi4_bid                     = s_axi4x_bid[0]                    ;
    // assign  s1_axi4_bid                     = s_axi4x_bid[0]                    ;
    // assign  s2_axi4_bid                     = s_axi4x_bid[0]                    ;
    // assign  s3_axi4_bid                     = s_axi4x_bid[0]                    ;

    // assign  s0_axi4_bresp                   = s_axi4x_bresp[0]                  ;
    // assign  s1_axi4_bresp                   = s_axi4x_bresp[0]                  ;
    // assign  s2_axi4_bresp                   = s_axi4x_bresp[0]                  ;
    // assign  s3_axi4_bresp                   = s_axi4x_bresp[0]                  ;

    // id[6:5] indicate axi4 channel
    // assign  s0_axi4_bvalid  = s_axi4x_bid[0][6:5] == 2'b00 ? s_fifo_brx16_rready : 1'b0 ;
    // assign  s1_axi4_bvalid  = s_axi4x_bid[0][6:5] == 2'b01 ? s_fifo_brx16_rready : 1'b0 ;
    // assign  s2_axi4_bvalid  = s_axi4x_bid[0][6:5] == 2'b10 ? s_fifo_brx16_rready : 1'b0 ;
    // assign  s3_axi4_bvalid  = s_axi4x_bid[0][6:5] == 2'b11 ? s_fifo_brx16_rready : 1'b0 ;

    // assign  s0_axi4_bvalid  = ( s_fifo_brx16_rready && s_axi4x_bid[0][6:5] == 2'b00 ) ? 1'b1 : 1'b0;
    // assign  s1_axi4_bvalid  = ( s_fifo_brx16_rready && s_axi4x_bid[0][6:5] == 2'b01 ) ? 1'b1 : 1'b0;
    // assign  s2_axi4_bvalid  = ( s_fifo_brx16_rready && s_axi4x_bid[0][6:5] == 2'b10 ) ? 1'b1 : 1'b0;
    // assign  s3_axi4_bvalid  = ( s_fifo_brx16_rready && s_axi4x_bid[0][6:5] == 2'b11 ) ? 1'b1 : 1'b0;


    // // mux 4  s_axi4x_bready
    // assign  s_axi4x_bready                  = s_axi4x_bid[1][6:5] == 2'b00  ? s0_axi4_bready :
    //                                           s_axi4x_bid[1][6:5] == 2'b01  ? s1_axi4_bready :
    //                                           s_axi4x_bid[1][6:5] == 2'b10  ? s2_axi4_bready :
    //                                           s_axi4x_bid[1][6:5] == 2'b11  ? s3_axi4_bready : 1'b0 ;

    hbm_hub_br_channel #(
        .p_noc_num                      ( p_axi4_channel                        ) )
    u_hbm_hub_br_channel(
        .axi4_clk                       ( axi4_clk                              ),//(i)
        .axi4_arestn                    ( axi4_reset_n                          ),//(i)

        //noc
        .hbm_chx_axi4_bid               ( noc_axi4_bid          [6:0]           ),//(i)[6:0]
        .hbm_chx_axi4_bresp             ( noc_axi4_bresp        [1:0]           ),//(i)[1:0]
        .hbm_chx_axi4_bvalid            ( noc_axi4_bvalid                       ),//(i)
        .hbm_chx_axi4_bready            ( noc_axi4_bready                       ),//(o)

        // axi 4 master
        .s0_axi4_bid                    ( s0_axi4_bid                           ),//(o)[6:0]
        .s0_axi4_bresp                  ( s0_axi4_bresp                         ),//(o)[1:0]
        .s0_axi4_bvalid                 ( s0_axi4_bvalid                        ),//(o)
        .s0_axi4_bready                 ( s0_axi4_bready                        ),//(i)

        .s1_axi4_bid                    ( s1_axi4_bid                           ),//(o)[6:0]
        .s1_axi4_bresp                  ( s1_axi4_bresp                         ),//(o)[1:0]
        .s1_axi4_bvalid                 ( s1_axi4_bvalid                        ),//(o)
        .s1_axi4_bready                 ( s1_axi4_bready                        ),//(i)

        .s2_axi4_bid                    ( s2_axi4_bid                           ),//(o)[6:0]
        .s2_axi4_bresp                  ( s2_axi4_bresp                         ),//(o)[1:0]
        .s2_axi4_bvalid                 ( s2_axi4_bvalid                        ),//(o)
        .s2_axi4_bready                 ( s2_axi4_bready                        ),//(i)

        .s3_axi4_bid                    ( s3_axi4_bid                           ),//(o)[6:0]
        .s3_axi4_bresp                  ( s3_axi4_bresp                         ),//(o)[1:0]
        .s3_axi4_bvalid                 ( s3_axi4_bvalid                        ),//(o)
        .s3_axi4_bready                 ( s3_axi4_bready                        ) //(i)
    );

    // for timing
    always @( posedge  axi4_clk ) begin
        r_0ff_dw0_fifo_wready <=&s_dw0_fifo_wready ;
        r_0ff_dw1_fifo_wready <=&s_dw1_fifo_wready ;
        r_0ff_dw2_fifo_wready <=&s_dw2_fifo_wready ;
        r_0ff_dw3_fifo_wready <=&s_dw3_fifo_wready ;
    end

    assign  s0_axi4_wready                  =r_0ff_dw0_fifo_wready              ;
    assign  s1_axi4_wready                  =r_0ff_dw1_fifo_wready              ;
    assign  s2_axi4_wready                  =r_0ff_dw2_fifo_wready              ;
    assign  s3_axi4_wready                  =r_0ff_dw3_fifo_wready              ;


    //--------------------------------------------------------------------------
    // debug signals
    //--------------------------------------------------------------------------
endmodule