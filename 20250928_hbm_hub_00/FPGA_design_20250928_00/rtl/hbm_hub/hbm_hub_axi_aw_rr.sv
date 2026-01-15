// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_axi_aw_rr.sv
// Module           :   hbm_hub_axi_aw_rr
// Function         :   hbm_hub_axi_aw_rr
// Type             :   RTL
// -------------------------------------------------------------------------------------------------
// Update History   :
// -------------------------------------------------------------------------------------------------
// Rev.Level    Date            Coded by            Contents
// 0.0.1        2025/09/04      chen.jy       		Create new
// =================================================================================================
// End Revision
// =================================================================================================
//
// =================================================================================================
// RTL Header
// =================================================================================================
`timescale 1 ps/1 ps
module hbm_hub_axi_aw_rr # (
    parameter                               p_axi4_num                          = 4         ,
    parameter                               p_axi4_channel                      = 16        ,
    parameter                               p_aw_fifo_width                     = 44+6+7    ,
    parameter                               p_aw_fifo_depth                     = 32        ,
    parameter                               p_aw_fifo_pfull_thr                 = p_aw_fifo_depth - 16
    )(
    //mst_axi0
    input                                   axi4_clk                            ,//(i)
    input                                   axi4_arestn                         ,//(i) low active
    input   [  6:0]                         axi4_0_awid                         ,//(i)[6:0]
    input   [ 63:0]                         axi4_0_awaddr                       ,//(i)[63:0]
    input   [  7:0]                         axi4_0_awlen                        ,//(i)[7:0]
    input   [  2:0]                         axi4_0_awsize                       ,//(i)[2:0]
    input   [  1:0]                         axi4_0_awburst                      ,//(i)[1:0]
    input                                   axi4_0_awvalid                      ,//(i)
    output                                  axi4_0_awready                      ,//(o)
    //mst_axi1
    input   [  6:0]                         axi4_1_awid                         ,//(i)[6:0]
    input   [ 63:0]                         axi4_1_awaddr                       ,//(i)[63:0]
    input   [  7:0]                         axi4_1_awlen                        ,//(i)[7:0]
    input   [  2:0]                         axi4_1_awsize                       ,//(i)[2:0]
    input   [  1:0]                         axi4_1_awburst                      ,//(i)[1:0]
    input                                   axi4_1_awvalid                      ,//(i)
    output                                  axi4_1_awready                      ,//(o)
    //mst_axi2
    input   [  6:0]                         axi4_2_awid                         ,//(i)[6:0]
    input   [ 63:0]                         axi4_2_awaddr                       ,//(i)[63:0]
    input   [  7:0]                         axi4_2_awlen                        ,//(i)[7:0]
    input   [  2:0]                         axi4_2_awsize                       ,//(i)[2:0]
    input   [  1:0]                         axi4_2_awburst                      ,//(i)[1:0]
    input                                   axi4_2_awvalid                      ,//(i)
    output                                  axi4_2_awready                      ,//(o)
    //mst_axi3
    input   [  6:0]                         axi4_3_awid                         ,//(i)[6:0]
    input   [ 63:0]                         axi4_3_awaddr                       ,//(i)[63:0]
    input   [  7:0]                         axi4_3_awlen                        ,//(i)[7:0]
    input   [  2:0]                         axi4_3_awsize                       ,//(i)[2:0]
    input   [  1:0]                         axi4_3_awburst                      ,//(i)[1:0]
    input                                   axi4_3_awvalid                      ,//(i)
    output                                  axi4_3_awready                      ,//(o)
    // aw arb result
    input                                   result_aw_fifo_rden                 ,//(i)
    output                                  result_aw_fifo_rready               ,//(o)
    output  [p_aw_fifo_width-1:0]           result_aw_fifo_dout                  //(o)
);
    //--------------------------------------------------------------------------
    // Internal	Parameter	Declare
    //--------------------------------------------------------------------------

    localparam                              p_aw_idle                           =2'b00,
                                            p_aw_rr                             =2'b01,
                                            p_aw_wait                           =2'b10;

    // --------------------------------------------------------------------------
    // Internal  Signal	Declare
    // --------------------------------------------------------------------------

    // 0
    wire                                    s_aw0_fifo_pfull                    ;
    reg                                     r_0ff_aw0_fifo_npfull               = 1'b0 ;
    reg                                     r_1ff_aw0_fifo_npfull               = 1'b0 ;
    reg                                     r_2ff_aw0_fifo_npfull               = 1'b0 ;
    reg                                     r_3ff_aw0_fifo_npfull               = 1'b0 ;
    reg                                     r_4ff_aw0_fifo_npfull               = 1'b0 ;/* synthesis preserve */
    reg                                     r_4ff_aw0_fifo_npfull_dup           = 1'b0 ;/* synthesis preserve */

    reg                                     r_0ff_aw0_fifo_wren                 = 1'b0 ;
    reg     [  6:0]                         r_0ff_axi4_0_awid                   = 7'h0;
    reg     [ 63:0]                         r_0ff_axi4_0_awaddr                 = 64'h0;
    reg     [  7:0]                         r_0ff_axi4_0_awlen                  = 8'h0;
    reg     [  2:0]                         r_0ff_axi4_0_awsize                 = 3'd0;
    reg     [  1:0]                         r_0ff_axi4_0_awburst                = 2'd0;
    reg                                     r_0ff_axi4_0_vld                    = 1'b0 ;

    reg     [p_aw_fifo_width-1:0]           r_1ff_aw0_fifo_wdat                 = {p_aw_fifo_width{1'b0}};
    reg     [p_aw_fifo_width-1:0]           r_2ff_aw0_fifo_wdat                 = {p_aw_fifo_width{1'b0}};

    reg                                     r_1ff_aw0_fifo_wren                 = 1'b0 ;
    reg                                     r_2ff_aw0_fifo_wren                 = 1'b0 ;
    // 1
    wire                                    s_aw1_fifo_pfull                    ;
    reg                                     r_0ff_aw1_fifo_npfull               = 1'b0 ;
    reg                                     r_1ff_aw1_fifo_npfull               = 1'b0 ;
    reg                                     r_2ff_aw1_fifo_npfull               = 1'b0 ;
    reg                                     r_3ff_aw1_fifo_npfull               = 1'b0 ;
    reg                                     r_4ff_aw1_fifo_npfull               = 1'b0 ;/* synthesis preserve */
    reg                                     r_4ff_aw1_fifo_npfull_dup           = 1'b0 ;/* synthesis preserve */

    reg                                     r_0ff_aw1_fifo_wren                 = 1'b0 ;
    reg     [  6:0]                         r_0ff_axi4_1_awid                   = 7'h0;
    reg     [ 63:0]                         r_0ff_axi4_1_awaddr                 = 64'h0;
    reg     [  7:0]                         r_0ff_axi4_1_awlen                  = 8'h0;
    reg     [  2:0]                         r_0ff_axi4_1_awsize                 = 3'd0;
    reg     [  1:0]                         r_0ff_axi4_1_awburst                = 2'd0;
    reg                                     r_0ff_axi4_1_vld                    = 1'b0 ;

    reg     [p_aw_fifo_width-1:0]           r_1ff_aw1_fifo_wdat                 = {p_aw_fifo_width{1'b0}};
    reg     [p_aw_fifo_width-1:0]           r_2ff_aw1_fifo_wdat                 = {p_aw_fifo_width{1'b0}};

    reg                                     r_1ff_aw1_fifo_wren                 = 1'b0 ;
    reg                                     r_2ff_aw1_fifo_wren                 = 1'b0 ;
    //2
    wire                                    s_aw2_fifo_pfull                    ;
    reg                                     r_0ff_aw2_fifo_npfull               = 1'b0 ;
    reg                                     r_1ff_aw2_fifo_npfull               = 1'b0 ;
    reg                                     r_2ff_aw2_fifo_npfull               = 1'b0 ;
    reg                                     r_3ff_aw2_fifo_npfull               = 1'b0 ;
    reg                                     r_4ff_aw2_fifo_npfull               = 1'b0 ;/* synthesis preserve */
    reg                                     r_4ff_aw2_fifo_npfull_dup           = 1'b0 ;/* synthesis preserve */

    reg                                     r_0ff_aw2_fifo_wren                 = 1'b0 ;
    reg     [  6:0]                         r_0ff_axi4_2_awid                   = 7'h0;
    reg     [ 63:0]                         r_0ff_axi4_2_awaddr                 = 64'h0;
    reg     [  7:0]                         r_0ff_axi4_2_awlen                  = 8'h0;
    reg     [  2:0]                         r_0ff_axi4_2_awsize                 = 3'd0;
    reg     [  1:0]                         r_0ff_axi4_2_awburst                = 2'd0;
    reg                                     r_0ff_axi4_2_vld                    = 1'b0 ;

    reg     [p_aw_fifo_width-1:0]           r_1ff_aw2_fifo_wdat                 = {p_aw_fifo_width{1'b0}};
    reg     [p_aw_fifo_width-1:0]           r_2ff_aw2_fifo_wdat                 = {p_aw_fifo_width{1'b0}};

    reg                                     r_1ff_aw2_fifo_wren                 = 1'b0 ;
    reg                                     r_2ff_aw2_fifo_wren                 = 1'b0 ;
    // 3
    wire                                    s_aw3_fifo_pfull                    ;
    reg                                     r_0ff_aw3_fifo_npfull               = 1'b0 ;
    reg                                     r_1ff_aw3_fifo_npfull               = 1'b0 ;
    reg                                     r_2ff_aw3_fifo_npfull               = 1'b0 ;
    reg                                     r_3ff_aw3_fifo_npfull               = 1'b0 ;
    reg                                     r_4ff_aw3_fifo_npfull               = 1'b0 ;/* synthesis preserve */
    reg                                     r_4ff_aw3_fifo_npfull_dup           = 1'b0 ;/* synthesis preserve */

    reg                                     r_0ff_aw3_fifo_wren                 = 1'b0 ;
    reg     [  6:0]                         r_0ff_axi4_3_awid                   = 7'h0;
    reg     [ 63:0]                         r_0ff_axi4_3_awaddr                 = 64'h0;
    reg     [  7:0]                         r_0ff_axi4_3_awlen                  = 8'h0;
    reg     [  2:0]                         r_0ff_axi4_3_awsize                 = 3'd0;
    reg     [  1:0]                         r_0ff_axi4_3_awburst                = 2'd0;
    reg                                     r_0ff_axi4_3_vld                    = 1'b0 ;

    reg     [p_aw_fifo_width-1:0]           r_1ff_aw3_fifo_wdat                 = {p_aw_fifo_width{1'b0}};
    reg     [p_aw_fifo_width-1:0]           r_2ff_aw3_fifo_wdat                 = {p_aw_fifo_width{1'b0}};

    reg                                     r_1ff_aw3_fifo_wren                 = 1'b0 ;
    reg                                     r_2ff_aw3_fifo_wren                 = 1'b0 ;


    wire    [3:0]                           s_aw_fifo_empty                     ;

    wire                                    s_aw0_fifo_rden                     ;
    wire                                    s_aw1_fifo_rden                     ;
    wire                                    s_aw2_fifo_rden                     ;
    wire                                    s_aw3_fifo_rden                     ;

    wire    [p_aw_fifo_width-1:0]           s_aw0_fifo_rdat                     ;
    wire    [p_aw_fifo_width-1:0]           s_aw1_fifo_rdat                     ;
    wire    [p_aw_fifo_width-1:0]           s_aw2_fifo_rdat                     ;
    wire    [p_aw_fifo_width-1:0]           s_aw3_fifo_rdat                     ;

    wire                                    s_aw_rr_fifo_pfull                  ;
    wire                                    s_aw_rr_fifo_empty                  ;
    reg                                     r_0ff_aw_rr_fifo_npfull             =1'b0;
    reg                                     r_1ff_aw_rr_fifo_npfull             =1'b0;

    reg                                     r_fifo_aw_rr_wren                   =1'b0;
    reg     [p_aw_fifo_width-1:0]           r_fifo_aw_rr_wdata                  ={p_aw_fifo_width{1'b0}};
    reg     [1:0]                           r_aw_rr_cnt                         =2'b0;

    reg     [3:0]                           r_aw_rr_num                         ;
    reg                                     r_1ff_aw_rr_fifo_npfull_dup0        ;/* synthesis preserve */
    reg                                     r_1ff_aw_rr_fifo_npfull_dup1        ;/* synthesis preserve */
    reg                                     r_1ff_aw_rr_fifo_npfull_dup2        ;/* synthesis preserve */
    reg                                     r_1ff_aw_rr_fifo_npfull_dup3        ;/* synthesis preserve */

    reg                                     r_0ff_aw0_fifo_rden                 = 1'b0;
    reg                                     r_0ff_aw1_fifo_rden                 = 1'b0;
    reg                                     r_0ff_aw2_fifo_rden                 = 1'b0;
    reg                                     r_0ff_aw3_fifo_rden                 = 1'b0;

    reg     [p_aw_fifo_width-1:0]           r_0ff_aw0_fifo_rdat                 ={p_aw_fifo_width{1'b0}};
    reg     [p_aw_fifo_width-1:0]           r_0ff_aw1_fifo_rdat                 ={p_aw_fifo_width{1'b0}};
    reg     [p_aw_fifo_width-1:0]           r_0ff_aw2_fifo_rdat                 ={p_aw_fifo_width{1'b0}};
    reg     [p_aw_fifo_width-1:0]           r_0ff_aw3_fifo_rdat                 ={p_aw_fifo_width{1'b0}};
// =============================================================================
// RTL Body
// =============================================================================


    //---------------------------------------------------------------------
    // aw fifo 0 wren
    //---------------------------------------------------------------------

    always @( posedge axi4_clk ) begin
        r_0ff_aw0_fifo_npfull       <=~s_aw0_fifo_pfull ;
        r_1ff_aw0_fifo_npfull       <= r_0ff_aw0_fifo_npfull ;
        r_2ff_aw0_fifo_npfull       <= r_1ff_aw0_fifo_npfull ;
        r_3ff_aw0_fifo_npfull       <= r_2ff_aw0_fifo_npfull ;
        r_4ff_aw0_fifo_npfull       <= r_3ff_aw0_fifo_npfull ;
        r_4ff_aw0_fifo_npfull_dup   <= r_3ff_aw0_fifo_npfull ;
    end

    always @( posedge axi4_clk ) begin
        r_0ff_aw0_fifo_wren <= r_4ff_aw0_fifo_npfull & axi4_0_awvalid ;

        r_1ff_aw0_fifo_wren <= r_0ff_aw0_fifo_wren ;
        r_2ff_aw0_fifo_wren <= r_1ff_aw0_fifo_wren ;
    end

    always @( posedge axi4_clk  ) begin
        r_0ff_axi4_0_awid     <=  axi4_0_awid     ;
        r_0ff_axi4_0_awaddr   <=  axi4_0_awaddr   ;
        r_0ff_axi4_0_awlen    <=  axi4_0_awlen    ;
        r_0ff_axi4_0_awsize   <=  axi4_0_awsize   ;
        r_0ff_axi4_0_awburst  <=  axi4_0_awburst  ;
    end

    assign  axi4_0_awready                  = r_4ff_aw0_fifo_npfull_dup         ;

    // channel 16/32/64

    generate

        if ( p_axi4_channel == 4 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw0_fifo_wdat      <= {r_0ff_axi4_0_awid,r_0ff_axi4_0_awlen,r_0ff_axi4_0_awaddr[47:2]};//len addr/4
                r_2ff_aw0_fifo_wdat      <= r_1ff_aw0_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 8  ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw0_fifo_wdat      <= {r_0ff_axi4_0_awid,r_0ff_axi4_0_awlen[7:1],r_0ff_axi4_0_awaddr[47:3]};//len/2 addr/8
                r_2ff_aw0_fifo_wdat      <= r_1ff_aw0_fifo_wdat ;
            end
        end else if ( p_axi4_channel == 16 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw0_fifo_wdat      <= {r_0ff_axi4_0_awid,r_0ff_axi4_0_awlen[7:2],r_0ff_axi4_0_awaddr[47:4]};//len/4  addr16
                r_2ff_aw0_fifo_wdat      <= r_1ff_aw0_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 32 ) begin
            always @( posedge axi4_clk ) begin
                r_1ff_aw0_fifo_wdat      <= {r_0ff_axi4_0_awid,r_0ff_axi4_0_awlen[7:3],r_0ff_axi4_0_awaddr[47:5]};//len/8  addr/32
                r_2ff_aw0_fifo_wdat      <= r_1ff_aw0_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 64 ) begin
            always @( posedge axi4_clk ) begin
                r_1ff_aw0_fifo_wdat      <= {r_0ff_axi4_0_awid,r_0ff_axi4_0_awlen[7:4],r_0ff_axi4_0_awaddr[47:6]};//len/16  addr/64
                r_2ff_aw0_fifo_wdat      <= r_1ff_aw0_fifo_wdat ;
            end
        end

    endgenerate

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
    ) u_fifo_aw0(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_2ff_aw0_fifo_wren               ), // (i)
        .wdat                               ( r_2ff_aw0_fifo_wdat               ), // (i)
        .rden                               ( s_aw0_fifo_rden                   ), // (i)
        .rdat                               ( s_aw0_fifo_rdat                   ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_aw0_fifo_pfull                  ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_aw_fifo_empty[0]                )  // (o) not empty latency is 2 clock
    );

    //---------------------------------------------------------------------
    // aw fifo 1 wren
    //---------------------------------------------------------------------

    // pfull fo timing

    always @( posedge axi4_clk ) begin
        r_0ff_aw1_fifo_npfull       <=~s_aw1_fifo_pfull ;
        r_1ff_aw1_fifo_npfull       <= r_0ff_aw1_fifo_npfull ;
        r_2ff_aw1_fifo_npfull       <= r_1ff_aw1_fifo_npfull ;
        r_3ff_aw1_fifo_npfull       <= r_2ff_aw1_fifo_npfull ;
        r_4ff_aw1_fifo_npfull       <= r_3ff_aw1_fifo_npfull ;
        r_4ff_aw1_fifo_npfull_dup   <= r_3ff_aw1_fifo_npfull ;
    end

    always @( posedge axi4_clk ) begin
        r_0ff_aw1_fifo_wren <= r_4ff_aw1_fifo_npfull & axi4_1_awvalid ;
        r_1ff_aw1_fifo_wren <= r_0ff_aw1_fifo_wren ;
        r_2ff_aw1_fifo_wren <= r_1ff_aw1_fifo_wren ;
    end

    always @( posedge axi4_clk  ) begin
        r_0ff_axi4_1_awid     <=  axi4_1_awid     ;
        r_0ff_axi4_1_awaddr   <=  axi4_1_awaddr   ;
        r_0ff_axi4_1_awlen    <=  axi4_1_awlen    ;
        r_0ff_axi4_1_awsize   <=  axi4_1_awsize   ;
        r_0ff_axi4_1_awburst  <=  axi4_1_awburst  ;
    end

    assign  axi4_1_awready                  = r_4ff_aw1_fifo_npfull_dup         ;

    // channel 4/8/16/32/64

    generate
        if ( p_axi4_channel == 4 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw1_fifo_wdat      <= {r_0ff_axi4_1_awid,r_0ff_axi4_1_awlen,r_0ff_axi4_1_awaddr[47:2]};//len  addr/4
                r_2ff_aw1_fifo_wdat      <= r_1ff_aw1_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 8 )begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw1_fifo_wdat      <= {r_0ff_axi4_1_awid,r_0ff_axi4_1_awlen[7:1],r_0ff_axi4_1_awaddr[47:3]};//len/2  addr/8
                r_2ff_aw1_fifo_wdat      <= r_1ff_aw1_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 16 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw1_fifo_wdat      <= {r_0ff_axi4_1_awid,r_0ff_axi4_1_awlen[7:2],r_0ff_axi4_1_awaddr[47:4]};//len/4  addr/16
                r_2ff_aw1_fifo_wdat      <= r_1ff_aw1_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 32 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw1_fifo_wdat      <= {r_0ff_axi4_1_awid,r_0ff_axi4_1_awlen[7:3],r_0ff_axi4_1_awaddr[47:5]};//len/8  addr/32
                r_2ff_aw1_fifo_wdat      <= r_1ff_aw1_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 64 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw1_fifo_wdat      <= {r_0ff_axi4_1_awid,r_0ff_axi4_1_awlen[7:4],r_0ff_axi4_1_awaddr[47:6]};//len/16  addr/65
                r_2ff_aw1_fifo_wdat      <= r_1ff_aw1_fifo_wdat ;
            end
        end

    endgenerate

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
    ) u_fifo_aw1(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_2ff_aw1_fifo_wren               ), // (i)
        .wdat                               ( r_2ff_aw1_fifo_wdat               ), // (i)
        .rden                               ( s_aw1_fifo_rden                   ), // (i)
        .rdat                               ( s_aw1_fifo_rdat                   ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_aw1_fifo_pfull                  ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_aw_fifo_empty[1]                )  // (o) not empty latency is 2 clock
    );

    //---------------------------------------------------------------------
    // aw fifo 2 wren
    //---------------------------------------------------------------------

    always @( posedge axi4_clk ) begin
        r_0ff_aw2_fifo_npfull       <=~s_aw2_fifo_pfull ;
        r_1ff_aw2_fifo_npfull       <= r_0ff_aw2_fifo_npfull ;
        r_2ff_aw2_fifo_npfull       <= r_1ff_aw2_fifo_npfull ;
        r_3ff_aw2_fifo_npfull       <= r_2ff_aw2_fifo_npfull ;
        r_4ff_aw2_fifo_npfull       <= r_3ff_aw2_fifo_npfull ;
        r_4ff_aw2_fifo_npfull_dup   <= r_3ff_aw2_fifo_npfull ;
    end

    always @( posedge axi4_clk ) begin
        r_0ff_aw2_fifo_wren <= r_4ff_aw2_fifo_npfull & axi4_2_awvalid ;
        r_1ff_aw2_fifo_wren <= r_0ff_aw2_fifo_wren ;
        r_2ff_aw2_fifo_wren <= r_1ff_aw2_fifo_wren ;
    end

    always @( posedge axi4_clk  ) begin
        r_0ff_axi4_2_awid     <=  axi4_2_awid     ;
        r_0ff_axi4_2_awaddr   <=  axi4_2_awaddr   ;
        r_0ff_axi4_2_awlen    <=  axi4_2_awlen    ;
        r_0ff_axi4_2_awsize   <=  axi4_2_awsize   ;
        r_0ff_axi4_2_awburst  <=  axi4_2_awburst  ;
    end

    assign  axi4_2_awready                  = r_4ff_aw2_fifo_npfull_dup         ;

    // channel 4/8/16/32/64
    generate
        if ( p_axi4_channel == 4 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw2_fifo_wdat      <= {r_0ff_axi4_2_awid,r_0ff_axi4_2_awlen,r_0ff_axi4_2_awaddr[47:2]};//len  addr/4
                r_2ff_aw2_fifo_wdat      <= r_1ff_aw2_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 8 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw2_fifo_wdat      <= {r_0ff_axi4_2_awid,r_0ff_axi4_2_awlen[7:1],r_0ff_axi4_2_awaddr[47:3]};//len/2  addr/8
                r_2ff_aw2_fifo_wdat      <= r_1ff_aw2_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 16 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw2_fifo_wdat      <= {r_0ff_axi4_2_awid,r_0ff_axi4_2_awlen[7:2],r_0ff_axi4_2_awaddr[47:4]};//len/4  addr/16
                r_2ff_aw2_fifo_wdat      <= r_1ff_aw2_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 32 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw2_fifo_wdat      <= {r_0ff_axi4_2_awid,r_0ff_axi4_2_awlen[7:3],r_0ff_axi4_2_awaddr[47:5]};//len/8  addr/32
                r_2ff_aw2_fifo_wdat      <= r_1ff_aw2_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 64 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw2_fifo_wdat      <= {r_0ff_axi4_2_awid,r_0ff_axi4_2_awlen[7:4],r_0ff_axi4_2_awaddr[47:6]};//len/16  addr/64
                r_2ff_aw2_fifo_wdat      <= r_1ff_aw2_fifo_wdat ;
            end

        end

    endgenerate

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
    ) u_fifo_aw2(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_2ff_aw2_fifo_wren               ), // (i)
        .wdat                               ( r_2ff_aw2_fifo_wdat               ), // (i)
        .rden                               ( s_aw2_fifo_rden                   ), // (i)
        .rdat                               ( s_aw2_fifo_rdat                   ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_aw2_fifo_pfull                  ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_aw_fifo_empty[2]                )  // (o) not empty latency is 2 clock
    );

    //---------------------------------------------------------------------
    // aw fifo 3 wren
    //---------------------------------------------------------------------

    always @( posedge axi4_clk ) begin
        r_0ff_aw3_fifo_npfull       <=~s_aw3_fifo_pfull ;
        r_1ff_aw3_fifo_npfull       <= r_0ff_aw3_fifo_npfull ;
        r_2ff_aw3_fifo_npfull       <= r_1ff_aw3_fifo_npfull ;
        r_3ff_aw3_fifo_npfull       <= r_2ff_aw3_fifo_npfull ;
        r_4ff_aw3_fifo_npfull       <= r_3ff_aw3_fifo_npfull ;
        r_4ff_aw3_fifo_npfull_dup   <= r_3ff_aw3_fifo_npfull ;
    end

    always @( posedge axi4_clk ) begin
        r_0ff_aw3_fifo_wren <= r_4ff_aw3_fifo_npfull & axi4_3_awvalid ;
        r_1ff_aw3_fifo_wren <= r_0ff_aw3_fifo_wren ;
        r_2ff_aw3_fifo_wren <= r_1ff_aw3_fifo_wren ;
    end

    always @( posedge axi4_clk  ) begin
        r_0ff_axi4_3_awid     <=  axi4_3_awid     ;
        r_0ff_axi4_3_awaddr   <=  axi4_3_awaddr   ;
        r_0ff_axi4_3_awlen    <=  axi4_3_awlen    ;
        r_0ff_axi4_3_awsize   <=  axi4_3_awsize   ;
        r_0ff_axi4_3_awburst  <=  axi4_3_awburst  ;
    end

    assign  axi4_3_awready                  = r_4ff_aw3_fifo_npfull_dup         ;

    // channel 16/32/64

    generate
        if ( p_axi4_channel == 4 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw3_fifo_wdat      <= {r_0ff_axi4_3_awid,r_0ff_axi4_3_awlen,r_0ff_axi4_3_awaddr[47:2]};//len   addr/4
                r_2ff_aw3_fifo_wdat      <= r_1ff_aw3_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 8 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw3_fifo_wdat      <= {r_0ff_axi4_3_awid,r_0ff_axi4_3_awlen[7:1],r_0ff_axi4_3_awaddr[47:3]};//len/2  addr/8
                r_2ff_aw3_fifo_wdat      <= r_1ff_aw3_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 16 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw3_fifo_wdat      <= {r_0ff_axi4_3_awid,r_0ff_axi4_3_awlen[7:2],r_0ff_axi4_3_awaddr[47:4]};//len/4  addr/16
                r_2ff_aw3_fifo_wdat      <= r_1ff_aw3_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 32 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw3_fifo_wdat      <= {r_0ff_axi4_3_awid,r_0ff_axi4_3_awlen[7:3],r_0ff_axi4_3_awaddr[47:5]};//len/8  addr/32
                r_2ff_aw3_fifo_wdat      <= r_1ff_aw3_fifo_wdat ;
            end

        end else if ( p_axi4_channel == 64 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_aw3_fifo_wdat      <= {r_0ff_axi4_3_awid,r_0ff_axi4_3_awlen[7:4],r_0ff_axi4_3_awaddr[47:6]};//len/16  addr/64
                r_2ff_aw3_fifo_wdat      <= r_1ff_aw3_fifo_wdat ;
            end
        end

    endgenerate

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
    ) u_fifo_aw3(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_2ff_aw3_fifo_wren               ), // (i)
        .wdat                               ( r_2ff_aw3_fifo_wdat               ), // (i)
        .rden                               ( s_aw3_fifo_rden                   ), // (i)
        .rdat                               ( s_aw3_fifo_rdat                   ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_aw3_fifo_pfull                  ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_aw_fifo_empty[3]                )  // (o) not empty latency is 2 clock
    );

    //---------------------------------------------------------------------
    // aw signal rr
    //---------------------------------------------------------------------

    always @( posedge axi4_clk or negedge axi4_arestn ) begin
        if ( axi4_arestn == 1'b0  ) begin
            r_aw_rr_num <= 4'b0001 ;
        end else begin
            if ( r_1ff_aw_rr_fifo_npfull ) begin // must npfull do rr otherwise arbit not normall
                 r_aw_rr_num <= {r_aw_rr_num[2:0],r_aw_rr_num[3]};
            end
        end
    end

    assign  s_aw0_fifo_rden                 = r_1ff_aw_rr_fifo_npfull_dup0 & r_aw_rr_num[0] & ~s_aw_fifo_empty[0];
    assign  s_aw1_fifo_rden                 = r_1ff_aw_rr_fifo_npfull_dup1 & r_aw_rr_num[1] & ~s_aw_fifo_empty[1];
    assign  s_aw2_fifo_rden                 = r_1ff_aw_rr_fifo_npfull_dup2 & r_aw_rr_num[2] & ~s_aw_fifo_empty[2];
    assign  s_aw3_fifo_rden                 = r_1ff_aw_rr_fifo_npfull_dup3 & r_aw_rr_num[3] & ~s_aw_fifo_empty[3];

    always @( posedge axi4_clk ) begin
        r_0ff_aw_rr_fifo_npfull      <= ~s_aw_rr_fifo_pfull ;
        r_1ff_aw_rr_fifo_npfull      <= r_0ff_aw_rr_fifo_npfull ;
        r_1ff_aw_rr_fifo_npfull_dup0 <= r_0ff_aw_rr_fifo_npfull ;
        r_1ff_aw_rr_fifo_npfull_dup1 <= r_0ff_aw_rr_fifo_npfull ;
        r_1ff_aw_rr_fifo_npfull_dup2 <= r_0ff_aw_rr_fifo_npfull ;
        r_1ff_aw_rr_fifo_npfull_dup3 <= r_0ff_aw_rr_fifo_npfull ;
    end

    always @( posedge axi4_clk ) begin
        r_0ff_aw0_fifo_rden <= s_aw0_fifo_rden ;
        r_0ff_aw1_fifo_rden <= s_aw1_fifo_rden ;
        r_0ff_aw2_fifo_rden <= s_aw2_fifo_rden ;
        r_0ff_aw3_fifo_rden <= s_aw3_fifo_rden ;

        r_0ff_aw0_fifo_rdat <= s_aw0_fifo_rdat;
        r_0ff_aw1_fifo_rdat <= s_aw1_fifo_rdat;
        r_0ff_aw2_fifo_rdat <= s_aw2_fifo_rdat;
        r_0ff_aw3_fifo_rdat <= s_aw3_fifo_rdat;
    end

    always @( posedge  axi4_clk ) begin
        r_fifo_aw_rr_wren <= r_0ff_aw0_fifo_rden | r_0ff_aw1_fifo_rden | r_0ff_aw2_fifo_rden | r_0ff_aw3_fifo_rden ;
    end

    always @( posedge  axi4_clk ) begin
        if ( r_0ff_aw0_fifo_rden == 1'b1 ) begin
            r_fifo_aw_rr_wdata <= r_0ff_aw0_fifo_rdat ;
        end else if ( r_0ff_aw1_fifo_rden == 1'b1  ) begin
            r_fifo_aw_rr_wdata <= r_0ff_aw1_fifo_rdat ;
        end else if ( r_0ff_aw2_fifo_rden == 1'b1  ) begin
            r_fifo_aw_rr_wdata <= r_0ff_aw2_fifo_rdat ;
        end else if ( r_0ff_aw3_fifo_rden == 1'b1  ) begin
            r_fifo_aw_rr_wdata <= r_0ff_aw3_fifo_rdat ;
        end
    end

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
    ) u_fifo_aw_rr(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_fifo_aw_rr_wren                 ), // (i)
        .wdat                               ( r_fifo_aw_rr_wdata                ), // (i)
        .rden                               ( result_aw_fifo_rden               ), // (i)
        .rdat                               ( result_aw_fifo_dout               ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_aw_rr_fifo_pfull                ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_aw_rr_fifo_empty                )  // (o) not empty latency is 2 clock
    );

    assign  result_aw_fifo_rready           =~s_aw_rr_fifo_empty                ;

    //---------------------------------------------------------------------
    // debug aw rr
    //---------------------------------------------------------------------

    reg                                     r_dbg_aw_rr_fifo_empty              = 1'b0;/*synthesis noprune*/

    always @( posedge axi4_clk  ) begin
        r_dbg_aw_rr_fifo_empty  <= s_aw_rr_fifo_empty ;
    end


endmodule