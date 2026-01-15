// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_rd.v
// Module           :   hbm_hub_rd
// Function         :   hbm_hub_rd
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

module hbm_hub_rd #(
    parameter                               p_axi4_num                          =4      ,
    parameter                               p_axi4_channel                      =16     ,
    parameter                               p_axi4_width                        =1024   ,
    parameter                               p_hbm_axi_width                     =256    ,
    parameter                               p_rd_fifo_depth                     =256
)(
    input                                   axi4_clk                            ,//(i)
    input                                   axi4_reset_n                        ,//(i)
    //slave 0 rd
    input   [  6:0]                         s0_axi4_arid                        ,//(i)[6:0]
    input   [ 63:0]                         s0_axi4_araddr                      ,//(i)[63:0]
    input   [  7:0]                         s0_axi4_arlen                       ,//(i)[7:0]
    input   [  2:0]                         s0_axi4_arsize                      ,//(i)[2:0]
    input   [  1:0]                         s0_axi4_arburst                     ,//(i)[1:0]
    input                                   s0_axi4_arvalid                     ,//(i)
    output                                  s0_axi4_arready                     ,//(o)

    output  [   6:0]                        s0_axi4_rid                         ,//(o)[6:0]
    output  [1023:0]                        s0_axi4_rdata                       ,//(o)[1023:0]
    output  [  1:0]                         s0_axi4_rresp                       ,//(o)[1:0]
    output                                  s0_axi4_rlast                       ,//(o)
    output  [127:0]                         s0_axi4_ruser                       ,//(o)[127:0]
    output                                  s0_axi4_rvalid                      ,//(o)
    input                                   s0_axi4_rready                      ,//(i)
    //slave 1 rd
    input   [  6:0]                         s1_axi4_arid                        ,//(i)[6:0]
    input   [ 63:0]                         s1_axi4_araddr                      ,//(i)[63:0]
    input   [  7:0]                         s1_axi4_arlen                       ,//(i)[7:0]
    input   [  2:0]                         s1_axi4_arsize                      ,//(i)[2:0]
    input   [  1:0]                         s1_axi4_arburst                     ,//(i)[1:0]
    input                                   s1_axi4_arvalid                     ,//(i)
    output                                  s1_axi4_arready                     ,//(o)

    output  [   6:0]                        s1_axi4_rid                         ,//(o)[6:0]
    output  [1023:0]                        s1_axi4_rdata                       ,//(o)[1023:0]
    output  [  1:0]                         s1_axi4_rresp                       ,//(o)[1:0]
    output                                  s1_axi4_rlast                       ,//(o)
    output  [127:0]                         s1_axi4_ruser                       ,//(o)[127:0]
    output                                  s1_axi4_rvalid                      ,//(o)
    input                                   s1_axi4_rready                      ,//(i)
    //slave 2 rd
    input   [  6:0]                         s2_axi4_arid                        ,//(i)[6:0]
    input   [ 63:0]                         s2_axi4_araddr                      ,//(i)[63:0]
    input   [  7:0]                         s2_axi4_arlen                       ,//(i)[7:0]
    input   [  2:0]                         s2_axi4_arsize                      ,//(i)[2:0]
    input   [  1:0]                         s2_axi4_arburst                     ,//(i)[1:0]
    input                                   s2_axi4_arvalid                     ,//(i)
    output                                  s2_axi4_arready                     ,//(o)

    output  [   6:0]                        s2_axi4_rid                         ,//(o)[6:0]
    output  [1023:0]                        s2_axi4_rdata                       ,//(o)[1023:0]
    output  [  1:0]                         s2_axi4_rresp                       ,//(o)[1:0]
    output                                  s2_axi4_rlast                       ,//(o)
    output  [127:0]                         s2_axi4_ruser                       ,//(o)[127:0]
    output                                  s2_axi4_rvalid                      ,//(o)
    input                                   s2_axi4_rready                      ,//(i)
    //slave 3 rd
    input   [  6:0]                         s3_axi4_arid                        ,//(i)[6:0]
    input   [ 63:0]                         s3_axi4_araddr                      ,//(i)[63:0]
    input   [  7:0]                         s3_axi4_arlen                       ,//(i)[7:0]
    input   [  2:0]                         s3_axi4_arsize                      ,//(i)[2:0]
    input   [  1:0]                         s3_axi4_arburst                     ,//(i)[1:0]
    input                                   s3_axi4_arvalid                     ,//(i)
    output                                  s3_axi4_arready                     ,//(o)

    output  [   6:0]                        s3_axi4_rid                         ,//(o)[6:0]
    output  [1023:0]                        s3_axi4_rdata                       ,//(o)[1023:0]
    output  [  1:0]                         s3_axi4_rresp                       ,//(o)[1:0]
    output                                  s3_axi4_rlast                       ,//(o)
    output  [127:0]                         s3_axi4_ruser                       ,//(o)[127:0]
    output                                  s3_axi4_rvalid                      ,//(o)
    input                                   s3_axi4_rready                      ,//(i)
    // to noc
    output  [  7*p_axi4_channel-1:0]        noc_axi4_arid                       ,//(o)
    output  [ 44*p_axi4_channel-1:0]        noc_axi4_araddr                     ,//(o)
    output  [  8*p_axi4_channel-1:0]        noc_axi4_arlen                      ,//(o)
    output  [  3*p_axi4_channel-1:0]        noc_axi4_arsize                     ,//(o)
    output  [  2*p_axi4_channel-1:0]        noc_axi4_arburst                    ,//(o)
    output  [  1*p_axi4_channel-1:0]        noc_axi4_arlock                     ,//(o)
    output  [  3*p_axi4_channel-1:0]        noc_axi4_arprot                     ,//(o)
    output  [  4*p_axi4_channel-1:0]        noc_axi4_arqos                      ,//(o)
    output  [ 11*p_axi4_channel-1:0]        noc_axi4_aruser                     ,//(o)
    output  [  1*p_axi4_channel-1:0]        noc_axi4_arvalid                    ,//(o)
    input   [  1*p_axi4_channel-1:0]        noc_axi4_arready                    ,//(i)

    input   [  7*p_axi4_channel-1:0]        noc_axi4_rid                        ,//(i)
    input   [256*p_axi4_channel-1:0]        noc_axi4_rdata                      ,//(i)
    input   [  2*p_axi4_channel-1:0]        noc_axi4_rresp                      ,//(i)
    input   [  1*p_axi4_channel-1:0]        noc_axi4_rlast                      ,//(i)
    input   [ 32*p_axi4_channel-1:0]        noc_axi4_ruser                      ,//(i)
    input   [  1*p_axi4_channel-1:0]        noc_axi4_rvalid                     ,//(i)
    output  [  1*p_axi4_channel-1:0]        noc_axi4_rready                      //(o)
);
    //--------------------------------------------------------------------------
    // Internal	Parameter	Declare
    //--------------------------------------------------------------------------
    localparam                              p_axi4_channel_width                = p_axi4_width/p_axi4_channel   ;
    localparam                              p_axi4_channel_wuser_width          = p_axi4_channel_width/8        ;
    localparam                              p_ar_fifo_width                     = 44 + 8 + 7                    ;


    parameter                               p_rd_fifo_width                     = p_axi4_channel ==  4  ?   256 + 1+ 7+ 1+ 2:
                                                                                  p_axi4_channel ==  8  ?   256 + 1+ 7+ 1+ 2:
                                                                                  p_axi4_channel == 16  ?   256 + 1+ 7+ 2+ 2:
                                                                                  p_axi4_channel == 32  ?   256 + 1+ 7+ 3+ 2:
                                                                                  p_axi4_channel == 64  ?   256 + 1+ 7+ 4+ 2: 256 + 1+ 7+ 2+ 2 ;

    // --------------------------------------------------------------------------
    // Internal  Signal	Declare
    // --------------------------------------------------------------------------
    genvar i ;
    wire    [p_axi4_num-1:0]                s_rd_rr_req                         ;
    wire    [p_axi4_num-1:0]                s_rgrant                            [p_axi4_channel-1:0];
    wire    [p_axi4_channel-1:0]            s_rd_udp_arb                        ;
    wire    [p_axi4_channel-1:0]            s_ar_fifo_0_rden                    ;
    wire    [p_axi4_channel-1:0]            s_ar_fifo_1_rden                    ;
    wire    [p_axi4_channel-1:0]            s_ar_fifo_2_rden                    ;
    wire    [p_axi4_channel-1:0]            s_ar_fifo_3_rden                    ;

    wire    [6:0]                           s0_hbmchx_axi4_arid                 ;
    wire    [43:0]                          s0_hbmchx_axi4_araddr               ;
    wire    [7:0]                           s0_hbmchx_axi4_arlen                ;
    wire    [2:0]                           s0_hbmchx_axi4_arsize               ;
    wire    [1:0]                           s0_hbmchx_axi4_arburst              ;
    wire                                    s0_hbmchx_axi4_arlock               ;
    wire    [2:0]                           s0_hbmchx_axi4_arprot               ;
    wire    [3:0]                           s0_hbmchx_axi4_arqos                ;
    wire    [10:0]                          s0_hbmchx_axi4_aruser               ;

    wire    [6:0]                           s1_hbmchx_axi4_arid                 ;
    wire    [43:0]                          s1_hbmchx_axi4_araddr               ;
    wire    [7:0]                           s1_hbmchx_axi4_arlen                ;
    wire    [2:0]                           s1_hbmchx_axi4_arsize               ;
    wire    [1:0]                           s1_hbmchx_axi4_arburst              ;
    wire                                    s1_hbmchx_axi4_arlock               ;
    wire    [2:0]                           s1_hbmchx_axi4_arprot               ;
    wire    [3:0]                           s1_hbmchx_axi4_arqos                ;
    wire    [10:0]                          s1_hbmchx_axi4_aruser               ;

    wire    [6:0]                           s2_hbmchx_axi4_arid                 ;
    wire    [43:0]                          s2_hbmchx_axi4_araddr               ;
    wire    [7:0]                           s2_hbmchx_axi4_arlen                ;
    wire    [2:0]                           s2_hbmchx_axi4_arsize               ;
    wire    [1:0]                           s2_hbmchx_axi4_arburst              ;
    wire                                    s2_hbmchx_axi4_arlock               ;
    wire    [2:0]                           s2_hbmchx_axi4_arprot               ;
    wire    [3:0]                           s2_hbmchx_axi4_arqos                ;
    wire    [10:0]                          s2_hbmchx_axi4_aruser               ;

    wire    [6:0]                           s3_hbmchx_axi4_arid                 ;
    wire    [43:0]                          s3_hbmchx_axi4_araddr               ;
    wire    [7:0]                           s3_hbmchx_axi4_arlen                ;
    wire    [2:0]                           s3_hbmchx_axi4_arsize               ;
    wire    [1:0]                           s3_hbmchx_axi4_arburst              ;
    wire                                    s3_hbmchx_axi4_arlock               ;
    wire    [2:0]                           s3_hbmchx_axi4_arprot               ;
    wire    [3:0]                           s3_hbmchx_axi4_arqos                ;
    wire    [10:0]                          s3_hbmchx_axi4_aruser               ;

    wire    [p_axi4_channel-1:0]            s_rd_fifo_0_rready                  ;
    wire    [p_axi4_channel-1:0]            s_rd_fifo_1_rready                  ;
    wire    [p_axi4_channel-1:0]            s_rd_fifo_2_rready                  ;
    wire    [p_axi4_channel-1:0]            s_rd_fifo_3_rready                  ;

    wire    [p_rd_fifo_width-1:0]           s_rd_fifo_0_dout                    [p_axi4_channel-1:0];
    wire    [p_rd_fifo_width-1:0]           s_rd_fifo_1_dout                    [p_axi4_channel-1:0];
    wire    [p_rd_fifo_width-1:0]           s_rd_fifo_2_dout                    [p_axi4_channel-1:0];
    wire    [p_rd_fifo_width-1:0]           s_rd_fifo_3_dout                    [p_axi4_channel-1:0];

    wire    [p_axi4_channel-1:0]            s_rd_fifo_0_rden                    ;
    wire    [p_axi4_channel-1:0]            s_rd_fifo_1_rden                    ;
    wire    [p_axi4_channel-1:0]            s_rd_fifo_2_rden                    ;
    wire    [p_axi4_channel-1:0]            s_rd_fifo_3_rden                    ;


    wire    [  6:0]                         s_s0_axi4_rid                       [p_axi4_channel-1:0];
    wire    [  1:0]                         s_s0_axi4_rresp                     [p_axi4_channel-1:0];
    wire                                    s_s0_axi4_rlast                     [p_axi4_channel-1:0];
    wire    [127:0]                         s_s0_axi4_ruser                                         ;
    wire                                    s_s0_axi4_rvalid                    [p_axi4_channel-1:0];

    wire    [  6:0]                         s_s1_axi4_rid                       [p_axi4_channel-1:0];
    wire    [  1:0]                         s_s1_axi4_rresp                     [p_axi4_channel-1:0];
    wire                                    s_s1_axi4_rlast                     [p_axi4_channel-1:0];
    wire    [127:0]                         s_s1_axi4_ruser                                         ;
    wire                                    s_s1_axi4_rvalid                    [p_axi4_channel-1:0];

    wire    [  6:0]                         s_s2_axi4_rid                       [p_axi4_channel-1:0];
    wire    [  1:0]                         s_s2_axi4_rresp                     [p_axi4_channel-1:0];
    wire                                    s_s2_axi4_rlast                     [p_axi4_channel-1:0];
    wire    [127:0]                         s_s2_axi4_ruser                                         ;
    wire                                    s_s2_axi4_rvalid                    [p_axi4_channel-1:0];

    wire    [  6:0]                         s_s3_axi4_rid                       [p_axi4_channel-1:0];
    wire    [  1:0]                         s_s3_axi4_rresp                     [p_axi4_channel-1:0];
    wire                                    s_s3_axi4_rlast                     [p_axi4_channel-1:0];
    wire    [127:0]                         s_s3_axi4_ruser                                         ;
    wire                                    s_s3_axi4_rvalid                    [p_axi4_channel-1:0];

    wire    [p_axi4_channel-1:0]            s_rd_axi_fifo0_rready               ;
    wire    [p_axi4_channel-1:0]            s_rd_axi_fifo1_rready               ;
    wire    [p_axi4_channel-1:0]            s_rd_axi_fifo2_rready               ;
    wire    [p_axi4_channel-1:0]            s_rd_axi_fifo3_rready               ;

    wire                                    s_rd_axi_fifo_0_rready_all          ;
    wire                                    s_rd_axi_fifo_1_rready_all          ;
    wire                                    s_rd_axi_fifo_2_rready_all          ;
    wire                                    s_rd_axi_fifo_3_rready_all          ;

    wire                                    s_result_ar_fifo_rden               ;
    wire                                    s_result_ar_fifo_rready             ;
    wire    [p_ar_fifo_width-1:0]           s_result_ar_fifo_dout               ;
    wire    [p_axi4_channel-1:0]            s_ar_fifo_wready                    ;
    wire    [p_axi4_channel-1:0]            s_rd_lab_fifo_wready                ;
    reg                                     r_0ff_ar_fifo_wready                = 1'b0;
    reg                                     r_0ff_rd_lab_fifo_wready            = 1'b0;

    reg                                     r_1ff_ar_rd_lab_fifo_wready         = 1'b0;

    reg                                     r_ar_rr_vld                         = 1'b0;
    reg     [p_ar_fifo_width-1:0]           r_ar_rr_data                        = {p_ar_fifo_width{1'b0}};

    reg                                     r_rd_lab_vld                        = 1'b0;
    reg     [3+7:0]                         r_rd_lab                            = 11'h0;//rlast beat have 64bit enable + id

    reg     [p_axi4_channel-1:0]            r_rvalid_random                     ;
// =============================================================================;
// RTL Body
// =============================================================================

    // --------------------------------------------------------------------------
    // ar inst
    // --------------------------------------------------------------------------
    hbm_hub_axi_ar_rr #(
        .p_axi4_channel                     ( p_axi4_channel                    ),
        .p_axi4_num                         ( p_axi4_num                        ),
        .p_ar_fifo_width                    ( p_ar_fifo_width                   ), //fixed
        .p_ar_fifo_depth                    ( 32                                ))
    u_hbm_hub_axi_ar_rr(
        .axi4_clk                           ( axi4_clk                          ),//(i)
        .axi4_arestn                        ( axi4_reset_n                      ),//(i)
        // axi0
        .axi4_0_arid                        ( s0_axi4_arid                      ),//(i)[6:0]
        .axi4_0_araddr                      ( s0_axi4_araddr                    ),//(i)[63:0]
        .axi4_0_arlen                       ( s0_axi4_arlen                     ),//(i)[7:0]
        .axi4_0_arsize                      ( s0_axi4_arsize                    ),//(i)[2:0]
        .axi4_0_arburst                     ( s0_axi4_arburst                   ),//(i)[1:0]
        .axi4_0_arvalid                     ( s0_axi4_arvalid                   ),//(i)
        .axi4_0_arready                     ( s0_axi4_arready                   ),//(o)

        // axi 1
        .axi4_1_arid                        ( s1_axi4_arid                      ),//(i)[6:0]
        .axi4_1_araddr                      ( s1_axi4_araddr                    ),//(i)[63:0]
        .axi4_1_arlen                       ( s1_axi4_arlen                     ),//(i)[7:0]
        .axi4_1_arsize                      ( s1_axi4_arsize                    ),//(i)[2:0]
        .axi4_1_arburst                     ( s1_axi4_arburst                   ),//(i)[1:0]
        .axi4_1_arvalid                     ( s1_axi4_arvalid                   ),//(i)
        .axi4_1_arready                     ( s1_axi4_arready                   ),//(o)

        // axi 2
        .axi4_2_arid                        ( s2_axi4_arid                      ),//(i)[6:0]
        .axi4_2_araddr                      ( s2_axi4_araddr                    ),//(i)[63:0]
        .axi4_2_arlen                       ( s2_axi4_arlen                     ),//(i)[7:0]
        .axi4_2_arsize                      ( s2_axi4_arsize                    ),//(i)[2:0]
        .axi4_2_arburst                     ( s2_axi4_arburst                   ),//(i)[1:0]
        .axi4_2_arvalid                     ( s2_axi4_arvalid                   ),//(i)
        .axi4_2_arready                     ( s2_axi4_arready                   ),//(o)

        // axi 3
        .axi4_3_arid                        ( s3_axi4_arid                      ),//(i)[6:0]
        .axi4_3_araddr                      ( s3_axi4_araddr                    ),//(i)[63:0]
        .axi4_3_arlen                       ( s3_axi4_arlen                     ),//(i)[7:0]
        .axi4_3_arsize                      ( s3_axi4_arsize                    ),//(i)[2:0]
        .axi4_3_arburst                     ( s3_axi4_arburst                   ),//(i)[1:0]
        .axi4_3_arvalid                     ( s3_axi4_arvalid                   ),//(i)
        .axi4_3_arready                     ( s3_axi4_arready                   ),//(o)

        // ar arb result
        .result_ar_fifo_rden                ( s_result_ar_fifo_rden             ),//(i)
        .result_ar_fifo_rready              ( s_result_ar_fifo_rready           ),//(o)
        .result_ar_fifo_dout                ( s_result_ar_fifo_dout             ) //(o)
    );

    always @( posedge axi4_clk ) begin
        r_0ff_ar_fifo_wready     <= &s_ar_fifo_wready ;
    end

    always @( posedge axi4_clk ) begin
        r_0ff_rd_lab_fifo_wready <= &s_rd_lab_fifo_wready ;
    end

    always @( posedge axi4_clk ) begin
        r_1ff_ar_rd_lab_fifo_wready <= r_0ff_rd_lab_fifo_wready &  r_0ff_ar_fifo_wready;
    end

    assign  s_result_ar_fifo_rden           = r_1ff_ar_rd_lab_fifo_wready & s_result_ar_fifo_rready ;

    always @( posedge axi4_clk ) begin
        r_ar_rr_vld     <= s_result_ar_fifo_rden ;
        r_ar_rr_data    <= s_result_ar_fifo_dout ;
    end

    always @( posedge axi4_clk ) begin
        r_rd_lab_vld    <= s_result_ar_fifo_rden ;
        r_rd_lab        <= {s_result_ar_fifo_dout[58:52],s_result_ar_fifo_dout[47:44]} ; //rlast 64bit enable + id[6:0]
    end

    generate
        for ( i = 0 ; i < p_axi4_channel ; i = i +1 ) begin : axi4_0_channel
    // --------------------------------------------------------------------------
    // r inst
    // --------------------------------------------------------------------------
            hbm_hub_axi_ar #(
                .p_axi4_channel                     ( p_axi4_channel                    ),
                .p_ar_fifo_width                    ( p_ar_fifo_width                   ),//fixed
                .p_ar_fifo_depth                    ( 64                                ))
            u_hbm_hub_axi_ar(
                .axi4_clk                           ( axi4_clk                          ),//(i)
                .axi4_arestn                        ( axi4_reset_n                      ),//(i)

                .ar_rr_vld                          ( r_ar_rr_vld                       ),//(i)
                .ar_rr_data                         ( r_ar_rr_data                      ),//(i)
                .ar_fifo_wready                     ( s_ar_fifo_wready   [    i     ]   ),//(o)
                //noc
                .hbmchx_axi4_arid                   ( noc_axi4_arid     [  7*i+:  7]    ),//(o)[6:0]
                .hbmchx_axi4_araddr                 ( noc_axi4_araddr   [ 44*i+: 44]    ),//(o)[43:0]
                .hbmchx_axi4_arlen                  ( noc_axi4_arlen    [  8*i+:  8]    ),//(o)[7:0]
                .hbmchx_axi4_arsize                 ( noc_axi4_arsize   [  3*i+:  3]    ),//(o)[2:0]
                .hbmchx_axi4_arburst                ( noc_axi4_arburst  [  2*i+:  2]    ),//(o)[1:0]
                .hbmchx_axi4_arlock                 ( noc_axi4_arlock   [    i     ]    ),//(o)
                .hbmchx_axi4_arprot                 ( noc_axi4_arprot   [  3*i+:  3]    ),//(o)[2:0]
                .hbmchx_axi4_arqos                  ( noc_axi4_arqos    [  4*i+:  4]    ),//(o)[3:0]
                .hbmchx_axi4_aruser                 ( noc_axi4_aruser   [ 11*i+: 11]    ),//(o)[10:0]
                .hbmchx_axi4_arready                ( noc_axi4_arready  [    i     ]    ),//(i)
                .hbmchx_axi4_arvalid                ( noc_axi4_arvalid  [    i     ]    ) //(o)
            );

            hbm_hub_axi_r #(
                .p_axi_num                          ( p_axi4_num                       ),
                .p_axi4_channel                     ( p_axi4_channel                   ),
                .p_hbm_channel_width                ( p_hbm_axi_width                  ),
                .p_rd_fifo_width                    ( p_rd_fifo_width                  ),
                .p_rd_fifo_depth                    ( p_rd_fifo_depth                  ))
            u_hbm_hub_axi_r(
                .axi4_clk                           ( axi4_clk                         ),//(i)
                .axi4_arestn                        ( axi4_reset_n                     ),//(i)
                // rr result
                .rd_lab_vld                         ( r_rd_lab_vld                     ),//(i)
                .rd_lab                             ( r_rd_lab                         ),//(i)
                .rd_lab_fifo_wready                 ( s_rd_lab_fifo_wready[  i     ]   ),//(o)

                .s0_noc_axi4_rid                    ( noc_axi4_rid      [  7*i+:  7]   ),//(i)[6:0]
                .s0_noc_axi4_rdata                  ( noc_axi4_rdata    [256*i+:256]   ),//(i)[255:0]
                .s0_noc_axi4_rresp                  ( noc_axi4_rresp    [  2*i+:  2]   ),//(i)[1:0]
                .s0_noc_axi4_rlast                  ( noc_axi4_rlast    [    i     ]   ),//(i)
                .s0_noc_axi4_ruser                  ( noc_axi4_ruser    [ 32*i+: 32]   ),//(i)[7:0]
                .s0_noc_axi4_rvalid                 ( noc_axi4_rvalid   [    i     ]   ),//(i)
                .s0_noc_axi4_rready                 ( noc_axi4_rready   [    i     ]   ),//(o)
                // rd data
                .rd_fifo_0_rready                   ( s_rd_fifo_0_rready [   i     ]   ),//(o)
                .rd_fifo_0_dout                     ( s_rd_fifo_0_dout   [   i     ]   ),//(o)
                .rd_fifo_0_rden                     ( s_rd_fifo_0_rden   [   i     ]   ),//(i)

                .rd_fifo_1_rready                   ( s_rd_fifo_1_rready [   i     ]   ),//(o)
                .rd_fifo_1_dout                     ( s_rd_fifo_1_dout   [   i     ]   ),//(o)
                .rd_fifo_1_rden                     ( s_rd_fifo_1_rden   [   i     ]   ),//(i)

                .rd_fifo_2_rready                   ( s_rd_fifo_2_rready [   i     ]   ),//(o)
                .rd_fifo_2_dout                     ( s_rd_fifo_2_dout   [   i     ]   ),//(o)
                .rd_fifo_2_rden                     ( s_rd_fifo_2_rden   [   i     ]   ),//(i)

                .rd_fifo_3_rready                   ( s_rd_fifo_3_rready [   i     ]   ),//(o)
                .rd_fifo_3_dout                     ( s_rd_fifo_3_dout   [   i     ]   ),//(o)
                .rd_fifo_3_rden                     ( s_rd_fifo_3_rden   [   i     ]   ) //(i)
            );
    // --------------------------------------------------------------------------
    // rd inst
    // --------------------------------------------------------------------------
    // axi0 rd
            hbm_hub_axi_rd #(
                .p_rd_fifo_width                    ( p_rd_fifo_width                   ),
                .p_rd_fifo_depth                    ( p_rd_fifo_depth/2                 ),
                .p_rd_channel_width                 ( p_axi4_channel_width              ))
            u_hbm_hub_axi_rd0(
                .axi4_clk                           ( axi4_clk                          ),//(i)
                .axi4_arestn                        ( axi4_reset_n                      ),//(i)

                .rd_fifo_rready                     ( s_rd_fifo_0_rready[    i     ]    ),//(i)
                .rd_fifo_dout                       ( s_rd_fifo_0_dout  [    i     ]    ),//(i)
                .rd_fifo_rden                       ( s_rd_fifo_0_rden  [    i     ]    ),//(o)
                // to axi if
                .axi4x_rid                          ( s_s0_axi4_rid     [    i     ]    ),//(o)[6:0]
                .axi4x_rdata                        ( s0_axi4_rdata     [ p_axi4_channel_width*i +: p_axi4_channel_width]    ),//(o)[63:0]
                .axi4x_rresp                        ( s_s0_axi4_rresp   [    i     ]    ),//(o)[1:0]
                .axi4x_rlast                        ( s_s0_axi4_rlast   [    i     ]    ),//(o)
                .axi4x_ruser                        ( s0_axi4_ruser     [ p_axi4_channel_wuser_width*i +:p_axi4_channel_wuser_width]    ),//(o)[7:0]
                // .axi4x_rvalid                       ( s_s0_axi4_rvalid  [    i     ]    ),//(o)
                .axi4x_rready                       ( s0_axi4_rready                    ),//(i)
                .rd_axi_fifo_rready                 ( s_rd_axi_fifo0_rready[ i     ]    ),//(o)
                .rd_axi_fifo_xrready                ( s_rd_axi_fifo_0_rready_all        ) //(i)
            );

    // axi1 rd
            hbm_hub_axi_rd #(
                .p_rd_fifo_width                    ( p_rd_fifo_width                   ),
                .p_rd_fifo_depth                    ( p_rd_fifo_depth/2                 ),
                .p_rd_channel_width                 ( p_axi4_channel_width              ))
            u_hbm_hub_axi_rd1(
                .axi4_clk                           ( axi4_clk                          ),//(i)
                .axi4_arestn                        ( axi4_reset_n                      ),//(i)

                .rd_fifo_rready                     ( s_rd_fifo_1_rready[    i     ]    ),//(i)
                .rd_fifo_dout                       ( s_rd_fifo_1_dout  [    i     ]    ),//(i)
                .rd_fifo_rden                       ( s_rd_fifo_1_rden  [    i     ]    ),//(o)
                // to axi if
                .axi4x_rid                          (  s_s1_axi4_rid    [    i     ]    ),//(o)[6:0]
                .axi4x_rdata                        (  s1_axi4_rdata    [ p_axi4_channel_width*i +: p_axi4_channel_width]    ),//(o)[63:0]
                .axi4x_rresp                        (  s_s1_axi4_rresp  [    i     ]    ),//(o)[1:0]
                .axi4x_rlast                        (  s_s1_axi4_rlast  [    i     ]    ),//(o)
                .axi4x_ruser                        (  s1_axi4_ruser    [ p_axi4_channel_wuser_width*i +: p_axi4_channel_wuser_width]    ),//(o)[7:0]
                // .axi4x_rvalid                       (  s_s1_axi4_rvalid [    i     ]    ),//(o)
                .axi4x_rready                       (  s1_axi4_rready                   ),//(i)
                .rd_axi_fifo_rready                 (  s_rd_axi_fifo1_rready[ i     ]   ),//(o)
                .rd_axi_fifo_xrready                ( s_rd_axi_fifo_1_rready_all        ) //(i)
            );

    // axi2 rd
            hbm_hub_axi_rd #(
                .p_rd_fifo_width                    ( p_rd_fifo_width                   ),
                .p_rd_fifo_depth                    ( p_rd_fifo_depth/2                 ),
                .p_rd_channel_width                 ( p_axi4_channel_width              ))
            u_hbm_hub_axi_rd2(
                .axi4_clk                           ( axi4_clk                          ),//(i)
                .axi4_arestn                        ( axi4_reset_n                      ),//(i)

                .rd_fifo_rready                     ( s_rd_fifo_2_rready[    i     ]    ),//(i)
                .rd_fifo_dout                       ( s_rd_fifo_2_dout  [    i     ]    ),//(i)
                .rd_fifo_rden                       ( s_rd_fifo_2_rden  [    i     ]    ),//(o)
                // to axi if
                .axi4x_rid                          ( s_s2_axi4_rid     [    i     ]    ),//(o)[6:0]
                .axi4x_rdata                        ( s2_axi4_rdata     [ p_axi4_channel_width*i +: p_axi4_channel_width]    ),//(o)[63:0]
                .axi4x_rresp                        ( s_s2_axi4_rresp   [    i     ]    ),//(o)[1:0]
                .axi4x_rlast                        ( s_s2_axi4_rlast   [    i     ]    ),//(o)
                .axi4x_ruser                        ( s2_axi4_ruser     [ p_axi4_channel_wuser_width* i+: p_axi4_channel_wuser_width]    ),//(o)[7:0]
                // .axi4x_rvalid                       ( s_s2_axi4_rvalid  [    i     ]    ),//(o)
                .axi4x_rready                       ( s2_axi4_rready                    ),//(i)
                .rd_axi_fifo_rready                 ( s_rd_axi_fifo2_rready[ i     ]    ),//(o)
                .rd_axi_fifo_xrready                ( s_rd_axi_fifo_2_rready_all        ) //(i)
            );

    // axi3 rd
            hbm_hub_axi_rd #(
                .p_rd_fifo_width                    ( p_rd_fifo_width                   ),
                .p_rd_fifo_depth                    ( p_rd_fifo_depth/2                 ),
                .p_rd_channel_width                 ( p_axi4_channel_width              ))
            u_hbm_hub_axi_rd3(
                .axi4_clk                           ( axi4_clk                          ),//(i)
                .axi4_arestn                        ( axi4_reset_n                      ),//(i)

                .rd_fifo_rready                     ( s_rd_fifo_3_rready[    i     ]    ),//(i)
                .rd_fifo_dout                       ( s_rd_fifo_3_dout  [    i     ]    ),//(i)
                .rd_fifo_rden                       ( s_rd_fifo_3_rden  [    i     ]    ),//(o)
                // to axi if
                .axi4x_rid                          ( s_s3_axi4_rid     [    i     ]    ),//(o)[6:0]
                .axi4x_rdata                        ( s3_axi4_rdata     [ p_axi4_channel_width*i +: p_axi4_channel_width]    ),//(o)[63:0]
                .axi4x_rresp                        ( s_s3_axi4_rresp   [    i     ]    ),//(o)[1:0]
                .axi4x_rlast                        ( s_s3_axi4_rlast   [    i     ]    ),//(o)
                .axi4x_ruser                        ( s3_axi4_ruser     [ p_axi4_channel_wuser_width*i +: p_axi4_channel_wuser_width]    ),//(o)[7:0]
                // .axi4x_rvalid                       ( s_s3_axi4_rvalid  [    i     ]    ),//(o)
                .axi4x_rready                       ( s3_axi4_rready                    ),//(i)
                .rd_axi_fifo_rready                 ( s_rd_axi_fifo3_rready[ i     ]    ),//(o)
                .rd_axi_fifo_xrready                ( s_rd_axi_fifo_3_rready_all        ) //(i)
            );
        end
    endgenerate

    // choose one channel to resp bucause 16 channel info are sync
    assign  s0_axi4_rid                     = s_s0_axi4_rid     [0]             ;
    assign  s0_axi4_rresp                   = s_s0_axi4_rresp   [0]             ;
    assign  s0_axi4_rlast                   = s_s0_axi4_rlast   [0]             ;
    assign  s0_axi4_rvalid                  = s_rd_axi_fifo_0_rready_all        ;

    assign  s1_axi4_rid                     = s_s1_axi4_rid     [0]             ;
    assign  s1_axi4_rresp                   = s_s1_axi4_rresp   [0]             ;
    assign  s1_axi4_rlast                   = s_s1_axi4_rlast   [0]             ;
    assign  s1_axi4_rvalid                  = s_rd_axi_fifo_1_rready_all         ;

    assign  s2_axi4_rid                     = s_s2_axi4_rid     [0]             ;
    assign  s2_axi4_rresp                   = s_s2_axi4_rresp   [0]             ;
    assign  s2_axi4_rlast                   = s_s2_axi4_rlast   [0]             ;
    assign  s2_axi4_rvalid                  = s_rd_axi_fifo_2_rready_all        ;

    assign  s3_axi4_rid                     = s_s3_axi4_rid     [0]             ;
    assign  s3_axi4_rresp                   = s_s3_axi4_rresp   [0]             ;
    assign  s3_axi4_rlast                   = s_s3_axi4_rlast   [0]             ;
    assign  s3_axi4_rvalid                  = s_rd_axi_fifo_3_rready_all          ;



    assign  s_rd_axi_fifo_0_rready_all      = &s_rd_axi_fifo0_rready            ;
    assign  s_rd_axi_fifo_1_rready_all      = &s_rd_axi_fifo1_rready            ;
    assign  s_rd_axi_fifo_2_rready_all      = &s_rd_axi_fifo2_rready            ;
    assign  s_rd_axi_fifo_3_rready_all      = &s_rd_axi_fifo3_rready            ;
    //--------------------------------------------------------------------------
    // debug signals
    //--------------------------------------------------------------------------
    reg     [p_axi4_channel-1:0]            r_dbg_0ff_rd_axi_fifo0_rready               =1'b0;
    reg     [p_axi4_channel-1:0]            r_dbg_0ff_rd_axi_fifo1_rready               =1'b0;
    reg     [p_axi4_channel-1:0]            r_dbg_0ff_rd_axi_fifo2_rready               =1'b0;
    reg     [p_axi4_channel-1:0]            r_dbg_0ff_rd_axi_fifo3_rready               =1'b0;

    reg     [p_axi4_channel-1:0]            r_dbg_1ff_rd_axi_fifo0_rready               =1'b0;
    reg     [p_axi4_channel-1:0]            r_dbg_1ff_rd_axi_fifo1_rready               =1'b0;
    reg     [p_axi4_channel-1:0]            r_dbg_1ff_rd_axi_fifo2_rready               =1'b0;
    reg     [p_axi4_channel-1:0]            r_dbg_1ff_rd_axi_fifo3_rready               =1'b0;

    reg     [p_axi4_channel-1:0]            r_dbg_2ff_rd_axi_fifo0_rready               =1'b0;/*synthesis noprune*/
    reg     [p_axi4_channel-1:0]            r_dbg_2ff_rd_axi_fifo1_rready               =1'b0;/*synthesis noprune*/
    reg     [p_axi4_channel-1:0]            r_dbg_2ff_rd_axi_fifo2_rready               =1'b0;/*synthesis noprune*/
    reg     [p_axi4_channel-1:0]            r_dbg_2ff_rd_axi_fifo3_rready               =1'b0;/*synthesis noprune*/

    always @( posedge axi4_clk ) begin

        r_dbg_0ff_rd_axi_fifo0_rready <= s_rd_axi_fifo0_rready ;
        r_dbg_1ff_rd_axi_fifo0_rready <= r_dbg_0ff_rd_axi_fifo0_rready;
        r_dbg_2ff_rd_axi_fifo0_rready <= r_dbg_1ff_rd_axi_fifo0_rready;

        r_dbg_0ff_rd_axi_fifo1_rready <= s_rd_axi_fifo1_rready ;
        r_dbg_1ff_rd_axi_fifo1_rready <= r_dbg_0ff_rd_axi_fifo1_rready;
        r_dbg_2ff_rd_axi_fifo1_rready <= r_dbg_1ff_rd_axi_fifo1_rready;

        r_dbg_0ff_rd_axi_fifo2_rready <= s_rd_axi_fifo2_rready ;
        r_dbg_1ff_rd_axi_fifo2_rready <= r_dbg_0ff_rd_axi_fifo2_rready;
        r_dbg_2ff_rd_axi_fifo2_rready <= r_dbg_1ff_rd_axi_fifo2_rready;
    end

endmodule
