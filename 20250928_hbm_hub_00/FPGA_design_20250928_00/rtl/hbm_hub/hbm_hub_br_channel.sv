// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_br_channel.v
// Module           :   hbm_hub_br_channel
// Function         :   hbm_hub_br_channel
// Type             :   RTL
// -------------------------------------------------------------------------------------------------
// Update History   :
// -------------------------------------------------------------------------------------------------
// Rev.Level    Date            Coded by            Contents
// 0.0.1        2025/09/10      chen.jy       		 Create new
// =================================================================================================
// End Revision
// =================================================================================================
//
// =================================================================================================
// RTL Header
// =================================================================================================
`timescale 1 ps/1 ps
module hbm_hub_br_channel #(
    parameter                               p_noc_num                           = 16
)(
    input                                   axi4_clk                            ,//(i)
    input                                   axi4_arestn                         ,//(i)

    //noc
    input   [6:0]                           hbm_chx_axi4_bid                    ,//(i)[6:0]
    input   [1:0]                           hbm_chx_axi4_bresp                  ,//(i)[1:0]
    input   [p_noc_num-1:0]                 hbm_chx_axi4_bvalid                 ,//(i)
    output  [p_noc_num-1:0]                 hbm_chx_axi4_bready                 ,//(o)

    // axi 4 master
    output  [  6:0]                         s0_axi4_bid                         ,//(o)[6:0]
    output  [  1:0]                         s0_axi4_bresp                       ,//(o)[1:0]
    output                                  s0_axi4_bvalid                      ,//(o)
    input                                   s0_axi4_bready                      ,//(i)

    output  [  6:0]                         s1_axi4_bid                         ,//(o)[6:0]
    output  [  1:0]                         s1_axi4_bresp                       ,//(o)[1:0]
    output                                  s1_axi4_bvalid                      ,//(o)
    input                                   s1_axi4_bready                      ,//(i)

    output  [  6:0]                         s2_axi4_bid                         ,//(o)[6:0]
    output  [  1:0]                         s2_axi4_bresp                       ,//(o)[1:0]
    output                                  s2_axi4_bvalid                      ,//(o)
    input                                   s2_axi4_bready                      ,//(i)

    output  [  6:0]                         s3_axi4_bid                         ,//(o)[6:0]
    output  [  1:0]                         s3_axi4_bresp                       ,//(o)[1:0]
    output                                  s3_axi4_bvalid                      ,//(o)
    input                                   s3_axi4_bready                       //(i)

);
    //--------------------------------------------------------------------------
    // Internal	Parameter	Declare
    //--------------------------------------------------------------------------
    localparam                              p_br_idle                           = 5'b0_0000,
                                            p_br_bready                         = 5'b0_0001,
                                            p_br_bvalid0                        = 5'b0_0010,
                                            p_br_bvalid1                        = 5'b0_0100,
                                            p_br_bvalid2                        = 5'b0_1000,
                                            p_br_bvalid3                        = 5'b1_0000;
    // --------------------------------------------------------------------------
    // Internal  Signal	Declare
    // --------------------------------------------------------------------------
    reg     [4:0]                           r_br_fsm                            ;
    reg                                     r_hbm_chx_axi4_bready               ;/* synthesis preserve */
    reg                                     r_0ff_hbm_chx_axi4_bready           ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup0      ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup1      ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup2      ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup3      ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup4      ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup5      ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup6      ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup7      ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup8      ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup9      ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup10     ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup11     ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup12     ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup13     ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup14     ;/* synthesis preserve */
    reg                                     r_1ff_hbm_chx_axi4_bready_dup15     ;/* synthesis preserve */

    reg     [6:0]                           r_hbm_chx_axi4_bid                  ;/* synthesis preserve */
    reg     [1:0]                           r_hbm_chx_axi4_bresp                ;/* synthesis preserve */
    reg     [6:0]                           r_hbm_chx_axi4_bid_dup0             ;/* synthesis preserve */
    reg     [1:0]                           r_hbm_chx_axi4_bresp_dup0           ;/* synthesis preserve */
    reg     [6:0]                           r_hbm_chx_axi4_bid_dup1             ;/* synthesis preserve */
    reg     [1:0]                           r_hbm_chx_axi4_bresp_dup1           ;/* synthesis preserve */
    reg     [6:0]                           r_hbm_chx_axi4_bid_dup2             ;/* synthesis preserve */
    reg     [1:0]                           r_hbm_chx_axi4_bresp_dup2           ;/* synthesis preserve */
    reg     [6:0]                           r_hbm_chx_axi4_bid_dup3             ;/* synthesis preserve */
    reg     [1:0]                           r_hbm_chx_axi4_bresp_dup3           ;/* synthesis preserve */

    reg                                     r_axi4_0_bvalid                     ;
    reg                                     r_axi4_1_bvalid                     ;
    reg                                     r_axi4_2_bvalid                     ;
    reg                                     r_axi4_3_bvalid                     ;
// =============================================================================
// RTL Body
// =============================================================================


    //---------------------------------------------------------------------
    //  FSM
    //---------------------------------------------------------------------

    always @( posedge axi4_clk or negedge axi4_arestn ) begin
        if ( axi4_arestn == 1'b0 ) begin
            r_br_fsm <= p_br_idle ;
        end else begin
            case ( r_br_fsm )
                p_br_idle   : begin
                    if ( &hbm_chx_axi4_bvalid == 1'b1 ) begin
                        r_br_fsm <= p_br_bready ;
                    end
                end
                p_br_bready  : begin
                    if ( r_hbm_chx_axi4_bready == 1'b1 ) begin
                        case ( r_hbm_chx_axi4_bid[6:5] )
                            2'd0    : begin r_br_fsm <= p_br_bvalid0 ; end
                            2'd1    : begin r_br_fsm <= p_br_bvalid1 ; end
                            2'd2    : begin r_br_fsm <= p_br_bvalid2 ; end
                            2'd3    : begin r_br_fsm <= p_br_bvalid3 ; end
                            default:;
                        endcase
                    end
                end
                p_br_bvalid0 : begin
                    if ( r_axi4_0_bvalid == 1'b1 && s0_axi4_bready == 1'b1 ) begin
                        r_br_fsm <= p_br_idle ;
                    end
                end
                p_br_bvalid1 : begin
                    if ( r_axi4_1_bvalid == 1'b1 && s1_axi4_bready == 1'b1 ) begin
                        r_br_fsm <= p_br_idle ;
                    end
                end
                p_br_bvalid2 : begin
                    if ( r_axi4_2_bvalid == 1'b1 && s2_axi4_bready == 1'b1 ) begin
                        r_br_fsm <= p_br_idle ;
                    end
                end
                p_br_bvalid3 : begin
                    if ( r_axi4_3_bvalid == 1'b1 && s3_axi4_bready == 1'b1 ) begin
                        r_br_fsm <= p_br_idle ;
                    end
                end
            endcase
        end
    end

    // bdata
    always @( posedge axi4_clk or negedge axi4_arestn  ) begin
        if ( axi4_arestn == 1'b0 ) begin
            r_hbm_chx_axi4_bid      <= 7'h0;
            r_hbm_chx_axi4_bresp    <= 2'b0;
        end else begin
            if ( ( &hbm_chx_axi4_bvalid == 1'b1 ) && r_br_fsm == p_br_idle ) begin
                r_hbm_chx_axi4_bid          <= hbm_chx_axi4_bid   ;
                r_hbm_chx_axi4_bresp        <= hbm_chx_axi4_bresp ;

                r_hbm_chx_axi4_bid_dup0     <= hbm_chx_axi4_bid   ;
                r_hbm_chx_axi4_bresp_dup0   <= hbm_chx_axi4_bresp ;

                r_hbm_chx_axi4_bid_dup1     <= hbm_chx_axi4_bid   ;
                r_hbm_chx_axi4_bresp_dup1   <= hbm_chx_axi4_bresp ;

                r_hbm_chx_axi4_bid_dup2     <= hbm_chx_axi4_bid   ;
                r_hbm_chx_axi4_bresp_dup2   <= hbm_chx_axi4_bresp ;

                r_hbm_chx_axi4_bid_dup3     <= hbm_chx_axi4_bid   ;
                r_hbm_chx_axi4_bresp_dup3   <= hbm_chx_axi4_bresp ;
            end
        end
    end

    // bready  default: when others bvalid up if not handshake it not down
    always @( posedge axi4_clk or negedge axi4_arestn ) begin
        if ( axi4_arestn == 1'b0 ) begin
            r_hbm_chx_axi4_bready       <= 1'b0 ;
        end else begin
            if ( r_br_fsm == p_br_bready ) begin
                if ( r_hbm_chx_axi4_bready == 1'b1 ) begin
                    r_hbm_chx_axi4_bready       <= 1'b0 ;
                end else begin
                    r_hbm_chx_axi4_bready       <= 1'b1 ;
                end
            end
        end
    end

    // for timing

    always @( posedge axi4_clk or negedge axi4_arestn  ) begin
        if ( axi4_arestn == 1'b0 ) begin
            r_0ff_hbm_chx_axi4_bready           <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup0      <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup1      <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup2      <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup3      <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup4      <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup5      <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup6      <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup7      <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup8      <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup9      <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup10     <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup11     <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup12     <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup13     <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup14     <= 1'b0;
            r_1ff_hbm_chx_axi4_bready_dup15     <= 1'b0;
        end else begin
            r_0ff_hbm_chx_axi4_bready           <= r_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup0      <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup1      <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup2      <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup3      <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup4      <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup5      <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup6      <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup7      <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup8      <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup9      <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup10     <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup11     <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup12     <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup13     <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup14     <= r_0ff_hbm_chx_axi4_bready;
            r_1ff_hbm_chx_axi4_bready_dup15     <= r_0ff_hbm_chx_axi4_bready;

        end
    end

    //---------------------------------------------------------------------
    // bvalid
    //---------------------------------------------------------------------

    //b0

    always @( posedge axi4_clk or negedge axi4_arestn ) begin
        if ( axi4_arestn == 1'b0 ) begin
            r_axi4_0_bvalid <= 1'b0 ;
        end else begin
            if ( r_br_fsm == p_br_bvalid0 ) begin
                if ( r_axi4_0_bvalid == 1'b1 && s0_axi4_bready == 1'b1 ) begin
                    r_axi4_0_bvalid <= 1'b0 ;
                end else begin
                    r_axi4_0_bvalid <= 1'b1 ;
                end
            end
        end
    end

    //b1

    always @( posedge axi4_clk or negedge axi4_arestn ) begin
        if ( axi4_arestn == 1'b0 ) begin
            r_axi4_1_bvalid <= 1'b0 ;
        end else begin
            if ( r_br_fsm == p_br_bvalid1 ) begin
                if ( r_axi4_1_bvalid == 1'b1 && s1_axi4_bready == 1'b1 ) begin
                    r_axi4_1_bvalid <= 1'b0 ;
                end else begin
                    r_axi4_1_bvalid <= 1'b1 ;
                end
            end
        end
    end

    //b2

    always @( posedge axi4_clk or negedge axi4_arestn ) begin
        if ( axi4_arestn == 1'b0 ) begin
            r_axi4_2_bvalid <= 1'b0 ;
        end else begin
            if ( r_br_fsm == p_br_bvalid2 ) begin
                if ( r_axi4_2_bvalid == 1'b1 && s2_axi4_bready == 1'b1 ) begin
                    r_axi4_2_bvalid <= 1'b0 ;
                end else begin
                    r_axi4_2_bvalid <= 1'b1 ;
                end
            end
        end
    end

    //b3

    always @( posedge axi4_clk or negedge axi4_arestn ) begin
        if ( axi4_arestn == 1'b0 ) begin
            r_axi4_3_bvalid <= 1'b0 ;
        end else begin
            if ( r_br_fsm == p_br_bvalid3 ) begin
                if ( r_axi4_3_bvalid == 1'b1 && s3_axi4_bready == 1'b1 ) begin
                    r_axi4_3_bvalid <= 1'b0 ;
                end else begin
                    r_axi4_3_bvalid <= 1'b1 ;
                end
            end
        end
    end

    //---------------------------------------------------------------------
    // output signals
    //---------------------------------------------------------------------

    assign  s0_axi4_bvalid              = r_axi4_0_bvalid                       ;
    assign  s0_axi4_bid                 = r_hbm_chx_axi4_bid_dup0               ;
    assign  s0_axi4_bresp               = r_hbm_chx_axi4_bresp_dup0             ;

    assign  s1_axi4_bvalid              = r_axi4_1_bvalid                       ;
    assign  s1_axi4_bid                 = r_hbm_chx_axi4_bid_dup1               ;
    assign  s1_axi4_bresp               = r_hbm_chx_axi4_bresp_dup1             ;

    assign  s2_axi4_bvalid              = r_axi4_2_bvalid                       ;
    assign  s2_axi4_bid                 = r_hbm_chx_axi4_bid_dup2               ;
    assign  s2_axi4_bresp               = r_hbm_chx_axi4_bresp_dup2             ;

    assign  s3_axi4_bvalid              = r_axi4_3_bvalid                       ;
    assign  s3_axi4_bid                 = r_hbm_chx_axi4_bid_dup3               ;
    assign  s3_axi4_bresp               = r_hbm_chx_axi4_bresp_dup3             ;

    assign  hbm_chx_axi4_bready         = { r_1ff_hbm_chx_axi4_bready_dup0  ,r_1ff_hbm_chx_axi4_bready_dup1  ,r_1ff_hbm_chx_axi4_bready_dup2  ,
                                            r_1ff_hbm_chx_axi4_bready_dup3  ,r_1ff_hbm_chx_axi4_bready_dup4  ,r_1ff_hbm_chx_axi4_bready_dup5  ,
                                            r_1ff_hbm_chx_axi4_bready_dup6  ,r_1ff_hbm_chx_axi4_bready_dup7  ,r_1ff_hbm_chx_axi4_bready_dup8  ,
                                            r_1ff_hbm_chx_axi4_bready_dup9  ,r_1ff_hbm_chx_axi4_bready_dup10 ,r_1ff_hbm_chx_axi4_bready_dup11 ,
                                            r_1ff_hbm_chx_axi4_bready_dup12 ,r_1ff_hbm_chx_axi4_bready_dup13 ,r_1ff_hbm_chx_axi4_bready_dup14 ,
                                            r_1ff_hbm_chx_axi4_bready_dup15
                                          };
endmodule