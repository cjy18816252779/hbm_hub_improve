// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_axi_rd.v
// Module           :   hbm_hub_axi_rd
// Function         :   hbm_hub_axi_rd
// Type             :   RTL
// -------------------------------------------------------------------------------------------------
// Update History   :
// -------------------------------------------------------------------------------------------------
// Rev.Level    Date            Coded by            Contents
// 0.0.1        2025/08/14      chen.jy             Create new
// =================================================================================================
// End Revision
// =================================================================================================
//
// =================================================================================================
// RTL Header
// =================================================================================================
`timescale 1 ps/1 ps
module hbm_hub_axi_rd #(
    parameter                               p_rd_fifo_width                     = 256+1+7+2 +2,
    parameter                               p_rd_channel_width                  = 64 ,
    parameter                               p_rd_fifo_depth                     = 256,
    parameter                               p_rd_channel_par                    = 256/p_rd_channel_width
)(
    input                                   axi4_clk                            ,//(i)
    input                                   axi4_arestn                         ,//(i)

    input                                   rd_fifo_rready                      ,//(i)
    input   [p_rd_fifo_width-1:0]           rd_fifo_dout                        ,//(i)
    output                                  rd_fifo_rden                        ,//(o)

    // to axi if
    output  [  6:0]                         axi4x_rid                           ,//(o)[6:0]
    output  [p_rd_channel_width-1:0]        axi4x_rdata                         ,//(o)[63:0]
    output  [  1:0]                         axi4x_rresp                         ,//(o)[1:0]
    output                                  axi4x_rlast                         ,//(o)
    output  [  7:0]                         axi4x_ruser                         ,//(o)[7:0]
    // output                                  axi4x_rvalid                        ,//(o)
    input                                   axi4x_rready                        ,//(i)

    output                                  rd_axi_fifo_rready                  ,//(o)
    input                                   rd_axi_fifo_xrready                  //(o)
);
    //------------------------------------------------------------------------//
    // Definatio    of  Parmeters
    //------------------------------------------------------------------------//
    // localparam                              p_data_width                        = 256 ;
    localparam                              p_wrstb_width                       = p_rd_channel_width == 256 ? 1 :
                                                                                  p_rd_channel_width == 128 ? 1 :
                                                                                  p_rd_channel_width ==  64 ? 2 :
                                                                                  p_rd_channel_width ==  32 ? 3 :
                                                                                  p_rd_channel_width ==  16 ? 4 : 2 ;

    localparam                              p_timing                            = 0;

    //------------------------------------------------------------------------//
    // Defination   of  Internal    Signals
    //------------------------------------------------------------------------//
    genvar i ;
    wire                                    s_axi_rd_fifo_pful                  ;
    reg                                     r_0ff_axi_rd_fifo_npful             = 1'b0 ;
    reg                                     r_1ff_axi_rd_fifo_npful             = 1'b0 ;
    reg                                     r_2ff_axi_rd_fifo_npful             = 1'b0 ;
    reg                                     r_3ff_axi_rd_fifo_npful             = 1'b0 ;

    wire                                    s_noc_axi4_rlast                    ;
    wire    [1:0]                           s_noc_axi4_rresp                    ;
    wire    [6:0]                           s_noc_axi4_rid                      ;
    wire    [p_rd_channel_width-1:0]        s_noc_axi4_rdata                    ;

    wire                                    s_dout_axi4_rlast                   ;
    wire    [1:0]                           s_dout_axi4_rresp                   ;
    wire    [6:0]                           s_dout_axi4_rid                     ;
    wire    [255:0]                         s_dout_axi4_rdata                   ;
    wire    [p_wrstb_width-1:0]             s_dout_axi4_wrstb                   ;

    reg     [p_wrstb_width-1:0]             r_axi_rd_fifo_wcnt                  = {p_wrstb_width{1'b0}};

    reg                                     r_0ff_axi_fifo_wren                 =1'b0;
    reg     [255:0]                         r_0ff_axi_fifo_wdata                ;
    wire    [p_rd_channel_width-1:0]        s_0ff_axi_fifo_wdata                 [p_rd_channel_par-1:0];

    reg     [6:0]                           r_0ff_axi_fifo_id                   ;
    reg     [1:0]                           r_0ff_axi_fifo_rresp                ;
    reg     [p_wrstb_width-1:0]             r_0ff_axi_fifo_strobe               ;
    reg                                     r_0ff_axi_fifo_last                 ;

    reg                                     r_1ff_axi_fifo_wren                 =1'b0;
    reg     [p_rd_channel_width-1:0]        r_1ff_axi_fifo_wdata                ;
    reg     [6:0]                           r_1ff_axi_fifo_id                   ;
    reg     [1:0]                           r_1ff_axi_fifo_rresp                ;
    reg                                     r_1ff_axi_fifo_last                 ;

    reg                                     r_2ff_axi_fifo_wren                 =1'b0;
    reg     [p_rd_channel_width-1:0]        r_2ff_axi_fifo_wdata                ;
    reg     [6:0]                           r_2ff_axi_fifo_id                   ;
    reg     [1:0]                           r_2ff_axi_fifo_rresp                ;
    reg                                     r_2ff_axi_fifo_last                 ;

    reg                                     r_3ff_axi_fifo_wren                 =1'b0;
    reg     [p_rd_channel_width-1:0]        r_3ff_axi_fifo_wdata                ;
    reg     [6:0]                           r_3ff_axi_fifo_id                   ;
    reg     [1:0]                           r_3ff_axi_fifo_rresp                ;
    reg                                     r_3ff_axi_fifo_last                 ;


    reg     [p_wrstb_width-1:0]             r_1ff_axi_fifo_wcnt                 = {p_wrstb_width{1'b0}};

    wire                                    s_axi_fifo_empty                    ;
    wire                                    s_axi_fifo_rden                     ;
//========================================================================//
//  RTL Body
//========================================================================//

    // for timing
    always @ ( posedge axi4_clk ) begin
        r_0ff_axi_rd_fifo_npful     <= ~s_axi_rd_fifo_pful ;
        r_1ff_axi_rd_fifo_npful     <= r_0ff_axi_rd_fifo_npful ;
        r_2ff_axi_rd_fifo_npful     <= r_1ff_axi_rd_fifo_npful  ;
        r_3ff_axi_rd_fifo_npful     <= r_2ff_axi_rd_fifo_npful  ;
    end

    // rd fifo
    assign  s_axi_rd_fifo_wren              = r_3ff_axi_rd_fifo_npful & rd_fifo_rready ;

    generate

        if ( p_rd_channel_width == 256 ) begin
            wire    [p_wrstb_width-1:0]             s_dout_axi4_wrstb_fake              ;
            assign  {s_dout_axi4_rlast,s_dout_axi4_rresp,s_dout_axi4_wrstb_fake,s_dout_axi4_rid,s_dout_axi4_rdata}  = rd_fifo_dout ;//if x4 then all 256 enable
            assign  s_dout_axi4_wrstb = 1'b0;

        end else begin
            assign  {s_dout_axi4_rlast,s_dout_axi4_rresp,s_dout_axi4_wrstb,s_dout_axi4_rid,s_dout_axi4_rdata}  = rd_fifo_dout ;
        end

    endgenerate


    always @( posedge axi4_clk ) begin
        if ( s_axi_rd_fifo_wren == 1'b1 ) begin
            if ( r_axi_rd_fifo_wcnt ==  s_dout_axi4_wrstb ) begin
                r_axi_rd_fifo_wcnt <= {p_wrstb_width{1'b0}};
            end else begin
                r_axi_rd_fifo_wcnt <= r_axi_rd_fifo_wcnt + 1'b1 ;
            end
        end
    end

    assign  rd_fifo_rden                    = s_axi_rd_fifo_wren && r_axi_rd_fifo_wcnt ==  s_dout_axi4_wrstb ;

    // latch data
    always @( posedge axi4_clk ) begin
        r_0ff_axi_fifo_wren     <= s_axi_rd_fifo_wren   ;
        r_0ff_axi_fifo_wdata    <= s_dout_axi4_rdata ;
        r_0ff_axi_fifo_id       <= s_dout_axi4_rid   ;
        r_0ff_axi_fifo_rresp    <= s_dout_axi4_rresp ;
        r_0ff_axi_fifo_strobe   <= s_dout_axi4_wrstb ;
        r_0ff_axi_fifo_last     <= s_dout_axi4_rlast ;
    end

    always @( posedge axi4_clk ) begin
        r_1ff_axi_fifo_wren <= r_0ff_axi_fifo_wren  ;
        r_1ff_axi_fifo_id   <= r_0ff_axi_fifo_id    ;
        r_1ff_axi_fifo_rresp<= r_0ff_axi_fifo_rresp ;
    end

    // last
    always @( posedge axi4_clk  ) begin
        if ( r_0ff_axi_fifo_wren == 1'b1 ) begin
            if ( r_1ff_axi_fifo_wcnt == r_0ff_axi_fifo_strobe ) begin
                r_1ff_axi_fifo_wcnt <= {p_wrstb_width{1'b0}};
            end else begin
                r_1ff_axi_fifo_wcnt <= r_1ff_axi_fifo_wcnt + 1'b1 ;
            end
        end
    end

    always @( posedge axi4_clk ) begin
        if ( r_0ff_axi_fifo_wren == 1'b1 && r_1ff_axi_fifo_wcnt == r_0ff_axi_fifo_strobe && r_0ff_axi_fifo_last == 1'b1 ) begin
            r_1ff_axi_fifo_last <= 1'b1 ;
        end else begin
            r_1ff_axi_fifo_last <= 1'b0;
        end
    end

    // wdata
    generate
        for (i = 0; i < p_rd_channel_par  ; i = i+1 ) begin
            assign  s_0ff_axi_fifo_wdata[i]  = r_0ff_axi_fifo_wdata[i*p_rd_channel_width +: p_rd_channel_width]        ;
        end
    endgenerate

    always @( posedge axi4_clk ) begin
        r_1ff_axi_fifo_wdata <= s_0ff_axi_fifo_wdata[r_1ff_axi_fifo_wcnt] ;
    end

    // for timing
    always @( posedge axi4_clk ) begin
        r_2ff_axi_fifo_wren     <= r_1ff_axi_fifo_wren  ;
        r_2ff_axi_fifo_wdata    <= r_1ff_axi_fifo_wdata ;
        r_2ff_axi_fifo_id       <= r_1ff_axi_fifo_id    ;
        r_2ff_axi_fifo_rresp    <= r_1ff_axi_fifo_rresp ;
        r_2ff_axi_fifo_last     <= r_1ff_axi_fifo_last  ;

        r_3ff_axi_fifo_wren     <= r_2ff_axi_fifo_wren  ;
        r_3ff_axi_fifo_wdata    <= r_2ff_axi_fifo_wdata ;
        r_3ff_axi_fifo_id       <= r_2ff_axi_fifo_id    ;
        r_3ff_axi_fifo_rresp    <= r_2ff_axi_fifo_rresp ;
        r_3ff_axi_fifo_last     <= r_2ff_axi_fifo_last  ;
    end

    //[064:064] : wlast
    //[070:064] : id
    //[063:000] : data
    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        .p_output_reg_en                    ( 1                                 ),
        .p_pipe_type                        ( 2                                 ),

        .p_width                            ( p_rd_channel_width + 1 + 7 +2     ),
        .p_depth                            ( p_rd_fifo_depth                   ),
        .p_pfull_thr                        ( p_rd_fifo_depth-32                ),//32-20 ok
        .p_rd_latency                       ( 0                                 ))
    u_axi_rd_fifo(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               (   r_3ff_axi_fifo_wren             ), // (i)
        .wdat                               ({  r_3ff_axi_fifo_last,
                                                r_3ff_axi_fifo_rresp,
                                                r_3ff_axi_fifo_id   ,
                                                r_3ff_axi_fifo_wdata    }       ), // (i)

        .rden                               ( s_axi_fifo_rden                   ), // (i)
        .rdat                               ({  s_noc_axi4_rlast    ,
                                                s_noc_axi4_rresp    ,
                                                s_noc_axi4_rid      ,
                                                s_noc_axi4_rdata        }       ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_axi_rd_fifo_pful                ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_axi_fifo_empty                  )  // (o) not empty latency is 2 clock
    );

    assign  s_axi_fifo_rden                 = axi4x_rready & rd_axi_fifo_xrready ;

    assign  rd_axi_fifo_rready              = ~s_axi_fifo_empty                 ;

    assign  axi4x_rid                       = s_noc_axi4_rid                    ;
    assign  axi4x_rresp                     = s_noc_axi4_rresp                  ;
    assign  axi4x_ruser                     = 11'd0                             ;
    assign  axi4x_rlast                     = s_noc_axi4_rlast                  ;
    assign  axi4x_rdata                     = s_noc_axi4_rdata                  ;
    // assign  axi4x_rvalid                    = rd_axi_fifo_xrready               ;

    // --------------------------------------------------------------------------
    // debug signals
    // --------------------------------------------------------------------------









endmodule