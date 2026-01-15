// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_axi_wr.v
// Module           :   hbm_hub_axi_wr
// Function         :   hbm_hub_axi_wr
// Type             :   RTL
// -------------------------------------------------------------------------------------------------
// Update History   :
// -------------------------------------------------------------------------------------------------
// Rev.Level    Date            Coded by            Contents
// 0.0.1        2025/08/14      chen.jy       		 Create new
// =================================================================================================
// End Revision
// =================================================================================================
//
// =================================================================================================
// RTL Header
// =================================================================================================
`timescale 1 ps/1 ps
module hbm_hub_axi_wr #(
    parameter                               p_num_axim                          = 4 ,
    parameter                               p_hbm_channel_width                 = 256 ,
    parameter                               p_dw_fifo_width                     = 256 + 32 + 1
    )(
    input                                   axi4_clk                            ,//(i)
    input                                   axi4_arestn                         ,//(i)
    // aw rr index
    output                                  wr_index_fifo_wready                ,//(o)
    input                                   wr_index_vld                        ,//(i)
    input   [$clog2(p_num_axim)-1:0]        wr_index                            ,//(i)
    // wd 0
    input                                   dw_fifo_0_rready                    ,//(i)
    input   [p_dw_fifo_width-1:0]           dw_fifo_0_dout                      ,//(i)
    output                                  dw_fifo_0_rden                      ,//(o)
    // wd 1
    input                                   dw_fifo_1_rready                    ,//(i)
    input   [p_dw_fifo_width-1:0]           dw_fifo_1_dout                      ,//(i)
    output                                  dw_fifo_1_rden                      ,//(o)
    // wd 2
    input                                   dw_fifo_2_rready                    ,//(i)
    input   [p_dw_fifo_width-1:0]           dw_fifo_2_dout                      ,//(i)
    output                                  dw_fifo_2_rden                      ,//(o)
    // wd 3
    input                                   dw_fifo_3_rready                    ,//(i)
    input   [p_dw_fifo_width-1:0]           dw_fifo_3_dout                      ,//(i)
    output                                  dw_fifo_3_rden                      ,//(o)
    // hbm channel
    output  [p_hbm_channel_width-1:0]       s0_noc_axi4_wdata                   ,//(o)
    output  [p_hbm_channel_width/8-1:0]     s0_noc_axi4_wstrb                   ,//(o)
    output                                  s0_noc_axi4_wlast                   ,//(o)
    output  [31:0]                          s0_noc_axi4_wuser                   ,//(o)[31:0]
    output                                  s0_noc_axi4_wvalid                  ,//(o)
    input                                   s0_noc_axi4_wready                   //(i)
    );

    //--------------------------------------------------------------------------
    // Internal	Parameter	Declare
    //--------------------------------------------------------------------------


    // --------------------------------------------------------------------------
    // Internal  Signal	Declare
    // --------------------------------------------------------------------------
    wire                                    s_wr_index_fifo_pful                ;
    reg                                     r_0ff_wr_index_fifo_npful           =1'b0;
    reg                                     r_1ff_wr_index_fifo_npful           =1'b0;
    reg                                     r_2ff_wr_index_fifo_npful           =1'b0;
    reg                                     r_3ff_wr_index_fifo_npful           =1'b0;

    reg                                     r_wr_index_fifo_wren                =1'b0;
    reg     [$clog2(p_num_axim)-1:0]        r_wr_index_fifo_wdata               ={$clog2(p_num_axim){1'b0}};

    wire    [$clog2(p_num_axim)-1:0]        s_wr_index_fifo_rdat                ;
    wire                                    s_wr_index_fifo_empty               ;

    wire                                    s_wr_index_fifo_rden                ;

    wire                                    s_axi4_0_wlast                      ;
    wire    [p_hbm_channel_width/8-1:0]     s_axi4_0_wrstb                      ;
    wire    [p_hbm_channel_width-1:0]       s_axi4_0_data                       ;

    wire                                    s_axi4_1_wlast                      ;
    wire    [p_hbm_channel_width/8-1:0]     s_axi4_1_wrstb                      ;
    wire    [p_hbm_channel_width-1:0]       s_axi4_1_data                       ;

    wire                                    s_axi4_2_wlast                      ;
    wire    [p_hbm_channel_width/8-1:0]     s_axi4_2_wrstb                      ;
    wire    [p_hbm_channel_width-1:0]       s_axi4_2_data                       ;

    wire                                    s_axi4_3_wlast                      ;
    wire    [p_hbm_channel_width/8-1:0]     s_axi4_3_wrstb                      ;
    wire    [p_hbm_channel_width-1:0]       s_axi4_3_data                       ;

    wire                                    s_wvalid_0                          ;
    wire                                    s_wvalid_1                          ;
    wire                                    s_wvalid_2                          ;
    wire                                    s_wvalid_3                          ;
    wire                                    s_wr_fifo_pfull                     ;
    reg                                     r_0ff_wr_fifo_npful                 =1'b0;
    reg                                     r_1ff_wr_fifo_npful                 =1'b0;
    reg                                     r_2ff_wr_fifo_npful                 =1'b0;
    reg                                     r_3ff_wr_fifo_npful_dup0            =1'b0;/* synthesis preserve */
    reg                                     r_3ff_wr_fifo_npful_dup1            =1'b0;/* synthesis preserve */
    reg                                     r_3ff_wr_fifo_npful_dup2            =1'b0;/* synthesis preserve */
    reg                                     r_3ff_wr_fifo_npful_dup3            =1'b0;/* synthesis preserve */

    reg                                     r_0ff_dw_fifo_0_rden                =1'b0;
    reg                                     r_0ff_dw_fifo_1_rden                =1'b0;
    reg                                     r_0ff_dw_fifo_2_rden                =1'b0;
    reg                                     r_0ff_dw_fifo_3_rden                =1'b0;

    reg     [p_dw_fifo_width-1:0]           r_0ff_dw_fifo_0_dout                ={p_dw_fifo_width{1'b0}};
    reg     [p_dw_fifo_width-1:0]           r_0ff_dw_fifo_1_dout                ={p_dw_fifo_width{1'b0}};
    reg     [p_dw_fifo_width-1:0]           r_0ff_dw_fifo_2_dout                ={p_dw_fifo_width{1'b0}};
    reg     [p_dw_fifo_width-1:0]           r_0ff_dw_fifo_3_dout                ={p_dw_fifo_width{1'b0}};

    reg                                     r_1ff_wr_fifo_wren                  =1'b0 ;
    reg     [p_dw_fifo_width-1:0]           r_1ff_wr_fifo_wdata                 ={p_dw_fifo_width{1'b0}};
    reg                                     r_2ff_wr_fifo_wren                  =1'b0 ;
    reg     [p_dw_fifo_width-1:0]           r_2ff_wr_fifo_wdata                 ={p_dw_fifo_width{1'b0}};

    wire                                    s_wr_fifo_empty                     ;

    wire    [p_dw_fifo_width-1:0]           s_wr_fifo_dout                      ;
    wire                                    s_wlast                             ;
    wire    [p_hbm_channel_width/8-1:0]     s_wrstb                             ;
    wire    [p_hbm_channel_width-1:0]       s_data                              ;

    wire                                    s_wr_fifo_rden                      ;



// =============================================================================
// RTL Body
// =============================================================================

    always @( posedge axi4_clk ) begin
        r_0ff_wr_index_fifo_npful <= ~s_wr_index_fifo_pful ;
        r_1ff_wr_index_fifo_npful <= r_0ff_wr_index_fifo_npful ;
        r_2ff_wr_index_fifo_npful <= r_1ff_wr_index_fifo_npful ;
        r_3ff_wr_index_fifo_npful <= r_2ff_wr_index_fifo_npful ;
    end

    assign  wr_index_fifo_wready            = r_3ff_wr_index_fifo_npful         ;

    always @( posedge axi4_clk ) begin
        r_wr_index_fifo_wren    <= wr_index_vld ;
        r_wr_index_fifo_wdata   <= wr_index ;
    end

    // --------------------------------------------------------------------------
    // index fifo
    // --------------------------------------------------------------------------
    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        // .p_output_reg_en                    ( 1                                 ),
        // .p_pipe_type                        ( 2                                 ),

        .p_width                            ( 2                                 ),
        .p_depth                            ( 64                                ),
        .p_pfull_thr                        ( 64-32                             ),
        .p_rd_latency                       ( 0                                 )
    ) u_fifo_wr_index(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_wr_index_fifo_wren              ), // (i)
        .wdat                               ( r_wr_index_fifo_wdata             ), // (i)
        .rden                               ( s_wr_index_fifo_rden              ), // (i)
        .rdat                               ( s_wr_index_fifo_rdat              ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_wr_index_fifo_pful              ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_wr_index_fifo_empty             )  // (o) not empty latency is 2 clock
    );

    always @( posedge axi4_clk ) begin
        r_0ff_wr_fifo_npful <= ~s_wr_fifo_pfull ;
        r_1ff_wr_fifo_npful <= r_0ff_wr_fifo_npful ;
        r_2ff_wr_fifo_npful <= r_1ff_wr_fifo_npful ;
        r_3ff_wr_fifo_npful_dup0 <= r_2ff_wr_fifo_npful ;
        r_3ff_wr_fifo_npful_dup1 <= r_2ff_wr_fifo_npful ;
        r_3ff_wr_fifo_npful_dup2 <= r_2ff_wr_fifo_npful ;
        r_3ff_wr_fifo_npful_dup3 <= r_2ff_wr_fifo_npful ;
    end

    assign  s_wvalid_0                      = ~s_wr_index_fifo_empty && s_wr_index_fifo_rdat == 2'd0;
    assign  s_wvalid_1                      = ~s_wr_index_fifo_empty && s_wr_index_fifo_rdat == 2'd1;
    assign  s_wvalid_2                      = ~s_wr_index_fifo_empty && s_wr_index_fifo_rdat == 2'd2;
    assign  s_wvalid_3                      = ~s_wr_index_fifo_empty && s_wr_index_fifo_rdat == 2'd3;


    assign  {s_axi4_0_wlast,s_axi4_0_wrstb,s_axi4_0_data}       = dw_fifo_0_dout;
    assign  {s_axi4_1_wlast,s_axi4_1_wrstb,s_axi4_1_data}       = dw_fifo_1_dout;
    assign  {s_axi4_2_wlast,s_axi4_2_wrstb,s_axi4_2_data}       = dw_fifo_2_dout;
    assign  {s_axi4_3_wlast,s_axi4_3_wrstb,s_axi4_3_data}       = dw_fifo_3_dout;


    assign  dw_fifo_0_rden                  = s_wvalid_0 & dw_fifo_0_rready & r_3ff_wr_fifo_npful_dup0 ;
    assign  dw_fifo_1_rden                  = s_wvalid_1 & dw_fifo_1_rready & r_3ff_wr_fifo_npful_dup1 ;
    assign  dw_fifo_2_rden                  = s_wvalid_2 & dw_fifo_2_rready & r_3ff_wr_fifo_npful_dup2 ;
    assign  dw_fifo_3_rden                  = s_wvalid_3 & dw_fifo_3_rready & r_3ff_wr_fifo_npful_dup3 ;

    assign  s_wr_index_fifo_rden            =   (dw_fifo_0_rden & s_axi4_0_wlast)
                                              | (dw_fifo_1_rden & s_axi4_1_wlast)
                                              | (dw_fifo_2_rden & s_axi4_2_wlast)
                                              | (dw_fifo_3_rden & s_axi4_3_wlast);

    always @( posedge axi4_clk ) begin
        r_0ff_dw_fifo_0_rden <= dw_fifo_0_rden ;
        r_0ff_dw_fifo_1_rden <= dw_fifo_1_rden ;
        r_0ff_dw_fifo_2_rden <= dw_fifo_2_rden ;
        r_0ff_dw_fifo_3_rden <= dw_fifo_3_rden ;

        r_0ff_dw_fifo_0_dout <= dw_fifo_0_dout ;
        r_0ff_dw_fifo_1_dout <= dw_fifo_1_dout ;
        r_0ff_dw_fifo_2_dout <= dw_fifo_2_dout ;
        r_0ff_dw_fifo_3_dout <= dw_fifo_3_dout ;

    end

    always @( posedge axi4_clk ) begin
        if ( r_0ff_dw_fifo_0_rden == 1'b1 ) begin
            r_1ff_wr_fifo_wdata <= r_0ff_dw_fifo_0_dout ;
        end else if ( r_0ff_dw_fifo_1_rden == 1'b1 ) begin
            r_1ff_wr_fifo_wdata <= r_0ff_dw_fifo_1_dout ;
        end else if ( r_0ff_dw_fifo_2_rden == 1'b1 ) begin
            r_1ff_wr_fifo_wdata <= r_0ff_dw_fifo_2_dout ;
        end else if ( r_0ff_dw_fifo_3_rden == 1'b1 ) begin
            r_1ff_wr_fifo_wdata <= r_0ff_dw_fifo_3_dout ;
        end

    end

    always @( posedge axi4_clk ) begin
        if ( r_0ff_dw_fifo_0_rden |  r_0ff_dw_fifo_1_rden | r_0ff_dw_fifo_2_rden| r_0ff_dw_fifo_3_rden) begin
            r_1ff_wr_fifo_wren <= 1'b1 ;
        end else begin
            r_1ff_wr_fifo_wren <= 1'b0 ;
        end
    end

    always @( posedge axi4_clk ) begin
        r_2ff_wr_fifo_wren  <= r_1ff_wr_fifo_wren ;
        r_2ff_wr_fifo_wdata <= r_1ff_wr_fifo_wdata ;
    end


    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        // .p_output_reg_en                    ( 1                                 ),
        // .p_pipe_type                        ( 2                                 ),

        .p_width                            ( p_dw_fifo_width                   ),
        .p_depth                            ( 256                               ),
        .p_pfull_thr                        ( 256-16                             ),
        .p_rd_latency                       ( 0                                 )
    ) u_fifo_wr(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_2ff_wr_fifo_wren                ), // (i)
        .wdat                               ( r_2ff_wr_fifo_wdata               ), // (i)
        .rden                               ( s_wr_fifo_rden                    ), // (i)
        .rdat                               ( s_wr_fifo_dout                    ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_wr_fifo_pfull                   ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_wr_fifo_empty                   )  // (o) not empty latency is 2 clock
    );

    assign  s_wr_fifo_rden                  = s0_noc_axi4_wvalid & s0_noc_axi4_wready ;
    assign  {s_wlast,s_wrstb,s_data}        = s_wr_fifo_dout                    ;
    //---------------------------------------------------------------------
    // output signals
    //---------------------------------------------------------------------

    assign  s0_noc_axi4_wvalid              =~s_wr_fifo_empty                   ;
    assign  s0_noc_axi4_wuser               = 32'h0                             ;
    assign  s0_noc_axi4_wdata               = s_data                            ;
    assign  s0_noc_axi4_wstrb               = s_wrstb                           ;
    assign  s0_noc_axi4_wlast               = s_wlast                           ;
    //---------------------------------------------------------------------
    // aw index debug
    //---------------------------------------------------------------------


endmodule