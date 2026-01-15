
// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_axi_ar_rr.v
// Module           :   hbm_hub_axi_ar_rr
// Function         :   hbm_hub_axi_ar_rr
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
module hbm_hub_axi_ar_rr #(
    parameter                               p_axi4_channel                      = 16                 ,
    parameter                               p_axi4_num                          = 4                  ,
    parameter                               p_ar_fifo_width                     = 44+8+7             , //fixed
    parameter                               p_ar_fifo_depth                     = 32                 ,
    parameter                               p_ar_fifo_pfull_thr                 = p_ar_fifo_depth - 16
)(
    input                                   axi4_clk                            ,//(i)
    input                                   axi4_arestn                         ,//(i)
    // axi0
    input   [  6:0]                         axi4_0_arid                      ,//(i)[6:0]
    input   [ 63:0]                         axi4_0_araddr                    ,//(i)[63:0]
    input   [  7:0]                         axi4_0_arlen                     ,//(i)[7:0]
    input   [  2:0]                         axi4_0_arsize                    ,//(i)[2:0]
    input   [  1:0]                         axi4_0_arburst                   ,//(i)[1:0]
    input                                   axi4_0_arvalid                   ,//(i)
    output                                  axi4_0_arready                   ,//(o)

    // axi 1
    input   [  6:0]                         axi4_1_arid                      ,//(i)[6:0]
    input   [ 63:0]                         axi4_1_araddr                    ,//(i)[63:0]
    input   [  7:0]                         axi4_1_arlen                     ,//(i)[7:0]
    input   [  2:0]                         axi4_1_arsize                    ,//(i)[2:0]
    input   [  1:0]                         axi4_1_arburst                   ,//(i)[1:0]
    input                                   axi4_1_arvalid                   ,//(i)
    output                                  axi4_1_arready                   ,//(o)

    // axi 2
    input   [  6:0]                         axi4_2_arid                      ,//(i)[6:0]
    input   [ 63:0]                         axi4_2_araddr                    ,//(i)[63:0]
    input   [  7:0]                         axi4_2_arlen                     ,//(i)[7:0]
    input   [  2:0]                         axi4_2_arsize                    ,//(i)[2:0]
    input   [  1:0]                         axi4_2_arburst                   ,//(i)[1:0]
    input                                   axi4_2_arvalid                   ,//(i)
    output                                  axi4_2_arready                   ,//(o)

    // axi 3
    input   [  6:0]                         axi4_3_arid                      ,//(i)[6:0]
    input   [ 63:0]                         axi4_3_araddr                    ,//(i)[63:0]
    input   [  7:0]                         axi4_3_arlen                     ,//(i)[7:0]
    input   [  2:0]                         axi4_3_arsize                    ,//(i)[2:0]
    input   [  1:0]                         axi4_3_arburst                   ,//(i)[1:0]
    input                                   axi4_3_arvalid                   ,//(i)
    output                                  axi4_3_arready                   ,//(o)

    // ar arb result
    input                                   result_ar_fifo_rden                 ,//(i)
    output                                  result_ar_fifo_rready               ,//(o)
    output  [p_ar_fifo_width-1:0]           result_ar_fifo_dout                  //(o)
);
    //--------------------------------------------------------------------------
    // Internal	Parameter	Declare
    //--------------------------------------------------------------------------

    // localparam                              p_ar_idle                           =2'b00,
    //                                         p_ar_rr                             =2'b01,
    //                                         p_ar_wait                           =2'b10;

    // --------------------------------------------------------------------------
    // Internal  Signal	Declare
    // --------------------------------------------------------------------------

    wire                                    s_ar0_fifo_pfull                    ;
    reg                                     r_0ff_ar0_fifo_npfull               = 1'b0;
    reg                                     r_1ff_ar0_fifo_npfull               = 1'b0;
    reg                                     r_2ff_ar0_fifo_npfull               = 1'b0;
    reg                                     r_3ff_ar0_fifo_npfull               = 1'b0;/* synthesis preserve */
    reg                                     r_3ff_ar0_fifo_npfull_dup           = 1'b0;/* synthesis preserve */

    reg     [  6:0]                         r_0ff_axi4_0_arid                   =7'h0;
    reg     [ 63:0]                         r_0ff_axi4_0_araddr                 =64'h0;
    reg     [  7:0]                         r_0ff_axi4_0_arlen                  =8'h0;
    reg     [  2:0]                         r_0ff_axi4_0_arsize                 =3'd0;
    reg     [  1:0]                         r_0ff_axi4_0_arburst                =2'd0;
    reg                                     r_0ff_ar0_fifo_wren                 =1'b0;
    reg                                     r_1ff_ar0_fifo_wren                 =1'b0;
    reg     [p_ar_fifo_width-1:0]           r_1ff_ar0_fifo_wdata                = {p_ar_fifo_width{1'b0}};

    wire                                    s_ar1_fifo_pfull                    ;
    reg                                     r_0ff_ar1_fifo_npfull               = 1'b0;
    reg                                     r_1ff_ar1_fifo_npfull               = 1'b0;
    reg                                     r_2ff_ar1_fifo_npfull               = 1'b0;
    reg                                     r_3ff_ar1_fifo_npfull               = 1'b0;/* synthesis preserve */
    reg                                     r_3ff_ar1_fifo_npfull_dup           = 1'b0;/* synthesis preserve */

    reg     [  6:0]                         r_0ff_axi4_1_arid                   =7'h0;
    reg     [ 63:0]                         r_0ff_axi4_1_araddr                 =64'h0;
    reg     [  7:0]                         r_0ff_axi4_1_arlen                  =8'h0;
    reg     [  2:0]                         r_0ff_axi4_1_arsize                 =3'd0;
    reg     [  1:0]                         r_0ff_axi4_1_arburst                =2'd0;
    reg                                     r_0ff_ar1_fifo_wren                 =1'b0;
    reg                                     r_1ff_ar1_fifo_wren                 =1'b0;
    reg     [p_ar_fifo_width-1:0]           r_1ff_ar1_fifo_wdata                = {p_ar_fifo_width{1'b0}};

    wire                                    s_ar2_fifo_pfull                    ;
    reg                                     r_0ff_ar2_fifo_npfull               = 1'b0;
    reg                                     r_1ff_ar2_fifo_npfull               = 1'b0;
    reg                                     r_2ff_ar2_fifo_npfull               = 1'b0;
    reg                                     r_3ff_ar2_fifo_npfull               = 1'b0;/* synthesis preserve */
    reg                                     r_3ff_ar2_fifo_npfull_dup           = 1'b0;/* synthesis preserve */

    reg     [  6:0]                         r_0ff_axi4_2_arid                   =7'h0;
    reg     [ 63:0]                         r_0ff_axi4_2_araddr                 =64'h0;
    reg     [  7:0]                         r_0ff_axi4_2_arlen                  =8'h0;
    reg     [  2:0]                         r_0ff_axi4_2_arsize                 =3'd0;
    reg     [  1:0]                         r_0ff_axi4_2_arburst                =2'd0;
    reg                                     r_0ff_ar2_fifo_wren                 =1'b0;
    reg                                     r_1ff_ar2_fifo_wren                 =1'b0;
    reg     [p_ar_fifo_width-1:0]           r_1ff_ar2_fifo_wdata                = {p_ar_fifo_width{1'b0}};

    wire                                    s_ar3_fifo_pfull                    ;
    reg                                     r_0ff_ar3_fifo_npfull               = 1'b0;
    reg                                     r_1ff_ar3_fifo_npfull               = 1'b0;
    reg                                     r_2ff_ar3_fifo_npfull               = 1'b0;
    reg                                     r_3ff_ar3_fifo_npfull               = 1'b0;/* synthesis preserve */
    reg                                     r_3ff_ar3_fifo_npfull_dup           = 1'b0;/* synthesis preserve */

    reg     [  6:0]                         r_0ff_axi4_3_arid                   =7'h0;
    reg     [ 63:0]                         r_0ff_axi4_3_araddr                 =64'h0;
    reg     [  7:0]                         r_0ff_axi4_3_arlen                  =8'h0;
    reg     [  2:0]                         r_0ff_axi4_3_arsize                 =3'd0;
    reg     [  1:0]                         r_0ff_axi4_3_arburst                =2'd0;
    reg                                     r_0ff_ar3_fifo_wren                 =1'b0;
    reg                                     r_1ff_ar3_fifo_wren                 =1'b0;
    reg     [p_ar_fifo_width-1:0]           r_1ff_ar3_fifo_wdata                = {p_ar_fifo_width{1'b0}};

    wire    [p_axi4_num-1:0]                s_ar_fifo_empty                     ;
    reg     [p_axi4_num-1:0]                r_0ff_ar_fifo_empty                 = {p_axi4_num{1'b0}};

    reg     [1:0]                           r_fsm_ar                            ;
    wire    [p_axi4_num-1:0]                s_ar_grant                          ;
    reg     [p_axi4_num-1:0]                r_ar_mux_sel                        = {p_axi4_num{1'b0}};
    wire                                    s_ar_rr_fifo_pfull                  ;
    reg                                     r_0ff_ar_rr_fifo_npfull             = 1'b0;
    reg                                     r_1ff_ar_rr_fifo_npfull             = 1'b0;
    reg     [1:0]                           r_ar_rr_cnt                         = 2'b0;

    reg                                     r_udp_ar_rr                         = 1'b0;
    reg                                     r_fifo_ar_rr_wren                   = 1'b0 ;
    reg     [p_ar_fifo_width-1:0]           r_fifo_ar_rr_wdata                  = {p_ar_fifo_width{1'b0}};

    wire    [p_ar_fifo_width-1:0]           s_ar0_fifo_rdata                    ;
    wire    [p_ar_fifo_width-1:0]           s_ar1_fifo_rdata                    ;
    wire    [p_ar_fifo_width-1:0]           s_ar2_fifo_rdata                    ;
    wire    [p_ar_fifo_width-1:0]           s_ar3_fifo_rdata                    ;

    reg     [3:0]                           r_ar_rr_num                         ;

    reg                                     r_1ff_ar_rr_fifo_npfull_dup0        = 1'b0;/* synthesis preserve */
    reg                                     r_1ff_ar_rr_fifo_npfull_dup1        = 1'b0;/* synthesis preserve */
    reg                                     r_1ff_ar_rr_fifo_npfull_dup2        = 1'b0;/* synthesis preserve */
    reg                                     r_1ff_ar_rr_fifo_npfull_dup3        = 1'b0;/* synthesis preserve */

    reg                                     r_0ff_ar0_fifo_rden                 = 1'b0;
    reg                                     r_0ff_ar1_fifo_rden                 = 1'b0;
    reg                                     r_0ff_ar2_fifo_rden                 = 1'b0;
    reg                                     r_0ff_ar3_fifo_rden                 = 1'b0;

    reg     [p_ar_fifo_width-1:0]           r_0ff_ar0_fifo_rdat                 ={p_ar_fifo_width{1'b0}};
    reg     [p_ar_fifo_width-1:0]           r_0ff_ar1_fifo_rdat                 ={p_ar_fifo_width{1'b0}};
    reg     [p_ar_fifo_width-1:0]           r_0ff_ar2_fifo_rdat                 ={p_ar_fifo_width{1'b0}};
    reg     [p_ar_fifo_width-1:0]           r_0ff_ar3_fifo_rdat                 ={p_ar_fifo_width{1'b0}};
// =============================================================================
// RTL Body
// =============================================================================

    // --------------------------------------------------------------------------
    // ar fifo 0
    // --------------------------------------------------------------------------

    always @( posedge axi4_clk ) begin
        r_0ff_ar0_fifo_npfull       <= ~s_ar0_fifo_pfull ;
        r_1ff_ar0_fifo_npfull       <= r_0ff_ar0_fifo_npfull ;
        r_2ff_ar0_fifo_npfull       <= r_1ff_ar0_fifo_npfull ;
        r_3ff_ar0_fifo_npfull       <= r_2ff_ar0_fifo_npfull ;
        r_3ff_ar0_fifo_npfull_dup   <= r_2ff_ar0_fifo_npfull ;
    end

    assign  axi4_0_arready                  = r_3ff_ar0_fifo_npfull             ;

    // latch data
    always @( posedge axi4_clk ) begin
        r_0ff_axi4_0_arid       <= axi4_0_arid      ;
        r_0ff_axi4_0_araddr     <= axi4_0_araddr    ;
        r_0ff_axi4_0_arlen      <= axi4_0_arlen     ;
        r_0ff_axi4_0_arsize     <= axi4_0_arsize    ;
        r_0ff_axi4_0_arburst    <= axi4_0_arburst   ;

        r_0ff_ar0_fifo_wren     <= r_3ff_ar0_fifo_npfull_dup & axi4_0_arvalid ;
        r_1ff_ar0_fifo_wren     <= r_0ff_ar0_fifo_wren ;
    end

    // latch data
    generate
        if ( p_axi4_channel == 4 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar0_fifo_wdata <= {r_0ff_axi4_0_arid,r_0ff_axi4_0_arlen,r_0ff_axi4_0_araddr[45:2]};
            end

        end else if ( p_axi4_channel == 8 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar0_fifo_wdata <= {r_0ff_axi4_0_arid,r_0ff_axi4_0_arlen,r_0ff_axi4_0_araddr[46:3]};
            end

        end else if ( p_axi4_channel == 16 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar0_fifo_wdata <= {r_0ff_axi4_0_arid,r_0ff_axi4_0_arlen,r_0ff_axi4_0_araddr[47:4]};
            end

        end else if ( p_axi4_channel == 32 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar0_fifo_wdata <= {r_0ff_axi4_0_arid,r_0ff_axi4_0_arlen,1'b0,r_0ff_axi4_0_araddr[47:5]};
            end

        end else if ( p_axi4_channel == 64 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar0_fifo_wdata <= {r_0ff_axi4_0_arid,r_0ff_axi4_0_arlen,2'b0,r_0ff_axi4_0_araddr[47:6]};
            end

        end

    endgenerate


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
    ) u_fifo_ar0(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_1ff_ar0_fifo_wren               ), // (i)
        .wdat                               ( r_1ff_ar0_fifo_wdata              ), // (i)
        .rden                               ( s_ar0_fifo_rden                   ), // (i)
        .rdat                               ( s_ar0_fifo_rdata                  ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_ar0_fifo_pfull                  ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_ar_fifo_empty[0]                )  // (o) not empty latency is 2 clock
    );

    // --------------------------------------------------------------------------
    // ar fifo 1
    // --------------------------------------------------------------------------

     always @( posedge axi4_clk ) begin
        r_0ff_ar1_fifo_npfull       <= ~s_ar1_fifo_pfull ;
        r_1ff_ar1_fifo_npfull       <= r_0ff_ar1_fifo_npfull ;
        r_2ff_ar1_fifo_npfull       <= r_1ff_ar1_fifo_npfull ;
        r_3ff_ar1_fifo_npfull       <= r_2ff_ar1_fifo_npfull ;
        r_3ff_ar1_fifo_npfull_dup   <= r_2ff_ar1_fifo_npfull ;
    end

    assign  axi4_1_arready                  = r_3ff_ar1_fifo_npfull             ;

    // latch data
    always @( posedge axi4_clk ) begin
        r_0ff_axi4_1_arid       <= axi4_1_arid      ;
        r_0ff_axi4_1_araddr     <= axi4_1_araddr    ;
        r_0ff_axi4_1_arlen      <= axi4_1_arlen     ;
        r_0ff_axi4_1_arsize     <= axi4_1_arsize    ;
        r_0ff_axi4_1_arburst    <= axi4_1_arburst   ;

        r_0ff_ar1_fifo_wren     <= r_3ff_ar1_fifo_npfull_dup & axi4_1_arvalid ;
        r_1ff_ar1_fifo_wren     <= r_0ff_ar1_fifo_wren ;
    end

    // latch data
    generate
        if ( p_axi4_channel == 4 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar1_fifo_wdata <= {r_0ff_axi4_1_arid,r_0ff_axi4_1_arlen,r_0ff_axi4_1_araddr[45:2]};
            end

        end else if ( p_axi4_channel == 8 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar1_fifo_wdata <= {r_0ff_axi4_1_arid,r_0ff_axi4_1_arlen,r_0ff_axi4_1_araddr[46:3]};
            end

        end else if ( p_axi4_channel == 16 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar1_fifo_wdata <= {r_0ff_axi4_1_arid,r_0ff_axi4_1_arlen,r_0ff_axi4_1_araddr[47:4]};
            end

        end else if ( p_axi4_channel == 32 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar1_fifo_wdata <= {r_0ff_axi4_1_arid,r_0ff_axi4_1_arlen,1'b0,r_0ff_axi4_1_araddr[47:5]};
            end

        end else if ( p_axi4_channel == 64 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar1_fifo_wdata <= {r_0ff_axi4_1_arid,r_0ff_axi4_1_arlen,2'b0,r_0ff_axi4_1_araddr[47:6]};
            end
        end

    endgenerate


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
    ) u_fifo_ar1(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_1ff_ar1_fifo_wren               ), // (i)
        .wdat                               ( r_1ff_ar1_fifo_wdata              ), // (i)
        .rden                               ( s_ar1_fifo_rden                   ), // (i)
        .rdat                               ( s_ar1_fifo_rdata                  ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_ar1_fifo_pfull                  ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               (  s_ar_fifo_empty[1]               )  // (o) not empty latency is 2 clock
    );

    // --------------------------------------------------------------------------
    // ar fifo 2
    // --------------------------------------------------------------------------

     always @( posedge axi4_clk ) begin
        r_0ff_ar2_fifo_npfull       <= ~s_ar2_fifo_pfull ;
        r_1ff_ar2_fifo_npfull       <= r_0ff_ar2_fifo_npfull ;
        r_2ff_ar2_fifo_npfull       <= r_1ff_ar2_fifo_npfull ;
        r_3ff_ar2_fifo_npfull       <= r_2ff_ar2_fifo_npfull ;
        r_3ff_ar2_fifo_npfull_dup   <= r_2ff_ar2_fifo_npfull ;
    end

    assign  axi4_2_arready                  = r_3ff_ar2_fifo_npfull             ;

    // latch data
    always @( posedge axi4_clk ) begin
        r_0ff_axi4_2_arid       <= axi4_2_arid      ;
        r_0ff_axi4_2_araddr     <= axi4_2_araddr    ;
        r_0ff_axi4_2_arlen      <= axi4_2_arlen     ;
        r_0ff_axi4_2_arsize     <= axi4_2_arsize    ;
        r_0ff_axi4_2_arburst    <= axi4_2_arburst   ;

        r_0ff_ar2_fifo_wren     <= r_3ff_ar2_fifo_npfull_dup & axi4_2_arvalid ;
        r_1ff_ar2_fifo_wren     <= r_0ff_ar2_fifo_wren ;
    end

    // latch data
    generate
        if ( p_axi4_channel == 4 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar2_fifo_wdata <= {r_0ff_axi4_2_arid,r_0ff_axi4_2_arlen,r_0ff_axi4_2_araddr[45:2]};
            end

        end else if ( p_axi4_channel == 8 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar2_fifo_wdata <= {r_0ff_axi4_2_arid,r_0ff_axi4_2_arlen,r_0ff_axi4_2_araddr[46:3]};
            end

        end else if ( p_axi4_channel == 16 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar2_fifo_wdata <= {r_0ff_axi4_2_arid,r_0ff_axi4_2_arlen,r_0ff_axi4_2_araddr[47:4]};
            end

        end else if ( p_axi4_channel == 32 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar2_fifo_wdata <= {r_0ff_axi4_2_arid,r_0ff_axi4_2_arlen,1'b0,r_0ff_axi4_2_araddr[47:5]};
            end

        end else if ( p_axi4_channel == 64 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar2_fifo_wdata <= {r_0ff_axi4_2_arid,r_0ff_axi4_2_arlen,2'b0,r_0ff_axi4_2_araddr[47:6]};
            end

        end

    endgenerate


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
    ) u_fifo_ar2(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_1ff_ar2_fifo_wren               ), // (i)
        .wdat                               ( r_1ff_ar2_fifo_wdata              ), // (i)
        .rden                               ( s_ar2_fifo_rden                   ), // (i)
        .rdat                               ( s_ar2_fifo_rdata                  ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_ar2_fifo_pfull                  ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               (  s_ar_fifo_empty[2]               )  // (o) not empty latency is 2 clock
    );

    // --------------------------------------------------------------------------
    // ar fifo 3
    // --------------------------------------------------------------------------

     always @( posedge axi4_clk ) begin
        r_0ff_ar3_fifo_npfull       <= ~s_ar3_fifo_pfull ;
        r_1ff_ar3_fifo_npfull       <= r_0ff_ar3_fifo_npfull ;
        r_2ff_ar3_fifo_npfull       <= r_1ff_ar3_fifo_npfull ;
        r_3ff_ar3_fifo_npfull       <= r_2ff_ar3_fifo_npfull ;
        r_3ff_ar3_fifo_npfull_dup   <= r_2ff_ar3_fifo_npfull ;
    end

    assign  axi4_3_arready                  = r_3ff_ar3_fifo_npfull             ;

    // latch data
    always @( posedge axi4_clk ) begin
        r_0ff_axi4_3_arid       <= axi4_3_arid      ;
        r_0ff_axi4_3_araddr     <= axi4_3_araddr    ;
        r_0ff_axi4_3_arlen      <= axi4_3_arlen     ;
        r_0ff_axi4_3_arsize     <= axi4_3_arsize    ;
        r_0ff_axi4_3_arburst    <= axi4_3_arburst   ;

        r_0ff_ar3_fifo_wren     <= r_3ff_ar3_fifo_npfull_dup & axi4_3_arvalid ;
        r_1ff_ar3_fifo_wren     <= r_0ff_ar3_fifo_wren ;
    end

    // for channel sel
    generate
        if ( p_axi4_channel == 4 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar3_fifo_wdata <= {r_0ff_axi4_3_arid,r_0ff_axi4_3_arlen,r_0ff_axi4_3_araddr[45:2]};
            end

        end else if ( p_axi4_channel == 8 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar3_fifo_wdata <= {r_0ff_axi4_3_arid,r_0ff_axi4_3_arlen,r_0ff_axi4_3_araddr[46:3]};
            end

        end else if ( p_axi4_channel == 16 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar3_fifo_wdata <= {r_0ff_axi4_3_arid,r_0ff_axi4_3_arlen,r_0ff_axi4_3_araddr[47:4]};
            end

        end else if ( p_axi4_channel == 32 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar3_fifo_wdata <= {r_0ff_axi4_3_arid,r_0ff_axi4_3_arlen,1'b0,r_0ff_axi4_3_araddr[47:5]};
            end

        end else if ( p_axi4_channel == 64 ) begin

            always @( posedge axi4_clk ) begin
                r_1ff_ar3_fifo_wdata <= {r_0ff_axi4_3_arid,r_0ff_axi4_3_arlen,2'b0,r_0ff_axi4_3_araddr[47:6]};
            end
        end

    endgenerate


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
    ) u_fifo_ar3(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_1ff_ar3_fifo_wren               ), // (i)
        .wdat                               ( r_1ff_ar3_fifo_wdata              ), // (i)
        .rden                               ( s_ar3_fifo_rden                   ), // (i)
        .rdat                               ( s_ar3_fifo_rdata                  ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_ar3_fifo_pfull                  ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_ar_fifo_empty[3]                )  // (o) not empty latency is 2 clock
    );

    // --------------------------------------------------------------------------
    // ar signal  rr
    // --------------------------------------------------------------------------

    always @( posedge axi4_clk or negedge axi4_arestn ) begin
        if ( axi4_arestn == 1'b0  ) begin
            r_ar_rr_num <= 4'b0001 ;
        end else begin
            if ( r_1ff_ar_rr_fifo_npfull ) begin // must npfull do rr otherwise arbit not normall
                r_ar_rr_num <= {r_ar_rr_num[2:0],r_ar_rr_num[3]};
            end
        end
    end

    assign  s_ar0_fifo_rden                 = r_1ff_ar_rr_fifo_npfull_dup0 & r_ar_rr_num[0] & ~s_ar_fifo_empty[0];
    assign  s_ar1_fifo_rden                 = r_1ff_ar_rr_fifo_npfull_dup1 & r_ar_rr_num[1] & ~s_ar_fifo_empty[1];
    assign  s_ar2_fifo_rden                 = r_1ff_ar_rr_fifo_npfull_dup2 & r_ar_rr_num[2] & ~s_ar_fifo_empty[2];
    assign  s_ar3_fifo_rden                 = r_1ff_ar_rr_fifo_npfull_dup3 & r_ar_rr_num[3] & ~s_ar_fifo_empty[3];

    always @( posedge axi4_clk ) begin
        r_0ff_ar_rr_fifo_npfull      <= ~s_ar_rr_fifo_pfull ;
        r_1ff_ar_rr_fifo_npfull      <= r_0ff_ar_rr_fifo_npfull ;
        r_1ff_ar_rr_fifo_npfull_dup0 <= r_0ff_ar_rr_fifo_npfull ;
        r_1ff_ar_rr_fifo_npfull_dup1 <= r_0ff_ar_rr_fifo_npfull ;
        r_1ff_ar_rr_fifo_npfull_dup2 <= r_0ff_ar_rr_fifo_npfull ;
        r_1ff_ar_rr_fifo_npfull_dup3 <= r_0ff_ar_rr_fifo_npfull ;
    end

    always @( posedge axi4_clk ) begin
        r_0ff_ar0_fifo_rden <= s_ar0_fifo_rden ;
        r_0ff_ar1_fifo_rden <= s_ar1_fifo_rden ;
        r_0ff_ar2_fifo_rden <= s_ar2_fifo_rden ;
        r_0ff_ar3_fifo_rden <= s_ar3_fifo_rden ;

        r_0ff_ar0_fifo_rdat <= s_ar0_fifo_rdata;
        r_0ff_ar1_fifo_rdat <= s_ar1_fifo_rdata;
        r_0ff_ar2_fifo_rdat <= s_ar2_fifo_rdata;
        r_0ff_ar3_fifo_rdat <= s_ar3_fifo_rdata;
    end

    always @( posedge  axi4_clk ) begin
        r_fifo_ar_rr_wren <= r_0ff_ar0_fifo_rden | r_0ff_ar1_fifo_rden | r_0ff_ar2_fifo_rden | r_0ff_ar3_fifo_rden ;
    end

    always @( posedge  axi4_clk ) begin
        if ( r_0ff_ar0_fifo_rden == 1'b1 ) begin
            r_fifo_ar_rr_wdata <= r_0ff_ar0_fifo_rdat ;
        end else if ( r_0ff_ar1_fifo_rden == 1'b1  ) begin
            r_fifo_ar_rr_wdata <= r_0ff_ar1_fifo_rdat ;
        end else if ( r_0ff_ar2_fifo_rden == 1'b1  ) begin
            r_fifo_ar_rr_wdata <= r_0ff_ar2_fifo_rdat ;
        end else if ( r_0ff_ar3_fifo_rden == 1'b1  ) begin
            r_fifo_ar_rr_wdata <= r_0ff_ar3_fifo_rdat ;
        end
    end

    //[56:50]   : id[6:0]
    //[49:44]   : len[7:2]
    //[43:00]   : addr[47:4]
    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        // .p_output_reg_en                    ( 1                                 ),
        // .p_pipe_type                        ( 2                                 ),

        .p_width                            ( p_ar_fifo_width                   ),
        .p_depth                            ( p_ar_fifo_depth                   ),
        .p_pfull_thr                        ( p_ar_fifo_pfull_thr               ),
        .p_rd_latency                       ( 0                                 )
    ) u_fifo_ar_rr(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_fifo_ar_rr_wren                 ), // (i)
        .wdat                               ( r_fifo_ar_rr_wdata                ), // (i)
        .rden                               ( result_ar_fifo_rden               ), // (i)
        .rdat                               ( result_ar_fifo_dout               ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_ar_rr_fifo_pfull                ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_ar_rr_fifo_empty                )  // (o) not empty latency is 2 clock
    );

    assign  result_ar_fifo_rready           =~s_ar_rr_fifo_empty                ;

endmodule