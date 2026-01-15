// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_axi_wd.sv
// Module           :   hbm_hub_axi_wd
// Function         :   hbm_hub_axi_wd
// Type             :   RTL
// -------------------------------------------------------------------------------------------------
// Update History   :
// -------------------------------------------------------------------------------------------------
// Rev.Level    Date            Coded by            Contents
// 0.0.1        2025/08/14      chen.jy       	    Create new
// =================================================================================================
// End Revision
// =================================================================================================
//
// =================================================================================================
// RTL Header
// =================================================================================================
`timescale 1 ps/1 ps
module hbm_hub_axi_wd #(
    parameter                               p_axi4_width                        = 1024                  ,
    parameter                               p_axi4_channel                      = 16                    ,
    parameter                               p_axi4_channel_width                = p_axi4_width/p_axi4_channel ,
    parameter                               p_axi4_channel_wrstb                = p_axi4_channel_width/8,//no open
    parameter                               p_dw_fifo_width                     = 256 + 32 + 1 ,//256data+32wrstb+1wlast
    parameter                               p_dw_fifo_depth                     = 64      ,//4KB/16ch/256 =8
    parameter                               p_dw_fifo_pfull_thr                 = p_dw_fifo_depth -16
    )(
    input                                   axi4_clk                            ,//(i)
    input                                   axi4_arestn                         ,//(i)

    input   [p_axi4_channel_width-1:0]      axi4_chx_wdata                      ,//(i)[63:0]
    input   [p_axi4_channel_wrstb-1:0]      axi4_chx_wstrb                      ,//(i)[7:0]
    input                                   axi4_chx_wlast                      ,//(i)
    input   [p_axi4_channel_wrstb-1:0]      axi4_chx_wuser                      ,//(i)[7:0]
    input                                   axi4_chx_wvalid                     ,//(i)
    input                                   axi4_chx_wready                     ,//(i) 16 fifo dw channel ready

    output                                  dw_fifo_wready                      ,//(o) only one channel ready
    output  [p_dw_fifo_width-1:0]           dw_fifo_dout                        ,//(o)[288:0]
    input                                   dw_fifo_rden                        ,//(i)
    output                                  dw_fifo_rready                       //(o)
);
    //--------------------------------------------------------------------------
    // Internal	Parameter	Declare
    //--------------------------------------------------------------------------

    // --------------------------------------------------------------------------
    // Internal  Signal	Declare
    // --------------------------------------------------------------------------
    wire                                    s_dw_fifo_pfull                     ;

    reg                                     r_0ff_dw_fifo_wready                = 1'b0;
    reg                                     r_1ff_dw_fifo_wready                = 1'b0;
    reg                                     r_2ff_dw_fifo_wready                = 1'b0;
    reg                                     r_3ff_dw_fifo_wready                = 1'b0;

    reg                                     r_dw_fifo_wren                      = 1'b0;
    reg     [255:0]                         r_dw_fifo_wdata                     = 256'h0;
    reg                                     r_dw_fifo_wlast                     = 1'b0;
    reg     [31:0]                          r_dw_fifo_wrstb                     = 32'b0;

    reg                                     r_0ff_dw_fifo_wren                  = 1'b0;
    reg     [255:0]                         r_0ff_dw_fifo_wdata                 = 256'h0;
    reg                                     r_0ff_dw_fifo_wlast                 = 1'b0;
    reg     [31:0]                          r_0ff_dw_fifo_wrstb                 = 32'b0;

    reg                                     r_1ff_dw_fifo_wren                  = 1'b0;
    reg     [255:0]                         r_1ff_dw_fifo_wdata                 = 256'h0;
    reg                                     r_1ff_dw_fifo_wlast                 = 1'b0;
    reg     [31:0]                          r_1ff_dw_fifo_wrstb                 = 32'b0;

    wire                                    s_dw_fifo_empty                     ;
    reg     [6:0]                           r_fifo_frame_cnt                    = 7'h0;

    reg     [p_axi4_channel_width-1:0]      r_0ff_axi4_chx_wdata                = {p_axi4_channel_width{1'b0}};
    reg     [p_axi4_channel_wrstb-1:0]      r_0ff_axi4_chx_wstrb                = {p_axi4_channel_wrstb{1'b0}};
    reg                                     r_0ff_axi4_chx_wlast                = 1'b0 ;
    reg     [p_axi4_channel_wrstb-1:0]      r_0ff_axi4_chx_wuser                = {p_axi4_channel_wrstb{1'b0}};

    reg                                     r_0ff_axi4_chx_vld                  = 1'b0 ;

    reg     [p_axi4_channel_width-1:0]      r_1ff_axi4_chx_wdata                = {p_axi4_channel_width{1'b0}};
    reg     [p_axi4_channel_wrstb-1:0]      r_1ff_axi4_chx_wstrb                = {p_axi4_channel_wrstb{1'b0}};
    reg                                     r_1ff_axi4_chx_wlast                = 1'b0 ;
    reg     [p_axi4_channel_wrstb-1:0]      r_1ff_axi4_chx_wuser                = {p_axi4_channel_wrstb{1'b0}};
    reg                                     r_1ff_axi4_chx_vld                  = 1'b0 ;/* synthesis preserve */
    reg                                     r_1ff_axi4_chx_vld_dup0             = 1'b0 ;/* synthesis preserve */

    reg                                     r_dw_fifo_rready                    = 1'b0;

// =============================================================================
// RTL Body
// =============================================================================

    // for timing
    assign  dw_fifo_wready                  = r_3ff_dw_fifo_wready              ;

    always @ ( posedge axi4_clk ) begin
        r_0ff_dw_fifo_wready <= ~s_dw_fifo_pfull ;
        r_1ff_dw_fifo_wready <= r_0ff_dw_fifo_wready ;
        r_2ff_dw_fifo_wready <= r_1ff_dw_fifo_wready ;
        r_3ff_dw_fifo_wready <= r_2ff_dw_fifo_wready ;
    end

    // latch signals
    always @( posedge axi4_clk ) begin
        r_0ff_axi4_chx_wdata <= axi4_chx_wdata ;
        r_0ff_axi4_chx_wstrb <= axi4_chx_wstrb ;
        r_0ff_axi4_chx_wuser <= axi4_chx_wuser ;
        r_0ff_axi4_chx_wlast <= axi4_chx_wlast ;
        r_0ff_axi4_chx_vld   <= axi4_chx_wvalid & axi4_chx_wready ;
    end

    always @( posedge axi4_clk ) begin
        r_1ff_axi4_chx_wdata    <= r_0ff_axi4_chx_wdata ;
        r_1ff_axi4_chx_wstrb    <= r_0ff_axi4_chx_wstrb ;
        r_1ff_axi4_chx_wlast    <= r_0ff_axi4_chx_wlast & r_0ff_axi4_chx_vld;
        r_1ff_axi4_chx_wuser    <= r_0ff_axi4_chx_wuser ;
        r_1ff_axi4_chx_vld      <= r_0ff_axi4_chx_vld   ;
        r_1ff_axi4_chx_vld_dup0 <= r_0ff_axi4_chx_vld   ;
    end

    // dw last
    always @( posedge axi4_clk ) begin
        if ( r_1ff_axi4_chx_vld == 1'b1 && r_1ff_axi4_chx_wlast == 1'b1 ) begin
            r_dw_fifo_wlast <= 1'b1 ;
        end else begin
            r_dw_fifo_wlast <= 1'b0 ;
        end
    end
    generate

    // --------------------------------------------------------------------------
    // 4 channel
    // --------------------------------------------------------------------------

        if ( p_axi4_channel_width == 256  ) begin

            always @( posedge axi4_clk ) begin
                r_dw_fifo_wren  <= r_1ff_axi4_chx_vld ;
                r_dw_fifo_wdata <= r_1ff_axi4_chx_wdata ;
                r_dw_fifo_wrstb <= r_1ff_axi4_chx_wstrb ;
            end

    // --------------------------------------------------------------------------
    // 8 channel
    // --------------------------------------------------------------------------

        end else if ( p_axi4_channel_width == 128 ) begin
            reg                                     r_dw_fifo_cnt                       = 1'b0;

            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1) begin
                    if ( r_1ff_axi4_chx_wlast == 1'b1 ) begin
                        r_dw_fifo_cnt <= 1'b0;
                    end else begin
                        r_dw_fifo_cnt <=~r_dw_fifo_cnt;
                    end
                end
            end

    // 128 to 256 wrstb
            always @ ( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    if ( r_dw_fifo_cnt == 1'b0 ) begin
                        r_dw_fifo_wrstb <= {16'h0,r_1ff_axi4_chx_wstrb} ;
                    end else begin
                        r_dw_fifo_wrstb <= {r_1ff_axi4_chx_wstrb,r_dw_fifo_wrstb[15:0]};
                    end
                end
            end

    // 128 bit to 256 bit
            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    if ( r_dw_fifo_cnt == 1'b0 ) begin
                        r_dw_fifo_wdata <= {128'h0,r_1ff_axi4_chx_wdata};
                    end else begin
                        r_dw_fifo_wdata <= {r_1ff_axi4_chx_wdata,r_dw_fifo_wdata[127:0]};
                    end
                end
            end

            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    if ( r_1ff_axi4_chx_wlast == 1'b1 ) begin
                        r_dw_fifo_wren <= 1'b1 ;
                    end else begin
                        if ( r_dw_fifo_cnt == 1'b1 ) begin
                            r_dw_fifo_wren <= 1'b1 ;
                        end else begin
                            r_dw_fifo_wren <= 1'b0 ;
                        end
                    end
                end else begin
                    r_dw_fifo_wren <= 1'b0 ;
                end
            end

    // --------------------------------------------------------------------------
    // 16 channel
    // --------------------------------------------------------------------------

        end else if ( p_axi4_channel_width == 64 ) begin
            reg     [1:0]                           r_dw_fifo_cnt                       = 2'd0;

            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1) begin
                    if ( r_1ff_axi4_chx_wlast == 1'b1 ) begin
                        r_dw_fifo_cnt <= 2'd0;
                    end else begin
                        r_dw_fifo_cnt <= r_dw_fifo_cnt + 1'b1 ;
                    end
                end
            end

    // 64 to 256 wrstb
            always @ ( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    case ( r_dw_fifo_cnt )
                        2'd0    :   begin r_dw_fifo_wrstb <= {24'h0                 ,r_1ff_axi4_chx_wstrb                               };  end
                        2'd1    :   begin r_dw_fifo_wrstb <= {16'h0                 ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[07:0]  };  end
                        2'd2    :   begin r_dw_fifo_wrstb <= { 8'h0                 ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[15:0]  };  end
                        2'd3    :   begin r_dw_fifo_wrstb <= {                       r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[23:0]  };  end
                        default:;
                    endcase
                end
            end

    // 64bit to 256 bit
            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    case ( r_dw_fifo_cnt )
                        2'd0   : begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:64]  ,r_1ff_axi4_chx_wdata                               };  end
                        2'd1   : begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:128] ,r_1ff_axi4_chx_wdata       ,r_dw_fifo_wdata[63:0]  };  end
                        2'd2   : begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:192] ,r_1ff_axi4_chx_wdata       ,r_dw_fifo_wdata[127:0] };  end
                        2'd3   : begin r_dw_fifo_wdata <= {                          r_1ff_axi4_chx_wdata       ,r_dw_fifo_wdata[191:0] };  end
                        default:;
                    endcase
                end
            end

            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    if ( r_1ff_axi4_chx_wlast == 1'b1 ) begin
                        r_dw_fifo_wren <= 1'b1 ;
                    end else begin
                        if ( r_dw_fifo_cnt == 2'd3 ) begin
                            r_dw_fifo_wren <= 1'b1 ;
                        end else begin
                            r_dw_fifo_wren <= 1'b0 ;
                        end
                    end
                end else begin
                    r_dw_fifo_wren <= 1'b0 ;
                end
            end

        end else if ( p_axi4_channel_width == 32 ) begin

    // --------------------------------------------------------------------------
    // 32 channel
    // --------------------------------------------------------------------------

            reg     [2:0]                           r_dw_fifo_cnt                       = 3'd0;

            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    if ( r_1ff_axi4_chx_wlast == 1'b1 ) begin
                        r_dw_fifo_cnt <= 3'd0;
                    end else begin
                        r_dw_fifo_cnt <= r_dw_fifo_cnt + 1'b1 ;
                    end
                end
            end

    // 32 to 256 wrstb
            always @ ( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    case ( r_dw_fifo_cnt )
                        3'd0    :   begin r_dw_fifo_wrstb <= {28'h0                     ,r_1ff_axi4_chx_wstrb                               };  end
                        3'd1    :   begin r_dw_fifo_wrstb <= {24'h0                     ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[03:0]  };  end
                        3'd2    :   begin r_dw_fifo_wrstb <= {20'h0                     ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[07:0]  };  end
                        3'd3    :   begin r_dw_fifo_wrstb <= {16'h0                     ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[11:0]  };  end
                        3'd4    :   begin r_dw_fifo_wrstb <= {12'h0                     ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[15:0]  };  end
                        3'd5    :   begin r_dw_fifo_wrstb <= { 8'h0                     ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[19:0]  };  end
                        3'd6    :   begin r_dw_fifo_wrstb <= { 4'h0                     ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[23:0]  };  end
                        3'd7    :   begin r_dw_fifo_wrstb <= {                           r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[27:0]  };  end
                        default:;
                    endcase
                end
            end

    // 32bit to 256 bit
            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld_dup0 == 1'b1 ) begin
                    case ( r_dw_fifo_cnt )
                        3'd0    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255: 32]  ,r_1ff_axi4_chx_wdata                                  };  end
                        3'd1    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255: 64]  ,r_1ff_axi4_chx_wdata         ,r_dw_fifo_wdata[ 31:0]  };  end
                        3'd2    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255: 96]  ,r_1ff_axi4_chx_wdata         ,r_dw_fifo_wdata[ 63:0]  };  end
                        3'd3    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:128]  ,r_1ff_axi4_chx_wdata         ,r_dw_fifo_wdata[ 95:0]  };  end
                        3'd4    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:160]  ,r_1ff_axi4_chx_wdata         ,r_dw_fifo_wdata[127:0]  };  end
                        3'd5    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:192]  ,r_1ff_axi4_chx_wdata         ,r_dw_fifo_wdata[159:0]  };  end
                        3'd6    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:224]  ,r_1ff_axi4_chx_wdata         ,r_dw_fifo_wdata[191:0]  };  end
                        3'd7    :   begin r_dw_fifo_wdata <= {                           r_1ff_axi4_chx_wdata         ,r_dw_fifo_wdata[223:0]  };  end
                        default:;
                    endcase
                end
            end

            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    if ( r_1ff_axi4_chx_wlast == 1'b1 ) begin
                        r_dw_fifo_wren <= 1'b1 ;
                    end else begin
                        if ( r_dw_fifo_cnt == 3'd7 ) begin
                            r_dw_fifo_wren <= 1'b1 ;
                        end else begin
                            r_dw_fifo_wren <= 1'b0 ;
                        end
                    end
                end else begin
                    r_dw_fifo_wren <= 1'b0 ;
                end
            end

        end else if ( p_axi4_channel_width == 16 ) begin

    // --------------------------------------------------------------------------
    // 64 channel
    // --------------------------------------------------------------------------

            reg     [3:0]                           r_dw_fifo_cnt                       = 4'd0;

            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    if ( r_1ff_axi4_chx_wlast == 1'b1 ) begin
                        r_dw_fifo_cnt <= 4'd0;
                    end else begin
                        r_dw_fifo_cnt <= r_dw_fifo_cnt + 1'b1 ;
                    end
                end
            end

    // 16 to 256 wrstb
            always @ ( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    case ( r_dw_fifo_cnt )
                        4'd0    :   begin r_dw_fifo_wrstb <= {30'h0             ,r_1ff_axi4_chx_wstrb                               };  end
                        4'd1    :   begin r_dw_fifo_wrstb <= {28'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[ 1:0 ] };  end
                        4'd2    :   begin r_dw_fifo_wrstb <= {26'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[ 3:0 ] };  end
                        4'd3    :   begin r_dw_fifo_wrstb <= {24'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[ 5:0 ] };  end
                        4'd4    :   begin r_dw_fifo_wrstb <= {22'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[ 7:0 ] };  end
                        4'd5    :   begin r_dw_fifo_wrstb <= {20'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[ 9:0 ] };  end
                        4'd6    :   begin r_dw_fifo_wrstb <= {18'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[11:0 ] };  end
                        4'd7    :   begin r_dw_fifo_wrstb <= {16'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[13:0 ] };  end
                        4'd8    :   begin r_dw_fifo_wrstb <= {14'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[15:0 ] };  end
                        4'd9    :   begin r_dw_fifo_wrstb <= {12'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[17:0 ] };  end
                        4'd10   :   begin r_dw_fifo_wrstb <= {10'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[19:0 ] };  end
                        4'd11   :   begin r_dw_fifo_wrstb <= { 8'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[21:0 ] };  end
                        4'd12   :   begin r_dw_fifo_wrstb <= { 6'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[23:0 ] };  end
                        4'd13   :   begin r_dw_fifo_wrstb <= { 4'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[25:0 ] };  end
                        4'd14   :   begin r_dw_fifo_wrstb <= { 2'h0             ,r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[27:0 ] };  end
                        4'd15   :   begin r_dw_fifo_wrstb <= {                   r_1ff_axi4_chx_wstrb       ,r_dw_fifo_wrstb[29:0 ] };  end
                        default:;
                    endcase
                end
             end

            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    case ( r_dw_fifo_cnt )
                        4'd0    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255: 16]  ,r_1ff_axi4_chx_wdata                           };  end
                        4'd1    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255: 32]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[15:0]  };  end
                        4'd2    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255: 48]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[31:0]  };  end
                        4'd3    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255: 64]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[47:0]  };  end
                        4'd4    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255: 80]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[63:0]  };  end
                        4'd5    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255: 96]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[79:0]  };  end
                        4'd6    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:112]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[95:0]  };  end
                        4'd7    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:128]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[111:0] };  end
                        4'd8    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:144]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[127:0] };  end
                        4'd9    :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:160]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[143:0] };  end
                        4'd10   :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:176]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[159:0] };  end
                        4'd11   :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:192]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[175:0] };  end
                        4'd12   :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:208]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[191:0] };  end
                        4'd13   :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:224]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[207:0] };  end
                        4'd14   :   begin r_dw_fifo_wdata <= {r_dw_fifo_wdata[255:240]  ,r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[223:0] };  end
                        4'd15   :   begin r_dw_fifo_wdata <= {                           r_1ff_axi4_chx_wdata   ,r_dw_fifo_wdata[239:0] };  end
                        default:;
                    endcase
                end
            end

            always @( posedge axi4_clk ) begin
                if ( r_1ff_axi4_chx_vld == 1'b1 ) begin
                    if ( r_1ff_axi4_chx_wlast == 1'b1 ) begin
                        r_dw_fifo_wren <= 1'b1 ;
                    end else begin
                        if ( r_dw_fifo_cnt == 4'd15 ) begin
                            r_dw_fifo_wren <= 1'b1 ;
                        end else begin
                            r_dw_fifo_wren <= 1'b0 ;
                        end
                    end
                end else begin
                    r_dw_fifo_wren <= 1'b0 ;
                end
            end
        end
    endgenerate

    // for timing
    always @( posedge axi4_clk  ) begin
        r_0ff_dw_fifo_wren  <= r_dw_fifo_wren  ;
        r_0ff_dw_fifo_wdata <= r_dw_fifo_wdata ;
        r_0ff_dw_fifo_wlast <= r_dw_fifo_wlast ;
        r_0ff_dw_fifo_wrstb <= r_dw_fifo_wrstb ;
    end

    always @( posedge axi4_clk  ) begin
        r_1ff_dw_fifo_wren  <= r_0ff_dw_fifo_wren  ;
        r_1ff_dw_fifo_wdata <= r_0ff_dw_fifo_wdata ;
        r_1ff_dw_fifo_wlast <= r_0ff_dw_fifo_wlast ;
        r_1ff_dw_fifo_wrstb <= r_0ff_dw_fifo_wrstb ;
    end

    //[288:288  : wlast
    //[287:256] : wrstb
    //[255:000] : data
    pd_sfifo  #(
        .p_mem_type                         ( "AUTO"                            ), // altera(AUTO, M20K, MLAB, logic_cells)
        // .p_output_reg_en                    ( 1                                 ),
        // .p_pipe_type                        ( 2                                 ),

        .p_width                            ( p_dw_fifo_width                   ),
        .p_depth                            ( p_dw_fifo_depth                   ),
        .p_pfull_thr                        ( p_dw_fifo_pfull_thr               ),
        .p_rd_latency                       ( 0                                 )
    ) u_fifo_dw(
        .clk                                ( axi4_clk                          ), // (i) clock
        .rst                                (~axi4_arestn                       ), // (i) async. reset (high active)
        .wren                               ( r_1ff_dw_fifo_wren                ), // (i)
        .wdat                               ({r_1ff_dw_fifo_wlast   ,
                                              r_1ff_dw_fifo_wrstb   ,
                                              r_1ff_dw_fifo_wdata     }         ), // (i)
        .rden                               ( dw_fifo_rden                      ), // (i)
        .rdat                               ( dw_fifo_dout                      ), // (o)
        .dcnt                               (                                   ), // (o)
        .pempty                             (                                   ), // (o)
        .pfull                              ( s_dw_fifo_pfull                   ), // (o) latency is 2 clock
        .full                               (                                   ), // (o)
        .empt                               ( s_dw_fifo_empty                   )  // (o) not empty latency is 2 clock
    );

    assign  dw_fifo_rready                  =~s_dw_fifo_empty                  ;

endmodule