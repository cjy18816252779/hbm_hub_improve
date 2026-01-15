// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_axi_r.v
// Module           :   hbm_hub_axi_r
// Function         :   hbm_hub_axi_r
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
module hbm_hub_axi_r #(
    parameter                               p_axi_num                           = 4                 ,
    parameter                               p_axi4_channel                      = 16                ,
    parameter                               p_hbm_channel_width                 = 256               ,
    parameter                               p_rd_fifo_width                     = 256+1+7+2 +2      ,
    parameter                               p_rd_fifo_depth                     = 256                ,
    parameter                               p_rd_fifo_pfull_thr                 = p_rd_fifo_depth -16
)(
    input                                   axi4_clk                            ,//(i)
    input                                   axi4_arestn                         ,//(i)
    // rr result
    input                                   rd_lab_vld                          ,//(i)
    input   [3+7:0]                         rd_lab                              ,//(i)
    output                                  rd_lab_fifo_wready                  ,//(o)

    input   [  6:0]                         s0_noc_axi4_rid                     ,//(i)[6:0]
    input   [p_hbm_channel_width-1:0]       s0_noc_axi4_rdata                   ,//(i)[255:0]
    input   [  1:0]                         s0_noc_axi4_rresp                   ,//(i)[1:0]
    input                                   s0_noc_axi4_rlast                   ,//(i)
    input   [  7:0]                         s0_noc_axi4_ruser                   ,//(i)[7:0]
    input                                   s0_noc_axi4_rvalid                  ,//(i)
    output                                  s0_noc_axi4_rready                  ,//(o)
    // rd data
    output                                  rd_fifo_0_rready                    ,//(o)
    output  [p_rd_fifo_width-1:0]           rd_fifo_0_dout                      ,//(o)
    input                                   rd_fifo_0_rden                      ,//(i)

    output                                  rd_fifo_1_rready                    ,//(o)
    output  [p_rd_fifo_width-1:0]           rd_fifo_1_dout                      ,//(o)
    input                                   rd_fifo_1_rden                      ,//(i)

    output                                  rd_fifo_2_rready                    ,//(o)
    output  [p_rd_fifo_width-1:0]           rd_fifo_2_dout                      ,//(o)
    input                                   rd_fifo_2_rden                      ,//(i)

    output                                  rd_fifo_3_rready                    ,//(o)
    output  [p_rd_fifo_width-1:0]           rd_fifo_3_dout                      ,//(o)
    input                                   rd_fifo_3_rden                       //(i)
);
    //--------------------------------------------------------------------------
    // Internal	Parameter	Declare
    //--------------------------------------------------------------------------
    // localparam                              p_idle                              = 4'b0000 ,
    //                                         p_ar                                = 4'b0001 ,
    //                                         p_rd                                = 4'b0010 ,
    //                                         p_wait0                             = 4'b0100 ,
    //                                         p_wait1                             = 4'b1000;
    localparam                              p_wrstb_wid                         = p_axi4_channel ==  4 ? 1 :
                                                                                  p_axi4_channel ==  8 ? 1 :
                                                                                  p_axi4_channel == 16 ? 2 :
                                                                                  p_axi4_channel == 32 ? 3 :
                                                                                  p_axi4_channel == 64 ? 4 : 2 ;

    // --------------------------------------------------------------------------
    // Internal  Signal	Declare
    // --------------------------------------------------------------------------
    wire                                    s_lab_fifo_pful                     ;
    reg                                     r_0ff_lab_fifo_npful                = 1'b0;
    reg                                     r_1ff_lab_fifo_npful                = 1'b0;
    reg                                     r_2ff_lab_fifo_npful                = 1'b0;

    reg                                     r_lab_fifo_wren                     = 1'b0;
    reg     [3+7:0]                         r_lab_fifo_wdata                    = 4'b0 ;

    wire                                    s_rd_fifo_0_pfull                   ;
    wire                                    s_rd_fifo_1_pfull                   ;
    wire                                    s_rd_fifo_2_pfull                   ;
    wire                                    s_rd_fifo_3_pfull                   ;

    reg                                     r_0ff_rd_fifo_0_npfull              =1'b0;
    reg                                     r_1ff_rd_fifo_0_npfull              =1'b0;
    reg                                     r_2ff_rd_fifo_0_npfull              =1'b0;
    reg                                     r_3ff_rd_fifo_0_npfull              =1'b0;/*synthesis noprune*/
    reg                                     r_3ff_rd_fifo_0_npfull_dup0         =1'b0;/* synthesis preserve */

    reg                                     r_0ff_rd_fifo_1_npfull              =1'b0;
    reg                                     r_1ff_rd_fifo_1_npfull              =1'b0;
    reg                                     r_2ff_rd_fifo_1_npfull              =1'b0;
    reg                                     r_3ff_rd_fifo_1_npfull              =1'b0;/*synthesis noprune*/
    reg                                     r_3ff_rd_fifo_1_npfull_dup0         =1'b0;/* synthesis preserve */

    reg                                     r_0ff_rd_fifo_2_npfull              =1'b0;
    reg                                     r_1ff_rd_fifo_2_npfull              =1'b0;
    reg                                     r_2ff_rd_fifo_2_npfull              =1'b0;
    reg                                     r_3ff_rd_fifo_2_npfull              =1'b0;/*synthesis noprune*/
    reg                                     r_3ff_rd_fifo_2_npfull_dup0         =1'b0;/* synthesis preserve */

    reg                                     r_0ff_rd_fifo_3_npfull              =1'b0;
    reg                                     r_1ff_rd_fifo_3_npfull              =1'b0;
    reg                                     r_2ff_rd_fifo_3_npfull              =1'b0;
    reg                                     r_3ff_rd_fifo_3_npfull              =1'b0;/*synthesis noprune*/
    reg                                     r_3ff_rd_fifo_3_npfull_dup0         =1'b0;/* synthesis preserve */

    reg     [3+7:0]                         r_0ff_s0_noc_axi4_rid               = 11'h0;//(i)[6:0]
    reg     [p_hbm_channel_width-1:0]       r_0ff_s0_noc_axi4_rdata             = {p_hbm_channel_width{1'b0}};//(i)[255:0]
    reg     [  1:0]                         r_0ff_s0_noc_axi4_rresp             = 2'b0;//(i)[1:0]
    reg                                     r_0ff_s0_noc_axi4_rlast             = 1'b0;//(i)
    reg     [  7:0]                         r_0ff_s0_noc_axi4_ruser             = 8'h0;//(i)[7:0]

    reg     [3+7:0]                         r_1ff_s0_noc_axi4_rid               = 11'h0;//(i)[6:0]
    reg     [p_hbm_channel_width-1:0]       r_1ff_s0_noc_axi4_rdata             = {p_hbm_channel_width{1'b0}};//(i)[255:0]
    reg     [  1:0]                         r_1ff_s0_noc_axi4_rresp             = 2'b0;//(i)[1:0]
    reg                                     r_1ff_s0_noc_axi4_rlast             = 1'b0;//(i)
    reg     [  7:0]                         r_1ff_s0_noc_axi4_ruser             = 8'h0;//(i)[7:0]

    reg     [3+7:0]                         r_2ff_s0_noc_axi4_rid               = 11'h0;//(i)[6:0]
    reg     [p_hbm_channel_width-1:0]       r_2ff_s0_noc_axi4_rdata             = {p_hbm_channel_width{1'b0}};//(i)[255:0]
    reg     [  1:0]                         r_2ff_s0_noc_axi4_rresp             = 2'b0;//(i)[1:0]
    reg                                     r_2ff_s0_noc_axi4_rlast             = 1'b0;//(i)
    reg     [  7:0]                         r_2ff_s0_noc_axi4_ruser             = 8'h0;//(i)[7:0]

    reg     [p_wrstb_wid-1:0]               r_2ff_wrstb                         = {p_wrstb_wid{1'b0}};

    wire    [10:0]                          s_lab_fifo_dout                     ;
    reg     [p_rd_fifo_width-1:0]           r_3ff_rd_fifo_wdata                 = {p_rd_fifo_width{1'b0}};
    reg     [p_rd_fifo_width-1:0]           r_4ff_rd_fifo_wdata                 = {p_rd_fifo_width{1'b0}};
    // reg                                     r_1ff_lab_fifo_rden0                = 1'b0;
    // reg                                     r_1ff_lab_fifo_rden1                = 1'b0;
    // reg                                     r_1ff_lab_fifo_rden2                = 1'b0;
    // reg                                     r_1ff_lab_fifo_rden3                = 1'b0;
    wire                                    s_1ff_lab_fifo_rden                 ;

    reg                                     r_0ff_rd_fifo_0_wren                =1'b0;
    reg                                     r_1ff_rd_fifo_0_wren                =1'b0;
    reg                                     r_2ff_rd_fifo_0_wren                =1'b0;
    reg                                     r_3ff_rd_fifo_0_wren                =1'b0;
    reg                                     r_4ff_rd_fifo_0_wren                =1'b0;

    // reg     [p_rd_fifo_width-1:0]           r_4ff_rd_fifo_0_wdata               = {p_rd_fifo_width{1'b0}};
    // reg     [p_rd_fifo_width-1:0]           r_4ff_rd_fifo_1_wdata               = {p_rd_fifo_width{1'b0}};
    // reg     [p_rd_fifo_width-1:0]           r_4ff_rd_fifo_2_wdata               = {p_rd_fifo_width{1'b0}};
    // reg     [p_rd_fifo_width-1:0]           r_4ff_rd_fifo_3_wdata               = {p_rd_fifo_width{1'b0}};

    reg                                     r_0ff_rd_fifo_1_wren                =1'b0;
    reg                                     r_1ff_rd_fifo_1_wren                =1'b0;
    reg                                     r_2ff_rd_fifo_1_wren                =1'b0;
    reg                                     r_3ff_rd_fifo_1_wren                =1'b0;
    reg                                     r_4ff_rd_fifo_1_wren                =1'b0;

    reg                                     r_0ff_rd_fifo_2_wren                =1'b0;
    reg                                     r_1ff_rd_fifo_2_wren                =1'b0;
    reg                                     r_2ff_rd_fifo_2_wren                =1'b0;
    reg                                     r_3ff_rd_fifo_2_wren                =1'b0;
    reg                                     r_4ff_rd_fifo_2_wren                =1'b0;

    reg                                     r_0ff_rd_fifo_3_wren                =1'b0;
    reg                                     r_1ff_rd_fifo_3_wren                =1'b0;
    reg                                     r_2ff_rd_fifo_3_wren                =1'b0;
    reg                                     r_3ff_rd_fifo_3_wren                =1'b0;
    reg                                     r_4ff_rd_fifo_3_wren                =1'b0;

    wire                                    s_rd_fifo_0_empty                   ;
    wire                                    s_rd_fifo_1_empty                   ;
    wire                                    s_rd_fifo_2_empty                   ;
    wire                                    s_rd_fifo_3_empty                   ;

    wire                                    s_lab_fifo_empty                    ;

// =============================================================================
// RTL Body
// =============================================================================

    // --------------------------------------------------------------------------
    // lab rec
    // --------------------------------------------------------------------------
    always @( posedge axi4_clk ) begin
        r_0ff_lab_fifo_npful <= ~s_lab_fifo_pful ;
        r_1ff_lab_fifo_npful <= r_0ff_lab_fifo_npful ;
        r_2ff_lab_fifo_npful <= r_1ff_lab_fifo_npful ;
    end

    assign  rd_lab_fifo_wready              = r_2ff_lab_fifo_npful              ;

    always @( posedge axi4_clk ) begin
        r_lab_fifo_wren     <= rd_lab_vld ;
        r_lab_fifo_wdata    <= rd_lab ;
    end

    //[10  :4]: id
    //[ 3  :0]: wrstb
    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        // .p_output_reg_en                    ( 1                                 ),
        // .p_pipe_type                        ( 2                                 ),

        .p_width                            ( 11                                ),//4 + 7
        .p_depth                            ( 128                               ),
        .p_pfull_thr                        ( 128-20                            ),//32-26 yes
        .p_rd_latency                       ( 0                                 )
    ) u_fifo_lab(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_lab_fifo_wren                   ), // (i)
        .wdat                               ( r_lab_fifo_wdata                  ), // (i)
        .rden                               ( s_1ff_lab_fifo_rden               ), // (i)
        .rdat                               ( s_lab_fifo_dout                   ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_lab_fifo_pful                   ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_lab_fifo_empty                  )  // (o) not empty latency is 2 clock
    );

    // assign  s_1ff_lab_fifo_rden             = r_1ff_lab_fifo_rden0 | r_1ff_lab_fifo_rden1 | r_1ff_lab_fifo_rden2 | r_1ff_lab_fifo_rden3 ;

    assign  s_1ff_lab_fifo_rden             = s0_noc_axi4_rready & s0_noc_axi4_rvalid & s0_noc_axi4_rlast ;


    // noc rd ready
    // assign  s0_noc_axi4_rready              = s0_noc_axi4_rvalid == 1'b1   ? ( s0_noc_axi4_rid[6:5] == 2'd0  ? r_3ff_rd_fifo_0_npfull :
    //                                                                            s0_noc_axi4_rid[6:5] == 2'd1  ? r_3ff_rd_fifo_1_npfull :
    //                                                                            s0_noc_axi4_rid[6:5] == 2'd2  ? r_3ff_rd_fifo_2_npfull :
    //                                                                            s0_noc_axi4_rid[6:5] == 2'd3  ? r_3ff_rd_fifo_3_npfull : 1'b0 ) : 1'b0;

    // one channel rd speed low may infect other channels speed
    assign  s0_noc_axi4_rready              = r_3ff_rd_fifo_0_npfull & r_3ff_rd_fifo_1_npfull & r_3ff_rd_fifo_2_npfull & r_3ff_rd_fifo_3_npfull & ~s_lab_fifo_empty;


    // --------------------------------------------------------------------------
    // wdata
    // --------------------------------------------------------------------------

    always @( posedge axi4_clk  ) begin
        r_0ff_s0_noc_axi4_rid    <= s_lab_fifo_dout     ;
        r_0ff_s0_noc_axi4_rdata  <= s0_noc_axi4_rdata ;
        r_0ff_s0_noc_axi4_rresp  <= s0_noc_axi4_rresp ;
        r_0ff_s0_noc_axi4_rlast  <= s0_noc_axi4_rlast ;
        r_0ff_s0_noc_axi4_ruser  <= s0_noc_axi4_ruser ;

        r_1ff_s0_noc_axi4_rid    <= r_0ff_s0_noc_axi4_rlast ?  r_0ff_s0_noc_axi4_rid : {r_0ff_s0_noc_axi4_rid[10:4],4'b1111}  ;//if last
        r_1ff_s0_noc_axi4_rdata  <= r_0ff_s0_noc_axi4_rdata ;
        r_1ff_s0_noc_axi4_rresp  <= r_0ff_s0_noc_axi4_rresp ;
        r_1ff_s0_noc_axi4_rlast  <= r_0ff_s0_noc_axi4_rlast ;
        r_1ff_s0_noc_axi4_ruser  <= r_0ff_s0_noc_axi4_ruser ;

        r_2ff_s0_noc_axi4_rid    <= r_1ff_s0_noc_axi4_rid   ;
        r_2ff_s0_noc_axi4_rdata  <= r_1ff_s0_noc_axi4_rdata ;
        r_2ff_s0_noc_axi4_rresp  <= r_1ff_s0_noc_axi4_rresp ;
        r_2ff_s0_noc_axi4_rlast  <= r_1ff_s0_noc_axi4_rlast ;
        r_2ff_s0_noc_axi4_ruser  <= r_1ff_s0_noc_axi4_ruser ;
    end

    generate
        if ( p_axi4_channel ==  4 ) begin

            always @( posedge axi4_clk  ) begin
                r_3ff_rd_fifo_wdata <= {r_2ff_s0_noc_axi4_rlast,r_2ff_s0_noc_axi4_rresp,r_2ff_s0_noc_axi4_rid[0],r_2ff_s0_noc_axi4_rid[10:4],r_2ff_s0_noc_axi4_rdata};
            end

        end else if ( p_axi4_channel == 8 ) begin

            always @( posedge axi4_clk  ) begin
                r_3ff_rd_fifo_wdata <= {r_2ff_s0_noc_axi4_rlast,r_2ff_s0_noc_axi4_rresp,r_2ff_s0_noc_axi4_rid[0],r_2ff_s0_noc_axi4_rid[10:4],r_2ff_s0_noc_axi4_rdata};
            end

        end else if (  p_axi4_channel == 16 ) begin

            always @( posedge axi4_clk  ) begin
                r_3ff_rd_fifo_wdata <= {r_2ff_s0_noc_axi4_rlast,r_2ff_s0_noc_axi4_rresp,r_2ff_s0_noc_axi4_rid[1:0],r_2ff_s0_noc_axi4_rid[10:4],r_2ff_s0_noc_axi4_rdata};
            end

        end else if ( p_axi4_channel == 32 ) begin

            always @( posedge axi4_clk  ) begin
                r_3ff_rd_fifo_wdata <= {r_2ff_s0_noc_axi4_rlast,r_2ff_s0_noc_axi4_rresp,r_2ff_s0_noc_axi4_rid[2:0],r_2ff_s0_noc_axi4_rid[10:4],r_2ff_s0_noc_axi4_rdata};
            end

        end else if ( p_axi4_channel == 64 ) begin

            always @( posedge axi4_clk  ) begin
                r_3ff_rd_fifo_wdata <= {r_2ff_s0_noc_axi4_rlast,r_2ff_s0_noc_axi4_rresp,r_2ff_s0_noc_axi4_rid[3:0],r_2ff_s0_noc_axi4_rid[10:4],r_2ff_s0_noc_axi4_rdata};
            end

        end

    endgenerate

    always @( posedge axi4_clk  ) begin                                                               // lab indicate byte enable
        // r_3ff_rd_fifo_wdata <= {r_2ff_s0_noc_axi4_rlast,r_2ff_s0_noc_axi4_rresp, p_axi4_channel ==  4 ?  r_2ff_s0_noc_axi4_rid[0:0] :
        //                                                                          p_axi4_channel ==  8 ?  r_2ff_s0_noc_axi4_rid[0:0] :
        //                                                                          p_axi4_channel == 16 ?  r_2ff_s0_noc_axi4_rid[1:0] :
        //                                                                          p_axi4_channel == 32 ?  r_2ff_s0_noc_axi4_rid[2:0] :
        //                                                                          p_axi4_channel == 64 ?  r_2ff_s0_noc_axi4_rid[3:0] : r_2ff_s0_noc_axi4_rid[1:0]
        //                                                                          ,r_2ff_s0_noc_axi4_rid[10:4],r_2ff_s0_noc_axi4_rdata};
        r_4ff_rd_fifo_wdata <= r_3ff_rd_fifo_wdata ;
    end

    // --------------------------------------------------------------------------
    // rd 0 channel
    // --------------------------------------------------------------------------
    always @( posedge axi4_clk ) begin
        r_0ff_rd_fifo_0_npfull          <=~s_rd_fifo_0_pfull ;
        r_1ff_rd_fifo_0_npfull          <= r_0ff_rd_fifo_0_npfull ;
        r_2ff_rd_fifo_0_npfull          <= r_1ff_rd_fifo_0_npfull ;
        r_3ff_rd_fifo_0_npfull          <= r_2ff_rd_fifo_0_npfull ;
        r_3ff_rd_fifo_0_npfull_dup0     <= r_2ff_rd_fifo_0_npfull ;
    end

    always @( posedge axi4_clk ) begin
        if ( s0_noc_axi4_rready == 1'b1 && s_lab_fifo_dout[10:9] == 2'd0 && s0_noc_axi4_rvalid == 1'b1) begin
            r_0ff_rd_fifo_0_wren <= 1'b1 ;
        end else begin
            r_0ff_rd_fifo_0_wren <= 1'b0;
        end
    end

    always @( posedge axi4_clk ) begin
        r_1ff_rd_fifo_0_wren <= r_0ff_rd_fifo_0_wren ;
        r_2ff_rd_fifo_0_wren <= r_1ff_rd_fifo_0_wren ;
        r_3ff_rd_fifo_0_wren <= r_2ff_rd_fifo_0_wren ;
        r_4ff_rd_fifo_0_wren <= r_3ff_rd_fifo_0_wren ;

        // r_4ff_rd_fifo_0_wdata<= r_3ff_rd_fifo_wdata ;

    end

    // always @( posedge axi4_clk ) begin
    //     if (  r_0ff_rd_fifo_0_wren == 1'b1 && r_0ff_s0_noc_axi4_rlast == 1'b1 ) begin
    //         r_1ff_lab_fifo_rden0 <= 1'b1 ;
    //     end else begin
    //         r_1ff_lab_fifo_rden0 <= 1'b0 ;
    //     end
    // end
    // rd fifo 0
    //[265:265] : rlast
    //[267:265] : rresp[1:0]
    //[264:263] : wrstb[1:0]
    //[262:256] : id[6:0]
    //[255:00]  : addr[255:0]
    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        // .p_output_reg_en                    ( 1                                 ),
        // .p_pipe_type                        ( 1                                 ),

        .p_width                            ( p_rd_fifo_width                   ),
        .p_depth                            ( p_rd_fifo_depth                   ),
        .p_pfull_thr                        ( p_rd_fifo_pfull_thr               ),
        .p_rd_latency                       ( 0                                 )
    ) u_rd_fifo_0(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_4ff_rd_fifo_0_wren              ), // (i)
        .wdat                               ( r_4ff_rd_fifo_wdata               ), // (i)
        .rden                               ( rd_fifo_0_rden                    ), // (i)
        .rdat                               ( rd_fifo_0_dout                    ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_rd_fifo_0_pfull                 ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_rd_fifo_0_empty                 )  // (o) not empty latency is 2 clock
    );

    // --------------------------------------------------------------------------
    // rd 1 channel
    // --------------------------------------------------------------------------

    always @( posedge axi4_clk ) begin
        r_0ff_rd_fifo_1_npfull          <=~s_rd_fifo_1_pfull ;
        r_1ff_rd_fifo_1_npfull          <= r_0ff_rd_fifo_1_npfull ;
        r_2ff_rd_fifo_1_npfull          <= r_1ff_rd_fifo_1_npfull ;
        r_3ff_rd_fifo_1_npfull          <= r_2ff_rd_fifo_1_npfull ;
        r_3ff_rd_fifo_1_npfull_dup0     <= r_2ff_rd_fifo_1_npfull ;
    end

    always @( posedge axi4_clk ) begin
        if ( s0_noc_axi4_rready == 1'b1 && s_lab_fifo_dout[10:9] == 2'd1 && s0_noc_axi4_rvalid == 1'b1) begin
            r_0ff_rd_fifo_1_wren <= 1'b1 ;
        end else begin
            r_0ff_rd_fifo_1_wren <= 1'b0;
        end
    end

    always @( posedge axi4_clk ) begin
        r_1ff_rd_fifo_1_wren <= r_0ff_rd_fifo_1_wren ;
        r_2ff_rd_fifo_1_wren <= r_1ff_rd_fifo_1_wren ;
        r_3ff_rd_fifo_1_wren <= r_2ff_rd_fifo_1_wren ;
        r_4ff_rd_fifo_1_wren <= r_3ff_rd_fifo_1_wren ;

        // r_4ff_rd_fifo_1_wdata<= r_3ff_rd_fifo_wdata ;
    end

    // always @( posedge axi4_clk ) begin
    //     if (  r_0ff_rd_fifo_1_wren == 1'b1 && r_0ff_s0_noc_axi4_rlast == 1'b1 ) begin
    //         r_1ff_lab_fifo_rden1 <= 1'b1 ;
    //     end else begin
    //         r_1ff_lab_fifo_rden1 <= 1'b0 ;
    //     end
    // end
    // rd fifo 1
    //[265:265] : rlast
    //[264:263] : id[1:0]
    //[262:256] : len[6:0]
    //[255:00]  : addr[255:0]
    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        // .p_output_reg_en                    ( 1                                 ),
        // .p_pipe_type                        ( 1                                 ),

        .p_width                            ( p_rd_fifo_width                   ),
        .p_depth                            ( p_rd_fifo_depth                   ),
        .p_pfull_thr                        ( p_rd_fifo_pfull_thr               ),
        .p_rd_latency                       ( 0                                 )
    ) u_rd_fifo_1(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_4ff_rd_fifo_1_wren              ), // (i)
        .wdat                               ( r_4ff_rd_fifo_wdata               ), // (i)
        .rden                               ( rd_fifo_1_rden                    ), // (i)
        .rdat                               ( rd_fifo_1_dout                    ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_rd_fifo_1_pfull                 ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_rd_fifo_1_empty                 )  // (o) not empty latency is 2 clock
    );

    // --------------------------------------------------------------------------
    // rd 2 channel
    // --------------------------------------------------------------------------

    always @( posedge axi4_clk ) begin
        r_0ff_rd_fifo_2_npfull          <=~s_rd_fifo_2_pfull ;
        r_1ff_rd_fifo_2_npfull          <= r_0ff_rd_fifo_2_npfull ;
        r_2ff_rd_fifo_2_npfull          <= r_1ff_rd_fifo_2_npfull ;
        r_3ff_rd_fifo_2_npfull          <= r_2ff_rd_fifo_2_npfull ;
        r_3ff_rd_fifo_2_npfull_dup0     <= r_2ff_rd_fifo_2_npfull ;
    end

    always @( posedge axi4_clk ) begin
        if ( s0_noc_axi4_rready == 1'b1 && s_lab_fifo_dout[10:9] == 2'd2 && s0_noc_axi4_rvalid == 1'b1) begin
            r_0ff_rd_fifo_2_wren <= 1'b1 ;
        end else begin
            r_0ff_rd_fifo_2_wren <= 1'b0;
        end
    end

    always @( posedge axi4_clk ) begin
        r_1ff_rd_fifo_2_wren <= r_0ff_rd_fifo_2_wren ;
        r_2ff_rd_fifo_2_wren <= r_1ff_rd_fifo_2_wren ;
        r_3ff_rd_fifo_2_wren <= r_2ff_rd_fifo_2_wren ;
        r_4ff_rd_fifo_2_wren <= r_3ff_rd_fifo_2_wren ;

        // r_4ff_rd_fifo_2_wdata<= r_3ff_rd_fifo_wdata ;
    end

    // always @( posedge axi4_clk ) begin
    //     if (  r_0ff_rd_fifo_2_wren == 1'b1 && r_0ff_s0_noc_axi4_rlast == 1'b1 ) begin
    //         r_1ff_lab_fifo_rden2 <= 1'b1 ;
    //     end else begin
    //         r_1ff_lab_fifo_rden2 <= 1'b0 ;
    //     end
    // end
    // rd fifo 2
    //[265:265] : rlast
    //[264:263] : id[1:0]
    //[262:256] : len[6:0]
    //[255:00]  : addr[255:0]
    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        // .p_output_reg_en                    ( 1                                 ),
        // .p_pipe_type                        ( 1                                 ),

        .p_width                            ( p_rd_fifo_width                   ),
        .p_depth                            ( p_rd_fifo_depth                   ),
        .p_pfull_thr                        ( p_rd_fifo_pfull_thr               ),
        .p_rd_latency                       ( 0                                 )
    ) u_rd_fifo_2(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_4ff_rd_fifo_2_wren              ), // (i)
        .wdat                               ( r_4ff_rd_fifo_wdata               ), // (i)
        .rden                               ( rd_fifo_2_rden                    ), // (i)
        .rdat                               ( rd_fifo_2_dout                    ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_rd_fifo_2_pfull                 ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_rd_fifo_2_empty                 )  // (o) not empty latency is 2 clock
    );
    // --------------------------------------------------------------------------
    // rd 3 channel
    // --------------------------------------------------------------------------

    always @( posedge axi4_clk ) begin
        r_0ff_rd_fifo_3_npfull          <=~s_rd_fifo_3_pfull ;
        r_1ff_rd_fifo_3_npfull          <= r_0ff_rd_fifo_3_npfull ;
        r_2ff_rd_fifo_3_npfull          <= r_1ff_rd_fifo_3_npfull ;
        r_3ff_rd_fifo_3_npfull          <= r_2ff_rd_fifo_3_npfull ;
        r_3ff_rd_fifo_3_npfull_dup0     <= r_2ff_rd_fifo_3_npfull ;
    end

    always @( posedge axi4_clk ) begin
        if ( s0_noc_axi4_rready == 1'b1 && s_lab_fifo_dout[10:9] == 2'd3 && s0_noc_axi4_rvalid == 1'b1) begin
            r_0ff_rd_fifo_3_wren <= 1'b1 ;
        end else begin
            r_0ff_rd_fifo_3_wren <= 1'b0;
        end
    end

    always @( posedge axi4_clk ) begin
        r_1ff_rd_fifo_3_wren <= r_0ff_rd_fifo_3_wren ;
        r_2ff_rd_fifo_3_wren <= r_1ff_rd_fifo_3_wren ;
        r_3ff_rd_fifo_3_wren <= r_2ff_rd_fifo_3_wren ;
        r_4ff_rd_fifo_3_wren <= r_3ff_rd_fifo_3_wren ;

        // r_4ff_rd_fifo_3_wdata<= r_3ff_rd_fifo_wdata ;
    end

    // always @( posedge axi4_clk ) begin
    //     if ( r_0ff_rd_fifo_3_wren == 1'b1 && r_0ff_s0_noc_axi4_rlast == 1'b1 ) begin
    //         r_1ff_lab_fifo_rden3 <= 1'b1 ;
    //     end else begin
    //         r_1ff_lab_fifo_rden3 <= 1'b0 ;
    //     end
    // end
    // rd fifo 3
    //[265:265] : rlast
    //[264:263] : id[1:0]
    //[262:256] : len[6:0]
    //[255:00]  : addr[255:0]
    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        // .p_output_reg_en                    ( 1                                 ),
        // .p_pipe_type                        ( 1                                 ),

        .p_width                            ( p_rd_fifo_width                   ),
        .p_depth                            ( p_rd_fifo_depth                   ),
        .p_pfull_thr                        ( p_rd_fifo_pfull_thr               ),
        .p_rd_latency                       ( 0                                 )
    ) u_rd_fifo_3(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_4ff_rd_fifo_3_wren              ), // (i)
        .wdat                               ( r_4ff_rd_fifo_wdata               ), // (i)
        .rden                               ( rd_fifo_3_rden                    ), // (i)
        .rdat                               ( rd_fifo_3_dout                    ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_rd_fifo_3_pfull                 ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_rd_fifo_3_empty                 )  // (o) not empty latency is 2 clock
    );

    assign  rd_fifo_0_rready                =~s_rd_fifo_0_empty                 ;
    assign  rd_fifo_1_rready                =~s_rd_fifo_1_empty                 ;
    assign  rd_fifo_2_rready                =~s_rd_fifo_2_empty                 ;
    assign  rd_fifo_3_rready                =~s_rd_fifo_3_empty                 ;

    // --------------------------------------------------------------------------
    // debug signals
    // --------------------------------------------------------------------------
    reg                                     r_dbg_empty_rd                      =1'b0;/*synthesis noprune*/
    reg                                     r_0ff_lab_fifo_empty                =1'b0;
    reg                                     r_1ff_lab_fifo_empty                =1'b0;

    reg                                     r_0ff_lab_fifo_rden                 =1'b0;
    reg                                     r_1ff_lab_fifo_rden                 =1'b0;

    reg                                     r_dbg_rd_fifo_0_rready              =1'b0;/*synthesis noprune*/
    reg                                     r_dbg_rd_fifo_1_rready              =1'b0;/*synthesis noprune*/
    reg                                     r_dbg_rd_fifo_2_rready              =1'b0;/*synthesis noprune*/
    reg                                     r_dbg_rd_fifo_3_rready              =1'b0;/*synthesis noprune*/

    reg     [6:0]                           r_dbg_rd_noc_id                     =7'h0;/*synthesis noprune*/

    always @( posedge axi4_clk ) begin
        r_dbg_rd_noc_id <= s0_noc_axi4_rid ;
    end

    always @( posedge axi4_clk ) begin
        r_dbg_rd_fifo_0_rready <= rd_fifo_0_rready ;
        r_dbg_rd_fifo_1_rready <= rd_fifo_1_rready ;
        r_dbg_rd_fifo_2_rready <= rd_fifo_2_rready ;
        r_dbg_rd_fifo_3_rready <= rd_fifo_3_rready ;
    end

    always @( posedge axi4_clk ) begin
        r_0ff_lab_fifo_empty <= s_lab_fifo_empty ;
        r_1ff_lab_fifo_empty <= r_0ff_lab_fifo_empty ;

        r_0ff_lab_fifo_rden  <= s_1ff_lab_fifo_rden ;
        r_1ff_lab_fifo_rden  <= r_0ff_lab_fifo_rden ;
    end


    always @( posedge axi4_clk ) begin
        if ( r_1ff_lab_fifo_rden ==1'b1 && r_1ff_lab_fifo_empty == 1'b1 ) begin
            r_dbg_empty_rd <= 1'b1 ;
        end
    end
endmodule