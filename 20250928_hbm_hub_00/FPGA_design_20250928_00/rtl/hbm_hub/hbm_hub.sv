// =================================================================================================
// Copyright(C) 2025 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =================================================================================================
//
// =================================================================================================
// File Name        :   hbm_hub_top.sv
// Module           :   hbm_hub_top
// Function         :   hbm_hub_top
// Type             :   RTL
// -------------------------------------------------------------------------------------------------
// Update History   :
// -------------------------------------------------------------------------------------------------
// Rev.Level    Date            Coded by            Contents
// 0.0.1        2025/08/15      chen.jy             Create new
// =================================================================================================
// End Revision
// =================================================================================================
//
// =================================================================================================
// RTL Header
// =================================================================================================
`timescale 1 ps/1 ps
module hbm_hub #(
    parameter                               p_noc_num                           = 64
)(
    input                                   axi4_0_clk                          ,//(i)
    input                                   axi4_0_reset_n                      ,//(i)
    // axi0
    input   [  4:0]                         s_axi4_0_awid                       ,//(i)[4:0]
    input   [ 63:0]                         s_axi4_0_awaddr                     ,//(i)[63:0]
    input   [  7:0]                         s_axi4_0_awlen                      ,//(i)[7:0]
    input   [  2:0]                         s_axi4_0_awsize                     ,//(i)[2:0]
    input   [  1:0]                         s_axi4_0_awburst                    ,//(i)[1:0]
    input                                   s_axi4_0_awvalid                    ,//(i)
    output                                  s_axi4_0_awready                    ,//(o)
    input   [1023:0]                        s_axi4_0_wdata                      ,//(i)[1023:0]
    input   [127:0]                         s_axi4_0_wstrb                      ,//(i)[127:0]
    input                                   s_axi4_0_wlast                      ,//(i)
    input   [127:0]                         s_axi4_0_wuser                      ,//(i)[127:0]
    input                                   s_axi4_0_wvalid                     ,//(i)
    output                                  s_axi4_0_wready                     ,//(o)
    output  [  4:0]                         s_axi4_0_bid                        ,//(o)[4:0]
    output  [  1:0]                         s_axi4_0_bresp                      ,//(o)[1:0]
    output                                  s_axi4_0_bvalid                     ,//(o)
    input                                   s_axi4_0_bready                     ,//(i)
    input   [  4:0]                         s_axi4_0_arid                       ,//(i)[4:0]
    input   [ 63:0]                         s_axi4_0_araddr                     ,//(i)[63:0]
    input   [  7:0]                         s_axi4_0_arlen                      ,//(i)[7:0]
    input   [  2:0]                         s_axi4_0_arsize                     ,//(i)[2:0]
    input   [  1:0]                         s_axi4_0_arburst                    ,//(i)[1:0]
    input                                   s_axi4_0_arvalid                    ,//(i)
    output                                  s_axi4_0_arready                    ,//(o)
    output  [  4:0]                         s_axi4_0_rid                        ,//(o)[4:0]
    output  [1023:0]                        s_axi4_0_rdata                      ,//(o)[1023:0]
    output  [  1:0]                         s_axi4_0_rresp                      ,//(o)[1:0]
    output                                  s_axi4_0_rlast                      ,//(o)
    output  [127:0]                         s_axi4_0_ruser                      ,//(o)[127:0]
    output                                  s_axi4_0_rvalid                     ,//(o)
    input                                   s_axi4_0_rready                     ,//(i)
    // axi1
    input   [  4:0]                         s_axi4_1_awid                       ,//(i)[4:0]
    input   [ 63:0]                         s_axi4_1_awaddr                     ,//(i)[63:0]
    input   [  7:0]                         s_axi4_1_awlen                      ,//(i)[7:0]
    input   [  2:0]                         s_axi4_1_awsize                     ,//(i)[2:0]
    input   [  1:0]                         s_axi4_1_awburst                    ,//(i)[1:0]
    input                                   s_axi4_1_awvalid                    ,//(i)
    output                                  s_axi4_1_awready                    ,//(o)
    input   [1023:0]                        s_axi4_1_wdata                      ,//(i)[1023:0]
    input   [127:0]                         s_axi4_1_wstrb                      ,//(i)[127:0]
    input                                   s_axi4_1_wlast                      ,//(i)
    input   [127:0]                         s_axi4_1_wuser                      ,//(i)[127:0]
    input                                   s_axi4_1_wvalid                     ,//(i)
    output                                  s_axi4_1_wready                     ,//(o)
    output  [  4:0]                         s_axi4_1_bid                        ,//(o)[4:0]
    output  [  1:0]                         s_axi4_1_bresp                      ,//(o)[1:0]
    output                                  s_axi4_1_bvalid                     ,//(o)
    input                                   s_axi4_1_bready                     ,//(i)
    input   [  4:0]                         s_axi4_1_arid                       ,//(i)[4:0]
    input   [ 63:0]                         s_axi4_1_araddr                     ,//(i)[63:0]
    input   [  7:0]                         s_axi4_1_arlen                      ,//(i)[7:0]
    input   [  2:0]                         s_axi4_1_arsize                     ,//(i)[2:0]
    input   [  1:0]                         s_axi4_1_arburst                    ,//(i)[1:0]
    input                                   s_axi4_1_arvalid                    ,//(i)
    output                                  s_axi4_1_arready                    ,//(o)
    output  [  4:0]                         s_axi4_1_rid                        ,//(o)[4:0]
    output  [1023:0]                        s_axi4_1_rdata                      ,//(o)[1023:0]
    output  [  1:0]                         s_axi4_1_rresp                      ,//(o)[1:0]
    output                                  s_axi4_1_rlast                      ,//(o)
    output  [127:0]                         s_axi4_1_ruser                      ,//(o)[127:0]
    output                                  s_axi4_1_rvalid                     ,//(o)
    input                                   s_axi4_1_rready                     ,//(i)

    // axi2
    input   [  4:0]                         s_axi4_2_awid                       ,//(i)[4:0]
    input   [ 63:0]                         s_axi4_2_awaddr                     ,//(i)[63:0]
    input   [  7:0]                         s_axi4_2_awlen                      ,//(i)[7:0]
    input   [  2:0]                         s_axi4_2_awsize                     ,//(i)[2:0]
    input   [  1:0]                         s_axi4_2_awburst                    ,//(i)[1:0]
    input                                   s_axi4_2_awvalid                    ,//(i)
    output                                  s_axi4_2_awready                    ,//(o)
    input   [1023:0]                        s_axi4_2_wdata                      ,//(i)[1023:0]
    input   [127:0]                         s_axi4_2_wstrb                      ,//(i)[127:0]
    input                                   s_axi4_2_wlast                      ,//(i)
    input   [127:0]                         s_axi4_2_wuser                      ,//(i)[127:0]
    input                                   s_axi4_2_wvalid                     ,//(i)
    output                                  s_axi4_2_wready                     ,//(o)
    output  [  4:0]                         s_axi4_2_bid                        ,//(o)[4:0]
    output  [  1:0]                         s_axi4_2_bresp                      ,//(o)[1:0]
    output                                  s_axi4_2_bvalid                     ,//(o)
    input                                   s_axi4_2_bready                     ,//(i)
    input   [  4:0]                         s_axi4_2_arid                       ,//(i)[4:0]
    input   [ 63:0]                         s_axi4_2_araddr                     ,//(i)[63:0]
    input   [  7:0]                         s_axi4_2_arlen                      ,//(i)[7:0]
    input   [  2:0]                         s_axi4_2_arsize                     ,//(i)[2:0]
    input   [  1:0]                         s_axi4_2_arburst                    ,//(i)[1:0]
    input                                   s_axi4_2_arvalid                    ,//(i)
    output                                  s_axi4_2_arready                    ,//(o)
    output  [  4:0]                         s_axi4_2_rid                        ,//(o)[4:0]
    output  [1023:0]                        s_axi4_2_rdata                      ,//(o)[1023:0]
    output  [  1:0]                         s_axi4_2_rresp                      ,//(o)[1:0]
    output                                  s_axi4_2_rlast                      ,//(o)
    output  [127:0]                         s_axi4_2_ruser                      ,//(o)[127:0]
    output                                  s_axi4_2_rvalid                     ,//(o)
    input                                   s_axi4_2_rready                     ,//(i)
    // axi3
    input   [  4:0]                         s_axi4_3_awid                       ,//(i)[4:0]
    input   [ 63:0]                         s_axi4_3_awaddr                     ,//(i)[63:0]
    input   [  7:0]                         s_axi4_3_awlen                      ,//(i)[7:0]
    input   [  2:0]                         s_axi4_3_awsize                     ,//(i)[2:0]
    input   [  1:0]                         s_axi4_3_awburst                    ,//(i)[1:0]
    input                                   s_axi4_3_awvalid                    ,//(i)
    output                                  s_axi4_3_awready                    ,//(o)
    input   [1023:0]                        s_axi4_3_wdata                      ,//(i)[1023:0]
    input   [127:0]                         s_axi4_3_wstrb                      ,//(i)[127:0]
    input                                   s_axi4_3_wlast                      ,//(i)
    input   [127:0]                         s_axi4_3_wuser                      ,//(i)[127:0]
    input                                   s_axi4_3_wvalid                     ,//(i)
    output                                  s_axi4_3_wready                     ,//(o)
    output  [  4:0]                         s_axi4_3_bid                        ,//(o)[4:0]
    output  [  1:0]                         s_axi4_3_bresp                      ,//(o)[1:0]
    output                                  s_axi4_3_bvalid                     ,//(o)
    input                                   s_axi4_3_bready                     ,//(i)
    input   [  4:0]                         s_axi4_3_arid                       ,//(i)[4:0]
    input   [ 63:0]                         s_axi4_3_araddr                     ,//(i)[63:0]
    input   [  7:0]                         s_axi4_3_arlen                      ,//(i)[7:0]
    input   [  2:0]                         s_axi4_3_arsize                     ,//(i)[2:0]
    input   [  1:0]                         s_axi4_3_arburst                    ,//(i)[1:0]
    input                                   s_axi4_3_arvalid                    ,//(i)
    output                                  s_axi4_3_arready                    ,//(o)
    output  [  4:0]                         s_axi4_3_rid                        ,//(o)[4:0]
    output  [1023:0]                        s_axi4_3_rdata                      ,//(o)[1023:0]
    output  [  1:0]                         s_axi4_3_rresp                      ,//(o)[1:0]
    output                                  s_axi4_3_rlast                      ,//(o)
    output  [127:0]                         s_axi4_3_ruser                      ,//(o)[127:0]
    output                                  s_axi4_3_rvalid                     ,//(o)
    input                                   s_axi4_3_rready                     ,//(i)

    //noc 0
    output  [  6:0]                         s_noc_0_axi4_awid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_0_axi4_awaddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_0_axi4_awlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_0_axi4_awsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_0_axi4_awburst                ,//(o)[1:0]
    output                                  s_noc_0_axi4_awlock                 ,//(o)
    output  [  2:0]                         s_noc_0_axi4_awprot                 ,//(o)[2:0]
    output  [  3:0]                         s_noc_0_axi4_awqos                  ,//(o)[3:0]
    output  [ 10:0]                         s_noc_0_axi4_awuser                 ,//(o)[10:0]
    output                                  s_noc_0_axi4_awvalid                ,//(o)
    input                                   s_noc_0_axi4_awready                ,//(i)
    output  [255:0]                         s_noc_0_axi4_wdata                  ,//(o)[255:0]
    output  [ 31:0]                         s_noc_0_axi4_wstrb                  ,//(o)[31:0]
    output                                  s_noc_0_axi4_wlast                  ,//(o)
    output  [ 31:0]                         s_noc_0_axi4_wuser                  ,//(o)[31:0]
    output                                  s_noc_0_axi4_wvalid                 ,//(o)
    input                                   s_noc_0_axi4_wready                 ,//(i)
    input   [  6:0]                         s_noc_0_axi4_bid                    ,//(i)[6:0]
    input   [  1:0]                         s_noc_0_axi4_bresp                  ,//(i)[1:0]
    input                                   s_noc_0_axi4_bvalid                 ,//(i)
    output                                  s_noc_0_axi4_bready                 ,//(o)
    output  [  6:0]                         s_noc_0_axi4_arid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_0_axi4_araddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_0_axi4_arlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_0_axi4_arsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_0_axi4_arburst                ,//(o)[1:0]
    output                                  s_noc_0_axi4_arlock                 ,//(o)
    output  [  2:0]                         s_noc_0_axi4_arprot                 ,//(o)[  2:0]
    output  [  3:0]                         s_noc_0_axi4_arqos                  ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_0_axi4_aruser                 ,//(o)[ 10:0]
    output                                  s_noc_0_axi4_arvalid                ,//(o)
    input                                   s_noc_0_axi4_arready                ,//(i)
    input   [  6:0]                         s_noc_0_axi4_rid                    ,//(i)[6:0]
    input   [255:0]                         s_noc_0_axi4_rdata                  ,//(i)[255:0]
    input   [  1:0]                         s_noc_0_axi4_rresp                  ,//(i)[1:0]
    input   [  0:0]                         s_noc_0_axi4_rlast                  ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_0_axi4_ruser                  ,//(i)[ 31:0]
    input                                   s_noc_0_axi4_rvalid                 ,//(i)
    output                                  s_noc_0_axi4_rready                 ,//(o)
    //noc 1
    output  [  6:0]                         s_noc_1_axi4_awid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_1_axi4_awaddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_1_axi4_awlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_1_axi4_awsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_1_axi4_awburst                ,//(o)[1:0]
    output                                  s_noc_1_axi4_awlock                 ,//(o)
    output  [  2:0]                         s_noc_1_axi4_awprot                 ,//(o)[2:0]
    output  [  3:0]                         s_noc_1_axi4_awqos                  ,//(o)[3:0]
    output  [ 10:0]                         s_noc_1_axi4_awuser                 ,//(o)[10:0]
    output                                  s_noc_1_axi4_awvalid                ,//(o)
    input                                   s_noc_1_axi4_awready                ,//(i)
    output  [255:0]                         s_noc_1_axi4_wdata                  ,//(o)[255:0]
    output  [ 31:0]                         s_noc_1_axi4_wstrb                  ,//(o)[31:0]
    output                                  s_noc_1_axi4_wlast                  ,//(o)
    output  [ 31:0]                         s_noc_1_axi4_wuser                  ,//(o)[31:0]
    output                                  s_noc_1_axi4_wvalid                 ,//(o)
    input                                   s_noc_1_axi4_wready                 ,//(i)
    input   [  6:0]                         s_noc_1_axi4_bid                    ,//(i)[6:0]
    input   [  1:0]                         s_noc_1_axi4_bresp                  ,//(i)[1:0]
    input                                   s_noc_1_axi4_bvalid                 ,//(i)
    output                                  s_noc_1_axi4_bready                 ,//(o)
    output  [  6:0]                         s_noc_1_axi4_arid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_1_axi4_araddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_1_axi4_arlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_1_axi4_arsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_1_axi4_arburst                ,//(o)[1:0]
    output                                  s_noc_1_axi4_arlock                 ,//(o)
    output  [  2:0]                         s_noc_1_axi4_arprot                 ,//(o)[  2:0]
    output  [  3:0]                         s_noc_1_axi4_arqos                  ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_1_axi4_aruser                 ,//(o)[ 10:0]
    output                                  s_noc_1_axi4_arvalid                ,//(o)
    input                                   s_noc_1_axi4_arready                ,//(i)
    input   [  6:0]                         s_noc_1_axi4_rid                    ,//(i)[6:0]
    input   [255:0]                         s_noc_1_axi4_rdata                  ,//(i)[255:0]
    input   [  1:0]                         s_noc_1_axi4_rresp                  ,//(i)[1:0]
    input   [  0:0]                         s_noc_1_axi4_rlast                  ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_1_axi4_ruser                  ,//(i)[ 31:0]
    input                                   s_noc_1_axi4_rvalid                 ,//(i)
    output                                  s_noc_1_axi4_rready                 ,//(o)
    //noc 2
    output  [  6:0]                         s_noc_2_axi4_awid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_2_axi4_awaddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_2_axi4_awlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_2_axi4_awsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_2_axi4_awburst                ,//(o)[1:0]
    output                                  s_noc_2_axi4_awlock                 ,//(o)
    output  [  2:0]                         s_noc_2_axi4_awprot                 ,//(o)[2:0]
    output  [  3:0]                         s_noc_2_axi4_awqos                  ,//(o)[3:0]
    output  [ 10:0]                         s_noc_2_axi4_awuser                 ,//(o)[10:0]
    output                                  s_noc_2_axi4_awvalid                ,//(o)
    input                                   s_noc_2_axi4_awready                ,//(i)
    output  [255:0]                         s_noc_2_axi4_wdata                  ,//(o)[255:0]
    output  [ 31:0]                         s_noc_2_axi4_wstrb                  ,//(o)[31:0]
    output                                  s_noc_2_axi4_wlast                  ,//(o)
    output  [ 31:0]                         s_noc_2_axi4_wuser                  ,//(o)[31:0]
    output                                  s_noc_2_axi4_wvalid                 ,//(o)
    input                                   s_noc_2_axi4_wready                 ,//(i)
    input   [  6:0]                         s_noc_2_axi4_bid                    ,//(i)[6:0]
    input   [  1:0]                         s_noc_2_axi4_bresp                  ,//(i)[1:0]
    input                                   s_noc_2_axi4_bvalid                 ,//(i)
    output                                  s_noc_2_axi4_bready                 ,//(o)
    output  [  6:0]                         s_noc_2_axi4_arid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_2_axi4_araddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_2_axi4_arlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_2_axi4_arsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_2_axi4_arburst                ,//(o)[1:0]
    output                                  s_noc_2_axi4_arlock                 ,//(o)
    output  [  2:0]                         s_noc_2_axi4_arprot                 ,//(o)[  2:0]
    output  [  3:0]                         s_noc_2_axi4_arqos                  ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_2_axi4_aruser                 ,//(o)[ 10:0]
    output                                  s_noc_2_axi4_arvalid                ,//(o)
    input                                   s_noc_2_axi4_arready                ,//(i)
    input   [  6:0]                         s_noc_2_axi4_rid                    ,//(i)[6:0]
    input   [255:0]                         s_noc_2_axi4_rdata                  ,//(i)[255:0]
    input   [  1:0]                         s_noc_2_axi4_rresp                  ,//(i)[1:0]
    input   [  0:0]                         s_noc_2_axi4_rlast                  ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_2_axi4_ruser                  ,//(i)[ 31:0]
    input                                   s_noc_2_axi4_rvalid                 ,//(i)
    output                                  s_noc_2_axi4_rready                 ,//(o)
    //noc 3
    output  [  6:0]                         s_noc_3_axi4_awid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_3_axi4_awaddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_3_axi4_awlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_3_axi4_awsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_3_axi4_awburst                ,//(o)[1:0]
    output                                  s_noc_3_axi4_awlock                 ,//(o)
    output  [  2:0]                         s_noc_3_axi4_awprot                 ,//(o)[2:0]
    output  [  3:0]                         s_noc_3_axi4_awqos                  ,//(o)[3:0]
    output  [ 10:0]                         s_noc_3_axi4_awuser                 ,//(o)[10:0]
    output                                  s_noc_3_axi4_awvalid                ,//(o)
    input                                   s_noc_3_axi4_awready                ,//(i)
    output  [255:0]                         s_noc_3_axi4_wdata                  ,//(o)[255:0]
    output  [ 31:0]                         s_noc_3_axi4_wstrb                  ,//(o)[31:0]
    output                                  s_noc_3_axi4_wlast                  ,//(o)
    output  [ 31:0]                         s_noc_3_axi4_wuser                  ,//(o)[31:0]
    output                                  s_noc_3_axi4_wvalid                 ,//(o)
    input                                   s_noc_3_axi4_wready                 ,//(i)
    input   [  6:0]                         s_noc_3_axi4_bid                    ,//(i)[6:0]
    input   [  1:0]                         s_noc_3_axi4_bresp                  ,//(i)[1:0]
    input                                   s_noc_3_axi4_bvalid                 ,//(i)
    output                                  s_noc_3_axi4_bready                 ,//(o)
    output  [  6:0]                         s_noc_3_axi4_arid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_3_axi4_araddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_3_axi4_arlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_3_axi4_arsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_3_axi4_arburst                ,//(o)[1:0]
    output                                  s_noc_3_axi4_arlock                 ,//(o)
    output  [  2:0]                         s_noc_3_axi4_arprot                 ,//(o)[  2:0]
    output  [  3:0]                         s_noc_3_axi4_arqos                  ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_3_axi4_aruser                 ,//(o)[ 10:0]
    output                                  s_noc_3_axi4_arvalid                ,//(o)
    input                                   s_noc_3_axi4_arready                ,//(i)
    input   [  6:0]                         s_noc_3_axi4_rid                    ,//(i)[6:0]
    input   [255:0]                         s_noc_3_axi4_rdata                  ,//(i)[255:0]
    input   [  1:0]                         s_noc_3_axi4_rresp                  ,//(i)[1:0]
    input   [  0:0]                         s_noc_3_axi4_rlast                  ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_3_axi4_ruser                  ,//(i)[ 31:0]
    input                                   s_noc_3_axi4_rvalid                 ,//(i)
    output                                  s_noc_3_axi4_rready                 ,//(o)
    //noc 4
    output  [  6:0]                         s_noc_4_axi4_awid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_4_axi4_awaddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_4_axi4_awlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_4_axi4_awsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_4_axi4_awburst                ,//(o)[1:0]
    output                                  s_noc_4_axi4_awlock                 ,//(o)
    output  [  2:0]                         s_noc_4_axi4_awprot                 ,//(o)[2:0]
    output  [  3:0]                         s_noc_4_axi4_awqos                  ,//(o)[3:0]
    output  [ 10:0]                         s_noc_4_axi4_awuser                 ,//(o)[10:0]
    output                                  s_noc_4_axi4_awvalid                ,//(o)
    input                                   s_noc_4_axi4_awready                ,//(i)
    output  [255:0]                         s_noc_4_axi4_wdata                  ,//(o)[255:0]
    output  [ 31:0]                         s_noc_4_axi4_wstrb                  ,//(o)[31:0]
    output                                  s_noc_4_axi4_wlast                  ,//(o)
    output  [ 31:0]                         s_noc_4_axi4_wuser                  ,//(o)[31:0]
    output                                  s_noc_4_axi4_wvalid                 ,//(o)
    input                                   s_noc_4_axi4_wready                 ,//(i)
    input   [  6:0]                         s_noc_4_axi4_bid                    ,//(i)[6:0]
    input   [  1:0]                         s_noc_4_axi4_bresp                  ,//(i)[1:0]
    input                                   s_noc_4_axi4_bvalid                 ,//(i)
    output                                  s_noc_4_axi4_bready                 ,//(o)
    output  [  6:0]                         s_noc_4_axi4_arid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_4_axi4_araddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_4_axi4_arlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_4_axi4_arsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_4_axi4_arburst                ,//(o)[1:0]
    output                                  s_noc_4_axi4_arlock                 ,//(o)
    output  [  2:0]                         s_noc_4_axi4_arprot                 ,//(o)[  2:0]
    output  [  3:0]                         s_noc_4_axi4_arqos                  ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_4_axi4_aruser                 ,//(o)[ 10:0]
    output                                  s_noc_4_axi4_arvalid                ,//(o)
    input                                   s_noc_4_axi4_arready                ,//(i)
    input   [  6:0]                         s_noc_4_axi4_rid                    ,//(i)[6:0]
    input   [255:0]                         s_noc_4_axi4_rdata                  ,//(i)[255:0]
    input   [  1:0]                         s_noc_4_axi4_rresp                  ,//(i)[1:0]
    input   [  0:0]                         s_noc_4_axi4_rlast                  ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_4_axi4_ruser                  ,//(i)[ 31:0]
    input                                   s_noc_4_axi4_rvalid                 ,//(i)
    output                                  s_noc_4_axi4_rready                 ,//(o)
    //noc 5
    output  [  6:0]                         s_noc_5_axi4_awid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_5_axi4_awaddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_5_axi4_awlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_5_axi4_awsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_5_axi4_awburst                ,//(o)[1:0]
    output                                  s_noc_5_axi4_awlock                 ,//(o)
    output  [  2:0]                         s_noc_5_axi4_awprot                 ,//(o)[2:0]
    output  [  3:0]                         s_noc_5_axi4_awqos                  ,//(o)[3:0]
    output  [ 10:0]                         s_noc_5_axi4_awuser                 ,//(o)[10:0]
    output                                  s_noc_5_axi4_awvalid                ,//(o)
    input                                   s_noc_5_axi4_awready                ,//(i)
    output  [255:0]                         s_noc_5_axi4_wdata                  ,//(o)[255:0]
    output  [ 31:0]                         s_noc_5_axi4_wstrb                  ,//(o)[31:0]
    output                                  s_noc_5_axi4_wlast                  ,//(o)
    output  [ 31:0]                         s_noc_5_axi4_wuser                  ,//(o)[31:0]
    output                                  s_noc_5_axi4_wvalid                 ,//(o)
    input                                   s_noc_5_axi4_wready                 ,//(i)
    input   [  6:0]                         s_noc_5_axi4_bid                    ,//(i)[6:0]
    input   [  1:0]                         s_noc_5_axi4_bresp                  ,//(i)[1:0]
    input                                   s_noc_5_axi4_bvalid                 ,//(i)
    output                                  s_noc_5_axi4_bready                 ,//(o)
    output  [  6:0]                         s_noc_5_axi4_arid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_5_axi4_araddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_5_axi4_arlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_5_axi4_arsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_5_axi4_arburst                ,//(o)[1:0]
    output                                  s_noc_5_axi4_arlock                 ,//(o)
    output  [  2:0]                         s_noc_5_axi4_arprot                 ,//(o)[  2:0]
    output  [  3:0]                         s_noc_5_axi4_arqos                  ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_5_axi4_aruser                 ,//(o)[ 10:0]
    output                                  s_noc_5_axi4_arvalid                ,//(o)
    input                                   s_noc_5_axi4_arready                ,//(i)
    input   [  6:0]                         s_noc_5_axi4_rid                    ,//(i)[6:0]
    input   [255:0]                         s_noc_5_axi4_rdata                  ,//(i)[255:0]
    input   [  1:0]                         s_noc_5_axi4_rresp                  ,//(i)[1:0]
    input   [  0:0]                         s_noc_5_axi4_rlast                  ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_5_axi4_ruser                  ,//(i)[ 31:0]
    input                                   s_noc_5_axi4_rvalid                 ,//(i)
    output                                  s_noc_5_axi4_rready                 ,//(o)
    //noc 6
    output  [  6:0]                         s_noc_6_axi4_awid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_6_axi4_awaddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_6_axi4_awlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_6_axi4_awsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_6_axi4_awburst                ,//(o)[1:0]
    output                                  s_noc_6_axi4_awlock                 ,//(o)
    output  [  2:0]                         s_noc_6_axi4_awprot                 ,//(o)[2:0]
    output  [  3:0]                         s_noc_6_axi4_awqos                  ,//(o)[3:0]
    output  [ 10:0]                         s_noc_6_axi4_awuser                 ,//(o)[10:0]
    output                                  s_noc_6_axi4_awvalid                ,//(o)
    input                                   s_noc_6_axi4_awready                ,//(i)
    output  [255:0]                         s_noc_6_axi4_wdata                  ,//(o)[255:0]
    output  [ 31:0]                         s_noc_6_axi4_wstrb                  ,//(o)[31:0]
    output                                  s_noc_6_axi4_wlast                  ,//(o)
    output  [ 31:0]                         s_noc_6_axi4_wuser                  ,//(o)[31:0]
    output                                  s_noc_6_axi4_wvalid                 ,//(o)
    input                                   s_noc_6_axi4_wready                 ,//(i)
    input   [  6:0]                         s_noc_6_axi4_bid                    ,//(i)[6:0]
    input   [  1:0]                         s_noc_6_axi4_bresp                  ,//(i)[1:0]
    input                                   s_noc_6_axi4_bvalid                 ,//(i)
    output                                  s_noc_6_axi4_bready                 ,//(o)
    output  [  6:0]                         s_noc_6_axi4_arid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_6_axi4_araddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_6_axi4_arlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_6_axi4_arsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_6_axi4_arburst                ,//(o)[1:0]
    output                                  s_noc_6_axi4_arlock                 ,//(o)
    output  [  2:0]                         s_noc_6_axi4_arprot                 ,//(o)[  2:0]
    output  [  3:0]                         s_noc_6_axi4_arqos                  ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_6_axi4_aruser                 ,//(o)[ 10:0]
    output                                  s_noc_6_axi4_arvalid                ,//(o)
    input                                   s_noc_6_axi4_arready                ,//(i)
    input   [  6:0]                         s_noc_6_axi4_rid                    ,//(i)[6:0]
    input   [255:0]                         s_noc_6_axi4_rdata                  ,//(i)[255:0]
    input   [  1:0]                         s_noc_6_axi4_rresp                  ,//(i)[1:0]
    input   [  0:0]                         s_noc_6_axi4_rlast                  ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_6_axi4_ruser                  ,//(i)[ 31:0]
    input                                   s_noc_6_axi4_rvalid                 ,//(i)
    output                                  s_noc_6_axi4_rready                 ,//(o)
    //noc 7
    output  [  6:0]                         s_noc_7_axi4_awid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_7_axi4_awaddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_7_axi4_awlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_7_axi4_awsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_7_axi4_awburst                ,//(o)[1:0]
    output                                  s_noc_7_axi4_awlock                 ,//(o)
    output  [  2:0]                         s_noc_7_axi4_awprot                 ,//(o)[2:0]
    output  [  3:0]                         s_noc_7_axi4_awqos                  ,//(o)[3:0]
    output  [ 10:0]                         s_noc_7_axi4_awuser                 ,//(o)[10:0]
    output                                  s_noc_7_axi4_awvalid                ,//(o)
    input                                   s_noc_7_axi4_awready                ,//(i)
    output  [255:0]                         s_noc_7_axi4_wdata                  ,//(o)[255:0]
    output  [ 31:0]                         s_noc_7_axi4_wstrb                  ,//(o)[31:0]
    output                                  s_noc_7_axi4_wlast                  ,//(o)
    output  [ 31:0]                         s_noc_7_axi4_wuser                  ,//(o)[31:0]
    output                                  s_noc_7_axi4_wvalid                 ,//(o)
    input                                   s_noc_7_axi4_wready                 ,//(i)
    input   [  6:0]                         s_noc_7_axi4_bid                    ,//(i)[6:0]
    input   [  1:0]                         s_noc_7_axi4_bresp                  ,//(i)[1:0]
    input                                   s_noc_7_axi4_bvalid                 ,//(i)
    output                                  s_noc_7_axi4_bready                 ,//(o)
    output  [  6:0]                         s_noc_7_axi4_arid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_7_axi4_araddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_7_axi4_arlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_7_axi4_arsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_7_axi4_arburst                ,//(o)[1:0]
    output                                  s_noc_7_axi4_arlock                 ,//(o)
    output  [  2:0]                         s_noc_7_axi4_arprot                 ,//(o)[  2:0]
    output  [  3:0]                         s_noc_7_axi4_arqos                  ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_7_axi4_aruser                 ,//(o)[ 10:0]
    output                                  s_noc_7_axi4_arvalid                ,//(o)
    input                                   s_noc_7_axi4_arready                ,//(i)
    input   [  6:0]                         s_noc_7_axi4_rid                    ,//(i)[6:0]
    input   [255:0]                         s_noc_7_axi4_rdata                  ,//(i)[255:0]
    input   [  1:0]                         s_noc_7_axi4_rresp                  ,//(i)[1:0]
    input   [  0:0]                         s_noc_7_axi4_rlast                  ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_7_axi4_ruser                  ,//(i)[ 31:0]
    input                                   s_noc_7_axi4_rvalid                 ,//(i)
    output                                  s_noc_7_axi4_rready                 ,//(o)
    //noc 8
    output  [  6:0]                         s_noc_8_axi4_awid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_8_axi4_awaddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_8_axi4_awlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_8_axi4_awsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_8_axi4_awburst                ,//(o)[1:0]
    output                                  s_noc_8_axi4_awlock                 ,//(o)
    output  [  2:0]                         s_noc_8_axi4_awprot                 ,//(o)[2:0]
    output  [  3:0]                         s_noc_8_axi4_awqos                  ,//(o)[3:0]
    output  [ 10:0]                         s_noc_8_axi4_awuser                 ,//(o)[10:0]
    output                                  s_noc_8_axi4_awvalid                ,//(o)
    input                                   s_noc_8_axi4_awready                ,//(i)
    output  [255:0]                         s_noc_8_axi4_wdata                  ,//(o)[255:0]
    output  [ 31:0]                         s_noc_8_axi4_wstrb                  ,//(o)[31:0]
    output                                  s_noc_8_axi4_wlast                  ,//(o)
    output  [ 31:0]                         s_noc_8_axi4_wuser                  ,//(o)[31:0]
    output                                  s_noc_8_axi4_wvalid                 ,//(o)
    input                                   s_noc_8_axi4_wready                 ,//(i)
    input   [  6:0]                         s_noc_8_axi4_bid                    ,//(i)[6:0]
    input   [  1:0]                         s_noc_8_axi4_bresp                  ,//(i)[1:0]
    input                                   s_noc_8_axi4_bvalid                 ,//(i)
    output                                  s_noc_8_axi4_bready                 ,//(o)
    output  [  6:0]                         s_noc_8_axi4_arid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_8_axi4_araddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_8_axi4_arlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_8_axi4_arsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_8_axi4_arburst                ,//(o)[1:0]
    output                                  s_noc_8_axi4_arlock                 ,//(o)
    output  [  2:0]                         s_noc_8_axi4_arprot                 ,//(o)[  2:0]
    output  [  3:0]                         s_noc_8_axi4_arqos                  ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_8_axi4_aruser                 ,//(o)[ 10:0]
    output                                  s_noc_8_axi4_arvalid                ,//(o)
    input                                   s_noc_8_axi4_arready                ,//(i)
    input   [  6:0]                         s_noc_8_axi4_rid                    ,//(i)[6:0]
    input   [255:0]                         s_noc_8_axi4_rdata                  ,//(i)[255:0]
    input   [  1:0]                         s_noc_8_axi4_rresp                  ,//(i)[1:0]
    input   [  0:0]                         s_noc_8_axi4_rlast                  ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_8_axi4_ruser                  ,//(i)[ 31:0]
    input                                   s_noc_8_axi4_rvalid                 ,//(i)
    output                                  s_noc_8_axi4_rready                 ,//(o)
    //noc 9
    output  [  6:0]                         s_noc_9_axi4_awid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_9_axi4_awaddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_9_axi4_awlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_9_axi4_awsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_9_axi4_awburst                ,//(o)[1:0]
    output                                  s_noc_9_axi4_awlock                 ,//(o)
    output  [  2:0]                         s_noc_9_axi4_awprot                 ,//(o)[2:0]
    output  [  3:0]                         s_noc_9_axi4_awqos                  ,//(o)[3:0]
    output  [ 10:0]                         s_noc_9_axi4_awuser                 ,//(o)[10:0]
    output                                  s_noc_9_axi4_awvalid                ,//(o)
    input                                   s_noc_9_axi4_awready                ,//(i)
    output  [255:0]                         s_noc_9_axi4_wdata                  ,//(o)[255:0]
    output  [ 31:0]                         s_noc_9_axi4_wstrb                  ,//(o)[31:0]
    output                                  s_noc_9_axi4_wlast                  ,//(o)
    output  [ 31:0]                         s_noc_9_axi4_wuser                  ,//(o)[31:0]
    output                                  s_noc_9_axi4_wvalid                 ,//(o)
    input                                   s_noc_9_axi4_wready                 ,//(i)
    input   [  6:0]                         s_noc_9_axi4_bid                    ,//(i)[6:0]
    input   [  1:0]                         s_noc_9_axi4_bresp                  ,//(i)[1:0]
    input                                   s_noc_9_axi4_bvalid                 ,//(i)
    output                                  s_noc_9_axi4_bready                 ,//(o)
    output  [  6:0]                         s_noc_9_axi4_arid                   ,//(o)[6:0]
    output  [ 43:0]                         s_noc_9_axi4_araddr                 ,//(o)[43:0]
    output  [  7:0]                         s_noc_9_axi4_arlen                  ,//(o)[7:0]
    output  [  2:0]                         s_noc_9_axi4_arsize                 ,//(o)[2:0]
    output  [  1:0]                         s_noc_9_axi4_arburst                ,//(o)[1:0]
    output                                  s_noc_9_axi4_arlock                 ,//(o)
    output  [  2:0]                         s_noc_9_axi4_arprot                 ,//(o)[  2:0]
    output  [  3:0]                         s_noc_9_axi4_arqos                  ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_9_axi4_aruser                 ,//(o)[ 10:0]
    output                                  s_noc_9_axi4_arvalid                ,//(o)
    input                                   s_noc_9_axi4_arready                ,//(i)
    input   [  6:0]                         s_noc_9_axi4_rid                    ,//(i)[6:0]
    input   [255:0]                         s_noc_9_axi4_rdata                  ,//(i)[255:0]
    input   [  1:0]                         s_noc_9_axi4_rresp                  ,//(i)[1:0]
    input   [  0:0]                         s_noc_9_axi4_rlast                  ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_9_axi4_ruser                  ,//(i)[ 31:0]
    input                                   s_noc_9_axi4_rvalid                 ,//(i)
    output                                  s_noc_9_axi4_rready                 ,//(o)
    //noc 10
    output  [  6:0]                         s_noc_10_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_10_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_10_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_10_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_10_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_10_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_10_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_10_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_10_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_10_axi4_awvalid               ,//(o)
    input                                   s_noc_10_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_10_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_10_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_10_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_10_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_10_axi4_wvalid                ,//(o)
    input                                   s_noc_10_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_10_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_10_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_10_axi4_bvalid                ,//(i)
    output                                  s_noc_10_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_10_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_10_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_10_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_10_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_10_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_10_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_10_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_10_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_10_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_10_axi4_arvalid               ,//(o)
    input                                   s_noc_10_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_10_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_10_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_10_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_10_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_10_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_10_axi4_rvalid                ,//(i)
    output                                  s_noc_10_axi4_rready                ,//(o)
    //noc 11
    output  [  6:0]                         s_noc_11_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_11_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_11_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_11_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_11_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_11_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_11_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_11_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_11_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_11_axi4_awvalid               ,//(o)
    input                                   s_noc_11_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_11_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_11_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_11_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_11_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_11_axi4_wvalid                ,//(o)
    input                                   s_noc_11_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_11_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_11_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_11_axi4_bvalid                ,//(i)
    output                                  s_noc_11_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_11_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_11_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_11_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_11_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_11_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_11_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_11_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_11_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_11_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_11_axi4_arvalid               ,//(o)
    input                                   s_noc_11_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_11_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_11_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_11_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_11_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_11_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_11_axi4_rvalid                ,//(i)
    output                                  s_noc_11_axi4_rready                ,//(o)
    //noc 12
    output  [  6:0]                         s_noc_12_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_12_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_12_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_12_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_12_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_12_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_12_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_12_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_12_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_12_axi4_awvalid               ,//(o)
    input                                   s_noc_12_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_12_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_12_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_12_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_12_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_12_axi4_wvalid                ,//(o)
    input                                   s_noc_12_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_12_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_12_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_12_axi4_bvalid                ,//(i)
    output                                  s_noc_12_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_12_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_12_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_12_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_12_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_12_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_12_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_12_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_12_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_12_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_12_axi4_arvalid               ,//(o)
    input                                   s_noc_12_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_12_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_12_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_12_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_12_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_12_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_12_axi4_rvalid                ,//(i)
    output                                  s_noc_12_axi4_rready                ,//(o)
    //noc 13
    output  [  6:0]                         s_noc_13_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_13_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_13_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_13_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_13_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_13_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_13_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_13_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_13_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_13_axi4_awvalid               ,//(o)
    input                                   s_noc_13_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_13_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_13_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_13_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_13_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_13_axi4_wvalid                ,//(o)
    input                                   s_noc_13_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_13_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_13_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_13_axi4_bvalid                ,//(i)
    output                                  s_noc_13_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_13_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_13_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_13_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_13_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_13_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_13_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_13_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_13_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_13_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_13_axi4_arvalid               ,//(o)
    input                                   s_noc_13_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_13_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_13_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_13_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_13_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_13_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_13_axi4_rvalid                ,//(i)
    output                                  s_noc_13_axi4_rready                ,//(o)
    //noc 14
    output  [  6:0]                         s_noc_14_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_14_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_14_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_14_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_14_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_14_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_14_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_14_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_14_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_14_axi4_awvalid               ,//(o)
    input                                   s_noc_14_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_14_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_14_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_14_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_14_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_14_axi4_wvalid                ,//(o)
    input                                   s_noc_14_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_14_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_14_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_14_axi4_bvalid                ,//(i)
    output                                  s_noc_14_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_14_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_14_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_14_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_14_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_14_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_14_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_14_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_14_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_14_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_14_axi4_arvalid               ,//(o)
    input                                   s_noc_14_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_14_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_14_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_14_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_14_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_14_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_14_axi4_rvalid                ,//(i)
    output                                  s_noc_14_axi4_rready                ,//(o)

    //noc 15
    output  [  6:0]                         s_noc_15_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_15_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_15_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_15_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_15_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_15_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_15_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_15_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_15_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_15_axi4_awvalid               ,//(o)
    input                                   s_noc_15_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_15_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_15_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_15_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_15_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_15_axi4_wvalid                ,//(o)
    input                                   s_noc_15_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_15_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_15_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_15_axi4_bvalid                ,//(i)
    output                                  s_noc_15_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_15_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_15_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_15_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_15_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_15_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_15_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_15_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_15_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_15_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_15_axi4_arvalid               ,//(o)
    input                                   s_noc_15_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_15_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_15_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_15_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_15_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_15_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_15_axi4_rvalid                ,//(i)
    output                                  s_noc_15_axi4_rready                ,//(o)

    //noc 16
    output  [  6:0]                         s_noc_16_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_16_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_16_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_16_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_16_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_16_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_16_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_16_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_16_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_16_axi4_awvalid               ,//(o)
    input                                   s_noc_16_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_16_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_16_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_16_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_16_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_16_axi4_wvalid                ,//(o)
    input                                   s_noc_16_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_16_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_16_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_16_axi4_bvalid                ,//(i)
    output                                  s_noc_16_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_16_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_16_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_16_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_16_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_16_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_16_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_16_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_16_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_16_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_16_axi4_arvalid               ,//(o)
    input                                   s_noc_16_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_16_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_16_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_16_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_16_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_16_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_16_axi4_rvalid                ,//(i)
    output                                  s_noc_16_axi4_rready                ,//(o)
    //noc 17
    output  [  6:0]                         s_noc_17_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_17_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_17_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_17_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_17_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_17_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_17_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_17_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_17_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_17_axi4_awvalid               ,//(o)
    input                                   s_noc_17_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_17_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_17_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_17_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_17_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_17_axi4_wvalid                ,//(o)
    input                                   s_noc_17_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_17_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_17_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_17_axi4_bvalid                ,//(i)
    output                                  s_noc_17_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_17_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_17_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_17_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_17_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_17_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_17_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_17_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_17_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_17_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_17_axi4_arvalid               ,//(o)
    input                                   s_noc_17_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_17_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_17_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_17_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_17_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_17_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_17_axi4_rvalid                ,//(i)
    output                                  s_noc_17_axi4_rready                ,//(o)
    //noc 18
    output  [  6:0]                         s_noc_18_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_18_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_18_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_18_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_18_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_18_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_18_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_18_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_18_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_18_axi4_awvalid               ,//(o)
    input                                   s_noc_18_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_18_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_18_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_18_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_18_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_18_axi4_wvalid                ,//(o)
    input                                   s_noc_18_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_18_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_18_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_18_axi4_bvalid                ,//(i)
    output                                  s_noc_18_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_18_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_18_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_18_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_18_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_18_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_18_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_18_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_18_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_18_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_18_axi4_arvalid               ,//(o)
    input                                   s_noc_18_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_18_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_18_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_18_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_18_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_18_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_18_axi4_rvalid                ,//(i)
    output                                  s_noc_18_axi4_rready                ,//(o)
    //noc 19
    output  [  6:0]                         s_noc_19_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_19_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_19_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_19_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_19_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_19_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_19_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_19_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_19_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_19_axi4_awvalid               ,//(o)
    input                                   s_noc_19_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_19_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_19_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_19_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_19_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_19_axi4_wvalid                ,//(o)
    input                                   s_noc_19_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_19_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_19_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_19_axi4_bvalid                ,//(i)
    output                                  s_noc_19_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_19_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_19_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_19_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_19_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_19_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_19_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_19_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_19_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_19_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_19_axi4_arvalid               ,//(o)
    input                                   s_noc_19_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_19_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_19_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_19_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_19_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_19_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_19_axi4_rvalid                ,//(i)
    output                                  s_noc_19_axi4_rready                ,//(o)
    //noc 20
    output  [  6:0]                         s_noc_20_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_20_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_20_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_20_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_20_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_20_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_20_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_20_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_20_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_20_axi4_awvalid               ,//(o)
    input                                   s_noc_20_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_20_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_20_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_20_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_20_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_20_axi4_wvalid                ,//(o)
    input                                   s_noc_20_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_20_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_20_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_20_axi4_bvalid                ,//(i)
    output                                  s_noc_20_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_20_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_20_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_20_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_20_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_20_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_20_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_20_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_20_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_20_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_20_axi4_arvalid               ,//(o)
    input                                   s_noc_20_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_20_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_20_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_20_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_20_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_20_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_20_axi4_rvalid                ,//(i)
    output                                  s_noc_20_axi4_rready                ,//(o)
    //noc 21
    output  [  6:0]                         s_noc_21_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_21_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_21_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_21_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_21_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_21_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_21_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_21_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_21_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_21_axi4_awvalid               ,//(o)
    input                                   s_noc_21_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_21_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_21_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_21_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_21_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_21_axi4_wvalid                ,//(o)
    input                                   s_noc_21_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_21_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_21_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_21_axi4_bvalid                ,//(i)
    output                                  s_noc_21_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_21_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_21_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_21_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_21_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_21_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_21_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_21_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_21_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_21_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_21_axi4_arvalid               ,//(o)
    input                                   s_noc_21_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_21_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_21_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_21_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_21_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_21_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_21_axi4_rvalid                ,//(i)
    output                                  s_noc_21_axi4_rready                ,//(o)
    //noc 22
    output  [  6:0]                         s_noc_22_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_22_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_22_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_22_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_22_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_22_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_22_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_22_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_22_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_22_axi4_awvalid               ,//(o)
    input                                   s_noc_22_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_22_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_22_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_22_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_22_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_22_axi4_wvalid                ,//(o)
    input                                   s_noc_22_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_22_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_22_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_22_axi4_bvalid                ,//(i)
    output                                  s_noc_22_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_22_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_22_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_22_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_22_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_22_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_22_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_22_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_22_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_22_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_22_axi4_arvalid               ,//(o)
    input                                   s_noc_22_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_22_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_22_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_22_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_22_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_22_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_22_axi4_rvalid                ,//(i)
    output                                  s_noc_22_axi4_rready                ,//(o)
    //noc 23
    output  [  6:0]                         s_noc_23_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_23_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_23_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_23_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_23_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_23_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_23_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_23_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_23_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_23_axi4_awvalid               ,//(o)
    input                                   s_noc_23_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_23_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_23_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_23_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_23_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_23_axi4_wvalid                ,//(o)
    input                                   s_noc_23_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_23_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_23_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_23_axi4_bvalid                ,//(i)
    output                                  s_noc_23_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_23_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_23_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_23_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_23_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_23_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_23_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_23_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_23_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_23_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_23_axi4_arvalid               ,//(o)
    input                                   s_noc_23_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_23_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_23_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_23_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_23_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_23_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_23_axi4_rvalid                ,//(i)
    output                                  s_noc_23_axi4_rready                ,//(o)
    //noc 24
    output  [  6:0]                         s_noc_24_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_24_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_24_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_24_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_24_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_24_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_24_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_24_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_24_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_24_axi4_awvalid               ,//(o)
    input                                   s_noc_24_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_24_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_24_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_24_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_24_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_24_axi4_wvalid                ,//(o)
    input                                   s_noc_24_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_24_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_24_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_24_axi4_bvalid                ,//(i)
    output                                  s_noc_24_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_24_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_24_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_24_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_24_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_24_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_24_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_24_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_24_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_24_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_24_axi4_arvalid               ,//(o)
    input                                   s_noc_24_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_24_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_24_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_24_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_24_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_24_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_24_axi4_rvalid                ,//(i)
    output                                  s_noc_24_axi4_rready                ,//(o)
     //noc 25
    output  [  6:0]                         s_noc_25_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_25_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_25_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_25_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_25_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_25_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_25_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_25_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_25_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_25_axi4_awvalid               ,//(o)
    input                                   s_noc_25_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_25_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_25_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_25_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_25_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_25_axi4_wvalid                ,//(o)
    input                                   s_noc_25_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_25_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_25_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_25_axi4_bvalid                ,//(i)
    output                                  s_noc_25_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_25_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_25_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_25_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_25_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_25_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_25_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_25_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_25_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_25_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_25_axi4_arvalid               ,//(o)
    input                                   s_noc_25_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_25_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_25_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_25_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_25_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_25_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_25_axi4_rvalid                ,//(i)
    output                                  s_noc_25_axi4_rready                ,//(o)
    //noc 26
    output  [  6:0]                         s_noc_26_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_26_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_26_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_26_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_26_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_26_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_26_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_26_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_26_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_26_axi4_awvalid               ,//(o)
    input                                   s_noc_26_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_26_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_26_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_26_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_26_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_26_axi4_wvalid                ,//(o)
    input                                   s_noc_26_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_26_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_26_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_26_axi4_bvalid                ,//(i)
    output                                  s_noc_26_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_26_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_26_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_26_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_26_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_26_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_26_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_26_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_26_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_26_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_26_axi4_arvalid               ,//(o)
    input                                   s_noc_26_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_26_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_26_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_26_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_26_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_26_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_26_axi4_rvalid                ,//(i)
    output                                  s_noc_26_axi4_rready                ,//(o)
    //noc 27
    output  [  6:0]                         s_noc_27_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_27_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_27_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_27_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_27_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_27_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_27_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_27_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_27_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_27_axi4_awvalid               ,//(o)
    input                                   s_noc_27_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_27_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_27_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_27_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_27_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_27_axi4_wvalid                ,//(o)
    input                                   s_noc_27_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_27_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_27_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_27_axi4_bvalid                ,//(i)
    output                                  s_noc_27_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_27_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_27_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_27_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_27_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_27_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_27_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_27_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_27_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_27_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_27_axi4_arvalid               ,//(o)
    input                                   s_noc_27_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_27_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_27_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_27_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_27_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_27_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_27_axi4_rvalid                ,//(i)
    output                                  s_noc_27_axi4_rready                ,//(o)
    //noc 28
    output  [  6:0]                         s_noc_28_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_28_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_28_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_28_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_28_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_28_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_28_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_28_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_28_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_28_axi4_awvalid               ,//(o)
    input                                   s_noc_28_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_28_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_28_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_28_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_28_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_28_axi4_wvalid                ,//(o)
    input                                   s_noc_28_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_28_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_28_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_28_axi4_bvalid                ,//(i)
    output                                  s_noc_28_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_28_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_28_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_28_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_28_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_28_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_28_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_28_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_28_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_28_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_28_axi4_arvalid               ,//(o)
    input                                   s_noc_28_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_28_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_28_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_28_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_28_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_28_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_28_axi4_rvalid                ,//(i)
    output                                  s_noc_28_axi4_rready                ,//(o)
    //noc 29
    output  [  6:0]                         s_noc_29_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_29_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_29_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_29_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_29_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_29_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_29_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_29_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_29_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_29_axi4_awvalid               ,//(o)
    input                                   s_noc_29_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_29_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_29_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_29_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_29_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_29_axi4_wvalid                ,//(o)
    input                                   s_noc_29_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_29_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_29_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_29_axi4_bvalid                ,//(i)
    output                                  s_noc_29_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_29_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_29_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_29_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_29_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_29_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_29_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_29_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_29_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_29_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_29_axi4_arvalid               ,//(o)
    input                                   s_noc_29_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_29_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_29_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_29_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_29_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_29_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_29_axi4_rvalid                ,//(i)
    output                                  s_noc_29_axi4_rready                ,//(o)
    //noc 30
    output  [  6:0]                         s_noc_30_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_30_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_30_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_30_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_30_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_30_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_30_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_30_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_30_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_30_axi4_awvalid               ,//(o)
    input                                   s_noc_30_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_30_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_30_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_30_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_30_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_30_axi4_wvalid                ,//(o)
    input                                   s_noc_30_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_30_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_30_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_30_axi4_bvalid                ,//(i)
    output                                  s_noc_30_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_30_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_30_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_30_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_30_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_30_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_30_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_30_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_30_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_30_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_30_axi4_arvalid               ,//(o)
    input                                   s_noc_30_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_30_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_30_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_30_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_30_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_30_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_30_axi4_rvalid                ,//(i)
    output                                  s_noc_30_axi4_rready                ,//(o)

    //noc 31
    output  [  6:0]                         s_noc_31_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_31_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_31_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_31_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_31_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_31_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_31_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_31_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_31_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_31_axi4_awvalid               ,//(o)
    input                                   s_noc_31_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_31_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_31_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_31_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_31_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_31_axi4_wvalid                ,//(o)
    input                                   s_noc_31_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_31_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_31_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_31_axi4_bvalid                ,//(i)
    output                                  s_noc_31_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_31_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_31_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_31_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_31_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_31_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_31_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_31_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_31_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_31_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_31_axi4_arvalid               ,//(o)
    input                                   s_noc_31_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_31_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_31_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_31_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_31_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_31_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_31_axi4_rvalid                ,//(i)
    output                                  s_noc_31_axi4_rready                ,//(o)

    //noc 32
    output  [  6:0]                         s_noc_32_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_32_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_32_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_32_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_32_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_32_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_32_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_32_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_32_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_32_axi4_awvalid               ,//(o)
    input                                   s_noc_32_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_32_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_32_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_32_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_32_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_32_axi4_wvalid                ,//(o)
    input                                   s_noc_32_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_32_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_32_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_32_axi4_bvalid                ,//(i)
    output                                  s_noc_32_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_32_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_32_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_32_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_32_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_32_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_32_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_32_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_32_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_32_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_32_axi4_arvalid               ,//(o)
    input                                   s_noc_32_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_32_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_32_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_32_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_32_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_32_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_32_axi4_rvalid                ,//(i)
    output                                  s_noc_32_axi4_rready                ,//(o)
    //noc 33
    output  [  6:0]                         s_noc_33_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_33_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_33_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_33_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_33_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_33_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_33_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_33_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_33_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_33_axi4_awvalid               ,//(o)
    input                                   s_noc_33_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_33_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_33_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_33_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_33_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_33_axi4_wvalid                ,//(o)
    input                                   s_noc_33_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_33_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_33_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_33_axi4_bvalid                ,//(i)
    output                                  s_noc_33_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_33_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_33_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_33_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_33_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_33_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_33_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_33_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_33_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_33_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_33_axi4_arvalid               ,//(o)
    input                                   s_noc_33_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_33_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_33_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_33_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_33_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_33_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_33_axi4_rvalid                ,//(i)
    output                                  s_noc_33_axi4_rready                ,//(o)
    //noc 34
    output  [  6:0]                         s_noc_34_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_34_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_34_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_34_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_34_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_34_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_34_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_34_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_34_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_34_axi4_awvalid               ,//(o)
    input                                   s_noc_34_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_34_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_34_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_34_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_34_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_34_axi4_wvalid                ,//(o)
    input                                   s_noc_34_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_34_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_34_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_34_axi4_bvalid                ,//(i)
    output                                  s_noc_34_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_34_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_34_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_34_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_34_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_34_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_34_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_34_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_34_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_34_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_34_axi4_arvalid               ,//(o)
    input                                   s_noc_34_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_34_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_34_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_34_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_34_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_34_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_34_axi4_rvalid                ,//(i)
    output                                  s_noc_34_axi4_rready                ,//(o)
    //noc 35
    output  [  6:0]                         s_noc_35_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_35_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_35_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_35_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_35_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_35_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_35_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_35_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_35_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_35_axi4_awvalid               ,//(o)
    input                                   s_noc_35_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_35_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_35_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_35_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_35_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_35_axi4_wvalid                ,//(o)
    input                                   s_noc_35_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_35_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_35_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_35_axi4_bvalid                ,//(i)
    output                                  s_noc_35_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_35_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_35_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_35_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_35_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_35_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_35_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_35_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_35_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_35_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_35_axi4_arvalid               ,//(o)
    input                                   s_noc_35_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_35_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_35_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_35_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_35_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_35_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_35_axi4_rvalid                ,//(i)
    output                                  s_noc_35_axi4_rready                ,//(o)
    //noc 36
    output  [  6:0]                         s_noc_36_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_36_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_36_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_36_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_36_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_36_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_36_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_36_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_36_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_36_axi4_awvalid               ,//(o)
    input                                   s_noc_36_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_36_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_36_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_36_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_36_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_36_axi4_wvalid                ,//(o)
    input                                   s_noc_36_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_36_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_36_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_36_axi4_bvalid                ,//(i)
    output                                  s_noc_36_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_36_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_36_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_36_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_36_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_36_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_36_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_36_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_36_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_36_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_36_axi4_arvalid               ,//(o)
    input                                   s_noc_36_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_36_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_36_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_36_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_36_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_36_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_36_axi4_rvalid                ,//(i)
    output                                  s_noc_36_axi4_rready                ,//(o)
    //noc 37
    output  [  6:0]                         s_noc_37_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_37_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_37_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_37_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_37_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_37_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_37_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_37_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_37_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_37_axi4_awvalid               ,//(o)
    input                                   s_noc_37_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_37_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_37_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_37_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_37_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_37_axi4_wvalid                ,//(o)
    input                                   s_noc_37_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_37_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_37_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_37_axi4_bvalid                ,//(i)
    output                                  s_noc_37_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_37_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_37_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_37_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_37_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_37_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_37_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_37_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_37_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_37_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_37_axi4_arvalid               ,//(o)
    input                                   s_noc_37_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_37_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_37_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_37_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_37_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_37_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_37_axi4_rvalid                ,//(i)
    output                                  s_noc_37_axi4_rready                ,//(o)
    //noc 38
    output  [  6:0]                         s_noc_38_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_38_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_38_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_38_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_38_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_38_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_38_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_38_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_38_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_38_axi4_awvalid               ,//(o)
    input                                   s_noc_38_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_38_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_38_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_38_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_38_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_38_axi4_wvalid                ,//(o)
    input                                   s_noc_38_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_38_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_38_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_38_axi4_bvalid                ,//(i)
    output                                  s_noc_38_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_38_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_38_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_38_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_38_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_38_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_38_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_38_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_38_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_38_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_38_axi4_arvalid               ,//(o)
    input                                   s_noc_38_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_38_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_38_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_38_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_38_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_38_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_38_axi4_rvalid                ,//(i)
    output                                  s_noc_38_axi4_rready                ,//(o)
    //noc 39
    output  [  6:0]                         s_noc_39_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_39_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_39_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_39_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_39_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_39_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_39_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_39_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_39_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_39_axi4_awvalid               ,//(o)
    input                                   s_noc_39_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_39_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_39_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_39_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_39_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_39_axi4_wvalid                ,//(o)
    input                                   s_noc_39_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_39_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_39_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_39_axi4_bvalid                ,//(i)
    output                                  s_noc_39_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_39_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_39_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_39_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_39_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_39_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_39_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_39_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_39_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_39_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_39_axi4_arvalid               ,//(o)
    input                                   s_noc_39_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_39_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_39_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_39_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_39_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_39_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_39_axi4_rvalid                ,//(i)
    output                                  s_noc_39_axi4_rready                ,//(o)
    //noc 40
    output  [  6:0]                         s_noc_40_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_40_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_40_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_40_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_40_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_40_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_40_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_40_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_40_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_40_axi4_awvalid               ,//(o)
    input                                   s_noc_40_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_40_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_40_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_40_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_40_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_40_axi4_wvalid                ,//(o)
    input                                   s_noc_40_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_40_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_40_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_40_axi4_bvalid                ,//(i)
    output                                  s_noc_40_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_40_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_40_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_40_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_40_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_40_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_40_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_40_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_40_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_40_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_40_axi4_arvalid               ,//(o)
    input                                   s_noc_40_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_40_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_40_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_40_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_40_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_40_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_40_axi4_rvalid                ,//(i)
    output                                  s_noc_40_axi4_rready                ,//(o)
     //noc 41
    output  [  6:0]                         s_noc_41_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_41_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_41_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_41_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_41_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_41_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_41_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_41_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_41_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_41_axi4_awvalid               ,//(o)
    input                                   s_noc_41_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_41_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_41_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_41_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_41_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_41_axi4_wvalid                ,//(o)
    input                                   s_noc_41_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_41_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_41_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_41_axi4_bvalid                ,//(i)
    output                                  s_noc_41_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_41_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_41_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_41_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_41_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_41_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_41_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_41_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_41_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_41_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_41_axi4_arvalid               ,//(o)
    input                                   s_noc_41_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_41_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_41_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_41_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_41_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_41_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_41_axi4_rvalid                ,//(i)
    output                                  s_noc_41_axi4_rready                ,//(o)
    //noc 42
    output  [  6:0]                         s_noc_42_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_42_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_42_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_42_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_42_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_42_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_42_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_42_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_42_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_42_axi4_awvalid               ,//(o)
    input                                   s_noc_42_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_42_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_42_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_42_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_42_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_42_axi4_wvalid                ,//(o)
    input                                   s_noc_42_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_42_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_42_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_42_axi4_bvalid                ,//(i)
    output                                  s_noc_42_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_42_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_42_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_42_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_42_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_42_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_42_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_42_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_42_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_42_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_42_axi4_arvalid               ,//(o)
    input                                   s_noc_42_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_42_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_42_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_42_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_42_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_42_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_42_axi4_rvalid                ,//(i)
    output                                  s_noc_42_axi4_rready                ,//(o)
    //noc 43
    output  [  6:0]                         s_noc_43_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_43_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_43_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_43_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_43_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_43_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_43_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_43_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_43_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_43_axi4_awvalid               ,//(o)
    input                                   s_noc_43_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_43_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_43_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_43_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_43_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_43_axi4_wvalid                ,//(o)
    input                                   s_noc_43_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_43_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_43_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_43_axi4_bvalid                ,//(i)
    output                                  s_noc_43_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_43_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_43_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_43_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_43_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_43_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_43_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_43_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_43_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_43_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_43_axi4_arvalid               ,//(o)
    input                                   s_noc_43_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_43_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_43_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_43_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_43_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_43_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_43_axi4_rvalid                ,//(i)
    output                                  s_noc_43_axi4_rready                ,//(o)
    //noc 44
    output  [  6:0]                         s_noc_44_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_44_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_44_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_44_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_44_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_44_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_44_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_44_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_44_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_44_axi4_awvalid               ,//(o)
    input                                   s_noc_44_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_44_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_44_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_44_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_44_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_44_axi4_wvalid                ,//(o)
    input                                   s_noc_44_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_44_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_44_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_44_axi4_bvalid                ,//(i)
    output                                  s_noc_44_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_44_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_44_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_44_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_44_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_44_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_44_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_44_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_44_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_44_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_44_axi4_arvalid               ,//(o)
    input                                   s_noc_44_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_44_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_44_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_44_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_44_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_44_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_44_axi4_rvalid                ,//(i)
    output                                  s_noc_44_axi4_rready                ,//(o)
    //noc 45
    output  [  6:0]                         s_noc_45_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_45_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_45_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_45_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_45_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_45_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_45_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_45_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_45_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_45_axi4_awvalid               ,//(o)
    input                                   s_noc_45_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_45_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_45_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_45_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_45_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_45_axi4_wvalid                ,//(o)
    input                                   s_noc_45_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_45_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_45_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_45_axi4_bvalid                ,//(i)
    output                                  s_noc_45_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_45_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_45_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_45_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_45_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_45_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_45_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_45_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_45_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_45_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_45_axi4_arvalid               ,//(o)
    input                                   s_noc_45_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_45_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_45_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_45_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_45_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_45_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_45_axi4_rvalid                ,//(i)
    output                                  s_noc_45_axi4_rready                ,//(o)
    //noc 46
    output  [  6:0]                         s_noc_46_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_46_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_46_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_46_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_46_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_46_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_46_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_46_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_46_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_46_axi4_awvalid               ,//(o)
    input                                   s_noc_46_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_46_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_46_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_46_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_46_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_46_axi4_wvalid                ,//(o)
    input                                   s_noc_46_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_46_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_46_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_46_axi4_bvalid                ,//(i)
    output                                  s_noc_46_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_46_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_46_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_46_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_46_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_46_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_46_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_46_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_46_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_46_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_46_axi4_arvalid               ,//(o)
    input                                   s_noc_46_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_46_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_46_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_46_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_46_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_46_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_46_axi4_rvalid                ,//(i)
    output                                  s_noc_46_axi4_rready                ,//(o)
    //noc 47
    output  [  6:0]                         s_noc_47_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_47_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_47_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_47_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_47_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_47_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_47_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_47_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_47_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_47_axi4_awvalid               ,//(o)
    input                                   s_noc_47_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_47_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_47_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_47_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_47_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_47_axi4_wvalid                ,//(o)
    input                                   s_noc_47_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_47_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_47_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_47_axi4_bvalid                ,//(i)
    output                                  s_noc_47_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_47_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_47_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_47_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_47_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_47_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_47_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_47_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_47_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_47_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_47_axi4_arvalid               ,//(o)
    input                                   s_noc_47_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_47_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_47_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_47_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_47_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_47_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_47_axi4_rvalid                ,//(i)
    output                                  s_noc_47_axi4_rready                ,//(o)
    //noc 48
    output  [  6:0]                         s_noc_48_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_48_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_48_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_48_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_48_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_48_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_48_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_48_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_48_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_48_axi4_awvalid               ,//(o)
    input                                   s_noc_48_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_48_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_48_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_48_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_48_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_48_axi4_wvalid                ,//(o)
    input                                   s_noc_48_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_48_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_48_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_48_axi4_bvalid                ,//(i)
    output                                  s_noc_48_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_48_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_48_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_48_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_48_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_48_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_48_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_48_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_48_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_48_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_48_axi4_arvalid               ,//(o)
    input                                   s_noc_48_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_48_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_48_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_48_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_48_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_48_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_48_axi4_rvalid                ,//(i)
    output                                  s_noc_48_axi4_rready                ,//(o)
    //noc 49
    output  [  6:0]                         s_noc_49_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_49_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_49_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_49_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_49_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_49_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_49_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_49_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_49_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_49_axi4_awvalid               ,//(o)
    input                                   s_noc_49_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_49_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_49_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_49_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_49_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_49_axi4_wvalid                ,//(o)
    input                                   s_noc_49_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_49_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_49_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_49_axi4_bvalid                ,//(i)
    output                                  s_noc_49_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_49_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_49_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_49_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_49_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_49_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_49_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_49_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_49_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_49_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_49_axi4_arvalid               ,//(o)
    input                                   s_noc_49_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_49_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_49_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_49_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_49_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_49_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_49_axi4_rvalid                ,//(i)
    output                                  s_noc_49_axi4_rready                ,//(o)
    //noc 50
    output  [  6:0]                         s_noc_50_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_50_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_50_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_50_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_50_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_50_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_50_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_50_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_50_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_50_axi4_awvalid               ,//(o)
    input                                   s_noc_50_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_50_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_50_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_50_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_50_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_50_axi4_wvalid                ,//(o)
    input                                   s_noc_50_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_50_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_50_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_50_axi4_bvalid                ,//(i)
    output                                  s_noc_50_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_50_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_50_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_50_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_50_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_50_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_50_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_50_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_50_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_50_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_50_axi4_arvalid               ,//(o)
    input                                   s_noc_50_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_50_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_50_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_50_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_50_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_50_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_50_axi4_rvalid                ,//(i)
    output                                  s_noc_50_axi4_rready                ,//(o)
    //noc 51
    output  [  6:0]                         s_noc_51_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_51_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_51_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_51_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_51_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_51_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_51_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_51_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_51_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_51_axi4_awvalid               ,//(o)
    input                                   s_noc_51_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_51_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_51_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_51_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_51_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_51_axi4_wvalid                ,//(o)
    input                                   s_noc_51_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_51_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_51_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_51_axi4_bvalid                ,//(i)
    output                                  s_noc_51_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_51_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_51_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_51_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_51_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_51_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_51_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_51_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_51_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_51_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_51_axi4_arvalid               ,//(o)
    input                                   s_noc_51_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_51_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_51_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_51_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_51_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_51_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_51_axi4_rvalid                ,//(i)
    output                                  s_noc_51_axi4_rready                ,//(o)
    //noc 52
    output  [  6:0]                         s_noc_52_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_52_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_52_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_52_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_52_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_52_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_52_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_52_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_52_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_52_axi4_awvalid               ,//(o)
    input                                   s_noc_52_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_52_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_52_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_52_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_52_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_52_axi4_wvalid                ,//(o)
    input                                   s_noc_52_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_52_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_52_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_52_axi4_bvalid                ,//(i)
    output                                  s_noc_52_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_52_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_52_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_52_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_52_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_52_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_52_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_52_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_52_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_52_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_52_axi4_arvalid               ,//(o)
    input                                   s_noc_52_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_52_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_52_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_52_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_52_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_52_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_52_axi4_rvalid                ,//(i)
    output                                  s_noc_52_axi4_rready                ,//(o)
    //noc 53
    output  [  6:0]                         s_noc_53_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_53_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_53_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_53_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_53_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_53_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_53_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_53_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_53_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_53_axi4_awvalid               ,//(o)
    input                                   s_noc_53_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_53_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_53_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_53_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_53_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_53_axi4_wvalid                ,//(o)
    input                                   s_noc_53_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_53_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_53_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_53_axi4_bvalid                ,//(i)
    output                                  s_noc_53_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_53_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_53_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_53_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_53_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_53_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_53_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_53_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_53_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_53_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_53_axi4_arvalid               ,//(o)
    input                                   s_noc_53_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_53_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_53_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_53_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_53_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_53_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_53_axi4_rvalid                ,//(i)
    output                                  s_noc_53_axi4_rready                ,//(o)
    //noc 54
    output  [  6:0]                         s_noc_54_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_54_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_54_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_54_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_54_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_54_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_54_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_54_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_54_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_54_axi4_awvalid               ,//(o)
    input                                   s_noc_54_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_54_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_54_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_54_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_54_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_54_axi4_wvalid                ,//(o)
    input                                   s_noc_54_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_54_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_54_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_54_axi4_bvalid                ,//(i)
    output                                  s_noc_54_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_54_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_54_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_54_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_54_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_54_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_54_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_54_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_54_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_54_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_54_axi4_arvalid               ,//(o)
    input                                   s_noc_54_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_54_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_54_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_54_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_54_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_54_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_54_axi4_rvalid                ,//(i)
    output                                  s_noc_54_axi4_rready                ,//(o)
    //noc 55
    output  [  6:0]                         s_noc_55_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_55_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_55_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_55_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_55_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_55_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_55_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_55_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_55_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_55_axi4_awvalid               ,//(o)
    input                                   s_noc_55_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_55_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_55_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_55_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_55_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_55_axi4_wvalid                ,//(o)
    input                                   s_noc_55_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_55_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_55_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_55_axi4_bvalid                ,//(i)
    output                                  s_noc_55_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_55_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_55_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_55_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_55_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_55_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_55_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_55_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_55_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_55_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_55_axi4_arvalid               ,//(o)
    input                                   s_noc_55_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_55_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_55_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_55_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_55_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_55_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_55_axi4_rvalid                ,//(i)
    output                                  s_noc_55_axi4_rready                ,//(o)
    //noc 56
    output  [  6:0]                         s_noc_56_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_56_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_56_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_56_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_56_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_56_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_56_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_56_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_56_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_56_axi4_awvalid               ,//(o)
    input                                   s_noc_56_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_56_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_56_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_56_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_56_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_56_axi4_wvalid                ,//(o)
    input                                   s_noc_56_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_56_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_56_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_56_axi4_bvalid                ,//(i)
    output                                  s_noc_56_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_56_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_56_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_56_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_56_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_56_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_56_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_56_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_56_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_56_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_56_axi4_arvalid               ,//(o)
    input                                   s_noc_56_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_56_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_56_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_56_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_56_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_56_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_56_axi4_rvalid                ,//(i)
    output                                  s_noc_56_axi4_rready                ,//(o)
     //noc 57
    output  [  6:0]                         s_noc_57_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_57_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_57_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_57_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_57_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_57_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_57_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_57_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_57_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_57_axi4_awvalid               ,//(o)
    input                                   s_noc_57_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_57_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_57_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_57_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_57_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_57_axi4_wvalid                ,//(o)
    input                                   s_noc_57_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_57_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_57_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_57_axi4_bvalid                ,//(i)
    output                                  s_noc_57_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_57_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_57_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_57_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_57_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_57_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_57_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_57_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_57_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_57_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_57_axi4_arvalid               ,//(o)
    input                                   s_noc_57_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_57_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_57_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_57_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_57_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_57_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_57_axi4_rvalid                ,//(i)
    output                                  s_noc_57_axi4_rready                ,//(o)
    //noc 58
    output  [  6:0]                         s_noc_58_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_58_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_58_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_58_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_58_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_58_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_58_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_58_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_58_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_58_axi4_awvalid               ,//(o)
    input                                   s_noc_58_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_58_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_58_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_58_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_58_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_58_axi4_wvalid                ,//(o)
    input                                   s_noc_58_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_58_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_58_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_58_axi4_bvalid                ,//(i)
    output                                  s_noc_58_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_58_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_58_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_58_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_58_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_58_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_58_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_58_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_58_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_58_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_58_axi4_arvalid               ,//(o)
    input                                   s_noc_58_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_58_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_58_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_58_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_58_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_58_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_58_axi4_rvalid                ,//(i)
    output                                  s_noc_58_axi4_rready                ,//(o)
    //noc 59
    output  [  6:0]                         s_noc_59_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_59_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_59_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_59_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_59_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_59_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_59_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_59_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_59_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_59_axi4_awvalid               ,//(o)
    input                                   s_noc_59_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_59_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_59_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_59_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_59_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_59_axi4_wvalid                ,//(o)
    input                                   s_noc_59_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_59_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_59_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_59_axi4_bvalid                ,//(i)
    output                                  s_noc_59_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_59_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_59_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_59_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_59_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_59_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_59_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_59_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_59_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_59_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_59_axi4_arvalid               ,//(o)
    input                                   s_noc_59_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_59_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_59_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_59_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_59_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_59_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_59_axi4_rvalid                ,//(i)
    output                                  s_noc_59_axi4_rready                ,//(o)
    //noc 60
    output  [  6:0]                         s_noc_60_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_60_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_60_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_60_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_60_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_60_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_60_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_60_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_60_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_60_axi4_awvalid               ,//(o)
    input                                   s_noc_60_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_60_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_60_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_60_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_60_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_60_axi4_wvalid                ,//(o)
    input                                   s_noc_60_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_60_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_60_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_60_axi4_bvalid                ,//(i)
    output                                  s_noc_60_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_60_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_60_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_60_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_60_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_60_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_60_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_60_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_60_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_60_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_60_axi4_arvalid               ,//(o)
    input                                   s_noc_60_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_60_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_60_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_60_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_60_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_60_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_60_axi4_rvalid                ,//(i)
    output                                  s_noc_60_axi4_rready                ,//(o)
    //noc 61
    output  [  6:0]                         s_noc_61_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_61_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_61_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_61_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_61_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_61_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_61_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_61_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_61_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_61_axi4_awvalid               ,//(o)
    input                                   s_noc_61_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_61_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_61_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_61_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_61_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_61_axi4_wvalid                ,//(o)
    input                                   s_noc_61_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_61_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_61_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_61_axi4_bvalid                ,//(i)
    output                                  s_noc_61_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_61_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_61_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_61_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_61_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_61_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_61_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_61_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_61_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_61_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_61_axi4_arvalid               ,//(o)
    input                                   s_noc_61_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_61_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_61_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_61_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_61_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_61_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_61_axi4_rvalid                ,//(i)
    output                                  s_noc_61_axi4_rready                ,//(o)
    //noc 62
    output  [  6:0]                         s_noc_62_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_62_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_62_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_62_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_62_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_62_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_62_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_62_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_62_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_62_axi4_awvalid               ,//(o)
    input                                   s_noc_62_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_62_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_62_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_62_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_62_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_62_axi4_wvalid                ,//(o)
    input                                   s_noc_62_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_62_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_62_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_62_axi4_bvalid                ,//(i)
    output                                  s_noc_62_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_62_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_62_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_62_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_62_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_62_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_62_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_62_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_62_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_62_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_62_axi4_arvalid               ,//(o)
    input                                   s_noc_62_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_62_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_62_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_62_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_62_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_62_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_62_axi4_rvalid                ,//(i)
    output                                  s_noc_62_axi4_rready                ,//(o)

    //noc 63
    output  [  6:0]                         s_noc_63_axi4_awid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_63_axi4_awaddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_63_axi4_awlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_63_axi4_awsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_63_axi4_awburst               ,//(o)[1:0]
    output                                  s_noc_63_axi4_awlock                ,//(o)
    output  [  2:0]                         s_noc_63_axi4_awprot                ,//(o)[2:0]
    output  [  3:0]                         s_noc_63_axi4_awqos                 ,//(o)[3:0]
    output  [ 10:0]                         s_noc_63_axi4_awuser                ,//(o)[10:0]
    output                                  s_noc_63_axi4_awvalid               ,//(o)
    input                                   s_noc_63_axi4_awready               ,//(i)
    output  [255:0]                         s_noc_63_axi4_wdata                 ,//(o)[255:0]
    output  [ 31:0]                         s_noc_63_axi4_wstrb                 ,//(o)[31:0]
    output                                  s_noc_63_axi4_wlast                 ,//(o)
    output  [ 31:0]                         s_noc_63_axi4_wuser                 ,//(o)[31:0]
    output                                  s_noc_63_axi4_wvalid                ,//(o)
    input                                   s_noc_63_axi4_wready                ,//(i)
    input   [  6:0]                         s_noc_63_axi4_bid                   ,//(i)[6:0]
    input   [  1:0]                         s_noc_63_axi4_bresp                 ,//(i)[1:0]
    input                                   s_noc_63_axi4_bvalid                ,//(i)
    output                                  s_noc_63_axi4_bready                ,//(o)
    output  [  6:0]                         s_noc_63_axi4_arid                  ,//(o)[6:0]
    output  [ 43:0]                         s_noc_63_axi4_araddr                ,//(o)[43:0]
    output  [  7:0]                         s_noc_63_axi4_arlen                 ,//(o)[7:0]
    output  [  2:0]                         s_noc_63_axi4_arsize                ,//(o)[2:0]
    output  [  1:0]                         s_noc_63_axi4_arburst               ,//(o)[1:0]
    output                                  s_noc_63_axi4_arlock                ,//(o)
    output  [  2:0]                         s_noc_63_axi4_arprot                ,//(o)[  2:0]
    output  [  3:0]                         s_noc_63_axi4_arqos                 ,//(o)[  3:0]
    output  [ 10:0]                         s_noc_63_axi4_aruser                ,//(o)[ 10:0]
    output                                  s_noc_63_axi4_arvalid               ,//(o)
    input                                   s_noc_63_axi4_arready               ,//(i)
    input   [  6:0]                         s_noc_63_axi4_rid                   ,//(i)[6:0]
    input   [255:0]                         s_noc_63_axi4_rdata                 ,//(i)[255:0]
    input   [  1:0]                         s_noc_63_axi4_rresp                 ,//(i)[1:0]
    input   [  0:0]                         s_noc_63_axi4_rlast                 ,//(i)[  0:0]
    input   [ 31:0]                         s_noc_63_axi4_ruser                 ,//(i)[ 31:0]
    input                                   s_noc_63_axi4_rvalid                ,//(i)
    output                                  s_noc_63_axi4_rready                 //(o)
    );

    //--------------------------------------------------------------------------
    // Internal	Parameter	Declare
    //--------------------------------------------------------------------------


    // --------------------------------------------------------------------------
    // Internal  Signal	Declare
    // --------------------------------------------------------------------------
    wire    [  7*64-1:0]                    s_noc_axi4_awid                     ;
    wire    [ 44*64-1:0]                    s_noc_axi4_awaddr                   ;
    wire    [  8*64-1:0]                    s_noc_axi4_awlen                    ;
    wire    [  3*64-1:0]                    s_noc_axi4_awsize                   ;
    wire    [  2*64-1:0]                    s_noc_axi4_awburst                  ;
    wire    [  1*64-1:0]                    s_noc_axi4_awlock                   ;
    wire    [  3*64-1:0]                    s_noc_axi4_awprot                   ;
    wire    [  4*64-1:0]                    s_noc_axi4_awqos                    ;
    wire    [ 11*64-1:0]                    s_noc_axi4_awuser                   ;
    wire    [  1*64-1:0]                    s_noc_axi4_awvalid                  ;
    wire    [  1*64-1:0]                    s_noc_axi4_awready                  ;

    wire    [256*64-1:0]                    s_noc_axi4_wdata                    ;
    wire    [ 32*64-1:0]                    s_noc_axi4_wstrb                    ;
    wire    [  1*64-1:0]                    s_noc_axi4_wlast                    ;
    wire    [ 32*64-1:0]                    s_noc_axi4_wuser                    ;
    wire    [  1*64-1:0]                    s_noc_axi4_wvalid                   ;
    wire    [  1*64-1:0]                    s_noc_axi4_wready                   ;

    wire    [  7*64-1:0]                    s_noc_axi4_bid                      ;
    wire    [  2*64-1:0]                    s_noc_axi4_bresp                    ;
    wire    [  1*64-1:0]                    s_noc_axi4_bvalid                   ;
    wire    [  1*64-1:0]                    s_noc_axi4_bready                   ;

    wire    [  7*64-1:0]                    s_noc_axi4_arid                     ;
    wire    [ 44*64-1:0]                    s_noc_axi4_araddr                   ;
    wire    [  8*64-1:0]                    s_noc_axi4_arlen                    ;
    wire    [  3*64-1:0]                    s_noc_axi4_arsize                   ;
    wire    [  2*64-1:0]                    s_noc_axi4_arburst                  ;
    wire    [  1*64-1:0]                    s_noc_axi4_arlock                   ;
    wire    [  3*64-1:0]                    s_noc_axi4_arprot                   ;
    wire    [  4*64-1:0]                    s_noc_axi4_arqos                    ;
    wire    [ 11*64-1:0]                    s_noc_axi4_aruser                   ;
    wire    [  1*64-1:0]                    s_noc_axi4_arvalid                  ;
    wire    [  1*64-1:0]                    s_noc_axi4_arready                  ;

    wire    [  7*64-1:0]                    s_noc_axi4_rid                      ;
    wire    [256*64-1:0]                    s_noc_axi4_rdata                    ;
    wire    [  2*64-1:0]                    s_noc_axi4_rresp                    ;
    wire    [  1*64-1:0]                    s_noc_axi4_rlast                    ;
    wire    [ 32*64-1:0]                    s_noc_axi4_ruser                    ;
    wire    [  1*64-1:0]                    s_noc_axi4_rvalid                   ;
    wire    [  1*64-1:0]                    s_noc_axi4_rready                   ;

// =============================================================================
// RTL Body
// =============================================================================
    hbm_hub_wr #(
        .p_axi4_channel                     (p_noc_num                          ),//[255:000] : data [287:256] : wrstb [288:288  : wlast
        .p_axi4_width                       (1024                               ),
        .p_hbm_channel_width                (256                                ),
        .p_num_axim                         (4                                  )
        )
    u_hbm_hub_wr(
        .axi4_clk                           ( axi4_0_clk                        ),//(i)
        .axi4_reset_n                       ( axi4_0_reset_n                    ),//(i)
        // slave 0 wr
        .s0_axi4_awid                       ( {2'b00,s_axi4_0_awid              } ),//(i)[6:0]
        .s0_axi4_awaddr                     ( s_axi4_0_awaddr                     ),//(i)[63:0]
        .s0_axi4_awlen                      ( s_axi4_0_awlen                      ),//(i)[7:0]
        .s0_axi4_awsize                     ( s_axi4_0_awsize                     ),//(i)[2:0]
        .s0_axi4_awburst                    ( s_axi4_0_awburst                    ),//(i)[1:0]
        .s0_axi4_awvalid                    ( s_axi4_0_awvalid                    ),//(i)
        .s0_axi4_awready                    ( s_axi4_0_awready                    ),//(o)
        .s0_axi4_wdata                      ( s_axi4_0_wdata                      ),//(i)[1023:0]
        .s0_axi4_wstrb                      ( s_axi4_0_wstrb                      ),//(i)[127:0]
        .s0_axi4_wlast                      ( s_axi4_0_wlast                      ),//(i)
        .s0_axi4_wuser                      ( s_axi4_0_wuser                      ),//(i)[127:0]
        .s0_axi4_wvalid                     ( s_axi4_0_wvalid                     ),//(i)
        .s0_axi4_wready                     ( s_axi4_0_wready                     ),//(o)
        .s0_axi4_bid                        ( s_axi4_0_bid                        ),//(o)[6:0]
        .s0_axi4_bresp                      ( s_axi4_0_bresp                      ),//(o)[1:0]
        .s0_axi4_bvalid                     ( s_axi4_0_bvalid                     ),//(o)
        .s0_axi4_bready                     ( s_axi4_0_bready                     ),//(i)
        // slave 1 wr
        .s1_axi4_awid                       ( {2'b01,s_axi4_1_awid              } ),//(i)[6:0]
        .s1_axi4_awaddr                     ( s_axi4_1_awaddr                     ),//(i)[63:0]
        .s1_axi4_awlen                      ( s_axi4_1_awlen                      ),//(i)[7:0]
        .s1_axi4_awsize                     ( s_axi4_1_awsize                     ),//(i)[2:0]
        .s1_axi4_awburst                    ( s_axi4_1_awburst                    ),//(i)[1:0]
        .s1_axi4_awvalid                    ( s_axi4_1_awvalid                    ),//(i)
        .s1_axi4_awready                    ( s_axi4_1_awready                    ),//(o)
        .s1_axi4_wdata                      ( s_axi4_1_wdata                      ),//(i)[1023:0]
        .s1_axi4_wstrb                      ( s_axi4_1_wstrb                      ),//(i)[127:0]
        .s1_axi4_wlast                      ( s_axi4_1_wlast                      ),//(i)
        .s1_axi4_wuser                      ( s_axi4_1_wuser                      ),//(i)[127:0]
        .s1_axi4_wvalid                     ( s_axi4_1_wvalid                     ),//(i)
        .s1_axi4_wready                     ( s_axi4_1_wready                     ),//(o)
        .s1_axi4_bid                        ( s_axi4_1_bid                        ),//(o)[6:0]
        .s1_axi4_bresp                      ( s_axi4_1_bresp                      ),//(o)[1:0]
        .s1_axi4_bvalid                     ( s_axi4_1_bvalid                     ),//(o)
        .s1_axi4_bready                     ( s_axi4_1_bready                     ),//(i)
        // slave 2 wr
        .s2_axi4_awid                       ( {2'b10,s_axi4_2_awid              } ),//(i)[6:0]
        .s2_axi4_awaddr                     ( s_axi4_2_awaddr                     ),//(i)[63:0]
        .s2_axi4_awlen                      ( s_axi4_2_awlen                      ),//(i)[7:0]
        .s2_axi4_awsize                     ( s_axi4_2_awsize                     ),//(i)[2:0]
        .s2_axi4_awburst                    ( s_axi4_2_awburst                    ),//(i)[1:0]
        .s2_axi4_awvalid                    ( s_axi4_2_awvalid                    ),//(i)
        .s2_axi4_awready                    ( s_axi4_2_awready                    ),//(o)
        .s2_axi4_wdata                      ( s_axi4_2_wdata                      ),//(i)[1023:0]
        .s2_axi4_wstrb                      ( s_axi4_2_wstrb                      ),//(i)[127:0]
        .s2_axi4_wlast                      ( s_axi4_2_wlast                      ),//(i)
        .s2_axi4_wuser                      ( s_axi4_2_wuser                      ),//(i)[127:0]
        .s2_axi4_wvalid                     ( s_axi4_2_wvalid                     ),//(i)
        .s2_axi4_wready                     ( s_axi4_2_wready                     ),//(o)
        .s2_axi4_bid                        ( s_axi4_2_bid                        ),//(o)[6:0]
        .s2_axi4_bresp                      ( s_axi4_2_bresp                      ),//(o)[1:0]
        .s2_axi4_bvalid                     ( s_axi4_2_bvalid                     ),//(o)
        .s2_axi4_bready                     ( s_axi4_2_bready                     ),//(i)
        // slave 3
        .s3_axi4_awid                       ( {2'b11,s_axi4_3_awid              } ),//(i)[6:0]
        .s3_axi4_awaddr                     ( s_axi4_3_awaddr                     ),//(i)[63:0]
        .s3_axi4_awlen                      ( s_axi4_3_awlen                      ),//(i)[7:0]
        .s3_axi4_awsize                     ( s_axi4_3_awsize                     ),//(i)[2:0]
        .s3_axi4_awburst                    ( s_axi4_3_awburst                    ),//(i)[1:0]
        .s3_axi4_awvalid                    ( s_axi4_3_awvalid                    ),//(i)
        .s3_axi4_awready                    ( s_axi4_3_awready                    ),//(o)
        .s3_axi4_wdata                      ( s_axi4_3_wdata                      ),//(i)[1023:0]
        .s3_axi4_wstrb                      ( s_axi4_3_wstrb                      ),//(i)[127:0]
        .s3_axi4_wlast                      ( s_axi4_3_wlast                      ),//(i)
        .s3_axi4_wuser                      ( s_axi4_3_wuser                      ),//(i)[127:0]
        .s3_axi4_wvalid                     ( s_axi4_3_wvalid                     ),//(i)
        .s3_axi4_bid                        ( s_axi4_3_bid                        ),//(o)[6:0]
        .s3_axi4_wready                     ( s_axi4_3_wready                     ),//(o)
        .s3_axi4_bresp                      ( s_axi4_3_bresp                      ),//(o)[1:0]
        .s3_axi4_bvalid                     ( s_axi4_3_bvalid                     ),//(o)
        .s3_axi4_bready                     ( s_axi4_3_bready                     ),//(i)
        // to noc
        .noc_axi4_awid                      ( s_noc_axi4_awid                   ),//(o)[  7*16-1:0]
        .noc_axi4_awaddr                    ( s_noc_axi4_awaddr                 ),//(o)[ 44*16-1:0]
        .noc_axi4_awlen                     ( s_noc_axi4_awlen                  ),//(o)[  8*16-1:0]
        .noc_axi4_awsize                    ( s_noc_axi4_awsize                 ),//(o)[  3*16-1:0]
        .noc_axi4_awburst                   ( s_noc_axi4_awburst                ),//(o)[  2*16-1:0]
        .noc_axi4_awlock                    ( s_noc_axi4_awlock                 ),//(o)[  1*16-1:0]
        .noc_axi4_awprot                    ( s_noc_axi4_awprot                 ),//(o)[  3*16-1:0]
        .noc_axi4_awqos                     ( s_noc_axi4_awqos                  ),//(o)[  4*16-1:0]
        .noc_axi4_awuser                    ( s_noc_axi4_awuser                 ),//(o)[ 11*16-1:0]
        .noc_axi4_awvalid                   ( s_noc_axi4_awvalid                ),//(o)[  1*16-1:0]
        .noc_axi4_awready                   ( s_noc_axi4_awready                ),//(i)[  1*16-1:0]

        .noc_axi4_wdata                     ( s_noc_axi4_wdata                  ),//(o)[256*16-1:0]
        .noc_axi4_wstrb                     ( s_noc_axi4_wstrb                  ),//(o)[ 32*16-1:0]
        .noc_axi4_wlast                     ( s_noc_axi4_wlast                  ),//(o)[  1*16-1:0]
        .noc_axi4_wuser                     ( s_noc_axi4_wuser                  ),//(o)[ 32*16-1:0]
        .noc_axi4_wvalid                    ( s_noc_axi4_wvalid                 ),//(o)[  1*16-1:0]
        .noc_axi4_wready                    ( s_noc_axi4_wready                 ),//(i)[  1*16-1:0]

        .noc_axi4_bid                       ( s_noc_axi4_bid                    ),//(i)[  7*16-1:0]
        .noc_axi4_bresp                     ( s_noc_axi4_bresp                  ),//(i)[  2*16-1:0]
        .noc_axi4_bvalid                    ( s_noc_axi4_bvalid                 ),//(i)[  1*16-1:0]
        .noc_axi4_bready                    ( s_noc_axi4_bready                 ) //(o)[  1*16-1:0]

    );

    hbm_hub_rd #(
        .p_axi4_num                         (4                                  ) ,
        .p_axi4_channel                     (p_noc_num                          ) ,
        .p_axi4_width                       (1024                               ) ,
        .p_hbm_axi_width                    (256                                )
    )
    u_hbm_hub_rd(
        .axi4_clk                           ( axi4_0_clk                        ),//(i)
        .axi4_reset_n                       ( axi4_0_reset_n                    ),//(i)
        //slave 0 rd
        .s0_axi4_arid                       ( {2'b00,s_axi4_0_arid          }   ),//(i)[6:0]
        .s0_axi4_araddr                     ( s_axi4_0_araddr                   ),//(i)[63:0]
        .s0_axi4_arlen                      ( s_axi4_0_arlen                    ),//(i)[7:0]
        .s0_axi4_arsize                     ( s_axi4_0_arsize                   ),//(i)[2:0]
        .s0_axi4_arburst                    ( s_axi4_0_arburst                  ),//(i)[1:0]
        .s0_axi4_arvalid                    ( s_axi4_0_arvalid                  ),//(i)
        .s0_axi4_arready                    ( s_axi4_0_arready                  ),//(o)

        .s0_axi4_rid                        ( s_axi4_0_rid                      ),//(o)[6:0]
        .s0_axi4_rdata                      ( s_axi4_0_rdata                    ),//(o)[1023:0]
        .s0_axi4_rresp                      ( s_axi4_0_rresp                    ),//(o)[1:0]
        .s0_axi4_rlast                      ( s_axi4_0_rlast                    ),//(o)
        .s0_axi4_ruser                      ( s_axi4_0_ruser                    ),//(o)[127:0]
        .s0_axi4_rvalid                     ( s_axi4_0_rvalid                   ),//(o)
        .s0_axi4_rready                     ( s_axi4_0_rready                   ),//(i)
        //slave 1 rd
        .s1_axi4_arid                       ( {2'b01,s_axi4_1_arid          }   ),//(i)[6:0]
        .s1_axi4_araddr                     ( s_axi4_1_araddr                   ),//(i)[63:0]
        .s1_axi4_arlen                      ( s_axi4_1_arlen                    ),//(i)[7:0]
        .s1_axi4_arsize                     ( s_axi4_1_arsize                   ),//(i)[2:0]
        .s1_axi4_arburst                    ( s_axi4_1_arburst                  ),//(i)[1:0]
        .s1_axi4_arvalid                    ( s_axi4_1_arvalid                  ),//(i)
        .s1_axi4_arready                    ( s_axi4_1_arready                  ),//(o)

        .s1_axi4_rid                        ( s_axi4_1_rid                      ),//(o)[6:0]
        .s1_axi4_rdata                      ( s_axi4_1_rdata                    ),//(o)[1023:0]
        .s1_axi4_rresp                      ( s_axi4_1_rresp                    ),//(o)[1:0]
        .s1_axi4_rlast                      ( s_axi4_1_rlast                    ),//(o)
        .s1_axi4_ruser                      ( s_axi4_1_ruser                    ),//(o)[127:0]
        .s1_axi4_rvalid                     ( s_axi4_1_rvalid                   ),//(o)
        .s1_axi4_rready                     ( s_axi4_1_rready                   ),//(i)
        //slave 2 rd
        .s2_axi4_arid                       ( {2'b10,s_axi4_2_arid          }   ),//(i)[6:0]
        .s2_axi4_araddr                     ( s_axi4_2_araddr                   ),//(i)[63:0]
        .s2_axi4_arlen                      ( s_axi4_2_arlen                    ),//(i)[7:0]
        .s2_axi4_arsize                     ( s_axi4_2_arsize                   ),//(i)[2:0]
        .s2_axi4_arburst                    ( s_axi4_2_arburst                  ),//(i)[1:0]
        .s2_axi4_arvalid                    ( s_axi4_2_arvalid                  ),//(i)
        .s2_axi4_arready                    ( s_axi4_2_arready                  ),//(o)

        .s2_axi4_rid                        ( s_axi4_2_rid                      ),//(o)[6:0]
        .s2_axi4_rdata                      ( s_axi4_2_rdata                    ),//(o)[1023:0]
        .s2_axi4_rresp                      ( s_axi4_2_rresp                    ),//(o)[1:0]
        .s2_axi4_rlast                      ( s_axi4_2_rlast                    ),//(o)
        .s2_axi4_ruser                      ( s_axi4_2_ruser                    ),//(o)[127:0]
        .s2_axi4_rvalid                     ( s_axi4_2_rvalid                   ),//(o)
        .s2_axi4_rready                     ( s_axi4_2_rready                   ),//(i)
        //slave 3 rd
        .s3_axi4_arid                       ( {2'b11,s_axi4_3_arid          }   ),//(i)[6:0]
        .s3_axi4_araddr                     ( s_axi4_3_araddr                   ),//(i)[63:0]
        .s3_axi4_arlen                      ( s_axi4_3_arlen                    ),//(i)[7:0]
        .s3_axi4_arsize                     ( s_axi4_3_arsize                   ),//(i)[2:0]
        .s3_axi4_arburst                    ( s_axi4_3_arburst                  ),//(i)[1:0]
        .s3_axi4_arvalid                    ( s_axi4_3_arvalid                  ),//(i)
        .s3_axi4_arready                    ( s_axi4_3_arready                  ),//(o)

        .s3_axi4_rid                        ( s_axi4_3_rid                      ),//(o)[6:0]
        .s3_axi4_rdata                      ( s_axi4_3_rdata                    ),//(o)[1023:0]
        .s3_axi4_rresp                      ( s_axi4_3_rresp                    ),//(o)[1:0]
        .s3_axi4_rlast                      ( s_axi4_3_rlast                    ),//(o)
        .s3_axi4_ruser                      ( s_axi4_3_ruser                    ),//(o)[127:0]
        .s3_axi4_rvalid                     ( s_axi4_3_rvalid                   ),//(o)
        .s3_axi4_rready                     ( s_axi4_3_rready                   ),//(i)
        // to noc
        .noc_axi4_arid                      ( s_noc_axi4_arid                   ),//(o)[  7*16-1:0]
        .noc_axi4_araddr                    ( s_noc_axi4_araddr                 ),//(o)[ 44*16-1:0]
        .noc_axi4_arlen                     ( s_noc_axi4_arlen                  ),//(o)[  8*16-1:0]
        .noc_axi4_arsize                    ( s_noc_axi4_arsize                 ),//(o)[  3*16-1:0]
        .noc_axi4_arburst                   ( s_noc_axi4_arburst                ),//(o)[  2*16-1:0]
        .noc_axi4_arlock                    ( s_noc_axi4_arlock                 ),//(o)[  1*16-1:0]
        .noc_axi4_arprot                    ( s_noc_axi4_arprot                 ),//(o)[  3*16-1:0]
        .noc_axi4_arqos                     ( s_noc_axi4_arqos                  ),//(o)[  4*16-1:0]
        .noc_axi4_aruser                    ( s_noc_axi4_aruser                 ),//(o)[ 11*16-1:0]
        .noc_axi4_arvalid                   ( s_noc_axi4_arvalid                ),//(o)[  1*16-1:0]
        .noc_axi4_arready                   ( s_noc_axi4_arready                ),//(i)[  1*16-1:0]

        .noc_axi4_rid                       ( s_noc_axi4_rid                    ),//(i)[  7*16-1:0]
        .noc_axi4_rdata                     ( s_noc_axi4_rdata                  ),//(i)[256*16-1:0]
        .noc_axi4_rresp                     ( s_noc_axi4_rresp                  ),//(i)[  2*16-1:0]
        .noc_axi4_rlast                     ( s_noc_axi4_rlast                  ),//(i)[  1*16-1:0]
        .noc_axi4_ruser                     ( s_noc_axi4_ruser                  ),//(i)[ 32*16-1:0]
        .noc_axi4_rvalid                    ( s_noc_axi4_rvalid                 ),//(i)[  1*16-1:0]
        .noc_axi4_rready                    ( s_noc_axi4_rready                 ) //(o)[  1*16-1:0]
    );
    // to noc
    //noc0
    assign  s_noc_0_axi4_awid               = s_noc_axi4_awid    [  7* 0+:  7]  ;
    assign  s_noc_0_axi4_awaddr             = s_noc_axi4_awaddr  [ 44* 0+: 44]  ;
    assign  s_noc_0_axi4_awlen              = s_noc_axi4_awlen   [  8* 0+:  8]  ;
    assign  s_noc_0_axi4_awsize             = s_noc_axi4_awsize  [  3* 0+:  3]  ;
    assign  s_noc_0_axi4_awburst            = s_noc_axi4_awburst [  2* 0+:  2]  ;
    assign  s_noc_0_axi4_awlock             = s_noc_axi4_awlock  [     0     ]  ;
    assign  s_noc_0_axi4_awprot             = s_noc_axi4_awprot  [  3* 0+:  3]  ;
    assign  s_noc_0_axi4_awqos              = s_noc_axi4_awqos   [  4* 0+:  4]  ;
    assign  s_noc_0_axi4_awuser             = s_noc_axi4_awuser  [ 11* 0+: 11]  ;
    assign  s_noc_0_axi4_awvalid            = s_noc_axi4_awvalid [     0     ]  ;
    assign  s_noc_axi4_awready [    0      ]= s_noc_0_axi4_awready              ;
    assign  s_noc_0_axi4_wdata              = s_noc_axi4_wdata   [256* 0+:256]  ;
    assign  s_noc_0_axi4_wstrb              = s_noc_axi4_wstrb   [ 32* 0+: 32]  ;
    assign  s_noc_0_axi4_wlast              = s_noc_axi4_wlast   [     0     ]  ;
    assign  s_noc_0_axi4_wuser              = s_noc_axi4_wuser   [ 32* 0+: 32]  ;
    assign  s_noc_0_axi4_wvalid             = s_noc_axi4_wvalid  [     0     ]  ;
    assign  s_noc_axi4_wready  [    0      ]= s_noc_0_axi4_wready               ;
    assign  s_noc_axi4_bid     [  7*0 +:  7]= s_noc_0_axi4_bid                  ;
    assign  s_noc_axi4_bresp   [  2*0 +:  2]= s_noc_0_axi4_bresp                ;
    assign  s_noc_axi4_bvalid  [    0      ]= s_noc_0_axi4_bvalid               ;
    assign  s_noc_0_axi4_bready             = s_noc_axi4_bready  [     0     ]  ;
    assign  s_noc_0_axi4_arid               = s_noc_axi4_arid    [  7* 0+:  7]  ;
    assign  s_noc_0_axi4_araddr             = s_noc_axi4_araddr  [ 44* 0+: 44]  ;
    assign  s_noc_0_axi4_arlen              = s_noc_axi4_arlen   [  8* 0+:  8]  ;
    assign  s_noc_0_axi4_arsize             = s_noc_axi4_arsize  [  3* 0+:  3]  ;
    assign  s_noc_0_axi4_arburst            = s_noc_axi4_arburst [  2* 0+:  2]  ;
    assign  s_noc_0_axi4_arlock             = s_noc_axi4_arlock  [     0     ]  ;
    assign  s_noc_0_axi4_arprot             = s_noc_axi4_arprot  [  3* 0+:  3]  ;
    assign  s_noc_0_axi4_arqos              = s_noc_axi4_arqos   [  4* 0+:  4]  ;
    assign  s_noc_0_axi4_aruser             = s_noc_axi4_aruser  [ 11* 0+: 11]  ;
    assign  s_noc_0_axi4_arvalid            = s_noc_axi4_arvalid [     0     ]  ;
    assign  s_noc_axi4_arready [    0      ]= s_noc_0_axi4_arready              ;
    assign  s_noc_axi4_rid     [  7*0 +:  7]= s_noc_0_axi4_rid                  ;
    assign  s_noc_axi4_rdata   [256*0 +:256]= s_noc_0_axi4_rdata                ;
    assign  s_noc_axi4_rresp   [  2*0 +:  2]= s_noc_0_axi4_rresp                ;
    assign  s_noc_axi4_rlast   [    0      ]= s_noc_0_axi4_rlast                ;
    assign  s_noc_axi4_ruser   [ 32*0 +: 32]= s_noc_0_axi4_ruser                ;
    assign  s_noc_axi4_rvalid  [    0      ]= s_noc_0_axi4_rvalid               ;
    assign  s_noc_0_axi4_rready             = s_noc_axi4_rready  [     0     ]  ;
    //noc1
    assign  s_noc_1_axi4_awid               = s_noc_axi4_awid    [  7* 1+:  7]  ;
    assign  s_noc_1_axi4_awaddr             = s_noc_axi4_awaddr  [ 44* 1+: 44]  ;
    assign  s_noc_1_axi4_awlen              = s_noc_axi4_awlen   [  8* 1+:  8]  ;
    assign  s_noc_1_axi4_awsize             = s_noc_axi4_awsize  [  3* 1+:  3]  ;
    assign  s_noc_1_axi4_awburst            = s_noc_axi4_awburst [  2* 1+:  2]  ;
    assign  s_noc_1_axi4_awlock             = s_noc_axi4_awlock  [     1     ]  ;
    assign  s_noc_1_axi4_awprot             = s_noc_axi4_awprot  [  3* 1+:  3]  ;
    assign  s_noc_1_axi4_awqos              = s_noc_axi4_awqos   [  4* 1+:  4]  ;
    assign  s_noc_1_axi4_awuser             = s_noc_axi4_awuser  [ 11* 1+: 11]  ;
    assign  s_noc_1_axi4_awvalid            = s_noc_axi4_awvalid [     1     ]  ;
    assign  s_noc_axi4_awready [    1      ]= s_noc_1_axi4_awready              ;
    assign  s_noc_1_axi4_wdata              = s_noc_axi4_wdata   [256* 1+:256]  ;
    assign  s_noc_1_axi4_wstrb              = s_noc_axi4_wstrb   [ 32* 1+: 32]  ;
    assign  s_noc_1_axi4_wlast              = s_noc_axi4_wlast   [     1     ]  ;
    assign  s_noc_1_axi4_wuser              = s_noc_axi4_wuser   [ 32* 1+: 32]  ;
    assign  s_noc_1_axi4_wvalid             = s_noc_axi4_wvalid  [     1     ]  ;
    assign  s_noc_axi4_wready  [    1      ]= s_noc_1_axi4_wready               ;
    assign  s_noc_axi4_bid     [  7*1 +:  7]= s_noc_1_axi4_bid                  ;
    assign  s_noc_axi4_bresp   [  2*1 +:  2]= s_noc_1_axi4_bresp                ;
    assign  s_noc_axi4_bvalid  [    1      ]= s_noc_1_axi4_bvalid               ;
    assign  s_noc_1_axi4_bready             = s_noc_axi4_bready  [     1     ]  ;
    assign  s_noc_1_axi4_arid               = s_noc_axi4_arid    [  7* 1+:  7]  ;
    assign  s_noc_1_axi4_araddr             = s_noc_axi4_araddr  [ 44* 1+: 44]  ;
    assign  s_noc_1_axi4_arlen              = s_noc_axi4_arlen   [  8* 1+:  8]  ;
    assign  s_noc_1_axi4_arsize             = s_noc_axi4_arsize  [  3* 1+:  3]  ;
    assign  s_noc_1_axi4_arburst            = s_noc_axi4_arburst [  2* 1+:  2]  ;
    assign  s_noc_1_axi4_arlock             = s_noc_axi4_arlock  [     1     ]  ;
    assign  s_noc_1_axi4_arprot             = s_noc_axi4_arprot  [  3* 1+:  3]  ;
    assign  s_noc_1_axi4_arqos              = s_noc_axi4_arqos   [  4* 1+:  4]  ;
    assign  s_noc_1_axi4_aruser             = s_noc_axi4_aruser  [ 11* 1+: 11]  ;
    assign  s_noc_1_axi4_arvalid            = s_noc_axi4_arvalid [     1     ]  ;
    assign  s_noc_axi4_arready [    1      ]= s_noc_1_axi4_arready              ;
    assign  s_noc_axi4_rid     [  7*1 +:  7]= s_noc_1_axi4_rid                  ;
    assign  s_noc_axi4_rdata   [256*1 +:256]= s_noc_1_axi4_rdata                ;
    assign  s_noc_axi4_rresp   [  2*1 +:  2]= s_noc_1_axi4_rresp                ;
    assign  s_noc_axi4_rlast   [    1      ]= s_noc_1_axi4_rlast                ;
    assign  s_noc_axi4_ruser   [ 32*1 +: 32]= s_noc_1_axi4_ruser                ;
    assign  s_noc_axi4_rvalid  [    1      ]= s_noc_1_axi4_rvalid               ;
    assign  s_noc_1_axi4_rready             = s_noc_axi4_rready  [     1     ]  ;
    //noc2
    assign  s_noc_2_axi4_awid               = s_noc_axi4_awid    [  7* 2+:  7]  ;
    assign  s_noc_2_axi4_awaddr             = s_noc_axi4_awaddr  [ 44* 2+: 44]  ;
    assign  s_noc_2_axi4_awlen              = s_noc_axi4_awlen   [  8* 2+:  8]  ;
    assign  s_noc_2_axi4_awsize             = s_noc_axi4_awsize  [  3* 2+:  3]  ;
    assign  s_noc_2_axi4_awburst            = s_noc_axi4_awburst [  2* 2+:  2]  ;
    assign  s_noc_2_axi4_awlock             = s_noc_axi4_awlock  [     2     ]  ;
    assign  s_noc_2_axi4_awprot             = s_noc_axi4_awprot  [  3* 2+:  3]  ;
    assign  s_noc_2_axi4_awqos              = s_noc_axi4_awqos   [  4* 2+:  4]  ;
    assign  s_noc_2_axi4_awuser             = s_noc_axi4_awuser  [ 11* 2+: 11]  ;
    assign  s_noc_2_axi4_awvalid            = s_noc_axi4_awvalid [     2     ]  ;
    assign  s_noc_axi4_awready [    2      ]= s_noc_2_axi4_awready              ;
    assign  s_noc_2_axi4_wdata              = s_noc_axi4_wdata   [256* 2+:256]  ;
    assign  s_noc_2_axi4_wstrb              = s_noc_axi4_wstrb   [ 32* 2+: 32]  ;
    assign  s_noc_2_axi4_wlast              = s_noc_axi4_wlast   [     2     ]  ;
    assign  s_noc_2_axi4_wuser              = s_noc_axi4_wuser   [ 32* 2+: 32]  ;
    assign  s_noc_2_axi4_wvalid             = s_noc_axi4_wvalid  [     2     ]  ;
    assign  s_noc_axi4_wready  [    2      ]= s_noc_2_axi4_wready               ;
    assign  s_noc_axi4_bid     [  7*2 +:  7]= s_noc_2_axi4_bid                  ;
    assign  s_noc_axi4_bresp   [  2*2 +:  2]= s_noc_2_axi4_bresp                ;
    assign  s_noc_axi4_bvalid  [    2      ]= s_noc_2_axi4_bvalid               ;
    assign  s_noc_2_axi4_bready             = s_noc_axi4_bready  [     2     ]  ;
    assign  s_noc_2_axi4_arid               = s_noc_axi4_arid    [  7* 2+:  7]  ;
    assign  s_noc_2_axi4_araddr             = s_noc_axi4_araddr  [ 44* 2+: 44]  ;
    assign  s_noc_2_axi4_arlen              = s_noc_axi4_arlen   [  8* 2+:  8]  ;
    assign  s_noc_2_axi4_arsize             = s_noc_axi4_arsize  [  3* 2+:  3]  ;
    assign  s_noc_2_axi4_arburst            = s_noc_axi4_arburst [  2* 2+:  2]  ;
    assign  s_noc_2_axi4_arlock             = s_noc_axi4_arlock  [     2     ]  ;
    assign  s_noc_2_axi4_arprot             = s_noc_axi4_arprot  [  3* 2+:  3]  ;
    assign  s_noc_2_axi4_arqos              = s_noc_axi4_arqos   [  4* 2+:  4]  ;
    assign  s_noc_2_axi4_aruser             = s_noc_axi4_aruser  [ 11* 2+: 11]  ;
    assign  s_noc_2_axi4_arvalid            = s_noc_axi4_arvalid [     2     ]  ;
    assign  s_noc_axi4_arready [    2      ]= s_noc_2_axi4_arready              ;
    assign  s_noc_axi4_rid     [  7*2 +:  7]= s_noc_2_axi4_rid                  ;
    assign  s_noc_axi4_rdata   [256*2 +:256]= s_noc_2_axi4_rdata                ;
    assign  s_noc_axi4_rresp   [  2*2 +:  2]= s_noc_2_axi4_rresp                ;
    assign  s_noc_axi4_rlast   [    2      ]= s_noc_2_axi4_rlast                ;
    assign  s_noc_axi4_ruser   [ 32*2 +: 32]= s_noc_2_axi4_ruser                ;
    assign  s_noc_axi4_rvalid  [    2      ]= s_noc_2_axi4_rvalid               ;
    assign  s_noc_2_axi4_rready             = s_noc_axi4_rready  [     2     ]  ;
    //noc3
    assign  s_noc_3_axi4_awid               = s_noc_axi4_awid    [  7* 3+:  7]  ;
    assign  s_noc_3_axi4_awaddr             = s_noc_axi4_awaddr  [ 44* 3+: 44]  ;
    assign  s_noc_3_axi4_awlen              = s_noc_axi4_awlen   [  8* 3+:  8]  ;
    assign  s_noc_3_axi4_awsize             = s_noc_axi4_awsize  [  3* 3+:  3]  ;
    assign  s_noc_3_axi4_awburst            = s_noc_axi4_awburst [  2* 3+:  2]  ;
    assign  s_noc_3_axi4_awlock             = s_noc_axi4_awlock  [     3     ]  ;
    assign  s_noc_3_axi4_awprot             = s_noc_axi4_awprot  [  3* 3+:  3]  ;
    assign  s_noc_3_axi4_awqos              = s_noc_axi4_awqos   [  4* 3+:  4]  ;
    assign  s_noc_3_axi4_awuser             = s_noc_axi4_awuser  [ 11* 3+: 11]  ;
    assign  s_noc_3_axi4_awvalid            = s_noc_axi4_awvalid [     3     ]  ;
    assign  s_noc_axi4_awready [    3      ]= s_noc_3_axi4_awready              ;
    assign  s_noc_3_axi4_wdata              = s_noc_axi4_wdata   [256* 3+:256]  ;
    assign  s_noc_3_axi4_wstrb              = s_noc_axi4_wstrb   [ 32* 3+: 32]  ;
    assign  s_noc_3_axi4_wlast              = s_noc_axi4_wlast   [     3     ]  ;
    assign  s_noc_3_axi4_wuser              = s_noc_axi4_wuser   [ 32* 3+: 32]  ;
    assign  s_noc_3_axi4_wvalid             = s_noc_axi4_wvalid  [     3     ]  ;
    assign  s_noc_axi4_wready  [    3      ]= s_noc_3_axi4_wready               ;
    assign  s_noc_axi4_bid     [  7*3 +:  7]= s_noc_3_axi4_bid                  ;
    assign  s_noc_axi4_bresp   [  2*3 +:  2]= s_noc_3_axi4_bresp                ;
    assign  s_noc_axi4_bvalid  [    3      ]= s_noc_3_axi4_bvalid               ;
    assign  s_noc_3_axi4_bready             = s_noc_axi4_bready  [     3     ]  ;
    assign  s_noc_3_axi4_arid               = s_noc_axi4_arid    [  7* 3+:  7]  ;
    assign  s_noc_3_axi4_araddr             = s_noc_axi4_araddr  [ 44* 3+: 44]  ;
    assign  s_noc_3_axi4_arlen              = s_noc_axi4_arlen   [  8* 3+:  8]  ;
    assign  s_noc_3_axi4_arsize             = s_noc_axi4_arsize  [  3* 3+:  3]  ;
    assign  s_noc_3_axi4_arburst            = s_noc_axi4_arburst [  2* 3+:  2]  ;
    assign  s_noc_3_axi4_arlock             = s_noc_axi4_arlock  [     3     ]  ;
    assign  s_noc_3_axi4_arprot             = s_noc_axi4_arprot  [  3* 3+:  3]  ;
    assign  s_noc_3_axi4_arqos              = s_noc_axi4_arqos   [  4* 3+:  4]  ;
    assign  s_noc_3_axi4_aruser             = s_noc_axi4_aruser  [ 11* 3+: 11]  ;
    assign  s_noc_3_axi4_arvalid            = s_noc_axi4_arvalid [     3     ]  ;
    assign  s_noc_axi4_arready [    3      ]= s_noc_3_axi4_arready              ;
    assign  s_noc_axi4_rid     [  7*3 +:  7]= s_noc_3_axi4_rid                  ;
    assign  s_noc_axi4_rdata   [256*3 +:256]= s_noc_3_axi4_rdata                ;
    assign  s_noc_axi4_rresp   [  2*3 +:  2]= s_noc_3_axi4_rresp                ;
    assign  s_noc_axi4_rlast   [    3      ]= s_noc_3_axi4_rlast                ;
    assign  s_noc_axi4_ruser   [ 32*3 +: 32]= s_noc_3_axi4_ruser                ;
    assign  s_noc_axi4_rvalid  [    3      ]= s_noc_3_axi4_rvalid               ;
    assign  s_noc_3_axi4_rready             = s_noc_axi4_rready  [     3     ]  ;
    //noc4
    assign  s_noc_4_axi4_awid               = s_noc_axi4_awid    [  7* 4+:  7]  ;
    assign  s_noc_4_axi4_awaddr             = s_noc_axi4_awaddr  [ 44* 4+: 44]  ;
    assign  s_noc_4_axi4_awlen              = s_noc_axi4_awlen   [  8* 4+:  8]  ;
    assign  s_noc_4_axi4_awsize             = s_noc_axi4_awsize  [  3* 4+:  3]  ;
    assign  s_noc_4_axi4_awburst            = s_noc_axi4_awburst [  2* 4+:  2]  ;
    assign  s_noc_4_axi4_awlock             = s_noc_axi4_awlock  [     4     ]  ;
    assign  s_noc_4_axi4_awprot             = s_noc_axi4_awprot  [  3* 4+:  3]  ;
    assign  s_noc_4_axi4_awqos              = s_noc_axi4_awqos   [  4* 4+:  4]  ;
    assign  s_noc_4_axi4_awuser             = s_noc_axi4_awuser  [ 11* 4+: 11]  ;
    assign  s_noc_4_axi4_awvalid            = s_noc_axi4_awvalid [     4     ]  ;
    assign  s_noc_axi4_awready [    4      ]= s_noc_4_axi4_awready              ;
    assign  s_noc_4_axi4_wdata              = s_noc_axi4_wdata   [256* 4+:256]  ;
    assign  s_noc_4_axi4_wstrb              = s_noc_axi4_wstrb   [ 32* 4+: 32]  ;
    assign  s_noc_4_axi4_wlast              = s_noc_axi4_wlast   [     4     ]  ;
    assign  s_noc_4_axi4_wuser              = s_noc_axi4_wuser   [ 32* 4+: 32]  ;
    assign  s_noc_4_axi4_wvalid             = s_noc_axi4_wvalid  [     4     ]  ;
    assign  s_noc_axi4_wready  [    4      ]= s_noc_4_axi4_wready               ;
    assign  s_noc_axi4_bid     [  7*4 +:  7]= s_noc_4_axi4_bid                  ;
    assign  s_noc_axi4_bresp   [  2*4 +:  2]= s_noc_4_axi4_bresp                ;
    assign  s_noc_axi4_bvalid  [    4      ]= s_noc_4_axi4_bvalid               ;
    assign  s_noc_4_axi4_bready             = s_noc_axi4_bready  [     4     ]  ;
    assign  s_noc_4_axi4_arid               = s_noc_axi4_arid    [  7* 4+:  7]  ;
    assign  s_noc_4_axi4_araddr             = s_noc_axi4_araddr  [ 44* 4+: 44]  ;
    assign  s_noc_4_axi4_arlen              = s_noc_axi4_arlen   [  8* 4+:  8]  ;
    assign  s_noc_4_axi4_arsize             = s_noc_axi4_arsize  [  3* 4+:  3]  ;
    assign  s_noc_4_axi4_arburst            = s_noc_axi4_arburst [  2* 4+:  2]  ;
    assign  s_noc_4_axi4_arlock             = s_noc_axi4_arlock  [     4     ]  ;
    assign  s_noc_4_axi4_arprot             = s_noc_axi4_arprot  [  3* 4+:  3]  ;
    assign  s_noc_4_axi4_arqos              = s_noc_axi4_arqos   [  4* 4+:  4]  ;
    assign  s_noc_4_axi4_aruser             = s_noc_axi4_aruser  [ 11* 4+: 11]  ;
    assign  s_noc_4_axi4_arvalid            = s_noc_axi4_arvalid [     4     ]  ;
    assign  s_noc_axi4_arready [    4      ]= s_noc_4_axi4_arready              ;
    assign  s_noc_axi4_rid     [  7*4 +:  7]= s_noc_4_axi4_rid                  ;
    assign  s_noc_axi4_rdata   [256*4 +:256]= s_noc_4_axi4_rdata                ;
    assign  s_noc_axi4_rresp   [  2*4 +:  2]= s_noc_4_axi4_rresp                ;
    assign  s_noc_axi4_rlast   [    4      ]= s_noc_4_axi4_rlast                ;
    assign  s_noc_axi4_ruser   [ 32*4 +: 32]= s_noc_4_axi4_ruser                ;
    assign  s_noc_axi4_rvalid  [    4      ]= s_noc_4_axi4_rvalid               ;
    assign  s_noc_4_axi4_rready             = s_noc_axi4_rready  [     4     ]  ;
    //noc5
    assign  s_noc_5_axi4_awid               = s_noc_axi4_awid    [  7* 5+:  7]  ;
    assign  s_noc_5_axi4_awaddr             = s_noc_axi4_awaddr  [ 44* 5+: 44]  ;
    assign  s_noc_5_axi4_awlen              = s_noc_axi4_awlen   [  8* 5+:  8]  ;
    assign  s_noc_5_axi4_awsize             = s_noc_axi4_awsize  [  3* 5+:  3]  ;
    assign  s_noc_5_axi4_awburst            = s_noc_axi4_awburst [  2* 5+:  2]  ;
    assign  s_noc_5_axi4_awlock             = s_noc_axi4_awlock  [     5     ]  ;
    assign  s_noc_5_axi4_awprot             = s_noc_axi4_awprot  [  3* 5+:  3]  ;
    assign  s_noc_5_axi4_awqos              = s_noc_axi4_awqos   [  4* 5+:  4]  ;
    assign  s_noc_5_axi4_awuser             = s_noc_axi4_awuser  [ 11* 5+: 11]  ;
    assign  s_noc_5_axi4_awvalid            = s_noc_axi4_awvalid [     5     ]  ;
    assign  s_noc_axi4_awready [    5      ]= s_noc_5_axi4_awready              ;
    assign  s_noc_5_axi4_wdata              = s_noc_axi4_wdata   [256* 5+:256]  ;
    assign  s_noc_5_axi4_wstrb              = s_noc_axi4_wstrb   [ 32* 5+: 32]  ;
    assign  s_noc_5_axi4_wlast              = s_noc_axi4_wlast   [     5     ]  ;
    assign  s_noc_5_axi4_wuser              = s_noc_axi4_wuser   [ 32* 5+: 32]  ;
    assign  s_noc_5_axi4_wvalid             = s_noc_axi4_wvalid  [     5     ]  ;
    assign  s_noc_axi4_wready  [    5      ]= s_noc_5_axi4_wready               ;
    assign  s_noc_axi4_bid     [  7*5 +:  7]= s_noc_5_axi4_bid                  ;
    assign  s_noc_axi4_bresp   [  2*5 +:  2]= s_noc_5_axi4_bresp                ;
    assign  s_noc_axi4_bvalid  [    5      ]= s_noc_5_axi4_bvalid               ;
    assign  s_noc_5_axi4_bready             = s_noc_axi4_bready  [     5     ]  ;
    assign  s_noc_5_axi4_arid               = s_noc_axi4_arid    [  7* 5+:  7]  ;
    assign  s_noc_5_axi4_araddr             = s_noc_axi4_araddr  [ 44* 5+: 44]  ;
    assign  s_noc_5_axi4_arlen              = s_noc_axi4_arlen   [  8* 5+:  8]  ;
    assign  s_noc_5_axi4_arsize             = s_noc_axi4_arsize  [  3* 5+:  3]  ;
    assign  s_noc_5_axi4_arburst            = s_noc_axi4_arburst [  2* 5+:  2]  ;
    assign  s_noc_5_axi4_arlock             = s_noc_axi4_arlock  [     5     ]  ;
    assign  s_noc_5_axi4_arprot             = s_noc_axi4_arprot  [  3* 5+:  3]  ;
    assign  s_noc_5_axi4_arqos              = s_noc_axi4_arqos   [  4* 5+:  4]  ;
    assign  s_noc_5_axi4_aruser             = s_noc_axi4_aruser  [ 11* 5+: 11]  ;
    assign  s_noc_5_axi4_arvalid            = s_noc_axi4_arvalid [     5     ]  ;
    assign  s_noc_axi4_arready [    5      ]= s_noc_5_axi4_arready              ;
    assign  s_noc_axi4_rid     [  7*5 +:  7]= s_noc_5_axi4_rid                  ;
    assign  s_noc_axi4_rdata   [256*5 +:256]= s_noc_5_axi4_rdata                ;
    assign  s_noc_axi4_rresp   [  2*5 +:  2]= s_noc_5_axi4_rresp                ;
    assign  s_noc_axi4_rlast   [    5      ]= s_noc_5_axi4_rlast                ;
    assign  s_noc_axi4_ruser   [ 32*5 +: 32]= s_noc_5_axi4_ruser                ;
    assign  s_noc_axi4_rvalid  [    5      ]= s_noc_5_axi4_rvalid               ;
    assign  s_noc_5_axi4_rready             = s_noc_axi4_rready  [     5     ]  ;
    //noc6
    assign  s_noc_6_axi4_awid               = s_noc_axi4_awid    [  7* 6+:  7]  ;
    assign  s_noc_6_axi4_awaddr             = s_noc_axi4_awaddr  [ 44* 6+: 44]  ;
    assign  s_noc_6_axi4_awlen              = s_noc_axi4_awlen   [  8* 6+:  8]  ;
    assign  s_noc_6_axi4_awsize             = s_noc_axi4_awsize  [  3* 6+:  3]  ;
    assign  s_noc_6_axi4_awburst            = s_noc_axi4_awburst [  2* 6+:  2]  ;
    assign  s_noc_6_axi4_awlock             = s_noc_axi4_awlock  [     6     ]  ;
    assign  s_noc_6_axi4_awprot             = s_noc_axi4_awprot  [  3* 6+:  3]  ;
    assign  s_noc_6_axi4_awqos              = s_noc_axi4_awqos   [  4* 6+:  4]  ;
    assign  s_noc_6_axi4_awuser             = s_noc_axi4_awuser  [ 11* 6+: 11]  ;
    assign  s_noc_6_axi4_awvalid            = s_noc_axi4_awvalid [     6     ]  ;
    assign  s_noc_axi4_awready [    6      ]= s_noc_6_axi4_awready              ;
    assign  s_noc_6_axi4_wdata              = s_noc_axi4_wdata   [256* 6+:256]  ;
    assign  s_noc_6_axi4_wstrb              = s_noc_axi4_wstrb   [ 32* 6+: 32]  ;
    assign  s_noc_6_axi4_wlast              = s_noc_axi4_wlast   [     6     ]  ;
    assign  s_noc_6_axi4_wuser              = s_noc_axi4_wuser   [ 32* 6+: 32]  ;
    assign  s_noc_6_axi4_wvalid             = s_noc_axi4_wvalid  [     6     ]  ;
    assign  s_noc_axi4_wready  [    6      ]= s_noc_6_axi4_wready               ;
    assign  s_noc_axi4_bid     [  7*6 +:  7]= s_noc_6_axi4_bid                  ;
    assign  s_noc_axi4_bresp   [  2*6 +:  2]= s_noc_6_axi4_bresp                ;
    assign  s_noc_axi4_bvalid  [    6      ]= s_noc_6_axi4_bvalid               ;
    assign  s_noc_6_axi4_bready             = s_noc_axi4_bready  [     6     ]  ;
    assign  s_noc_6_axi4_arid               = s_noc_axi4_arid    [  7* 6+:  7]  ;
    assign  s_noc_6_axi4_araddr             = s_noc_axi4_araddr  [ 44* 6+: 44]  ;
    assign  s_noc_6_axi4_arlen              = s_noc_axi4_arlen   [  8* 6+:  8]  ;
    assign  s_noc_6_axi4_arsize             = s_noc_axi4_arsize  [  3* 6+:  3]  ;
    assign  s_noc_6_axi4_arburst            = s_noc_axi4_arburst [  2* 6+:  2]  ;
    assign  s_noc_6_axi4_arlock             = s_noc_axi4_arlock  [     6     ]  ;
    assign  s_noc_6_axi4_arprot             = s_noc_axi4_arprot  [  3* 6+:  3]  ;
    assign  s_noc_6_axi4_arqos              = s_noc_axi4_arqos   [  4* 6+:  4]  ;
    assign  s_noc_6_axi4_aruser             = s_noc_axi4_aruser  [ 11* 6+: 11]  ;
    assign  s_noc_6_axi4_arvalid            = s_noc_axi4_arvalid [     6     ]  ;
    assign  s_noc_axi4_arready [    6      ]= s_noc_6_axi4_arready              ;
    assign  s_noc_axi4_rid     [  7*6 +:  7]= s_noc_6_axi4_rid                  ;
    assign  s_noc_axi4_rdata   [256*6 +:256]= s_noc_6_axi4_rdata                ;
    assign  s_noc_axi4_rresp   [  2*6 +:  2]= s_noc_6_axi4_rresp                ;
    assign  s_noc_axi4_rlast   [    6      ]= s_noc_6_axi4_rlast                ;
    assign  s_noc_axi4_ruser   [ 32*6 +: 32]= s_noc_6_axi4_ruser                ;
    assign  s_noc_axi4_rvalid  [    6      ]= s_noc_6_axi4_rvalid               ;
    assign  s_noc_6_axi4_rready             = s_noc_axi4_rready  [     6     ]  ;
    //noc7
    assign  s_noc_7_axi4_awid               = s_noc_axi4_awid    [  7* 7+:  7]  ;
    assign  s_noc_7_axi4_awaddr             = s_noc_axi4_awaddr  [ 44* 7+: 44]  ;
    assign  s_noc_7_axi4_awlen              = s_noc_axi4_awlen   [  8* 7+:  8]  ;
    assign  s_noc_7_axi4_awsize             = s_noc_axi4_awsize  [  3* 7+:  3]  ;
    assign  s_noc_7_axi4_awburst            = s_noc_axi4_awburst [  2* 7+:  2]  ;
    assign  s_noc_7_axi4_awlock             = s_noc_axi4_awlock  [     7     ]  ;
    assign  s_noc_7_axi4_awprot             = s_noc_axi4_awprot  [  3* 7+:  3]  ;
    assign  s_noc_7_axi4_awqos              = s_noc_axi4_awqos   [  4* 7+:  4]  ;
    assign  s_noc_7_axi4_awuser             = s_noc_axi4_awuser  [ 11* 7+: 11]  ;
    assign  s_noc_7_axi4_awvalid            = s_noc_axi4_awvalid [     7     ]  ;
    assign  s_noc_axi4_awready [    7      ]= s_noc_7_axi4_awready              ;
    assign  s_noc_7_axi4_wdata              = s_noc_axi4_wdata   [256* 7+:256]  ;
    assign  s_noc_7_axi4_wstrb              = s_noc_axi4_wstrb   [ 32* 7+: 32]  ;
    assign  s_noc_7_axi4_wlast              = s_noc_axi4_wlast   [     7     ]  ;
    assign  s_noc_7_axi4_wuser              = s_noc_axi4_wuser   [ 32* 7+: 32]  ;
    assign  s_noc_7_axi4_wvalid             = s_noc_axi4_wvalid  [     7     ]  ;
    assign  s_noc_axi4_wready  [    7      ]= s_noc_7_axi4_wready               ;
    assign  s_noc_axi4_bid     [  7*7 +:  7]= s_noc_7_axi4_bid                  ;
    assign  s_noc_axi4_bresp   [  2*7 +:  2]= s_noc_7_axi4_bresp                ;
    assign  s_noc_axi4_bvalid  [    7      ]= s_noc_7_axi4_bvalid               ;
    assign  s_noc_7_axi4_bready             = s_noc_axi4_bready  [     7     ]  ;
    assign  s_noc_7_axi4_arid               = s_noc_axi4_arid    [  7* 7+:  7]  ;
    assign  s_noc_7_axi4_araddr             = s_noc_axi4_araddr  [ 44* 7+: 44]  ;
    assign  s_noc_7_axi4_arlen              = s_noc_axi4_arlen   [  8* 7+:  8]  ;
    assign  s_noc_7_axi4_arsize             = s_noc_axi4_arsize  [  3* 7+:  3]  ;
    assign  s_noc_7_axi4_arburst            = s_noc_axi4_arburst [  2* 7+:  2]  ;
    assign  s_noc_7_axi4_arlock             = s_noc_axi4_arlock  [     7     ]  ;
    assign  s_noc_7_axi4_arprot             = s_noc_axi4_arprot  [  3* 7+:  3]  ;
    assign  s_noc_7_axi4_arqos              = s_noc_axi4_arqos   [  4* 7+:  4]  ;
    assign  s_noc_7_axi4_aruser             = s_noc_axi4_aruser  [ 11* 7+: 11]  ;
    assign  s_noc_7_axi4_arvalid            = s_noc_axi4_arvalid [     7     ]  ;
    assign  s_noc_axi4_arready [    7      ]= s_noc_7_axi4_arready              ;
    assign  s_noc_axi4_rid     [  7*7 +:  7]= s_noc_7_axi4_rid                  ;
    assign  s_noc_axi4_rdata   [256*7 +:256]= s_noc_7_axi4_rdata                ;
    assign  s_noc_axi4_rresp   [  2*7 +:  2]= s_noc_7_axi4_rresp                ;
    assign  s_noc_axi4_rlast   [    7      ]= s_noc_7_axi4_rlast                ;
    assign  s_noc_axi4_ruser   [ 32*7 +: 32]= s_noc_7_axi4_ruser                ;
    assign  s_noc_axi4_rvalid  [    7      ]= s_noc_7_axi4_rvalid               ;
    assign  s_noc_7_axi4_rready             = s_noc_axi4_rready  [     7     ]  ;
    //noc8
    assign  s_noc_8_axi4_awid               = s_noc_axi4_awid    [  7* 8+:  7]  ;
    assign  s_noc_8_axi4_awaddr             = s_noc_axi4_awaddr  [ 44* 8+: 44]  ;
    assign  s_noc_8_axi4_awlen              = s_noc_axi4_awlen   [  8* 8+:  8]  ;
    assign  s_noc_8_axi4_awsize             = s_noc_axi4_awsize  [  3* 8+:  3]  ;
    assign  s_noc_8_axi4_awburst            = s_noc_axi4_awburst [  2* 8+:  2]  ;
    assign  s_noc_8_axi4_awlock             = s_noc_axi4_awlock  [     8     ]  ;
    assign  s_noc_8_axi4_awprot             = s_noc_axi4_awprot  [  3* 8+:  3]  ;
    assign  s_noc_8_axi4_awqos              = s_noc_axi4_awqos   [  4* 8+:  4]  ;
    assign  s_noc_8_axi4_awuser             = s_noc_axi4_awuser  [ 11* 8+: 11]  ;
    assign  s_noc_8_axi4_awvalid            = s_noc_axi4_awvalid [     8     ]  ;
    assign  s_noc_axi4_awready [    8      ]= s_noc_8_axi4_awready              ;
    assign  s_noc_8_axi4_wdata              = s_noc_axi4_wdata   [256* 8+:256]  ;
    assign  s_noc_8_axi4_wstrb              = s_noc_axi4_wstrb   [ 32* 8+: 32]  ;
    assign  s_noc_8_axi4_wlast              = s_noc_axi4_wlast   [     8     ]  ;
    assign  s_noc_8_axi4_wuser              = s_noc_axi4_wuser   [ 32* 8+: 32]  ;
    assign  s_noc_8_axi4_wvalid             = s_noc_axi4_wvalid  [     8     ]  ;
    assign  s_noc_axi4_wready  [    8      ]= s_noc_8_axi4_wready               ;
    assign  s_noc_axi4_bid     [  7*8 +:  7]= s_noc_8_axi4_bid                  ;
    assign  s_noc_axi4_bresp   [  2*8 +:  2]= s_noc_8_axi4_bresp                ;
    assign  s_noc_axi4_bvalid  [    8      ]= s_noc_8_axi4_bvalid               ;
    assign  s_noc_8_axi4_bready             = s_noc_axi4_bready  [     8     ]  ;
    assign  s_noc_8_axi4_arid               = s_noc_axi4_arid    [  7* 8+:  7]  ;
    assign  s_noc_8_axi4_araddr             = s_noc_axi4_araddr  [ 44* 8+: 44]  ;
    assign  s_noc_8_axi4_arlen              = s_noc_axi4_arlen   [  8* 8+:  8]  ;
    assign  s_noc_8_axi4_arsize             = s_noc_axi4_arsize  [  3* 8+:  3]  ;
    assign  s_noc_8_axi4_arburst            = s_noc_axi4_arburst [  2* 8+:  2]  ;
    assign  s_noc_8_axi4_arlock             = s_noc_axi4_arlock  [     8     ]  ;
    assign  s_noc_8_axi4_arprot             = s_noc_axi4_arprot  [  3* 8+:  3]  ;
    assign  s_noc_8_axi4_arqos              = s_noc_axi4_arqos   [  4* 8+:  4]  ;
    assign  s_noc_8_axi4_aruser             = s_noc_axi4_aruser  [ 11* 8+: 11]  ;
    assign  s_noc_8_axi4_arvalid            = s_noc_axi4_arvalid [     8     ]  ;
    assign  s_noc_axi4_arready [    8      ]= s_noc_8_axi4_arready              ;
    assign  s_noc_axi4_rid     [  7*8 +:  7]= s_noc_8_axi4_rid                  ;
    assign  s_noc_axi4_rdata   [256*8 +:256]= s_noc_8_axi4_rdata                ;
    assign  s_noc_axi4_rresp   [  2*8 +:  2]= s_noc_8_axi4_rresp                ;
    assign  s_noc_axi4_rlast   [    8      ]= s_noc_8_axi4_rlast                ;
    assign  s_noc_axi4_ruser   [ 32*8 +: 32]= s_noc_8_axi4_ruser                ;
    assign  s_noc_axi4_rvalid  [    8      ]= s_noc_8_axi4_rvalid               ;
    assign  s_noc_8_axi4_rready             = s_noc_axi4_rready  [     8     ]  ;
    //noc9
    assign  s_noc_9_axi4_awid               = s_noc_axi4_awid    [  7* 9+:  7]  ;
    assign  s_noc_9_axi4_awaddr             = s_noc_axi4_awaddr  [ 44* 9+: 44]  ;
    assign  s_noc_9_axi4_awlen              = s_noc_axi4_awlen   [  8* 9+:  8]  ;
    assign  s_noc_9_axi4_awsize             = s_noc_axi4_awsize  [  3* 9+:  3]  ;
    assign  s_noc_9_axi4_awburst            = s_noc_axi4_awburst [  2* 9+:  2]  ;
    assign  s_noc_9_axi4_awlock             = s_noc_axi4_awlock  [     9     ]  ;
    assign  s_noc_9_axi4_awprot             = s_noc_axi4_awprot  [  3* 9+:  3]  ;
    assign  s_noc_9_axi4_awqos              = s_noc_axi4_awqos   [  4* 9+:  4]  ;
    assign  s_noc_9_axi4_awuser             = s_noc_axi4_awuser  [ 11* 9+: 11]  ;
    assign  s_noc_9_axi4_awvalid            = s_noc_axi4_awvalid [     9     ]  ;
    assign  s_noc_axi4_awready [    9      ]= s_noc_9_axi4_awready              ;
    assign  s_noc_9_axi4_wdata              = s_noc_axi4_wdata   [256* 9+:256]  ;
    assign  s_noc_9_axi4_wstrb              = s_noc_axi4_wstrb   [ 32* 9+: 32]  ;
    assign  s_noc_9_axi4_wlast              = s_noc_axi4_wlast   [     9     ]  ;
    assign  s_noc_9_axi4_wuser              = s_noc_axi4_wuser   [ 32* 9+: 32]  ;
    assign  s_noc_9_axi4_wvalid             = s_noc_axi4_wvalid  [     9     ]  ;
    assign  s_noc_axi4_wready  [    9      ]= s_noc_9_axi4_wready               ;
    assign  s_noc_axi4_bid     [  7*9 +:  7]= s_noc_9_axi4_bid                  ;
    assign  s_noc_axi4_bresp   [  2*9 +:  2]= s_noc_9_axi4_bresp                ;
    assign  s_noc_axi4_bvalid  [    9      ]= s_noc_9_axi4_bvalid               ;
    assign  s_noc_9_axi4_bready             = s_noc_axi4_bready  [     9     ]  ;
    assign  s_noc_9_axi4_arid               = s_noc_axi4_arid    [  7* 9+:  7]  ;
    assign  s_noc_9_axi4_araddr             = s_noc_axi4_araddr  [ 44* 9+: 44]  ;
    assign  s_noc_9_axi4_arlen              = s_noc_axi4_arlen   [  8* 9+:  8]  ;
    assign  s_noc_9_axi4_arsize             = s_noc_axi4_arsize  [  3* 9+:  3]  ;
    assign  s_noc_9_axi4_arburst            = s_noc_axi4_arburst [  2* 9+:  2]  ;
    assign  s_noc_9_axi4_arlock             = s_noc_axi4_arlock  [     9     ]  ;
    assign  s_noc_9_axi4_arprot             = s_noc_axi4_arprot  [  3* 9+:  3]  ;
    assign  s_noc_9_axi4_arqos              = s_noc_axi4_arqos   [  4* 9+:  4]  ;
    assign  s_noc_9_axi4_aruser             = s_noc_axi4_aruser  [ 11* 9+: 11]  ;
    assign  s_noc_9_axi4_arvalid            = s_noc_axi4_arvalid [     9     ]  ;
    assign  s_noc_axi4_arready [    9      ]= s_noc_9_axi4_arready              ;
    assign  s_noc_axi4_rid     [  7*9 +:  7]= s_noc_9_axi4_rid                  ;
    assign  s_noc_axi4_rdata   [256*9 +:256]= s_noc_9_axi4_rdata                ;
    assign  s_noc_axi4_rresp   [  2*9 +:  2]= s_noc_9_axi4_rresp                ;
    assign  s_noc_axi4_rlast   [    9      ]= s_noc_9_axi4_rlast                ;
    assign  s_noc_axi4_ruser   [ 32*9 +: 32]= s_noc_9_axi4_ruser                ;
    assign  s_noc_axi4_rvalid  [    9      ]= s_noc_9_axi4_rvalid               ;
    assign  s_noc_9_axi4_rready             = s_noc_axi4_rready  [     9     ]  ;
    //noc10
    assign  s_noc_10_axi4_awid              = s_noc_axi4_awid    [  7*10+:  7]  ;
    assign  s_noc_10_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*10+: 44]  ;
    assign  s_noc_10_axi4_awlen             = s_noc_axi4_awlen   [  8*10+:  8]  ;
    assign  s_noc_10_axi4_awsize            = s_noc_axi4_awsize  [  3*10+:  3]  ;
    assign  s_noc_10_axi4_awburst           = s_noc_axi4_awburst [  2*10+:  2]  ;
    assign  s_noc_10_axi4_awlock            = s_noc_axi4_awlock  [    10     ]  ;
    assign  s_noc_10_axi4_awprot            = s_noc_axi4_awprot  [  3*10+:  3]  ;
    assign  s_noc_10_axi4_awqos             = s_noc_axi4_awqos   [  4*10+:  4]  ;
    assign  s_noc_10_axi4_awuser            = s_noc_axi4_awuser  [ 11*10+: 11]  ;
    assign  s_noc_10_axi4_awvalid           = s_noc_axi4_awvalid [    10     ]  ;
    assign  s_noc_axi4_awready [    10     ]= s_noc_10_axi4_awready             ;
    assign  s_noc_10_axi4_wdata             = s_noc_axi4_wdata   [256*10+:256]  ;
    assign  s_noc_10_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*10+: 32]  ;
    assign  s_noc_10_axi4_wlast             = s_noc_axi4_wlast   [    10     ]  ;
    assign  s_noc_10_axi4_wuser             = s_noc_axi4_wuser   [ 32*10+: 32]  ;
    assign  s_noc_10_axi4_wvalid            = s_noc_axi4_wvalid  [    10     ]  ;
    assign  s_noc_axi4_wready  [    10     ]= s_noc_10_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*10+:  7]= s_noc_10_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*10+:  2]= s_noc_10_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    10     ]= s_noc_10_axi4_bvalid              ;
    assign  s_noc_10_axi4_bready            = s_noc_axi4_bready  [    10     ]  ;
    assign  s_noc_10_axi4_arid              = s_noc_axi4_arid    [  7*10+:  7]  ;
    assign  s_noc_10_axi4_araddr            = s_noc_axi4_araddr  [ 44*10+: 44]  ;
    assign  s_noc_10_axi4_arlen             = s_noc_axi4_arlen   [  8*10+:  8]  ;
    assign  s_noc_10_axi4_arsize            = s_noc_axi4_arsize  [  3*10+:  3]  ;
    assign  s_noc_10_axi4_arburst           = s_noc_axi4_arburst [  2*10+:  2]  ;
    assign  s_noc_10_axi4_arlock            = s_noc_axi4_arlock  [    10     ]  ;
    assign  s_noc_10_axi4_arprot            = s_noc_axi4_arprot  [  3*10+:  3]  ;
    assign  s_noc_10_axi4_arqos             = s_noc_axi4_arqos   [  4*10+:  4]  ;
    assign  s_noc_10_axi4_aruser            = s_noc_axi4_aruser  [ 11*10+: 11]  ;
    assign  s_noc_10_axi4_arvalid           = s_noc_axi4_arvalid [    10     ]  ;
    assign  s_noc_axi4_arready [    10     ]= s_noc_10_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*10+:  7]= s_noc_10_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*10+:256]= s_noc_10_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*10+:  2]= s_noc_10_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    10     ]= s_noc_10_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*10+: 32]= s_noc_10_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    10     ]= s_noc_10_axi4_rvalid              ;
    assign  s_noc_10_axi4_rready            = s_noc_axi4_rready  [    10     ]  ;
    //noc11
    assign  s_noc_11_axi4_awid              = s_noc_axi4_awid    [  7*11+:  7]  ;
    assign  s_noc_11_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*11+: 44]  ;
    assign  s_noc_11_axi4_awlen             = s_noc_axi4_awlen   [  8*11+:  8]  ;
    assign  s_noc_11_axi4_awsize            = s_noc_axi4_awsize  [  3*11+:  3]  ;
    assign  s_noc_11_axi4_awburst           = s_noc_axi4_awburst [  2*11+:  2]  ;
    assign  s_noc_11_axi4_awlock            = s_noc_axi4_awlock  [    11     ]  ;
    assign  s_noc_11_axi4_awprot            = s_noc_axi4_awprot  [  3*11+:  3]  ;
    assign  s_noc_11_axi4_awqos             = s_noc_axi4_awqos   [  4*11+:  4]  ;
    assign  s_noc_11_axi4_awuser            = s_noc_axi4_awuser  [ 11*11+: 11]  ;
    assign  s_noc_11_axi4_awvalid           = s_noc_axi4_awvalid [    11     ]  ;
    assign  s_noc_axi4_awready [    11     ]= s_noc_11_axi4_awready             ;
    assign  s_noc_11_axi4_wdata             = s_noc_axi4_wdata   [256*11+:256]  ;
    assign  s_noc_11_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*11+: 32]  ;
    assign  s_noc_11_axi4_wlast             = s_noc_axi4_wlast   [    11     ]  ;
    assign  s_noc_11_axi4_wuser             = s_noc_axi4_wuser   [ 32*11+: 32]  ;
    assign  s_noc_11_axi4_wvalid            = s_noc_axi4_wvalid  [    11     ]  ;
    assign  s_noc_axi4_wready  [    11     ]= s_noc_11_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*11+:  7]= s_noc_11_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*11+:  2]= s_noc_11_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    11     ]= s_noc_11_axi4_bvalid              ;
    assign  s_noc_11_axi4_bready            = s_noc_axi4_bready  [    11     ]  ;
    assign  s_noc_11_axi4_arid              = s_noc_axi4_arid    [  7*11+:  7]  ;
    assign  s_noc_11_axi4_araddr            = s_noc_axi4_araddr  [ 44*11+: 44]  ;
    assign  s_noc_11_axi4_arlen             = s_noc_axi4_arlen   [  8*11+:  8]  ;
    assign  s_noc_11_axi4_arsize            = s_noc_axi4_arsize  [  3*11+:  3]  ;
    assign  s_noc_11_axi4_arburst           = s_noc_axi4_arburst [  2*11+:  2]  ;
    assign  s_noc_11_axi4_arlock            = s_noc_axi4_arlock  [    11     ]  ;
    assign  s_noc_11_axi4_arprot            = s_noc_axi4_arprot  [  3*11+:  3]  ;
    assign  s_noc_11_axi4_arqos             = s_noc_axi4_arqos   [  4*11+:  4]  ;
    assign  s_noc_11_axi4_aruser            = s_noc_axi4_aruser  [ 11*11+: 11]  ;
    assign  s_noc_11_axi4_arvalid           = s_noc_axi4_arvalid [    11     ]  ;
    assign  s_noc_axi4_arready [    11     ]= s_noc_11_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*11+:  7]= s_noc_11_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*11+:256]= s_noc_11_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*11+:  2]= s_noc_11_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    11     ]= s_noc_11_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*11+: 32]= s_noc_11_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    11     ]= s_noc_11_axi4_rvalid              ;
    assign  s_noc_11_axi4_rready            = s_noc_axi4_rready  [    11     ]  ;
    //noc12
    assign  s_noc_12_axi4_awid              = s_noc_axi4_awid    [  7*12+:  7]  ;
    assign  s_noc_12_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*12+: 44]  ;
    assign  s_noc_12_axi4_awlen             = s_noc_axi4_awlen   [  8*12+:  8]  ;
    assign  s_noc_12_axi4_awsize            = s_noc_axi4_awsize  [  3*12+:  3]  ;
    assign  s_noc_12_axi4_awburst           = s_noc_axi4_awburst [  2*12+:  2]  ;
    assign  s_noc_12_axi4_awlock            = s_noc_axi4_awlock  [    12     ]  ;
    assign  s_noc_12_axi4_awprot            = s_noc_axi4_awprot  [  3*12+:  3]  ;
    assign  s_noc_12_axi4_awqos             = s_noc_axi4_awqos   [  4*12+:  4]  ;
    assign  s_noc_12_axi4_awuser            = s_noc_axi4_awuser  [ 11*12+: 11]  ;
    assign  s_noc_12_axi4_awvalid           = s_noc_axi4_awvalid [    12     ]  ;
    assign  s_noc_axi4_awready [    12     ]= s_noc_12_axi4_awready             ;
    assign  s_noc_12_axi4_wdata             = s_noc_axi4_wdata   [256*12+:256]  ;
    assign  s_noc_12_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*12+: 32]  ;
    assign  s_noc_12_axi4_wlast             = s_noc_axi4_wlast   [    12     ]  ;
    assign  s_noc_12_axi4_wuser             = s_noc_axi4_wuser   [ 32*12+: 32]  ;
    assign  s_noc_12_axi4_wvalid            = s_noc_axi4_wvalid  [    12     ]  ;
    assign  s_noc_axi4_wready  [    12     ]= s_noc_12_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*12+:  7]= s_noc_12_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*12+:  2]= s_noc_12_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    12     ]= s_noc_12_axi4_bvalid              ;
    assign  s_noc_12_axi4_bready            = s_noc_axi4_bready  [    12     ]  ;
    assign  s_noc_12_axi4_arid              = s_noc_axi4_arid    [  7*12+:  7]  ;
    assign  s_noc_12_axi4_araddr            = s_noc_axi4_araddr  [ 44*12+: 44]  ;
    assign  s_noc_12_axi4_arlen             = s_noc_axi4_arlen   [  8*12+:  8]  ;
    assign  s_noc_12_axi4_arsize            = s_noc_axi4_arsize  [  3*12+:  3]  ;
    assign  s_noc_12_axi4_arburst           = s_noc_axi4_arburst [  2*12+:  2]  ;
    assign  s_noc_12_axi4_arlock            = s_noc_axi4_arlock  [    12     ]  ;
    assign  s_noc_12_axi4_arprot            = s_noc_axi4_arprot  [  3*12+:  3]  ;
    assign  s_noc_12_axi4_arqos             = s_noc_axi4_arqos   [  4*12+:  4]  ;
    assign  s_noc_12_axi4_aruser            = s_noc_axi4_aruser  [ 11*12+: 11]  ;
    assign  s_noc_12_axi4_arvalid           = s_noc_axi4_arvalid [    12     ]  ;
    assign  s_noc_axi4_arready [    12     ]= s_noc_12_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*12+:  7]= s_noc_12_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*12+:256]= s_noc_12_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*12+:  2]= s_noc_12_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    12     ]= s_noc_12_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*12+: 32]= s_noc_12_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    12     ]= s_noc_12_axi4_rvalid              ;
    assign  s_noc_12_axi4_rready            = s_noc_axi4_rready  [    12     ]  ;
    //noc13
    assign  s_noc_13_axi4_awid              = s_noc_axi4_awid    [  7*13+:  7]  ;
    assign  s_noc_13_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*13+: 44]  ;
    assign  s_noc_13_axi4_awlen             = s_noc_axi4_awlen   [  8*13+:  8]  ;
    assign  s_noc_13_axi4_awsize            = s_noc_axi4_awsize  [  3*13+:  3]  ;
    assign  s_noc_13_axi4_awburst           = s_noc_axi4_awburst [  2*13+:  2]  ;
    assign  s_noc_13_axi4_awlock            = s_noc_axi4_awlock  [    13     ]  ;
    assign  s_noc_13_axi4_awprot            = s_noc_axi4_awprot  [  3*13+:  3]  ;
    assign  s_noc_13_axi4_awqos             = s_noc_axi4_awqos   [  4*13+:  4]  ;
    assign  s_noc_13_axi4_awuser            = s_noc_axi4_awuser  [ 11*13+: 11]  ;
    assign  s_noc_13_axi4_awvalid           = s_noc_axi4_awvalid [    13     ]  ;
    assign  s_noc_axi4_awready [    13     ]= s_noc_13_axi4_awready             ;
    assign  s_noc_13_axi4_wdata             = s_noc_axi4_wdata   [256*13+:256]  ;
    assign  s_noc_13_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*13+: 32]  ;
    assign  s_noc_13_axi4_wlast             = s_noc_axi4_wlast   [    13     ]  ;
    assign  s_noc_13_axi4_wuser             = s_noc_axi4_wuser   [ 32*13+: 32]  ;
    assign  s_noc_13_axi4_wvalid            = s_noc_axi4_wvalid  [    13     ]  ;
    assign  s_noc_axi4_wready  [    13     ]= s_noc_13_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*13+:  7]= s_noc_13_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*13+:  2]= s_noc_13_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    13     ]= s_noc_13_axi4_bvalid              ;
    assign  s_noc_13_axi4_bready            = s_noc_axi4_bready  [    13     ]  ;
    assign  s_noc_13_axi4_arid              = s_noc_axi4_arid    [  7*13+:  7]  ;
    assign  s_noc_13_axi4_araddr            = s_noc_axi4_araddr  [ 44*13+: 44]  ;
    assign  s_noc_13_axi4_arlen             = s_noc_axi4_arlen   [  8*13+:  8]  ;
    assign  s_noc_13_axi4_arsize            = s_noc_axi4_arsize  [  3*13+:  3]  ;
    assign  s_noc_13_axi4_arburst           = s_noc_axi4_arburst [  2*13+:  2]  ;
    assign  s_noc_13_axi4_arlock            = s_noc_axi4_arlock  [    13     ]  ;
    assign  s_noc_13_axi4_arprot            = s_noc_axi4_arprot  [  3*13+:  3]  ;
    assign  s_noc_13_axi4_arqos             = s_noc_axi4_arqos   [  4*13+:  4]  ;
    assign  s_noc_13_axi4_aruser            = s_noc_axi4_aruser  [ 11*13+: 11]  ;
    assign  s_noc_13_axi4_arvalid           = s_noc_axi4_arvalid [    13     ]  ;
    assign  s_noc_axi4_arready [    13     ]= s_noc_13_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*13+:  7]= s_noc_13_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*13+:256]= s_noc_13_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*13+:  2]= s_noc_13_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    13     ]= s_noc_13_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*13+: 32]= s_noc_13_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    13     ]= s_noc_13_axi4_rvalid              ;
    assign  s_noc_13_axi4_rready            = s_noc_axi4_rready  [    13     ]  ;
    //noc14
    assign  s_noc_14_axi4_awid              = s_noc_axi4_awid    [  7*14+:  7]  ;
    assign  s_noc_14_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*14+: 44]  ;
    assign  s_noc_14_axi4_awlen             = s_noc_axi4_awlen   [  8*14+:  8]  ;
    assign  s_noc_14_axi4_awsize            = s_noc_axi4_awsize  [  3*14+:  3]  ;
    assign  s_noc_14_axi4_awburst           = s_noc_axi4_awburst [  2*14+:  2]  ;
    assign  s_noc_14_axi4_awlock            = s_noc_axi4_awlock  [    14     ]  ;
    assign  s_noc_14_axi4_awprot            = s_noc_axi4_awprot  [  3*14+:  3]  ;
    assign  s_noc_14_axi4_awqos             = s_noc_axi4_awqos   [  4*14+:  4]  ;
    assign  s_noc_14_axi4_awuser            = s_noc_axi4_awuser  [ 11*14+: 11]  ;
    assign  s_noc_14_axi4_awvalid           = s_noc_axi4_awvalid [    14     ]  ;
    assign  s_noc_axi4_awready [    14     ]= s_noc_14_axi4_awready             ;
    assign  s_noc_14_axi4_wdata             = s_noc_axi4_wdata   [256*14+:256]  ;
    assign  s_noc_14_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*14+: 32]  ;
    assign  s_noc_14_axi4_wlast             = s_noc_axi4_wlast   [    14     ]  ;
    assign  s_noc_14_axi4_wuser             = s_noc_axi4_wuser   [ 32*14+: 32]  ;
    assign  s_noc_14_axi4_wvalid            = s_noc_axi4_wvalid  [    14     ]  ;
    assign  s_noc_axi4_wready  [    14     ]= s_noc_14_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*14+:  7]= s_noc_14_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*14+:  2]= s_noc_14_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    14     ]= s_noc_14_axi4_bvalid              ;
    assign  s_noc_14_axi4_bready            = s_noc_axi4_bready  [    14     ]  ;
    assign  s_noc_14_axi4_arid              = s_noc_axi4_arid    [  7*14+:  7]  ;
    assign  s_noc_14_axi4_araddr            = s_noc_axi4_araddr  [ 44*14+: 44]  ;
    assign  s_noc_14_axi4_arlen             = s_noc_axi4_arlen   [  8*14+:  8]  ;
    assign  s_noc_14_axi4_arsize            = s_noc_axi4_arsize  [  3*14+:  3]  ;
    assign  s_noc_14_axi4_arburst           = s_noc_axi4_arburst [  2*14+:  2]  ;
    assign  s_noc_14_axi4_arlock            = s_noc_axi4_arlock  [    14     ]  ;
    assign  s_noc_14_axi4_arprot            = s_noc_axi4_arprot  [  3*14+:  3]  ;
    assign  s_noc_14_axi4_arqos             = s_noc_axi4_arqos   [  4*14+:  4]  ;
    assign  s_noc_14_axi4_aruser            = s_noc_axi4_aruser  [ 11*14+: 11]  ;
    assign  s_noc_14_axi4_arvalid           = s_noc_axi4_arvalid [    14     ]  ;
    assign  s_noc_axi4_arready [    14     ]= s_noc_14_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*14+:  7]= s_noc_14_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*14+:256]= s_noc_14_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*14+:  2]= s_noc_14_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    14     ]= s_noc_14_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*14+: 32]= s_noc_14_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    14     ]= s_noc_14_axi4_rvalid              ;
    assign  s_noc_14_axi4_rready            = s_noc_axi4_rready  [    14     ]  ;
    //noc15
    assign  s_noc_15_axi4_awid              = s_noc_axi4_awid    [  7*15+:  7]  ;
    assign  s_noc_15_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*15+: 44]  ;
    assign  s_noc_15_axi4_awlen             = s_noc_axi4_awlen   [  8*15+:  8]  ;
    assign  s_noc_15_axi4_awsize            = s_noc_axi4_awsize  [  3*15+:  3]  ;
    assign  s_noc_15_axi4_awburst           = s_noc_axi4_awburst [  2*15+:  2]  ;
    assign  s_noc_15_axi4_awlock            = s_noc_axi4_awlock  [    15     ]  ;
    assign  s_noc_15_axi4_awprot            = s_noc_axi4_awprot  [  3*15+:  3]  ;
    assign  s_noc_15_axi4_awqos             = s_noc_axi4_awqos   [  4*15+:  4]  ;
    assign  s_noc_15_axi4_awuser            = s_noc_axi4_awuser  [ 11*15+: 11]  ;
    assign  s_noc_15_axi4_awvalid           = s_noc_axi4_awvalid [    15     ]  ;
    assign  s_noc_axi4_awready [    15     ]= s_noc_15_axi4_awready             ;
    assign  s_noc_15_axi4_wdata             = s_noc_axi4_wdata   [256*15+:256]  ;
    assign  s_noc_15_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*15+: 32]  ;
    assign  s_noc_15_axi4_wlast             = s_noc_axi4_wlast   [    15     ]  ;
    assign  s_noc_15_axi4_wuser             = s_noc_axi4_wuser   [ 32*15+: 32]  ;
    assign  s_noc_15_axi4_wvalid            = s_noc_axi4_wvalid  [    15     ]  ;
    assign  s_noc_axi4_wready  [    15     ]= s_noc_15_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*15+:  7]= s_noc_15_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*15+:  2]= s_noc_15_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    15     ]= s_noc_15_axi4_bvalid              ;
    assign  s_noc_15_axi4_bready            = s_noc_axi4_bready  [    15     ]  ;
    assign  s_noc_15_axi4_arid              = s_noc_axi4_arid    [  7*15+:  7]  ;
    assign  s_noc_15_axi4_araddr            = s_noc_axi4_araddr  [ 44*15+: 44]  ;
    assign  s_noc_15_axi4_arlen             = s_noc_axi4_arlen   [  8*15+:  8]  ;
    assign  s_noc_15_axi4_arsize            = s_noc_axi4_arsize  [  3*15+:  3]  ;
    assign  s_noc_15_axi4_arburst           = s_noc_axi4_arburst [  2*15+:  2]  ;
    assign  s_noc_15_axi4_arlock            = s_noc_axi4_arlock  [    15     ]  ;
    assign  s_noc_15_axi4_arprot            = s_noc_axi4_arprot  [  3*15+:  3]  ;
    assign  s_noc_15_axi4_arqos             = s_noc_axi4_arqos   [  4*15+:  4]  ;
    assign  s_noc_15_axi4_aruser            = s_noc_axi4_aruser  [ 11*15+: 11]  ;
    assign  s_noc_15_axi4_arvalid           = s_noc_axi4_arvalid [    15     ]  ;
    assign  s_noc_axi4_arready [    15     ]= s_noc_15_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*15+:  7]= s_noc_15_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*15+:256]= s_noc_15_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*15+:  2]= s_noc_15_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    15     ]= s_noc_15_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*15+: 32]= s_noc_15_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    15     ]= s_noc_15_axi4_rvalid              ;
    assign  s_noc_15_axi4_rready            = s_noc_axi4_rready  [    15     ]  ;

    //noc16
    assign  s_noc_16_axi4_awid              = s_noc_axi4_awid    [  7*16+:  7]  ;
    assign  s_noc_16_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*16+: 44]  ;
    assign  s_noc_16_axi4_awlen             = s_noc_axi4_awlen   [  8*16+:  8]  ;
    assign  s_noc_16_axi4_awsize            = s_noc_axi4_awsize  [  3*16+:  3]  ;
    assign  s_noc_16_axi4_awburst           = s_noc_axi4_awburst [  2*16+:  2]  ;
    assign  s_noc_16_axi4_awlock            = s_noc_axi4_awlock  [    16     ]  ;
    assign  s_noc_16_axi4_awprot            = s_noc_axi4_awprot  [  3*16+:  3]  ;
    assign  s_noc_16_axi4_awqos             = s_noc_axi4_awqos   [  4*16+:  4]  ;
    assign  s_noc_16_axi4_awuser            = s_noc_axi4_awuser  [ 11*16+: 11]  ;
    assign  s_noc_16_axi4_awvalid           = s_noc_axi4_awvalid [    16     ]  ;
    assign  s_noc_axi4_awready [    16     ]= s_noc_16_axi4_awready             ;
    assign  s_noc_16_axi4_wdata             = s_noc_axi4_wdata   [256*16+:256]  ;
    assign  s_noc_16_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*16+: 32]  ;
    assign  s_noc_16_axi4_wlast             = s_noc_axi4_wlast   [    16     ]  ;
    assign  s_noc_16_axi4_wuser             = s_noc_axi4_wuser   [ 32*16+: 32]  ;
    assign  s_noc_16_axi4_wvalid            = s_noc_axi4_wvalid  [    16     ]  ;
    assign  s_noc_axi4_wready  [    16     ]= s_noc_16_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*16+:  7]= s_noc_16_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*16+:  2]= s_noc_16_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    16     ]= s_noc_16_axi4_bvalid              ;
    assign  s_noc_16_axi4_bready            = s_noc_axi4_bready  [    16     ]  ;
    assign  s_noc_16_axi4_arid              = s_noc_axi4_arid    [  7*16+:  7]  ;
    assign  s_noc_16_axi4_araddr            = s_noc_axi4_araddr  [ 44*16+: 44]  ;
    assign  s_noc_16_axi4_arlen             = s_noc_axi4_arlen   [  8*16+:  8]  ;
    assign  s_noc_16_axi4_arsize            = s_noc_axi4_arsize  [  3*16+:  3]  ;
    assign  s_noc_16_axi4_arburst           = s_noc_axi4_arburst [  2*16+:  2]  ;
    assign  s_noc_16_axi4_arlock            = s_noc_axi4_arlock  [    16     ]  ;
    assign  s_noc_16_axi4_arprot            = s_noc_axi4_arprot  [  3*16+:  3]  ;
    assign  s_noc_16_axi4_arqos             = s_noc_axi4_arqos   [  4*16+:  4]  ;
    assign  s_noc_16_axi4_aruser            = s_noc_axi4_aruser  [ 11*16+: 11]  ;
    assign  s_noc_16_axi4_arvalid           = s_noc_axi4_arvalid [    16     ]  ;
    assign  s_noc_axi4_arready [    16     ]= s_noc_16_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*16+:  7]= s_noc_16_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*16+:256]= s_noc_16_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*16+:  2]= s_noc_16_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    16     ]= s_noc_16_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*16+: 32]= s_noc_16_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    16     ]= s_noc_16_axi4_rvalid              ;
    assign  s_noc_16_axi4_rready            = s_noc_axi4_rready  [    16     ]  ;

    //noc17
    assign  s_noc_17_axi4_awid              = s_noc_axi4_awid    [  7*17+:  7]  ;
    assign  s_noc_17_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*17+: 44]  ;
    assign  s_noc_17_axi4_awlen             = s_noc_axi4_awlen   [  8*17+:  8]  ;
    assign  s_noc_17_axi4_awsize            = s_noc_axi4_awsize  [  3*17+:  3]  ;
    assign  s_noc_17_axi4_awburst           = s_noc_axi4_awburst [  2*17+:  2]  ;
    assign  s_noc_17_axi4_awlock            = s_noc_axi4_awlock  [    17     ]  ;
    assign  s_noc_17_axi4_awprot            = s_noc_axi4_awprot  [  3*17+:  3]  ;
    assign  s_noc_17_axi4_awqos             = s_noc_axi4_awqos   [  4*17+:  4]  ;
    assign  s_noc_17_axi4_awuser            = s_noc_axi4_awuser  [ 11*17+: 11]  ;
    assign  s_noc_17_axi4_awvalid           = s_noc_axi4_awvalid [    17     ]  ;
    assign  s_noc_axi4_awready [    17     ]= s_noc_17_axi4_awready             ;
    assign  s_noc_17_axi4_wdata             = s_noc_axi4_wdata   [256*17+:256]  ;
    assign  s_noc_17_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*17+: 32]  ;
    assign  s_noc_17_axi4_wlast             = s_noc_axi4_wlast   [    17     ]  ;
    assign  s_noc_17_axi4_wuser             = s_noc_axi4_wuser   [ 32*17+: 32]  ;
    assign  s_noc_17_axi4_wvalid            = s_noc_axi4_wvalid  [    17     ]  ;
    assign  s_noc_axi4_wready  [    17     ]= s_noc_17_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*17+:  7]= s_noc_17_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*17+:  2]= s_noc_17_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    17     ]= s_noc_17_axi4_bvalid              ;
    assign  s_noc_17_axi4_bready            = s_noc_axi4_bready  [    17     ]  ;
    assign  s_noc_17_axi4_arid              = s_noc_axi4_arid    [  7*17+:  7]  ;
    assign  s_noc_17_axi4_araddr            = s_noc_axi4_araddr  [ 44*17+: 44]  ;
    assign  s_noc_17_axi4_arlen             = s_noc_axi4_arlen   [  8*17+:  8]  ;
    assign  s_noc_17_axi4_arsize            = s_noc_axi4_arsize  [  3*17+:  3]  ;
    assign  s_noc_17_axi4_arburst           = s_noc_axi4_arburst [  2*17+:  2]  ;
    assign  s_noc_17_axi4_arlock            = s_noc_axi4_arlock  [    17     ]  ;
    assign  s_noc_17_axi4_arprot            = s_noc_axi4_arprot  [  3*17+:  3]  ;
    assign  s_noc_17_axi4_arqos             = s_noc_axi4_arqos   [  4*17+:  4]  ;
    assign  s_noc_17_axi4_aruser            = s_noc_axi4_aruser  [ 11*17+: 11]  ;
    assign  s_noc_17_axi4_arvalid           = s_noc_axi4_arvalid [    17     ]  ;
    assign  s_noc_axi4_arready [    17     ]= s_noc_17_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*17+:  7]= s_noc_17_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*17+:256]= s_noc_17_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*17+:  2]= s_noc_17_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    17     ]= s_noc_17_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*17+: 32]= s_noc_17_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    17     ]= s_noc_17_axi4_rvalid              ;
    assign  s_noc_17_axi4_rready            = s_noc_axi4_rready  [    17     ]  ;

    //noc18
    assign  s_noc_18_axi4_awid              = s_noc_axi4_awid    [  7*18+:  7]  ;
    assign  s_noc_18_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*18+: 44]  ;
    assign  s_noc_18_axi4_awlen             = s_noc_axi4_awlen   [  8*18+:  8]  ;
    assign  s_noc_18_axi4_awsize            = s_noc_axi4_awsize  [  3*18+:  3]  ;
    assign  s_noc_18_axi4_awburst           = s_noc_axi4_awburst [  2*18+:  2]  ;
    assign  s_noc_18_axi4_awlock            = s_noc_axi4_awlock  [    18     ]  ;
    assign  s_noc_18_axi4_awprot            = s_noc_axi4_awprot  [  3*18+:  3]  ;
    assign  s_noc_18_axi4_awqos             = s_noc_axi4_awqos   [  4*18+:  4]  ;
    assign  s_noc_18_axi4_awuser            = s_noc_axi4_awuser  [ 11*18+: 11]  ;
    assign  s_noc_18_axi4_awvalid           = s_noc_axi4_awvalid [    18     ]  ;
    assign  s_noc_axi4_awready [    18     ]= s_noc_18_axi4_awready             ;
    assign  s_noc_18_axi4_wdata             = s_noc_axi4_wdata   [256*18+:256]  ;
    assign  s_noc_18_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*18+: 32]  ;
    assign  s_noc_18_axi4_wlast             = s_noc_axi4_wlast   [    18     ]  ;
    assign  s_noc_18_axi4_wuser             = s_noc_axi4_wuser   [ 32*18+: 32]  ;
    assign  s_noc_18_axi4_wvalid            = s_noc_axi4_wvalid  [    18     ]  ;
    assign  s_noc_axi4_wready  [    18     ]= s_noc_18_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*18+:  7]= s_noc_18_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*18+:  2]= s_noc_18_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    18     ]= s_noc_18_axi4_bvalid              ;
    assign  s_noc_18_axi4_bready            = s_noc_axi4_bready  [    18     ]  ;
    assign  s_noc_18_axi4_arid              = s_noc_axi4_arid    [  7*18+:  7]  ;
    assign  s_noc_18_axi4_araddr            = s_noc_axi4_araddr  [ 44*18+: 44]  ;
    assign  s_noc_18_axi4_arlen             = s_noc_axi4_arlen   [  8*18+:  8]  ;
    assign  s_noc_18_axi4_arsize            = s_noc_axi4_arsize  [  3*18+:  3]  ;
    assign  s_noc_18_axi4_arburst           = s_noc_axi4_arburst [  2*18+:  2]  ;
    assign  s_noc_18_axi4_arlock            = s_noc_axi4_arlock  [    18     ]  ;
    assign  s_noc_18_axi4_arprot            = s_noc_axi4_arprot  [  3*18+:  3]  ;
    assign  s_noc_18_axi4_arqos             = s_noc_axi4_arqos   [  4*18+:  4]  ;
    assign  s_noc_18_axi4_aruser            = s_noc_axi4_aruser  [ 11*18+: 11]  ;
    assign  s_noc_18_axi4_arvalid           = s_noc_axi4_arvalid [    18     ]  ;
    assign  s_noc_axi4_arready [    18     ]= s_noc_18_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*18+:  7]= s_noc_18_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*18+:256]= s_noc_18_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*18+:  2]= s_noc_18_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    18     ]= s_noc_18_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*18+: 32]= s_noc_18_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    18     ]= s_noc_18_axi4_rvalid              ;
    assign  s_noc_18_axi4_rready            = s_noc_axi4_rready  [    18     ]  ;

    //noc19
    assign  s_noc_19_axi4_awid              = s_noc_axi4_awid    [  7*19+:  7]  ;
    assign  s_noc_19_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*19+: 44]  ;
    assign  s_noc_19_axi4_awlen             = s_noc_axi4_awlen   [  8*19+:  8]  ;
    assign  s_noc_19_axi4_awsize            = s_noc_axi4_awsize  [  3*19+:  3]  ;
    assign  s_noc_19_axi4_awburst           = s_noc_axi4_awburst [  2*19+:  2]  ;
    assign  s_noc_19_axi4_awlock            = s_noc_axi4_awlock  [    19     ]  ;
    assign  s_noc_19_axi4_awprot            = s_noc_axi4_awprot  [  3*19+:  3]  ;
    assign  s_noc_19_axi4_awqos             = s_noc_axi4_awqos   [  4*19+:  4]  ;
    assign  s_noc_19_axi4_awuser            = s_noc_axi4_awuser  [ 11*19+: 11]  ;
    assign  s_noc_19_axi4_awvalid           = s_noc_axi4_awvalid [    19     ]  ;
    assign  s_noc_axi4_awready [    19     ]= s_noc_19_axi4_awready             ;
    assign  s_noc_19_axi4_wdata             = s_noc_axi4_wdata   [256*19+:256]  ;
    assign  s_noc_19_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*19+: 32]  ;
    assign  s_noc_19_axi4_wlast             = s_noc_axi4_wlast   [    19     ]  ;
    assign  s_noc_19_axi4_wuser             = s_noc_axi4_wuser   [ 32*19+: 32]  ;
    assign  s_noc_19_axi4_wvalid            = s_noc_axi4_wvalid  [    19     ]  ;
    assign  s_noc_axi4_wready  [    19     ]= s_noc_19_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*19+:  7]= s_noc_19_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*19+:  2]= s_noc_19_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    19     ]= s_noc_19_axi4_bvalid              ;
    assign  s_noc_19_axi4_bready            = s_noc_axi4_bready  [    19     ]  ;
    assign  s_noc_19_axi4_arid              = s_noc_axi4_arid    [  7*19+:  7]  ;
    assign  s_noc_19_axi4_araddr            = s_noc_axi4_araddr  [ 44*19+: 44]  ;
    assign  s_noc_19_axi4_arlen             = s_noc_axi4_arlen   [  8*19+:  8]  ;
    assign  s_noc_19_axi4_arsize            = s_noc_axi4_arsize  [  3*19+:  3]  ;
    assign  s_noc_19_axi4_arburst           = s_noc_axi4_arburst [  2*19+:  2]  ;
    assign  s_noc_19_axi4_arlock            = s_noc_axi4_arlock  [    19     ]  ;
    assign  s_noc_19_axi4_arprot            = s_noc_axi4_arprot  [  3*19+:  3]  ;
    assign  s_noc_19_axi4_arqos             = s_noc_axi4_arqos   [  4*19+:  4]  ;
    assign  s_noc_19_axi4_aruser            = s_noc_axi4_aruser  [ 11*19+: 11]  ;
    assign  s_noc_19_axi4_arvalid           = s_noc_axi4_arvalid [    19     ]  ;
    assign  s_noc_axi4_arready [    19     ]= s_noc_19_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*19+:  7]= s_noc_19_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*19+:256]= s_noc_19_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*19+:  2]= s_noc_19_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    19     ]= s_noc_19_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*19+: 32]= s_noc_19_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    19     ]= s_noc_19_axi4_rvalid              ;
    assign  s_noc_19_axi4_rready            = s_noc_axi4_rready  [    19     ]  ;

    //noc20
    assign  s_noc_20_axi4_awid              = s_noc_axi4_awid    [  7*20+:  7]  ;
    assign  s_noc_20_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*20+: 44]  ;
    assign  s_noc_20_axi4_awlen             = s_noc_axi4_awlen   [  8*20+:  8]  ;
    assign  s_noc_20_axi4_awsize            = s_noc_axi4_awsize  [  3*20+:  3]  ;
    assign  s_noc_20_axi4_awburst           = s_noc_axi4_awburst [  2*20+:  2]  ;
    assign  s_noc_20_axi4_awlock            = s_noc_axi4_awlock  [    20     ]  ;
    assign  s_noc_20_axi4_awprot            = s_noc_axi4_awprot  [  3*20+:  3]  ;
    assign  s_noc_20_axi4_awqos             = s_noc_axi4_awqos   [  4*20+:  4]  ;
    assign  s_noc_20_axi4_awuser            = s_noc_axi4_awuser  [ 11*20+: 11]  ;
    assign  s_noc_20_axi4_awvalid           = s_noc_axi4_awvalid [    20     ]  ;
    assign  s_noc_axi4_awready [    20     ]= s_noc_20_axi4_awready             ;
    assign  s_noc_20_axi4_wdata             = s_noc_axi4_wdata   [256*20+:256]  ;
    assign  s_noc_20_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*20+: 32]  ;
    assign  s_noc_20_axi4_wlast             = s_noc_axi4_wlast   [    20     ]  ;
    assign  s_noc_20_axi4_wuser             = s_noc_axi4_wuser   [ 32*20+: 32]  ;
    assign  s_noc_20_axi4_wvalid            = s_noc_axi4_wvalid  [    20     ]  ;
    assign  s_noc_axi4_wready  [    20     ]= s_noc_20_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*20+:  7]= s_noc_20_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*20+:  2]= s_noc_20_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    20     ]= s_noc_20_axi4_bvalid              ;
    assign  s_noc_20_axi4_bready            = s_noc_axi4_bready  [    20     ]  ;
    assign  s_noc_20_axi4_arid              = s_noc_axi4_arid    [  7*20+:  7]  ;
    assign  s_noc_20_axi4_araddr            = s_noc_axi4_araddr  [ 44*20+: 44]  ;
    assign  s_noc_20_axi4_arlen             = s_noc_axi4_arlen   [  8*20+:  8]  ;
    assign  s_noc_20_axi4_arsize            = s_noc_axi4_arsize  [  3*20+:  3]  ;
    assign  s_noc_20_axi4_arburst           = s_noc_axi4_arburst [  2*20+:  2]  ;
    assign  s_noc_20_axi4_arlock            = s_noc_axi4_arlock  [    20     ]  ;
    assign  s_noc_20_axi4_arprot            = s_noc_axi4_arprot  [  3*20+:  3]  ;
    assign  s_noc_20_axi4_arqos             = s_noc_axi4_arqos   [  4*20+:  4]  ;
    assign  s_noc_20_axi4_aruser            = s_noc_axi4_aruser  [ 11*20+: 11]  ;
    assign  s_noc_20_axi4_arvalid           = s_noc_axi4_arvalid [    20     ]  ;
    assign  s_noc_axi4_arready [    20     ]= s_noc_20_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*20+:  7]= s_noc_20_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*20+:256]= s_noc_20_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*20+:  2]= s_noc_20_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    20     ]= s_noc_20_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*20+: 32]= s_noc_20_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    20     ]= s_noc_20_axi4_rvalid              ;
    assign  s_noc_20_axi4_rready            = s_noc_axi4_rready  [    20     ]  ;
    //noc21
    assign  s_noc_21_axi4_awid              = s_noc_axi4_awid    [  7*21+:  7]  ;
    assign  s_noc_21_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*21+: 44]  ;
    assign  s_noc_21_axi4_awlen             = s_noc_axi4_awlen   [  8*21+:  8]  ;
    assign  s_noc_21_axi4_awsize            = s_noc_axi4_awsize  [  3*21+:  3]  ;
    assign  s_noc_21_axi4_awburst           = s_noc_axi4_awburst [  2*21+:  2]  ;
    assign  s_noc_21_axi4_awlock            = s_noc_axi4_awlock  [    21     ]  ;
    assign  s_noc_21_axi4_awprot            = s_noc_axi4_awprot  [  3*21+:  3]  ;
    assign  s_noc_21_axi4_awqos             = s_noc_axi4_awqos   [  4*21+:  4]  ;
    assign  s_noc_21_axi4_awuser            = s_noc_axi4_awuser  [ 11*21+: 11]  ;
    assign  s_noc_21_axi4_awvalid           = s_noc_axi4_awvalid [    21     ]  ;
    assign  s_noc_axi4_awready [    21     ]= s_noc_21_axi4_awready             ;
    assign  s_noc_21_axi4_wdata             = s_noc_axi4_wdata   [256*21+:256]  ;
    assign  s_noc_21_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*21+: 32]  ;
    assign  s_noc_21_axi4_wlast             = s_noc_axi4_wlast   [    21     ]  ;
    assign  s_noc_21_axi4_wuser             = s_noc_axi4_wuser   [ 32*21+: 32]  ;
    assign  s_noc_21_axi4_wvalid            = s_noc_axi4_wvalid  [    21     ]  ;
    assign  s_noc_axi4_wready  [    21     ]= s_noc_21_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*21+:  7]= s_noc_21_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*21+:  2]= s_noc_21_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    21     ]= s_noc_21_axi4_bvalid              ;
    assign  s_noc_21_axi4_bready            = s_noc_axi4_bready  [    21     ]  ;
    assign  s_noc_21_axi4_arid              = s_noc_axi4_arid    [  7*21+:  7]  ;
    assign  s_noc_21_axi4_araddr            = s_noc_axi4_araddr  [ 44*21+: 44]  ;
    assign  s_noc_21_axi4_arlen             = s_noc_axi4_arlen   [  8*21+:  8]  ;
    assign  s_noc_21_axi4_arsize            = s_noc_axi4_arsize  [  3*21+:  3]  ;
    assign  s_noc_21_axi4_arburst           = s_noc_axi4_arburst [  2*21+:  2]  ;
    assign  s_noc_21_axi4_arlock            = s_noc_axi4_arlock  [    21     ]  ;
    assign  s_noc_21_axi4_arprot            = s_noc_axi4_arprot  [  3*21+:  3]  ;
    assign  s_noc_21_axi4_arqos             = s_noc_axi4_arqos   [  4*21+:  4]  ;
    assign  s_noc_21_axi4_aruser            = s_noc_axi4_aruser  [ 11*21+: 11]  ;
    assign  s_noc_21_axi4_arvalid           = s_noc_axi4_arvalid [    21     ]  ;
    assign  s_noc_axi4_arready [    21     ]= s_noc_21_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*21+:  7]= s_noc_21_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*21+:256]= s_noc_21_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*21+:  2]= s_noc_21_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    21     ]= s_noc_21_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*21+: 32]= s_noc_21_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    21     ]= s_noc_21_axi4_rvalid              ;
    assign  s_noc_21_axi4_rready            = s_noc_axi4_rready  [    21     ]  ;
    //noc22
    assign  s_noc_22_axi4_awid              = s_noc_axi4_awid    [  7*22+:  7]  ;
    assign  s_noc_22_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*22+: 44]  ;
    assign  s_noc_22_axi4_awlen             = s_noc_axi4_awlen   [  8*22+:  8]  ;
    assign  s_noc_22_axi4_awsize            = s_noc_axi4_awsize  [  3*22+:  3]  ;
    assign  s_noc_22_axi4_awburst           = s_noc_axi4_awburst [  2*22+:  2]  ;
    assign  s_noc_22_axi4_awlock            = s_noc_axi4_awlock  [    22     ]  ;
    assign  s_noc_22_axi4_awprot            = s_noc_axi4_awprot  [  3*22+:  3]  ;
    assign  s_noc_22_axi4_awqos             = s_noc_axi4_awqos   [  4*22+:  4]  ;
    assign  s_noc_22_axi4_awuser            = s_noc_axi4_awuser  [ 11*22+: 11]  ;
    assign  s_noc_22_axi4_awvalid           = s_noc_axi4_awvalid [    22     ]  ;
    assign  s_noc_axi4_awready [    22     ]= s_noc_22_axi4_awready             ;
    assign  s_noc_22_axi4_wdata             = s_noc_axi4_wdata   [256*22+:256]  ;
    assign  s_noc_22_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*22+: 32]  ;
    assign  s_noc_22_axi4_wlast             = s_noc_axi4_wlast   [    22     ]  ;
    assign  s_noc_22_axi4_wuser             = s_noc_axi4_wuser   [ 32*22+: 32]  ;
    assign  s_noc_22_axi4_wvalid            = s_noc_axi4_wvalid  [    22     ]  ;
    assign  s_noc_axi4_wready  [    22     ]= s_noc_22_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*22+:  7]= s_noc_22_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*22+:  2]= s_noc_22_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    22     ]= s_noc_22_axi4_bvalid              ;
    assign  s_noc_22_axi4_bready            = s_noc_axi4_bready  [    22     ]  ;
    assign  s_noc_22_axi4_arid              = s_noc_axi4_arid    [  7*22+:  7]  ;
    assign  s_noc_22_axi4_araddr            = s_noc_axi4_araddr  [ 44*22+: 44]  ;
    assign  s_noc_22_axi4_arlen             = s_noc_axi4_arlen   [  8*22+:  8]  ;
    assign  s_noc_22_axi4_arsize            = s_noc_axi4_arsize  [  3*22+:  3]  ;
    assign  s_noc_22_axi4_arburst           = s_noc_axi4_arburst [  2*22+:  2]  ;
    assign  s_noc_22_axi4_arlock            = s_noc_axi4_arlock  [    22     ]  ;
    assign  s_noc_22_axi4_arprot            = s_noc_axi4_arprot  [  3*22+:  3]  ;
    assign  s_noc_22_axi4_arqos             = s_noc_axi4_arqos   [  4*22+:  4]  ;
    assign  s_noc_22_axi4_aruser            = s_noc_axi4_aruser  [ 11*22+: 11]  ;
    assign  s_noc_22_axi4_arvalid           = s_noc_axi4_arvalid [    22     ]  ;
    assign  s_noc_axi4_arready [    22     ]= s_noc_22_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*22+:  7]= s_noc_22_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*22+:256]= s_noc_22_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*22+:  2]= s_noc_22_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    22     ]= s_noc_22_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*22+: 32]= s_noc_22_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    22     ]= s_noc_22_axi4_rvalid              ;
    assign  s_noc_22_axi4_rready            = s_noc_axi4_rready  [    22     ]  ;
    //noc23
    assign  s_noc_23_axi4_awid              = s_noc_axi4_awid    [  7*23+:  7]  ;
    assign  s_noc_23_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*23+: 44]  ;
    assign  s_noc_23_axi4_awlen             = s_noc_axi4_awlen   [  8*23+:  8]  ;
    assign  s_noc_23_axi4_awsize            = s_noc_axi4_awsize  [  3*23+:  3]  ;
    assign  s_noc_23_axi4_awburst           = s_noc_axi4_awburst [  2*23+:  2]  ;
    assign  s_noc_23_axi4_awlock            = s_noc_axi4_awlock  [    23     ]  ;
    assign  s_noc_23_axi4_awprot            = s_noc_axi4_awprot  [  3*23+:  3]  ;
    assign  s_noc_23_axi4_awqos             = s_noc_axi4_awqos   [  4*23+:  4]  ;
    assign  s_noc_23_axi4_awuser            = s_noc_axi4_awuser  [ 11*23+: 11]  ;
    assign  s_noc_23_axi4_awvalid           = s_noc_axi4_awvalid [    23     ]  ;
    assign  s_noc_axi4_awready [    23     ]= s_noc_23_axi4_awready             ;
    assign  s_noc_23_axi4_wdata             = s_noc_axi4_wdata   [256*23+:256]  ;
    assign  s_noc_23_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*23+: 32]  ;
    assign  s_noc_23_axi4_wlast             = s_noc_axi4_wlast   [    23     ]  ;
    assign  s_noc_23_axi4_wuser             = s_noc_axi4_wuser   [ 32*23+: 32]  ;
    assign  s_noc_23_axi4_wvalid            = s_noc_axi4_wvalid  [    23     ]  ;
    assign  s_noc_axi4_wready  [    23     ]= s_noc_23_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*23+:  7]= s_noc_23_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*23+:  2]= s_noc_23_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    23     ]= s_noc_23_axi4_bvalid              ;
    assign  s_noc_23_axi4_bready            = s_noc_axi4_bready  [    23     ]  ;
    assign  s_noc_23_axi4_arid              = s_noc_axi4_arid    [  7*23+:  7]  ;
    assign  s_noc_23_axi4_araddr            = s_noc_axi4_araddr  [ 44*23+: 44]  ;
    assign  s_noc_23_axi4_arlen             = s_noc_axi4_arlen   [  8*23+:  8]  ;
    assign  s_noc_23_axi4_arsize            = s_noc_axi4_arsize  [  3*23+:  3]  ;
    assign  s_noc_23_axi4_arburst           = s_noc_axi4_arburst [  2*23+:  2]  ;
    assign  s_noc_23_axi4_arlock            = s_noc_axi4_arlock  [    23     ]  ;
    assign  s_noc_23_axi4_arprot            = s_noc_axi4_arprot  [  3*23+:  3]  ;
    assign  s_noc_23_axi4_arqos             = s_noc_axi4_arqos   [  4*23+:  4]  ;
    assign  s_noc_23_axi4_aruser            = s_noc_axi4_aruser  [ 11*23+: 11]  ;
    assign  s_noc_23_axi4_arvalid           = s_noc_axi4_arvalid [    23     ]  ;
    assign  s_noc_axi4_arready [    23     ]= s_noc_23_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*23+:  7]= s_noc_23_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*23+:256]= s_noc_23_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*23+:  2]= s_noc_23_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    23     ]= s_noc_23_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*23+: 32]= s_noc_23_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    23     ]= s_noc_23_axi4_rvalid              ;
    assign  s_noc_23_axi4_rready            = s_noc_axi4_rready  [    23     ]  ;
    //noc24
    assign  s_noc_24_axi4_awid              = s_noc_axi4_awid    [  7*24+:  7]  ;
    assign  s_noc_24_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*24+: 44]  ;
    assign  s_noc_24_axi4_awlen             = s_noc_axi4_awlen   [  8*24+:  8]  ;
    assign  s_noc_24_axi4_awsize            = s_noc_axi4_awsize  [  3*24+:  3]  ;
    assign  s_noc_24_axi4_awburst           = s_noc_axi4_awburst [  2*24+:  2]  ;
    assign  s_noc_24_axi4_awlock            = s_noc_axi4_awlock  [    24     ]  ;
    assign  s_noc_24_axi4_awprot            = s_noc_axi4_awprot  [  3*24+:  3]  ;
    assign  s_noc_24_axi4_awqos             = s_noc_axi4_awqos   [  4*24+:  4]  ;
    assign  s_noc_24_axi4_awuser            = s_noc_axi4_awuser  [ 11*24+: 11]  ;
    assign  s_noc_24_axi4_awvalid           = s_noc_axi4_awvalid [    24     ]  ;
    assign  s_noc_axi4_awready [    24     ]= s_noc_24_axi4_awready             ;
    assign  s_noc_24_axi4_wdata             = s_noc_axi4_wdata   [256*24+:256]  ;
    assign  s_noc_24_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*24+: 32]  ;
    assign  s_noc_24_axi4_wlast             = s_noc_axi4_wlast   [    24     ]  ;
    assign  s_noc_24_axi4_wuser             = s_noc_axi4_wuser   [ 32*24+: 32]  ;
    assign  s_noc_24_axi4_wvalid            = s_noc_axi4_wvalid  [    24     ]  ;
    assign  s_noc_axi4_wready  [    24     ]= s_noc_24_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*24+:  7]= s_noc_24_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*24+:  2]= s_noc_24_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    24     ]= s_noc_24_axi4_bvalid              ;
    assign  s_noc_24_axi4_bready            = s_noc_axi4_bready  [    24     ]  ;
    assign  s_noc_24_axi4_arid              = s_noc_axi4_arid    [  7*24+:  7]  ;
    assign  s_noc_24_axi4_araddr            = s_noc_axi4_araddr  [ 44*24+: 44]  ;
    assign  s_noc_24_axi4_arlen             = s_noc_axi4_arlen   [  8*24+:  8]  ;
    assign  s_noc_24_axi4_arsize            = s_noc_axi4_arsize  [  3*24+:  3]  ;
    assign  s_noc_24_axi4_arburst           = s_noc_axi4_arburst [  2*24+:  2]  ;
    assign  s_noc_24_axi4_arlock            = s_noc_axi4_arlock  [    24     ]  ;
    assign  s_noc_24_axi4_arprot            = s_noc_axi4_arprot  [  3*24+:  3]  ;
    assign  s_noc_24_axi4_arqos             = s_noc_axi4_arqos   [  4*24+:  4]  ;
    assign  s_noc_24_axi4_aruser            = s_noc_axi4_aruser  [ 11*24+: 11]  ;
    assign  s_noc_24_axi4_arvalid           = s_noc_axi4_arvalid [    24     ]  ;
    assign  s_noc_axi4_arready [    24     ]= s_noc_24_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*24+:  7]= s_noc_24_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*24+:256]= s_noc_24_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*24+:  2]= s_noc_24_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    24     ]= s_noc_24_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*24+: 32]= s_noc_24_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    24     ]= s_noc_24_axi4_rvalid              ;
    assign  s_noc_24_axi4_rready            = s_noc_axi4_rready  [    24     ]  ;
    //noc25
    assign  s_noc_25_axi4_awid              = s_noc_axi4_awid    [  7*25+:  7]  ;
    assign  s_noc_25_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*25+: 44]  ;
    assign  s_noc_25_axi4_awlen             = s_noc_axi4_awlen   [  8*25+:  8]  ;
    assign  s_noc_25_axi4_awsize            = s_noc_axi4_awsize  [  3*25+:  3]  ;
    assign  s_noc_25_axi4_awburst           = s_noc_axi4_awburst [  2*25+:  2]  ;
    assign  s_noc_25_axi4_awlock            = s_noc_axi4_awlock  [    25     ]  ;
    assign  s_noc_25_axi4_awprot            = s_noc_axi4_awprot  [  3*25+:  3]  ;
    assign  s_noc_25_axi4_awqos             = s_noc_axi4_awqos   [  4*25+:  4]  ;
    assign  s_noc_25_axi4_awuser            = s_noc_axi4_awuser  [ 11*25+: 11]  ;
    assign  s_noc_25_axi4_awvalid           = s_noc_axi4_awvalid [    25     ]  ;
    assign  s_noc_axi4_awready [    25     ]= s_noc_25_axi4_awready             ;
    assign  s_noc_25_axi4_wdata             = s_noc_axi4_wdata   [256*25+:256]  ;
    assign  s_noc_25_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*25+: 32]  ;
    assign  s_noc_25_axi4_wlast             = s_noc_axi4_wlast   [    25     ]  ;
    assign  s_noc_25_axi4_wuser             = s_noc_axi4_wuser   [ 32*25+: 32]  ;
    assign  s_noc_25_axi4_wvalid            = s_noc_axi4_wvalid  [    25     ]  ;
    assign  s_noc_axi4_wready  [    25     ]= s_noc_25_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*25+:  7]= s_noc_25_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*25+:  2]= s_noc_25_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    25     ]= s_noc_25_axi4_bvalid              ;
    assign  s_noc_25_axi4_bready            = s_noc_axi4_bready  [    25     ]  ;
    assign  s_noc_25_axi4_arid              = s_noc_axi4_arid    [  7*25+:  7]  ;
    assign  s_noc_25_axi4_araddr            = s_noc_axi4_araddr  [ 44*25+: 44]  ;
    assign  s_noc_25_axi4_arlen             = s_noc_axi4_arlen   [  8*25+:  8]  ;
    assign  s_noc_25_axi4_arsize            = s_noc_axi4_arsize  [  3*25+:  3]  ;
    assign  s_noc_25_axi4_arburst           = s_noc_axi4_arburst [  2*25+:  2]  ;
    assign  s_noc_25_axi4_arlock            = s_noc_axi4_arlock  [    25     ]  ;
    assign  s_noc_25_axi4_arprot            = s_noc_axi4_arprot  [  3*25+:  3]  ;
    assign  s_noc_25_axi4_arqos             = s_noc_axi4_arqos   [  4*25+:  4]  ;
    assign  s_noc_25_axi4_aruser            = s_noc_axi4_aruser  [ 11*25+: 11]  ;
    assign  s_noc_25_axi4_arvalid           = s_noc_axi4_arvalid [    25     ]  ;
    assign  s_noc_axi4_arready [    25     ]= s_noc_25_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*25+:  7]= s_noc_25_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*25+:256]= s_noc_25_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*25+:  2]= s_noc_25_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    25     ]= s_noc_25_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*25+: 32]= s_noc_25_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    25     ]= s_noc_25_axi4_rvalid              ;
    assign  s_noc_25_axi4_rready            = s_noc_axi4_rready  [    25     ]  ;
    //noc26
    assign  s_noc_26_axi4_awid              = s_noc_axi4_awid    [  7*26+:  7]  ;
    assign  s_noc_26_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*26+: 44]  ;
    assign  s_noc_26_axi4_awlen             = s_noc_axi4_awlen   [  8*26+:  8]  ;
    assign  s_noc_26_axi4_awsize            = s_noc_axi4_awsize  [  3*26+:  3]  ;
    assign  s_noc_26_axi4_awburst           = s_noc_axi4_awburst [  2*26+:  2]  ;
    assign  s_noc_26_axi4_awlock            = s_noc_axi4_awlock  [    26     ]  ;
    assign  s_noc_26_axi4_awprot            = s_noc_axi4_awprot  [  3*26+:  3]  ;
    assign  s_noc_26_axi4_awqos             = s_noc_axi4_awqos   [  4*26+:  4]  ;
    assign  s_noc_26_axi4_awuser            = s_noc_axi4_awuser  [ 11*26+: 11]  ;
    assign  s_noc_26_axi4_awvalid           = s_noc_axi4_awvalid [    26     ]  ;
    assign  s_noc_axi4_awready [    26     ]= s_noc_26_axi4_awready             ;
    assign  s_noc_26_axi4_wdata             = s_noc_axi4_wdata   [256*26+:256]  ;
    assign  s_noc_26_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*26+: 32]  ;
    assign  s_noc_26_axi4_wlast             = s_noc_axi4_wlast   [    26     ]  ;
    assign  s_noc_26_axi4_wuser             = s_noc_axi4_wuser   [ 32*26+: 32]  ;
    assign  s_noc_26_axi4_wvalid            = s_noc_axi4_wvalid  [    26     ]  ;
    assign  s_noc_axi4_wready  [    26     ]= s_noc_26_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*26+:  7]= s_noc_26_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*26+:  2]= s_noc_26_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    26     ]= s_noc_26_axi4_bvalid              ;
    assign  s_noc_26_axi4_bready            = s_noc_axi4_bready  [    26     ]  ;
    assign  s_noc_26_axi4_arid              = s_noc_axi4_arid    [  7*26+:  7]  ;
    assign  s_noc_26_axi4_araddr            = s_noc_axi4_araddr  [ 44*26+: 44]  ;
    assign  s_noc_26_axi4_arlen             = s_noc_axi4_arlen   [  8*26+:  8]  ;
    assign  s_noc_26_axi4_arsize            = s_noc_axi4_arsize  [  3*26+:  3]  ;
    assign  s_noc_26_axi4_arburst           = s_noc_axi4_arburst [  2*26+:  2]  ;
    assign  s_noc_26_axi4_arlock            = s_noc_axi4_arlock  [    26     ]  ;
    assign  s_noc_26_axi4_arprot            = s_noc_axi4_arprot  [  3*26+:  3]  ;
    assign  s_noc_26_axi4_arqos             = s_noc_axi4_arqos   [  4*26+:  4]  ;
    assign  s_noc_26_axi4_aruser            = s_noc_axi4_aruser  [ 11*26+: 11]  ;
    assign  s_noc_26_axi4_arvalid           = s_noc_axi4_arvalid [    26     ]  ;
    assign  s_noc_axi4_arready [    26     ]= s_noc_26_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*26+:  7]= s_noc_26_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*26+:256]= s_noc_26_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*26+:  2]= s_noc_26_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    26     ]= s_noc_26_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*26+: 32]= s_noc_26_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    26     ]= s_noc_26_axi4_rvalid              ;
    assign  s_noc_26_axi4_rready            = s_noc_axi4_rready  [    26     ]  ;
    //noc27
    assign  s_noc_27_axi4_awid              = s_noc_axi4_awid    [  7*27+:  7]  ;
    assign  s_noc_27_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*27+: 44]  ;
    assign  s_noc_27_axi4_awlen             = s_noc_axi4_awlen   [  8*27+:  8]  ;
    assign  s_noc_27_axi4_awsize            = s_noc_axi4_awsize  [  3*27+:  3]  ;
    assign  s_noc_27_axi4_awburst           = s_noc_axi4_awburst [  2*27+:  2]  ;
    assign  s_noc_27_axi4_awlock            = s_noc_axi4_awlock  [    27     ]  ;
    assign  s_noc_27_axi4_awprot            = s_noc_axi4_awprot  [  3*27+:  3]  ;
    assign  s_noc_27_axi4_awqos             = s_noc_axi4_awqos   [  4*27+:  4]  ;
    assign  s_noc_27_axi4_awuser            = s_noc_axi4_awuser  [ 11*27+: 11]  ;
    assign  s_noc_27_axi4_awvalid           = s_noc_axi4_awvalid [    27     ]  ;
    assign  s_noc_axi4_awready [    27     ]= s_noc_27_axi4_awready             ;
    assign  s_noc_27_axi4_wdata             = s_noc_axi4_wdata   [256*27+:256]  ;
    assign  s_noc_27_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*27+: 32]  ;
    assign  s_noc_27_axi4_wlast             = s_noc_axi4_wlast   [    27     ]  ;
    assign  s_noc_27_axi4_wuser             = s_noc_axi4_wuser   [ 32*27+: 32]  ;
    assign  s_noc_27_axi4_wvalid            = s_noc_axi4_wvalid  [    27     ]  ;
    assign  s_noc_axi4_wready  [    27     ]= s_noc_27_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*27+:  7]= s_noc_27_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*27+:  2]= s_noc_27_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    27     ]= s_noc_27_axi4_bvalid              ;
    assign  s_noc_27_axi4_bready            = s_noc_axi4_bready  [    27     ]  ;
    assign  s_noc_27_axi4_arid              = s_noc_axi4_arid    [  7*27+:  7]  ;
    assign  s_noc_27_axi4_araddr            = s_noc_axi4_araddr  [ 44*27+: 44]  ;
    assign  s_noc_27_axi4_arlen             = s_noc_axi4_arlen   [  8*27+:  8]  ;
    assign  s_noc_27_axi4_arsize            = s_noc_axi4_arsize  [  3*27+:  3]  ;
    assign  s_noc_27_axi4_arburst           = s_noc_axi4_arburst [  2*27+:  2]  ;
    assign  s_noc_27_axi4_arlock            = s_noc_axi4_arlock  [    27     ]  ;
    assign  s_noc_27_axi4_arprot            = s_noc_axi4_arprot  [  3*27+:  3]  ;
    assign  s_noc_27_axi4_arqos             = s_noc_axi4_arqos   [  4*27+:  4]  ;
    assign  s_noc_27_axi4_aruser            = s_noc_axi4_aruser  [ 11*27+: 11]  ;
    assign  s_noc_27_axi4_arvalid           = s_noc_axi4_arvalid [    27     ]  ;
    assign  s_noc_axi4_arready [    27     ]= s_noc_27_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*27+:  7]= s_noc_27_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*27+:256]= s_noc_27_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*27+:  2]= s_noc_27_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    27     ]= s_noc_27_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*27+: 32]= s_noc_27_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    27     ]= s_noc_27_axi4_rvalid              ;
    assign  s_noc_27_axi4_rready            = s_noc_axi4_rready  [    27     ]  ;
    //noc28
    assign  s_noc_28_axi4_awid              = s_noc_axi4_awid    [  7*28+:  7]  ;
    assign  s_noc_28_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*28+: 44]  ;
    assign  s_noc_28_axi4_awlen             = s_noc_axi4_awlen   [  8*28+:  8]  ;
    assign  s_noc_28_axi4_awsize            = s_noc_axi4_awsize  [  3*28+:  3]  ;
    assign  s_noc_28_axi4_awburst           = s_noc_axi4_awburst [  2*28+:  2]  ;
    assign  s_noc_28_axi4_awlock            = s_noc_axi4_awlock  [    28     ]  ;
    assign  s_noc_28_axi4_awprot            = s_noc_axi4_awprot  [  3*28+:  3]  ;
    assign  s_noc_28_axi4_awqos             = s_noc_axi4_awqos   [  4*28+:  4]  ;
    assign  s_noc_28_axi4_awuser            = s_noc_axi4_awuser  [ 11*28+: 11]  ;
    assign  s_noc_28_axi4_awvalid           = s_noc_axi4_awvalid [    28     ]  ;
    assign  s_noc_axi4_awready [    28     ]= s_noc_28_axi4_awready             ;
    assign  s_noc_28_axi4_wdata             = s_noc_axi4_wdata   [256*28+:256]  ;
    assign  s_noc_28_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*28+: 32]  ;
    assign  s_noc_28_axi4_wlast             = s_noc_axi4_wlast   [    28     ]  ;
    assign  s_noc_28_axi4_wuser             = s_noc_axi4_wuser   [ 32*28+: 32]  ;
    assign  s_noc_28_axi4_wvalid            = s_noc_axi4_wvalid  [    28     ]  ;
    assign  s_noc_axi4_wready  [    28     ]= s_noc_28_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*28+:  7]= s_noc_28_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*28+:  2]= s_noc_28_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    28     ]= s_noc_28_axi4_bvalid              ;
    assign  s_noc_28_axi4_bready            = s_noc_axi4_bready  [    28     ]  ;
    assign  s_noc_28_axi4_arid              = s_noc_axi4_arid    [  7*28+:  7]  ;
    assign  s_noc_28_axi4_araddr            = s_noc_axi4_araddr  [ 44*28+: 44]  ;
    assign  s_noc_28_axi4_arlen             = s_noc_axi4_arlen   [  8*28+:  8]  ;
    assign  s_noc_28_axi4_arsize            = s_noc_axi4_arsize  [  3*28+:  3]  ;
    assign  s_noc_28_axi4_arburst           = s_noc_axi4_arburst [  2*28+:  2]  ;
    assign  s_noc_28_axi4_arlock            = s_noc_axi4_arlock  [    28     ]  ;
    assign  s_noc_28_axi4_arprot            = s_noc_axi4_arprot  [  3*28+:  3]  ;
    assign  s_noc_28_axi4_arqos             = s_noc_axi4_arqos   [  4*28+:  4]  ;
    assign  s_noc_28_axi4_aruser            = s_noc_axi4_aruser  [ 11*28+: 11]  ;
    assign  s_noc_28_axi4_arvalid           = s_noc_axi4_arvalid [    28     ]  ;
    assign  s_noc_axi4_arready [    28     ]= s_noc_28_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*28+:  7]= s_noc_28_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*28+:256]= s_noc_28_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*28+:  2]= s_noc_28_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    28     ]= s_noc_28_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*28+: 32]= s_noc_28_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    28     ]= s_noc_28_axi4_rvalid              ;
    assign  s_noc_28_axi4_rready            = s_noc_axi4_rready  [    28     ]  ;
    //noc29
    assign  s_noc_29_axi4_awid              = s_noc_axi4_awid    [  7*29+:  7]  ;
    assign  s_noc_29_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*29+: 44]  ;
    assign  s_noc_29_axi4_awlen             = s_noc_axi4_awlen   [  8*29+:  8]  ;
    assign  s_noc_29_axi4_awsize            = s_noc_axi4_awsize  [  3*29+:  3]  ;
    assign  s_noc_29_axi4_awburst           = s_noc_axi4_awburst [  2*29+:  2]  ;
    assign  s_noc_29_axi4_awlock            = s_noc_axi4_awlock  [    29     ]  ;
    assign  s_noc_29_axi4_awprot            = s_noc_axi4_awprot  [  3*29+:  3]  ;
    assign  s_noc_29_axi4_awqos             = s_noc_axi4_awqos   [  4*29+:  4]  ;
    assign  s_noc_29_axi4_awuser            = s_noc_axi4_awuser  [ 11*29+: 11]  ;
    assign  s_noc_29_axi4_awvalid           = s_noc_axi4_awvalid [    29     ]  ;
    assign  s_noc_axi4_awready [    29     ]= s_noc_29_axi4_awready             ;
    assign  s_noc_29_axi4_wdata             = s_noc_axi4_wdata   [256*29+:256]  ;
    assign  s_noc_29_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*29+: 32]  ;
    assign  s_noc_29_axi4_wlast             = s_noc_axi4_wlast   [    29     ]  ;
    assign  s_noc_29_axi4_wuser             = s_noc_axi4_wuser   [ 32*29+: 32]  ;
    assign  s_noc_29_axi4_wvalid            = s_noc_axi4_wvalid  [    29     ]  ;
    assign  s_noc_axi4_wready  [    29     ]= s_noc_29_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*29+:  7]= s_noc_29_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*29+:  2]= s_noc_29_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    29     ]= s_noc_29_axi4_bvalid              ;
    assign  s_noc_29_axi4_bready            = s_noc_axi4_bready  [    29     ]  ;
    assign  s_noc_29_axi4_arid              = s_noc_axi4_arid    [  7*29+:  7]  ;
    assign  s_noc_29_axi4_araddr            = s_noc_axi4_araddr  [ 44*29+: 44]  ;
    assign  s_noc_29_axi4_arlen             = s_noc_axi4_arlen   [  8*29+:  8]  ;
    assign  s_noc_29_axi4_arsize            = s_noc_axi4_arsize  [  3*29+:  3]  ;
    assign  s_noc_29_axi4_arburst           = s_noc_axi4_arburst [  2*29+:  2]  ;
    assign  s_noc_29_axi4_arlock            = s_noc_axi4_arlock  [    29     ]  ;
    assign  s_noc_29_axi4_arprot            = s_noc_axi4_arprot  [  3*29+:  3]  ;
    assign  s_noc_29_axi4_arqos             = s_noc_axi4_arqos   [  4*29+:  4]  ;
    assign  s_noc_29_axi4_aruser            = s_noc_axi4_aruser  [ 11*29+: 11]  ;
    assign  s_noc_29_axi4_arvalid           = s_noc_axi4_arvalid [    29     ]  ;
    assign  s_noc_axi4_arready [    29     ]= s_noc_29_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*29+:  7]= s_noc_29_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*29+:256]= s_noc_29_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*29+:  2]= s_noc_29_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    29     ]= s_noc_29_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*29+: 32]= s_noc_29_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    29     ]= s_noc_29_axi4_rvalid              ;
    assign  s_noc_29_axi4_rready            = s_noc_axi4_rready  [    29     ]  ;
    //noc30
    assign  s_noc_30_axi4_awid              = s_noc_axi4_awid    [  7*30+:  7]  ;
    assign  s_noc_30_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*30+: 44]  ;
    assign  s_noc_30_axi4_awlen             = s_noc_axi4_awlen   [  8*30+:  8]  ;
    assign  s_noc_30_axi4_awsize            = s_noc_axi4_awsize  [  3*30+:  3]  ;
    assign  s_noc_30_axi4_awburst           = s_noc_axi4_awburst [  2*30+:  2]  ;
    assign  s_noc_30_axi4_awlock            = s_noc_axi4_awlock  [    30     ]  ;
    assign  s_noc_30_axi4_awprot            = s_noc_axi4_awprot  [  3*30+:  3]  ;
    assign  s_noc_30_axi4_awqos             = s_noc_axi4_awqos   [  4*30+:  4]  ;
    assign  s_noc_30_axi4_awuser            = s_noc_axi4_awuser  [ 11*30+: 11]  ;
    assign  s_noc_30_axi4_awvalid           = s_noc_axi4_awvalid [    30     ]  ;
    assign  s_noc_axi4_awready [    30     ]= s_noc_30_axi4_awready             ;
    assign  s_noc_30_axi4_wdata             = s_noc_axi4_wdata   [256*30+:256]  ;
    assign  s_noc_30_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*30+: 32]  ;
    assign  s_noc_30_axi4_wlast             = s_noc_axi4_wlast   [    30     ]  ;
    assign  s_noc_30_axi4_wuser             = s_noc_axi4_wuser   [ 32*30+: 32]  ;
    assign  s_noc_30_axi4_wvalid            = s_noc_axi4_wvalid  [    30     ]  ;
    assign  s_noc_axi4_wready  [    30     ]= s_noc_30_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*30+:  7]= s_noc_30_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*30+:  2]= s_noc_30_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    30     ]= s_noc_30_axi4_bvalid              ;
    assign  s_noc_30_axi4_bready            = s_noc_axi4_bready  [    30     ]  ;
    assign  s_noc_30_axi4_arid              = s_noc_axi4_arid    [  7*30+:  7]  ;
    assign  s_noc_30_axi4_araddr            = s_noc_axi4_araddr  [ 44*30+: 44]  ;
    assign  s_noc_30_axi4_arlen             = s_noc_axi4_arlen   [  8*30+:  8]  ;
    assign  s_noc_30_axi4_arsize            = s_noc_axi4_arsize  [  3*30+:  3]  ;
    assign  s_noc_30_axi4_arburst           = s_noc_axi4_arburst [  2*30+:  2]  ;
    assign  s_noc_30_axi4_arlock            = s_noc_axi4_arlock  [    30     ]  ;
    assign  s_noc_30_axi4_arprot            = s_noc_axi4_arprot  [  3*30+:  3]  ;
    assign  s_noc_30_axi4_arqos             = s_noc_axi4_arqos   [  4*30+:  4]  ;
    assign  s_noc_30_axi4_aruser            = s_noc_axi4_aruser  [ 11*30+: 11]  ;
    assign  s_noc_30_axi4_arvalid           = s_noc_axi4_arvalid [    30     ]  ;
    assign  s_noc_axi4_arready [    30     ]= s_noc_30_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*30+:  7]= s_noc_30_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*30+:256]= s_noc_30_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*30+:  2]= s_noc_30_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    30     ]= s_noc_30_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*30+: 32]= s_noc_30_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    30     ]= s_noc_30_axi4_rvalid              ;
    assign  s_noc_30_axi4_rready            = s_noc_axi4_rready  [    30     ]  ;
    //noc31
    assign  s_noc_31_axi4_awid              = s_noc_axi4_awid    [  7*31+:  7]  ;
    assign  s_noc_31_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*31+: 44]  ;
    assign  s_noc_31_axi4_awlen             = s_noc_axi4_awlen   [  8*31+:  8]  ;
    assign  s_noc_31_axi4_awsize            = s_noc_axi4_awsize  [  3*31+:  3]  ;
    assign  s_noc_31_axi4_awburst           = s_noc_axi4_awburst [  2*31+:  2]  ;
    assign  s_noc_31_axi4_awlock            = s_noc_axi4_awlock  [    31     ]  ;
    assign  s_noc_31_axi4_awprot            = s_noc_axi4_awprot  [  3*31+:  3]  ;
    assign  s_noc_31_axi4_awqos             = s_noc_axi4_awqos   [  4*31+:  4]  ;
    assign  s_noc_31_axi4_awuser            = s_noc_axi4_awuser  [ 11*31+: 11]  ;
    assign  s_noc_31_axi4_awvalid           = s_noc_axi4_awvalid [    31     ]  ;
    assign  s_noc_axi4_awready [    31     ]= s_noc_31_axi4_awready             ;
    assign  s_noc_31_axi4_wdata             = s_noc_axi4_wdata   [256*31+:256]  ;
    assign  s_noc_31_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*31+: 32]  ;
    assign  s_noc_31_axi4_wlast             = s_noc_axi4_wlast   [    31     ]  ;
    assign  s_noc_31_axi4_wuser             = s_noc_axi4_wuser   [ 32*31+: 32]  ;
    assign  s_noc_31_axi4_wvalid            = s_noc_axi4_wvalid  [    31     ]  ;
    assign  s_noc_axi4_wready  [    31     ]= s_noc_31_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*31+:  7]= s_noc_31_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*31+:  2]= s_noc_31_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    31     ]= s_noc_31_axi4_bvalid              ;
    assign  s_noc_31_axi4_bready            = s_noc_axi4_bready  [    31     ]  ;
    assign  s_noc_31_axi4_arid              = s_noc_axi4_arid    [  7*31+:  7]  ;
    assign  s_noc_31_axi4_araddr            = s_noc_axi4_araddr  [ 44*31+: 44]  ;
    assign  s_noc_31_axi4_arlen             = s_noc_axi4_arlen   [  8*31+:  8]  ;
    assign  s_noc_31_axi4_arsize            = s_noc_axi4_arsize  [  3*31+:  3]  ;
    assign  s_noc_31_axi4_arburst           = s_noc_axi4_arburst [  2*31+:  2]  ;
    assign  s_noc_31_axi4_arlock            = s_noc_axi4_arlock  [    31     ]  ;
    assign  s_noc_31_axi4_arprot            = s_noc_axi4_arprot  [  3*31+:  3]  ;
    assign  s_noc_31_axi4_arqos             = s_noc_axi4_arqos   [  4*31+:  4]  ;
    assign  s_noc_31_axi4_aruser            = s_noc_axi4_aruser  [ 11*31+: 11]  ;
    assign  s_noc_31_axi4_arvalid           = s_noc_axi4_arvalid [    31     ]  ;
    assign  s_noc_axi4_arready [    31     ]= s_noc_31_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*31+:  7]= s_noc_31_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*31+:256]= s_noc_31_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*31+:  2]= s_noc_31_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    31     ]= s_noc_31_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*31+: 32]= s_noc_31_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    31     ]= s_noc_31_axi4_rvalid              ;
    assign  s_noc_31_axi4_rready            = s_noc_axi4_rready  [    31     ]  ;
    //noc32
    assign  s_noc_32_axi4_awid              = s_noc_axi4_awid    [  7*32+:  7]  ;
    assign  s_noc_32_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*32+: 44]  ;
    assign  s_noc_32_axi4_awlen             = s_noc_axi4_awlen   [  8*32+:  8]  ;
    assign  s_noc_32_axi4_awsize            = s_noc_axi4_awsize  [  3*32+:  3]  ;
    assign  s_noc_32_axi4_awburst           = s_noc_axi4_awburst [  2*32+:  2]  ;
    assign  s_noc_32_axi4_awlock            = s_noc_axi4_awlock  [    32     ]  ;
    assign  s_noc_32_axi4_awprot            = s_noc_axi4_awprot  [  3*32+:  3]  ;
    assign  s_noc_32_axi4_awqos             = s_noc_axi4_awqos   [  4*32+:  4]  ;
    assign  s_noc_32_axi4_awuser            = s_noc_axi4_awuser  [ 11*32+: 11]  ;
    assign  s_noc_32_axi4_awvalid           = s_noc_axi4_awvalid [    32     ]  ;
    assign  s_noc_axi4_awready [    32     ]= s_noc_32_axi4_awready             ;
    assign  s_noc_32_axi4_wdata             = s_noc_axi4_wdata   [256*32+:256]  ;
    assign  s_noc_32_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*32+: 32]  ;
    assign  s_noc_32_axi4_wlast             = s_noc_axi4_wlast   [    32     ]  ;
    assign  s_noc_32_axi4_wuser             = s_noc_axi4_wuser   [ 32*32+: 32]  ;
    assign  s_noc_32_axi4_wvalid            = s_noc_axi4_wvalid  [    32     ]  ;
    assign  s_noc_axi4_wready  [    32     ]= s_noc_32_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*32+:  7]= s_noc_32_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*32+:  2]= s_noc_32_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    32     ]= s_noc_32_axi4_bvalid              ;
    assign  s_noc_32_axi4_bready            = s_noc_axi4_bready  [    32     ]  ;
    assign  s_noc_32_axi4_arid              = s_noc_axi4_arid    [  7*32+:  7]  ;
    assign  s_noc_32_axi4_araddr            = s_noc_axi4_araddr  [ 44*32+: 44]  ;
    assign  s_noc_32_axi4_arlen             = s_noc_axi4_arlen   [  8*32+:  8]  ;
    assign  s_noc_32_axi4_arsize            = s_noc_axi4_arsize  [  3*32+:  3]  ;
    assign  s_noc_32_axi4_arburst           = s_noc_axi4_arburst [  2*32+:  2]  ;
    assign  s_noc_32_axi4_arlock            = s_noc_axi4_arlock  [    32     ]  ;
    assign  s_noc_32_axi4_arprot            = s_noc_axi4_arprot  [  3*32+:  3]  ;
    assign  s_noc_32_axi4_arqos             = s_noc_axi4_arqos   [  4*32+:  4]  ;
    assign  s_noc_32_axi4_aruser            = s_noc_axi4_aruser  [ 11*32+: 11]  ;
    assign  s_noc_32_axi4_arvalid           = s_noc_axi4_arvalid [    32     ]  ;
    assign  s_noc_axi4_arready [    32     ]= s_noc_32_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*32+:  7]= s_noc_32_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*32+:256]= s_noc_32_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*32+:  2]= s_noc_32_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    32     ]= s_noc_32_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*32+: 32]= s_noc_32_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    32     ]= s_noc_32_axi4_rvalid              ;
    assign  s_noc_32_axi4_rready            = s_noc_axi4_rready  [    32     ]  ;
    //noc33
    assign  s_noc_33_axi4_awid              = s_noc_axi4_awid    [  7*33+:  7]  ;
    assign  s_noc_33_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*33+: 44]  ;
    assign  s_noc_33_axi4_awlen             = s_noc_axi4_awlen   [  8*33+:  8]  ;
    assign  s_noc_33_axi4_awsize            = s_noc_axi4_awsize  [  3*33+:  3]  ;
    assign  s_noc_33_axi4_awburst           = s_noc_axi4_awburst [  2*33+:  2]  ;
    assign  s_noc_33_axi4_awlock            = s_noc_axi4_awlock  [    33     ]  ;
    assign  s_noc_33_axi4_awprot            = s_noc_axi4_awprot  [  3*33+:  3]  ;
    assign  s_noc_33_axi4_awqos             = s_noc_axi4_awqos   [  4*33+:  4]  ;
    assign  s_noc_33_axi4_awuser            = s_noc_axi4_awuser  [ 11*33+: 11]  ;
    assign  s_noc_33_axi4_awvalid           = s_noc_axi4_awvalid [    33     ]  ;
    assign  s_noc_axi4_awready [    33     ]= s_noc_33_axi4_awready             ;
    assign  s_noc_33_axi4_wdata             = s_noc_axi4_wdata   [256*33+:256]  ;
    assign  s_noc_33_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*33+: 32]  ;
    assign  s_noc_33_axi4_wlast             = s_noc_axi4_wlast   [    33     ]  ;
    assign  s_noc_33_axi4_wuser             = s_noc_axi4_wuser   [ 32*33+: 32]  ;
    assign  s_noc_33_axi4_wvalid            = s_noc_axi4_wvalid  [    33     ]  ;
    assign  s_noc_axi4_wready  [    33     ]= s_noc_33_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*33+:  7]= s_noc_33_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*33+:  2]= s_noc_33_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    33     ]= s_noc_33_axi4_bvalid              ;
    assign  s_noc_33_axi4_bready            = s_noc_axi4_bready  [    33     ]  ;
    assign  s_noc_33_axi4_arid              = s_noc_axi4_arid    [  7*33+:  7]  ;
    assign  s_noc_33_axi4_araddr            = s_noc_axi4_araddr  [ 44*33+: 44]  ;
    assign  s_noc_33_axi4_arlen             = s_noc_axi4_arlen   [  8*33+:  8]  ;
    assign  s_noc_33_axi4_arsize            = s_noc_axi4_arsize  [  3*33+:  3]  ;
    assign  s_noc_33_axi4_arburst           = s_noc_axi4_arburst [  2*33+:  2]  ;
    assign  s_noc_33_axi4_arlock            = s_noc_axi4_arlock  [    33     ]  ;
    assign  s_noc_33_axi4_arprot            = s_noc_axi4_arprot  [  3*33+:  3]  ;
    assign  s_noc_33_axi4_arqos             = s_noc_axi4_arqos   [  4*33+:  4]  ;
    assign  s_noc_33_axi4_aruser            = s_noc_axi4_aruser  [ 11*33+: 11]  ;
    assign  s_noc_33_axi4_arvalid           = s_noc_axi4_arvalid [    33     ]  ;
    assign  s_noc_axi4_arready [    33     ]= s_noc_33_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*33+:  7]= s_noc_33_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*33+:256]= s_noc_33_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*33+:  2]= s_noc_33_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    33     ]= s_noc_33_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*33+: 32]= s_noc_33_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    33     ]= s_noc_33_axi4_rvalid              ;
    assign  s_noc_33_axi4_rready            = s_noc_axi4_rready  [    33     ]  ;
    //noc34
    assign  s_noc_34_axi4_awid              = s_noc_axi4_awid    [  7*34+:  7]  ;
    assign  s_noc_34_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*34+: 44]  ;
    assign  s_noc_34_axi4_awlen             = s_noc_axi4_awlen   [  8*34+:  8]  ;
    assign  s_noc_34_axi4_awsize            = s_noc_axi4_awsize  [  3*34+:  3]  ;
    assign  s_noc_34_axi4_awburst           = s_noc_axi4_awburst [  2*34+:  2]  ;
    assign  s_noc_34_axi4_awlock            = s_noc_axi4_awlock  [    34     ]  ;
    assign  s_noc_34_axi4_awprot            = s_noc_axi4_awprot  [  3*34+:  3]  ;
    assign  s_noc_34_axi4_awqos             = s_noc_axi4_awqos   [  4*34+:  4]  ;
    assign  s_noc_34_axi4_awuser            = s_noc_axi4_awuser  [ 11*34+: 11]  ;
    assign  s_noc_34_axi4_awvalid           = s_noc_axi4_awvalid [    34     ]  ;
    assign  s_noc_axi4_awready [    34     ]= s_noc_34_axi4_awready             ;
    assign  s_noc_34_axi4_wdata             = s_noc_axi4_wdata   [256*34+:256]  ;
    assign  s_noc_34_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*34+: 32]  ;
    assign  s_noc_34_axi4_wlast             = s_noc_axi4_wlast   [    34     ]  ;
    assign  s_noc_34_axi4_wuser             = s_noc_axi4_wuser   [ 32*34+: 32]  ;
    assign  s_noc_34_axi4_wvalid            = s_noc_axi4_wvalid  [    34     ]  ;
    assign  s_noc_axi4_wready  [    34     ]= s_noc_34_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*34+:  7]= s_noc_34_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*34+:  2]= s_noc_34_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    34     ]= s_noc_34_axi4_bvalid              ;
    assign  s_noc_34_axi4_bready            = s_noc_axi4_bready  [    34     ]  ;
    assign  s_noc_34_axi4_arid              = s_noc_axi4_arid    [  7*34+:  7]  ;
    assign  s_noc_34_axi4_araddr            = s_noc_axi4_araddr  [ 44*34+: 44]  ;
    assign  s_noc_34_axi4_arlen             = s_noc_axi4_arlen   [  8*34+:  8]  ;
    assign  s_noc_34_axi4_arsize            = s_noc_axi4_arsize  [  3*34+:  3]  ;
    assign  s_noc_34_axi4_arburst           = s_noc_axi4_arburst [  2*34+:  2]  ;
    assign  s_noc_34_axi4_arlock            = s_noc_axi4_arlock  [    34     ]  ;
    assign  s_noc_34_axi4_arprot            = s_noc_axi4_arprot  [  3*34+:  3]  ;
    assign  s_noc_34_axi4_arqos             = s_noc_axi4_arqos   [  4*34+:  4]  ;
    assign  s_noc_34_axi4_aruser            = s_noc_axi4_aruser  [ 11*34+: 11]  ;
    assign  s_noc_34_axi4_arvalid           = s_noc_axi4_arvalid [    34     ]  ;
    assign  s_noc_axi4_arready [    34     ]= s_noc_34_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*34+:  7]= s_noc_34_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*34+:256]= s_noc_34_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*34+:  2]= s_noc_34_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    34     ]= s_noc_34_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*34+: 32]= s_noc_34_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    34     ]= s_noc_34_axi4_rvalid              ;
    assign  s_noc_34_axi4_rready            = s_noc_axi4_rready  [    34     ]  ;
    //noc35
    assign  s_noc_35_axi4_awid              = s_noc_axi4_awid    [  7*35+:  7]  ;
    assign  s_noc_35_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*35+: 44]  ;
    assign  s_noc_35_axi4_awlen             = s_noc_axi4_awlen   [  8*35+:  8]  ;
    assign  s_noc_35_axi4_awsize            = s_noc_axi4_awsize  [  3*35+:  3]  ;
    assign  s_noc_35_axi4_awburst           = s_noc_axi4_awburst [  2*35+:  2]  ;
    assign  s_noc_35_axi4_awlock            = s_noc_axi4_awlock  [    35     ]  ;
    assign  s_noc_35_axi4_awprot            = s_noc_axi4_awprot  [  3*35+:  3]  ;
    assign  s_noc_35_axi4_awqos             = s_noc_axi4_awqos   [  4*35+:  4]  ;
    assign  s_noc_35_axi4_awuser            = s_noc_axi4_awuser  [ 11*35+: 11]  ;
    assign  s_noc_35_axi4_awvalid           = s_noc_axi4_awvalid [    35     ]  ;
    assign  s_noc_axi4_awready [    35     ]= s_noc_35_axi4_awready             ;
    assign  s_noc_35_axi4_wdata             = s_noc_axi4_wdata   [256*35+:256]  ;
    assign  s_noc_35_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*35+: 32]  ;
    assign  s_noc_35_axi4_wlast             = s_noc_axi4_wlast   [    35     ]  ;
    assign  s_noc_35_axi4_wuser             = s_noc_axi4_wuser   [ 32*35+: 32]  ;
    assign  s_noc_35_axi4_wvalid            = s_noc_axi4_wvalid  [    35     ]  ;
    assign  s_noc_axi4_wready  [    35     ]= s_noc_35_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*35+:  7]= s_noc_35_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*35+:  2]= s_noc_35_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    35     ]= s_noc_35_axi4_bvalid              ;
    assign  s_noc_35_axi4_bready            = s_noc_axi4_bready  [    35     ]  ;
    assign  s_noc_35_axi4_arid              = s_noc_axi4_arid    [  7*35+:  7]  ;
    assign  s_noc_35_axi4_araddr            = s_noc_axi4_araddr  [ 44*35+: 44]  ;
    assign  s_noc_35_axi4_arlen             = s_noc_axi4_arlen   [  8*35+:  8]  ;
    assign  s_noc_35_axi4_arsize            = s_noc_axi4_arsize  [  3*35+:  3]  ;
    assign  s_noc_35_axi4_arburst           = s_noc_axi4_arburst [  2*35+:  2]  ;
    assign  s_noc_35_axi4_arlock            = s_noc_axi4_arlock  [    35     ]  ;
    assign  s_noc_35_axi4_arprot            = s_noc_axi4_arprot  [  3*35+:  3]  ;
    assign  s_noc_35_axi4_arqos             = s_noc_axi4_arqos   [  4*35+:  4]  ;
    assign  s_noc_35_axi4_aruser            = s_noc_axi4_aruser  [ 11*35+: 11]  ;
    assign  s_noc_35_axi4_arvalid           = s_noc_axi4_arvalid [    35     ]  ;
    assign  s_noc_axi4_arready [    35     ]= s_noc_35_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*35+:  7]= s_noc_35_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*35+:256]= s_noc_35_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*35+:  2]= s_noc_35_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    35     ]= s_noc_35_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*35+: 32]= s_noc_35_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    35     ]= s_noc_35_axi4_rvalid              ;
    assign  s_noc_35_axi4_rready            = s_noc_axi4_rready  [    35     ]  ;
    //noc36
    assign  s_noc_36_axi4_awid              = s_noc_axi4_awid    [  7*36+:  7]  ;
    assign  s_noc_36_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*36+: 44]  ;
    assign  s_noc_36_axi4_awlen             = s_noc_axi4_awlen   [  8*36+:  8]  ;
    assign  s_noc_36_axi4_awsize            = s_noc_axi4_awsize  [  3*36+:  3]  ;
    assign  s_noc_36_axi4_awburst           = s_noc_axi4_awburst [  2*36+:  2]  ;
    assign  s_noc_36_axi4_awlock            = s_noc_axi4_awlock  [    36     ]  ;
    assign  s_noc_36_axi4_awprot            = s_noc_axi4_awprot  [  3*36+:  3]  ;
    assign  s_noc_36_axi4_awqos             = s_noc_axi4_awqos   [  4*36+:  4]  ;
    assign  s_noc_36_axi4_awuser            = s_noc_axi4_awuser  [ 11*36+: 11]  ;
    assign  s_noc_36_axi4_awvalid           = s_noc_axi4_awvalid [    36     ]  ;
    assign  s_noc_axi4_awready [    36     ]= s_noc_36_axi4_awready             ;
    assign  s_noc_36_axi4_wdata             = s_noc_axi4_wdata   [256*36+:256]  ;
    assign  s_noc_36_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*36+: 32]  ;
    assign  s_noc_36_axi4_wlast             = s_noc_axi4_wlast   [    36     ]  ;
    assign  s_noc_36_axi4_wuser             = s_noc_axi4_wuser   [ 32*36+: 32]  ;
    assign  s_noc_36_axi4_wvalid            = s_noc_axi4_wvalid  [    36     ]  ;
    assign  s_noc_axi4_wready  [    36     ]= s_noc_36_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*36+:  7]= s_noc_36_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*36+:  2]= s_noc_36_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    36     ]= s_noc_36_axi4_bvalid              ;
    assign  s_noc_36_axi4_bready            = s_noc_axi4_bready  [    36     ]  ;
    assign  s_noc_36_axi4_arid              = s_noc_axi4_arid    [  7*36+:  7]  ;
    assign  s_noc_36_axi4_araddr            = s_noc_axi4_araddr  [ 44*36+: 44]  ;
    assign  s_noc_36_axi4_arlen             = s_noc_axi4_arlen   [  8*36+:  8]  ;
    assign  s_noc_36_axi4_arsize            = s_noc_axi4_arsize  [  3*36+:  3]  ;
    assign  s_noc_36_axi4_arburst           = s_noc_axi4_arburst [  2*36+:  2]  ;
    assign  s_noc_36_axi4_arlock            = s_noc_axi4_arlock  [    36     ]  ;
    assign  s_noc_36_axi4_arprot            = s_noc_axi4_arprot  [  3*36+:  3]  ;
    assign  s_noc_36_axi4_arqos             = s_noc_axi4_arqos   [  4*36+:  4]  ;
    assign  s_noc_36_axi4_aruser            = s_noc_axi4_aruser  [ 11*36+: 11]  ;
    assign  s_noc_36_axi4_arvalid           = s_noc_axi4_arvalid [    36     ]  ;
    assign  s_noc_axi4_arready [    36     ]= s_noc_36_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*36+:  7]= s_noc_36_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*36+:256]= s_noc_36_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*36+:  2]= s_noc_36_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    36     ]= s_noc_36_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*36+: 32]= s_noc_36_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    36     ]= s_noc_36_axi4_rvalid              ;
    assign  s_noc_36_axi4_rready            = s_noc_axi4_rready  [    36     ]  ;
    //noc37
    assign  s_noc_37_axi4_awid              = s_noc_axi4_awid    [  7*37+:  7]  ;
    assign  s_noc_37_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*37+: 44]  ;
    assign  s_noc_37_axi4_awlen             = s_noc_axi4_awlen   [  8*37+:  8]  ;
    assign  s_noc_37_axi4_awsize            = s_noc_axi4_awsize  [  3*37+:  3]  ;
    assign  s_noc_37_axi4_awburst           = s_noc_axi4_awburst [  2*37+:  2]  ;
    assign  s_noc_37_axi4_awlock            = s_noc_axi4_awlock  [    37     ]  ;
    assign  s_noc_37_axi4_awprot            = s_noc_axi4_awprot  [  3*37+:  3]  ;
    assign  s_noc_37_axi4_awqos             = s_noc_axi4_awqos   [  4*37+:  4]  ;
    assign  s_noc_37_axi4_awuser            = s_noc_axi4_awuser  [ 11*37+: 11]  ;
    assign  s_noc_37_axi4_awvalid           = s_noc_axi4_awvalid [    37     ]  ;
    assign  s_noc_axi4_awready [    37     ]= s_noc_37_axi4_awready             ;
    assign  s_noc_37_axi4_wdata             = s_noc_axi4_wdata   [256*37+:256]  ;
    assign  s_noc_37_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*37+: 32]  ;
    assign  s_noc_37_axi4_wlast             = s_noc_axi4_wlast   [    37     ]  ;
    assign  s_noc_37_axi4_wuser             = s_noc_axi4_wuser   [ 32*37+: 32]  ;
    assign  s_noc_37_axi4_wvalid            = s_noc_axi4_wvalid  [    37     ]  ;
    assign  s_noc_axi4_wready  [    37     ]= s_noc_37_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*37+:  7]= s_noc_37_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*37+:  2]= s_noc_37_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    37     ]= s_noc_37_axi4_bvalid              ;
    assign  s_noc_37_axi4_bready            = s_noc_axi4_bready  [    37     ]  ;
    assign  s_noc_37_axi4_arid              = s_noc_axi4_arid    [  7*37+:  7]  ;
    assign  s_noc_37_axi4_araddr            = s_noc_axi4_araddr  [ 44*37+: 44]  ;
    assign  s_noc_37_axi4_arlen             = s_noc_axi4_arlen   [  8*37+:  8]  ;
    assign  s_noc_37_axi4_arsize            = s_noc_axi4_arsize  [  3*37+:  3]  ;
    assign  s_noc_37_axi4_arburst           = s_noc_axi4_arburst [  2*37+:  2]  ;
    assign  s_noc_37_axi4_arlock            = s_noc_axi4_arlock  [    37     ]  ;
    assign  s_noc_37_axi4_arprot            = s_noc_axi4_arprot  [  3*37+:  3]  ;
    assign  s_noc_37_axi4_arqos             = s_noc_axi4_arqos   [  4*37+:  4]  ;
    assign  s_noc_37_axi4_aruser            = s_noc_axi4_aruser  [ 11*37+: 11]  ;
    assign  s_noc_37_axi4_arvalid           = s_noc_axi4_arvalid [    37     ]  ;
    assign  s_noc_axi4_arready [    37     ]= s_noc_37_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*37+:  7]= s_noc_37_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*37+:256]= s_noc_37_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*37+:  2]= s_noc_37_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    37     ]= s_noc_37_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*37+: 32]= s_noc_37_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    37     ]= s_noc_37_axi4_rvalid              ;
    assign  s_noc_37_axi4_rready            = s_noc_axi4_rready  [    37     ]  ;
    //noc38
    assign  s_noc_38_axi4_awid              = s_noc_axi4_awid    [  7*38+:  7]  ;
    assign  s_noc_38_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*38+: 44]  ;
    assign  s_noc_38_axi4_awlen             = s_noc_axi4_awlen   [  8*38+:  8]  ;
    assign  s_noc_38_axi4_awsize            = s_noc_axi4_awsize  [  3*38+:  3]  ;
    assign  s_noc_38_axi4_awburst           = s_noc_axi4_awburst [  2*38+:  2]  ;
    assign  s_noc_38_axi4_awlock            = s_noc_axi4_awlock  [    38     ]  ;
    assign  s_noc_38_axi4_awprot            = s_noc_axi4_awprot  [  3*38+:  3]  ;
    assign  s_noc_38_axi4_awqos             = s_noc_axi4_awqos   [  4*38+:  4]  ;
    assign  s_noc_38_axi4_awuser            = s_noc_axi4_awuser  [ 11*38+: 11]  ;
    assign  s_noc_38_axi4_awvalid           = s_noc_axi4_awvalid [    38     ]  ;
    assign  s_noc_axi4_awready [    38     ]= s_noc_38_axi4_awready             ;
    assign  s_noc_38_axi4_wdata             = s_noc_axi4_wdata   [256*38+:256]  ;
    assign  s_noc_38_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*38+: 32]  ;
    assign  s_noc_38_axi4_wlast             = s_noc_axi4_wlast   [    38     ]  ;
    assign  s_noc_38_axi4_wuser             = s_noc_axi4_wuser   [ 32*38+: 32]  ;
    assign  s_noc_38_axi4_wvalid            = s_noc_axi4_wvalid  [    38     ]  ;
    assign  s_noc_axi4_wready  [    38     ]= s_noc_38_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*38+:  7]= s_noc_38_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*38+:  2]= s_noc_38_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    38     ]= s_noc_38_axi4_bvalid              ;
    assign  s_noc_38_axi4_bready            = s_noc_axi4_bready  [    38     ]  ;
    assign  s_noc_38_axi4_arid              = s_noc_axi4_arid    [  7*38+:  7]  ;
    assign  s_noc_38_axi4_araddr            = s_noc_axi4_araddr  [ 44*38+: 44]  ;
    assign  s_noc_38_axi4_arlen             = s_noc_axi4_arlen   [  8*38+:  8]  ;
    assign  s_noc_38_axi4_arsize            = s_noc_axi4_arsize  [  3*38+:  3]  ;
    assign  s_noc_38_axi4_arburst           = s_noc_axi4_arburst [  2*38+:  2]  ;
    assign  s_noc_38_axi4_arlock            = s_noc_axi4_arlock  [    38     ]  ;
    assign  s_noc_38_axi4_arprot            = s_noc_axi4_arprot  [  3*38+:  3]  ;
    assign  s_noc_38_axi4_arqos             = s_noc_axi4_arqos   [  4*38+:  4]  ;
    assign  s_noc_38_axi4_aruser            = s_noc_axi4_aruser  [ 11*38+: 11]  ;
    assign  s_noc_38_axi4_arvalid           = s_noc_axi4_arvalid [    38     ]  ;
    assign  s_noc_axi4_arready [    38     ]= s_noc_38_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*38+:  7]= s_noc_38_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*38+:256]= s_noc_38_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*38+:  2]= s_noc_38_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    38     ]= s_noc_38_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*38+: 32]= s_noc_38_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    38     ]= s_noc_38_axi4_rvalid              ;
    assign  s_noc_38_axi4_rready            = s_noc_axi4_rready  [    38     ]  ;
    //noc39
    assign  s_noc_39_axi4_awid              = s_noc_axi4_awid    [  7*39+:  7]  ;
    assign  s_noc_39_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*39+: 44]  ;
    assign  s_noc_39_axi4_awlen             = s_noc_axi4_awlen   [  8*39+:  8]  ;
    assign  s_noc_39_axi4_awsize            = s_noc_axi4_awsize  [  3*39+:  3]  ;
    assign  s_noc_39_axi4_awburst           = s_noc_axi4_awburst [  2*39+:  2]  ;
    assign  s_noc_39_axi4_awlock            = s_noc_axi4_awlock  [    39     ]  ;
    assign  s_noc_39_axi4_awprot            = s_noc_axi4_awprot  [  3*39+:  3]  ;
    assign  s_noc_39_axi4_awqos             = s_noc_axi4_awqos   [  4*39+:  4]  ;
    assign  s_noc_39_axi4_awuser            = s_noc_axi4_awuser  [ 11*39+: 11]  ;
    assign  s_noc_39_axi4_awvalid           = s_noc_axi4_awvalid [    39     ]  ;
    assign  s_noc_axi4_awready [    39     ]= s_noc_39_axi4_awready             ;
    assign  s_noc_39_axi4_wdata             = s_noc_axi4_wdata   [256*39+:256]  ;
    assign  s_noc_39_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*39+: 32]  ;
    assign  s_noc_39_axi4_wlast             = s_noc_axi4_wlast   [    39     ]  ;
    assign  s_noc_39_axi4_wuser             = s_noc_axi4_wuser   [ 32*39+: 32]  ;
    assign  s_noc_39_axi4_wvalid            = s_noc_axi4_wvalid  [    39     ]  ;
    assign  s_noc_axi4_wready  [    39     ]= s_noc_39_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*39+:  7]= s_noc_39_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*39+:  2]= s_noc_39_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    39     ]= s_noc_39_axi4_bvalid              ;
    assign  s_noc_39_axi4_bready            = s_noc_axi4_bready  [    39     ]  ;
    assign  s_noc_39_axi4_arid              = s_noc_axi4_arid    [  7*39+:  7]  ;
    assign  s_noc_39_axi4_araddr            = s_noc_axi4_araddr  [ 44*39+: 44]  ;
    assign  s_noc_39_axi4_arlen             = s_noc_axi4_arlen   [  8*39+:  8]  ;
    assign  s_noc_39_axi4_arsize            = s_noc_axi4_arsize  [  3*39+:  3]  ;
    assign  s_noc_39_axi4_arburst           = s_noc_axi4_arburst [  2*39+:  2]  ;
    assign  s_noc_39_axi4_arlock            = s_noc_axi4_arlock  [    39     ]  ;
    assign  s_noc_39_axi4_arprot            = s_noc_axi4_arprot  [  3*39+:  3]  ;
    assign  s_noc_39_axi4_arqos             = s_noc_axi4_arqos   [  4*39+:  4]  ;
    assign  s_noc_39_axi4_aruser            = s_noc_axi4_aruser  [ 11*39+: 11]  ;
    assign  s_noc_39_axi4_arvalid           = s_noc_axi4_arvalid [    39     ]  ;
    assign  s_noc_axi4_arready [    39     ]= s_noc_39_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*39+:  7]= s_noc_39_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*39+:256]= s_noc_39_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*39+:  2]= s_noc_39_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    39     ]= s_noc_39_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*39+: 32]= s_noc_39_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    39     ]= s_noc_39_axi4_rvalid              ;
    assign  s_noc_39_axi4_rready            = s_noc_axi4_rready  [    39     ]  ;
    //noc40
    assign  s_noc_40_axi4_awid              = s_noc_axi4_awid    [  7*40+:  7]  ;
    assign  s_noc_40_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*40+: 44]  ;
    assign  s_noc_40_axi4_awlen             = s_noc_axi4_awlen   [  8*40+:  8]  ;
    assign  s_noc_40_axi4_awsize            = s_noc_axi4_awsize  [  3*40+:  3]  ;
    assign  s_noc_40_axi4_awburst           = s_noc_axi4_awburst [  2*40+:  2]  ;
    assign  s_noc_40_axi4_awlock            = s_noc_axi4_awlock  [    40     ]  ;
    assign  s_noc_40_axi4_awprot            = s_noc_axi4_awprot  [  3*40+:  3]  ;
    assign  s_noc_40_axi4_awqos             = s_noc_axi4_awqos   [  4*40+:  4]  ;
    assign  s_noc_40_axi4_awuser            = s_noc_axi4_awuser  [ 11*40+: 11]  ;
    assign  s_noc_40_axi4_awvalid           = s_noc_axi4_awvalid [    40     ]  ;
    assign  s_noc_axi4_awready [    40     ]= s_noc_40_axi4_awready             ;
    assign  s_noc_40_axi4_wdata             = s_noc_axi4_wdata   [256*40+:256]  ;
    assign  s_noc_40_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*40+: 32]  ;
    assign  s_noc_40_axi4_wlast             = s_noc_axi4_wlast   [    40     ]  ;
    assign  s_noc_40_axi4_wuser             = s_noc_axi4_wuser   [ 32*40+: 32]  ;
    assign  s_noc_40_axi4_wvalid            = s_noc_axi4_wvalid  [    40     ]  ;
    assign  s_noc_axi4_wready  [    40     ]= s_noc_40_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*40+:  7]= s_noc_40_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*40+:  2]= s_noc_40_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    40     ]= s_noc_40_axi4_bvalid              ;
    assign  s_noc_40_axi4_bready            = s_noc_axi4_bready  [    40     ]  ;
    assign  s_noc_40_axi4_arid              = s_noc_axi4_arid    [  7*40+:  7]  ;
    assign  s_noc_40_axi4_araddr            = s_noc_axi4_araddr  [ 44*40+: 44]  ;
    assign  s_noc_40_axi4_arlen             = s_noc_axi4_arlen   [  8*40+:  8]  ;
    assign  s_noc_40_axi4_arsize            = s_noc_axi4_arsize  [  3*40+:  3]  ;
    assign  s_noc_40_axi4_arburst           = s_noc_axi4_arburst [  2*40+:  2]  ;
    assign  s_noc_40_axi4_arlock            = s_noc_axi4_arlock  [    40     ]  ;
    assign  s_noc_40_axi4_arprot            = s_noc_axi4_arprot  [  3*40+:  3]  ;
    assign  s_noc_40_axi4_arqos             = s_noc_axi4_arqos   [  4*40+:  4]  ;
    assign  s_noc_40_axi4_aruser            = s_noc_axi4_aruser  [ 11*40+: 11]  ;
    assign  s_noc_40_axi4_arvalid           = s_noc_axi4_arvalid [    40     ]  ;
    assign  s_noc_axi4_arready [    40     ]= s_noc_40_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*40+:  7]= s_noc_40_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*40+:256]= s_noc_40_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*40+:  2]= s_noc_40_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    40     ]= s_noc_40_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*40+: 32]= s_noc_40_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    40     ]= s_noc_40_axi4_rvalid              ;
    assign  s_noc_40_axi4_rready            = s_noc_axi4_rready  [    40     ]  ;
    //noc41
    assign  s_noc_41_axi4_awid              = s_noc_axi4_awid    [  7*41+:  7]  ;
    assign  s_noc_41_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*41+: 44]  ;
    assign  s_noc_41_axi4_awlen             = s_noc_axi4_awlen   [  8*41+:  8]  ;
    assign  s_noc_41_axi4_awsize            = s_noc_axi4_awsize  [  3*41+:  3]  ;
    assign  s_noc_41_axi4_awburst           = s_noc_axi4_awburst [  2*41+:  2]  ;
    assign  s_noc_41_axi4_awlock            = s_noc_axi4_awlock  [    41     ]  ;
    assign  s_noc_41_axi4_awprot            = s_noc_axi4_awprot  [  3*41+:  3]  ;
    assign  s_noc_41_axi4_awqos             = s_noc_axi4_awqos   [  4*41+:  4]  ;
    assign  s_noc_41_axi4_awuser            = s_noc_axi4_awuser  [ 11*41+: 11]  ;
    assign  s_noc_41_axi4_awvalid           = s_noc_axi4_awvalid [    41     ]  ;
    assign  s_noc_axi4_awready [    41     ]= s_noc_41_axi4_awready             ;
    assign  s_noc_41_axi4_wdata             = s_noc_axi4_wdata   [256*41+:256]  ;
    assign  s_noc_41_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*41+: 32]  ;
    assign  s_noc_41_axi4_wlast             = s_noc_axi4_wlast   [    41     ]  ;
    assign  s_noc_41_axi4_wuser             = s_noc_axi4_wuser   [ 32*41+: 32]  ;
    assign  s_noc_41_axi4_wvalid            = s_noc_axi4_wvalid  [    41     ]  ;
    assign  s_noc_axi4_wready  [    41     ]= s_noc_41_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*41+:  7]= s_noc_41_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*41+:  2]= s_noc_41_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    41     ]= s_noc_41_axi4_bvalid              ;
    assign  s_noc_41_axi4_bready            = s_noc_axi4_bready  [    41     ]  ;
    assign  s_noc_41_axi4_arid              = s_noc_axi4_arid    [  7*41+:  7]  ;
    assign  s_noc_41_axi4_araddr            = s_noc_axi4_araddr  [ 44*41+: 44]  ;
    assign  s_noc_41_axi4_arlen             = s_noc_axi4_arlen   [  8*41+:  8]  ;
    assign  s_noc_41_axi4_arsize            = s_noc_axi4_arsize  [  3*41+:  3]  ;
    assign  s_noc_41_axi4_arburst           = s_noc_axi4_arburst [  2*41+:  2]  ;
    assign  s_noc_41_axi4_arlock            = s_noc_axi4_arlock  [    41     ]  ;
    assign  s_noc_41_axi4_arprot            = s_noc_axi4_arprot  [  3*41+:  3]  ;
    assign  s_noc_41_axi4_arqos             = s_noc_axi4_arqos   [  4*41+:  4]  ;
    assign  s_noc_41_axi4_aruser            = s_noc_axi4_aruser  [ 11*41+: 11]  ;
    assign  s_noc_41_axi4_arvalid           = s_noc_axi4_arvalid [    41     ]  ;
    assign  s_noc_axi4_arready [    41     ]= s_noc_41_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*41+:  7]= s_noc_41_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*41+:256]= s_noc_41_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*41+:  2]= s_noc_41_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    41     ]= s_noc_41_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*41+: 32]= s_noc_41_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    41     ]= s_noc_41_axi4_rvalid              ;
    assign  s_noc_41_axi4_rready            = s_noc_axi4_rready  [    41     ]  ;
    //noc42
    assign  s_noc_42_axi4_awid              = s_noc_axi4_awid    [  7*42+:  7]  ;
    assign  s_noc_42_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*42+: 44]  ;
    assign  s_noc_42_axi4_awlen             = s_noc_axi4_awlen   [  8*42+:  8]  ;
    assign  s_noc_42_axi4_awsize            = s_noc_axi4_awsize  [  3*42+:  3]  ;
    assign  s_noc_42_axi4_awburst           = s_noc_axi4_awburst [  2*42+:  2]  ;
    assign  s_noc_42_axi4_awlock            = s_noc_axi4_awlock  [    42     ]  ;
    assign  s_noc_42_axi4_awprot            = s_noc_axi4_awprot  [  3*42+:  3]  ;
    assign  s_noc_42_axi4_awqos             = s_noc_axi4_awqos   [  4*42+:  4]  ;
    assign  s_noc_42_axi4_awuser            = s_noc_axi4_awuser  [ 11*42+: 11]  ;
    assign  s_noc_42_axi4_awvalid           = s_noc_axi4_awvalid [    42     ]  ;
    assign  s_noc_axi4_awready [    42     ]= s_noc_42_axi4_awready             ;
    assign  s_noc_42_axi4_wdata             = s_noc_axi4_wdata   [256*42+:256]  ;
    assign  s_noc_42_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*42+: 32]  ;
    assign  s_noc_42_axi4_wlast             = s_noc_axi4_wlast   [    42     ]  ;
    assign  s_noc_42_axi4_wuser             = s_noc_axi4_wuser   [ 32*42+: 32]  ;
    assign  s_noc_42_axi4_wvalid            = s_noc_axi4_wvalid  [    42     ]  ;
    assign  s_noc_axi4_wready  [    42     ]= s_noc_42_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*42+:  7]= s_noc_42_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*42+:  2]= s_noc_42_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    42     ]= s_noc_42_axi4_bvalid              ;
    assign  s_noc_42_axi4_bready            = s_noc_axi4_bready  [    42     ]  ;
    assign  s_noc_42_axi4_arid              = s_noc_axi4_arid    [  7*42+:  7]  ;
    assign  s_noc_42_axi4_araddr            = s_noc_axi4_araddr  [ 44*42+: 44]  ;
    assign  s_noc_42_axi4_arlen             = s_noc_axi4_arlen   [  8*42+:  8]  ;
    assign  s_noc_42_axi4_arsize            = s_noc_axi4_arsize  [  3*42+:  3]  ;
    assign  s_noc_42_axi4_arburst           = s_noc_axi4_arburst [  2*42+:  2]  ;
    assign  s_noc_42_axi4_arlock            = s_noc_axi4_arlock  [    42     ]  ;
    assign  s_noc_42_axi4_arprot            = s_noc_axi4_arprot  [  3*42+:  3]  ;
    assign  s_noc_42_axi4_arqos             = s_noc_axi4_arqos   [  4*42+:  4]  ;
    assign  s_noc_42_axi4_aruser            = s_noc_axi4_aruser  [ 11*42+: 11]  ;
    assign  s_noc_42_axi4_arvalid           = s_noc_axi4_arvalid [    42     ]  ;
    assign  s_noc_axi4_arready [    42     ]= s_noc_42_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*42+:  7]= s_noc_42_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*42+:256]= s_noc_42_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*42+:  2]= s_noc_42_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    42     ]= s_noc_42_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*42+: 32]= s_noc_42_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    42     ]= s_noc_42_axi4_rvalid              ;
    assign  s_noc_42_axi4_rready            = s_noc_axi4_rready  [    42     ]  ;
    //noc43
    assign  s_noc_43_axi4_awid              = s_noc_axi4_awid    [  7*43+:  7]  ;
    assign  s_noc_43_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*43+: 44]  ;
    assign  s_noc_43_axi4_awlen             = s_noc_axi4_awlen   [  8*43+:  8]  ;
    assign  s_noc_43_axi4_awsize            = s_noc_axi4_awsize  [  3*43+:  3]  ;
    assign  s_noc_43_axi4_awburst           = s_noc_axi4_awburst [  2*43+:  2]  ;
    assign  s_noc_43_axi4_awlock            = s_noc_axi4_awlock  [    43     ]  ;
    assign  s_noc_43_axi4_awprot            = s_noc_axi4_awprot  [  3*43+:  3]  ;
    assign  s_noc_43_axi4_awqos             = s_noc_axi4_awqos   [  4*43+:  4]  ;
    assign  s_noc_43_axi4_awuser            = s_noc_axi4_awuser  [ 11*43+: 11]  ;
    assign  s_noc_43_axi4_awvalid           = s_noc_axi4_awvalid [    43     ]  ;
    assign  s_noc_axi4_awready [    43     ]= s_noc_43_axi4_awready             ;
    assign  s_noc_43_axi4_wdata             = s_noc_axi4_wdata   [256*43+:256]  ;
    assign  s_noc_43_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*43+: 32]  ;
    assign  s_noc_43_axi4_wlast             = s_noc_axi4_wlast   [    43     ]  ;
    assign  s_noc_43_axi4_wuser             = s_noc_axi4_wuser   [ 32*43+: 32]  ;
    assign  s_noc_43_axi4_wvalid            = s_noc_axi4_wvalid  [    43     ]  ;
    assign  s_noc_axi4_wready  [    43     ]= s_noc_43_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*43+:  7]= s_noc_43_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*43+:  2]= s_noc_43_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    43     ]= s_noc_43_axi4_bvalid              ;
    assign  s_noc_43_axi4_bready            = s_noc_axi4_bready  [    43     ]  ;
    assign  s_noc_43_axi4_arid              = s_noc_axi4_arid    [  7*43+:  7]  ;
    assign  s_noc_43_axi4_araddr            = s_noc_axi4_araddr  [ 44*43+: 44]  ;
    assign  s_noc_43_axi4_arlen             = s_noc_axi4_arlen   [  8*43+:  8]  ;
    assign  s_noc_43_axi4_arsize            = s_noc_axi4_arsize  [  3*43+:  3]  ;
    assign  s_noc_43_axi4_arburst           = s_noc_axi4_arburst [  2*43+:  2]  ;
    assign  s_noc_43_axi4_arlock            = s_noc_axi4_arlock  [    43     ]  ;
    assign  s_noc_43_axi4_arprot            = s_noc_axi4_arprot  [  3*43+:  3]  ;
    assign  s_noc_43_axi4_arqos             = s_noc_axi4_arqos   [  4*43+:  4]  ;
    assign  s_noc_43_axi4_aruser            = s_noc_axi4_aruser  [ 11*43+: 11]  ;
    assign  s_noc_43_axi4_arvalid           = s_noc_axi4_arvalid [    43     ]  ;
    assign  s_noc_axi4_arready [    43     ]= s_noc_43_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*43+:  7]= s_noc_43_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*43+:256]= s_noc_43_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*43+:  2]= s_noc_43_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    43     ]= s_noc_43_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*43+: 32]= s_noc_43_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    43     ]= s_noc_43_axi4_rvalid              ;
    assign  s_noc_43_axi4_rready            = s_noc_axi4_rready  [    43     ]  ;
    //noc44
    assign  s_noc_44_axi4_awid              = s_noc_axi4_awid    [  7*44+:  7]  ;
    assign  s_noc_44_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*44+: 44]  ;
    assign  s_noc_44_axi4_awlen             = s_noc_axi4_awlen   [  8*44+:  8]  ;
    assign  s_noc_44_axi4_awsize            = s_noc_axi4_awsize  [  3*44+:  3]  ;
    assign  s_noc_44_axi4_awburst           = s_noc_axi4_awburst [  2*44+:  2]  ;
    assign  s_noc_44_axi4_awlock            = s_noc_axi4_awlock  [    44     ]  ;
    assign  s_noc_44_axi4_awprot            = s_noc_axi4_awprot  [  3*44+:  3]  ;
    assign  s_noc_44_axi4_awqos             = s_noc_axi4_awqos   [  4*44+:  4]  ;
    assign  s_noc_44_axi4_awuser            = s_noc_axi4_awuser  [ 11*44+: 11]  ;
    assign  s_noc_44_axi4_awvalid           = s_noc_axi4_awvalid [    44     ]  ;
    assign  s_noc_axi4_awready [    44     ]= s_noc_44_axi4_awready             ;
    assign  s_noc_44_axi4_wdata             = s_noc_axi4_wdata   [256*44+:256]  ;
    assign  s_noc_44_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*44+: 32]  ;
    assign  s_noc_44_axi4_wlast             = s_noc_axi4_wlast   [    44     ]  ;
    assign  s_noc_44_axi4_wuser             = s_noc_axi4_wuser   [ 32*44+: 32]  ;
    assign  s_noc_44_axi4_wvalid            = s_noc_axi4_wvalid  [    44     ]  ;
    assign  s_noc_axi4_wready  [    44     ]= s_noc_44_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*44+:  7]= s_noc_44_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*44+:  2]= s_noc_44_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    44     ]= s_noc_44_axi4_bvalid              ;
    assign  s_noc_44_axi4_bready            = s_noc_axi4_bready  [    44     ]  ;
    assign  s_noc_44_axi4_arid              = s_noc_axi4_arid    [  7*44+:  7]  ;
    assign  s_noc_44_axi4_araddr            = s_noc_axi4_araddr  [ 44*44+: 44]  ;
    assign  s_noc_44_axi4_arlen             = s_noc_axi4_arlen   [  8*44+:  8]  ;
    assign  s_noc_44_axi4_arsize            = s_noc_axi4_arsize  [  3*44+:  3]  ;
    assign  s_noc_44_axi4_arburst           = s_noc_axi4_arburst [  2*44+:  2]  ;
    assign  s_noc_44_axi4_arlock            = s_noc_axi4_arlock  [    44     ]  ;
    assign  s_noc_44_axi4_arprot            = s_noc_axi4_arprot  [  3*44+:  3]  ;
    assign  s_noc_44_axi4_arqos             = s_noc_axi4_arqos   [  4*44+:  4]  ;
    assign  s_noc_44_axi4_aruser            = s_noc_axi4_aruser  [ 11*44+: 11]  ;
    assign  s_noc_44_axi4_arvalid           = s_noc_axi4_arvalid [    44     ]  ;
    assign  s_noc_axi4_arready [    44     ]= s_noc_44_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*44+:  7]= s_noc_44_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*44+:256]= s_noc_44_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*44+:  2]= s_noc_44_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    44     ]= s_noc_44_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*44+: 32]= s_noc_44_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    44     ]= s_noc_44_axi4_rvalid              ;
    assign  s_noc_44_axi4_rready            = s_noc_axi4_rready  [    44     ]  ;
    //noc45
    assign  s_noc_45_axi4_awid              = s_noc_axi4_awid    [  7*45+:  7]  ;
    assign  s_noc_45_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*45+: 44]  ;
    assign  s_noc_45_axi4_awlen             = s_noc_axi4_awlen   [  8*45+:  8]  ;
    assign  s_noc_45_axi4_awsize            = s_noc_axi4_awsize  [  3*45+:  3]  ;
    assign  s_noc_45_axi4_awburst           = s_noc_axi4_awburst [  2*45+:  2]  ;
    assign  s_noc_45_axi4_awlock            = s_noc_axi4_awlock  [    45     ]  ;
    assign  s_noc_45_axi4_awprot            = s_noc_axi4_awprot  [  3*45+:  3]  ;
    assign  s_noc_45_axi4_awqos             = s_noc_axi4_awqos   [  4*45+:  4]  ;
    assign  s_noc_45_axi4_awuser            = s_noc_axi4_awuser  [ 11*45+: 11]  ;
    assign  s_noc_45_axi4_awvalid           = s_noc_axi4_awvalid [    45     ]  ;
    assign  s_noc_axi4_awready [    45     ]= s_noc_45_axi4_awready             ;
    assign  s_noc_45_axi4_wdata             = s_noc_axi4_wdata   [256*45+:256]  ;
    assign  s_noc_45_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*45+: 32]  ;
    assign  s_noc_45_axi4_wlast             = s_noc_axi4_wlast   [    45     ]  ;
    assign  s_noc_45_axi4_wuser             = s_noc_axi4_wuser   [ 32*45+: 32]  ;
    assign  s_noc_45_axi4_wvalid            = s_noc_axi4_wvalid  [    45     ]  ;
    assign  s_noc_axi4_wready  [    45     ]= s_noc_45_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*45+:  7]= s_noc_45_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*45+:  2]= s_noc_45_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    45     ]= s_noc_45_axi4_bvalid              ;
    assign  s_noc_45_axi4_bready            = s_noc_axi4_bready  [    45     ]  ;
    assign  s_noc_45_axi4_arid              = s_noc_axi4_arid    [  7*45+:  7]  ;
    assign  s_noc_45_axi4_araddr            = s_noc_axi4_araddr  [ 44*45+: 44]  ;
    assign  s_noc_45_axi4_arlen             = s_noc_axi4_arlen   [  8*45+:  8]  ;
    assign  s_noc_45_axi4_arsize            = s_noc_axi4_arsize  [  3*45+:  3]  ;
    assign  s_noc_45_axi4_arburst           = s_noc_axi4_arburst [  2*45+:  2]  ;
    assign  s_noc_45_axi4_arlock            = s_noc_axi4_arlock  [    45     ]  ;
    assign  s_noc_45_axi4_arprot            = s_noc_axi4_arprot  [  3*45+:  3]  ;
    assign  s_noc_45_axi4_arqos             = s_noc_axi4_arqos   [  4*45+:  4]  ;
    assign  s_noc_45_axi4_aruser            = s_noc_axi4_aruser  [ 11*45+: 11]  ;
    assign  s_noc_45_axi4_arvalid           = s_noc_axi4_arvalid [    45     ]  ;
    assign  s_noc_axi4_arready [    45     ]= s_noc_45_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*45+:  7]= s_noc_45_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*45+:256]= s_noc_45_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*45+:  2]= s_noc_45_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    45     ]= s_noc_45_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*45+: 32]= s_noc_45_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    45     ]= s_noc_45_axi4_rvalid              ;
    assign  s_noc_45_axi4_rready            = s_noc_axi4_rready  [    45     ]  ;
    //noc46
    assign  s_noc_46_axi4_awid              = s_noc_axi4_awid    [  7*46+:  7]  ;
    assign  s_noc_46_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*46+: 44]  ;
    assign  s_noc_46_axi4_awlen             = s_noc_axi4_awlen   [  8*46+:  8]  ;
    assign  s_noc_46_axi4_awsize            = s_noc_axi4_awsize  [  3*46+:  3]  ;
    assign  s_noc_46_axi4_awburst           = s_noc_axi4_awburst [  2*46+:  2]  ;
    assign  s_noc_46_axi4_awlock            = s_noc_axi4_awlock  [    46     ]  ;
    assign  s_noc_46_axi4_awprot            = s_noc_axi4_awprot  [  3*46+:  3]  ;
    assign  s_noc_46_axi4_awqos             = s_noc_axi4_awqos   [  4*46+:  4]  ;
    assign  s_noc_46_axi4_awuser            = s_noc_axi4_awuser  [ 11*46+: 11]  ;
    assign  s_noc_46_axi4_awvalid           = s_noc_axi4_awvalid [    46     ]  ;
    assign  s_noc_axi4_awready [    46     ]= s_noc_46_axi4_awready             ;
    assign  s_noc_46_axi4_wdata             = s_noc_axi4_wdata   [256*46+:256]  ;
    assign  s_noc_46_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*46+: 32]  ;
    assign  s_noc_46_axi4_wlast             = s_noc_axi4_wlast   [    46     ]  ;
    assign  s_noc_46_axi4_wuser             = s_noc_axi4_wuser   [ 32*46+: 32]  ;
    assign  s_noc_46_axi4_wvalid            = s_noc_axi4_wvalid  [    46     ]  ;
    assign  s_noc_axi4_wready  [    46     ]= s_noc_46_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*46+:  7]= s_noc_46_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*46+:  2]= s_noc_46_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    46     ]= s_noc_46_axi4_bvalid              ;
    assign  s_noc_46_axi4_bready            = s_noc_axi4_bready  [    46     ]  ;
    assign  s_noc_46_axi4_arid              = s_noc_axi4_arid    [  7*46+:  7]  ;
    assign  s_noc_46_axi4_araddr            = s_noc_axi4_araddr  [ 44*46+: 44]  ;
    assign  s_noc_46_axi4_arlen             = s_noc_axi4_arlen   [  8*46+:  8]  ;
    assign  s_noc_46_axi4_arsize            = s_noc_axi4_arsize  [  3*46+:  3]  ;
    assign  s_noc_46_axi4_arburst           = s_noc_axi4_arburst [  2*46+:  2]  ;
    assign  s_noc_46_axi4_arlock            = s_noc_axi4_arlock  [    46     ]  ;
    assign  s_noc_46_axi4_arprot            = s_noc_axi4_arprot  [  3*46+:  3]  ;
    assign  s_noc_46_axi4_arqos             = s_noc_axi4_arqos   [  4*46+:  4]  ;
    assign  s_noc_46_axi4_aruser            = s_noc_axi4_aruser  [ 11*46+: 11]  ;
    assign  s_noc_46_axi4_arvalid           = s_noc_axi4_arvalid [    46     ]  ;
    assign  s_noc_axi4_arready [    46     ]= s_noc_46_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*46+:  7]= s_noc_46_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*46+:256]= s_noc_46_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*46+:  2]= s_noc_46_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    46     ]= s_noc_46_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*46+: 32]= s_noc_46_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    46     ]= s_noc_46_axi4_rvalid              ;
    assign  s_noc_46_axi4_rready            = s_noc_axi4_rready  [    46     ]  ;
    //noc47
    assign  s_noc_47_axi4_awid              = s_noc_axi4_awid    [  7*47+:  7]  ;
    assign  s_noc_47_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*47+: 44]  ;
    assign  s_noc_47_axi4_awlen             = s_noc_axi4_awlen   [  8*47+:  8]  ;
    assign  s_noc_47_axi4_awsize            = s_noc_axi4_awsize  [  3*47+:  3]  ;
    assign  s_noc_47_axi4_awburst           = s_noc_axi4_awburst [  2*47+:  2]  ;
    assign  s_noc_47_axi4_awlock            = s_noc_axi4_awlock  [    47     ]  ;
    assign  s_noc_47_axi4_awprot            = s_noc_axi4_awprot  [  3*47+:  3]  ;
    assign  s_noc_47_axi4_awqos             = s_noc_axi4_awqos   [  4*47+:  4]  ;
    assign  s_noc_47_axi4_awuser            = s_noc_axi4_awuser  [ 11*47+: 11]  ;
    assign  s_noc_47_axi4_awvalid           = s_noc_axi4_awvalid [    47     ]  ;
    assign  s_noc_axi4_awready [    47     ]= s_noc_47_axi4_awready             ;
    assign  s_noc_47_axi4_wdata             = s_noc_axi4_wdata   [256*47+:256]  ;
    assign  s_noc_47_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*47+: 32]  ;
    assign  s_noc_47_axi4_wlast             = s_noc_axi4_wlast   [    47     ]  ;
    assign  s_noc_47_axi4_wuser             = s_noc_axi4_wuser   [ 32*47+: 32]  ;
    assign  s_noc_47_axi4_wvalid            = s_noc_axi4_wvalid  [    47     ]  ;
    assign  s_noc_axi4_wready  [    47     ]= s_noc_47_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*47+:  7]= s_noc_47_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*47+:  2]= s_noc_47_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    47     ]= s_noc_47_axi4_bvalid              ;
    assign  s_noc_47_axi4_bready            = s_noc_axi4_bready  [    47     ]  ;
    assign  s_noc_47_axi4_arid              = s_noc_axi4_arid    [  7*47+:  7]  ;
    assign  s_noc_47_axi4_araddr            = s_noc_axi4_araddr  [ 44*47+: 44]  ;
    assign  s_noc_47_axi4_arlen             = s_noc_axi4_arlen   [  8*47+:  8]  ;
    assign  s_noc_47_axi4_arsize            = s_noc_axi4_arsize  [  3*47+:  3]  ;
    assign  s_noc_47_axi4_arburst           = s_noc_axi4_arburst [  2*47+:  2]  ;
    assign  s_noc_47_axi4_arlock            = s_noc_axi4_arlock  [    47     ]  ;
    assign  s_noc_47_axi4_arprot            = s_noc_axi4_arprot  [  3*47+:  3]  ;
    assign  s_noc_47_axi4_arqos             = s_noc_axi4_arqos   [  4*47+:  4]  ;
    assign  s_noc_47_axi4_aruser            = s_noc_axi4_aruser  [ 11*47+: 11]  ;
    assign  s_noc_47_axi4_arvalid           = s_noc_axi4_arvalid [    47     ]  ;
    assign  s_noc_axi4_arready [    47     ]= s_noc_47_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*47+:  7]= s_noc_47_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*47+:256]= s_noc_47_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*47+:  2]= s_noc_47_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    47     ]= s_noc_47_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*47+: 32]= s_noc_47_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    47     ]= s_noc_47_axi4_rvalid              ;
    assign  s_noc_47_axi4_rready            = s_noc_axi4_rready  [    47     ]  ;
    //noc48
    assign  s_noc_48_axi4_awid              = s_noc_axi4_awid    [  7*48+:  7]  ;
    assign  s_noc_48_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*48+: 44]  ;
    assign  s_noc_48_axi4_awlen             = s_noc_axi4_awlen   [  8*48+:  8]  ;
    assign  s_noc_48_axi4_awsize            = s_noc_axi4_awsize  [  3*48+:  3]  ;
    assign  s_noc_48_axi4_awburst           = s_noc_axi4_awburst [  2*48+:  2]  ;
    assign  s_noc_48_axi4_awlock            = s_noc_axi4_awlock  [    48     ]  ;
    assign  s_noc_48_axi4_awprot            = s_noc_axi4_awprot  [  3*48+:  3]  ;
    assign  s_noc_48_axi4_awqos             = s_noc_axi4_awqos   [  4*48+:  4]  ;
    assign  s_noc_48_axi4_awuser            = s_noc_axi4_awuser  [ 11*48+: 11]  ;
    assign  s_noc_48_axi4_awvalid           = s_noc_axi4_awvalid [    48     ]  ;
    assign  s_noc_axi4_awready [    48     ]= s_noc_48_axi4_awready             ;
    assign  s_noc_48_axi4_wdata             = s_noc_axi4_wdata   [256*48+:256]  ;
    assign  s_noc_48_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*48+: 32]  ;
    assign  s_noc_48_axi4_wlast             = s_noc_axi4_wlast   [    48     ]  ;
    assign  s_noc_48_axi4_wuser             = s_noc_axi4_wuser   [ 32*48+: 32]  ;
    assign  s_noc_48_axi4_wvalid            = s_noc_axi4_wvalid  [    48     ]  ;
    assign  s_noc_axi4_wready  [    48     ]= s_noc_48_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*48+:  7]= s_noc_48_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*48+:  2]= s_noc_48_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    48     ]= s_noc_48_axi4_bvalid              ;
    assign  s_noc_48_axi4_bready            = s_noc_axi4_bready  [    48     ]  ;
    assign  s_noc_48_axi4_arid              = s_noc_axi4_arid    [  7*48+:  7]  ;
    assign  s_noc_48_axi4_araddr            = s_noc_axi4_araddr  [ 44*48+: 44]  ;
    assign  s_noc_48_axi4_arlen             = s_noc_axi4_arlen   [  8*48+:  8]  ;
    assign  s_noc_48_axi4_arsize            = s_noc_axi4_arsize  [  3*48+:  3]  ;
    assign  s_noc_48_axi4_arburst           = s_noc_axi4_arburst [  2*48+:  2]  ;
    assign  s_noc_48_axi4_arlock            = s_noc_axi4_arlock  [    48     ]  ;
    assign  s_noc_48_axi4_arprot            = s_noc_axi4_arprot  [  3*48+:  3]  ;
    assign  s_noc_48_axi4_arqos             = s_noc_axi4_arqos   [  4*48+:  4]  ;
    assign  s_noc_48_axi4_aruser            = s_noc_axi4_aruser  [ 11*48+: 11]  ;
    assign  s_noc_48_axi4_arvalid           = s_noc_axi4_arvalid [    48     ]  ;
    assign  s_noc_axi4_arready [    48     ]= s_noc_48_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*48+:  7]= s_noc_48_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*48+:256]= s_noc_48_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*48+:  2]= s_noc_48_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    48     ]= s_noc_48_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*48+: 32]= s_noc_48_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    48     ]= s_noc_48_axi4_rvalid              ;
    assign  s_noc_48_axi4_rready            = s_noc_axi4_rready  [    48     ]  ;
    //noc49
    assign  s_noc_49_axi4_awid              = s_noc_axi4_awid    [  7*49+:  7]  ;
    assign  s_noc_49_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*49+: 44]  ;
    assign  s_noc_49_axi4_awlen             = s_noc_axi4_awlen   [  8*49+:  8]  ;
    assign  s_noc_49_axi4_awsize            = s_noc_axi4_awsize  [  3*49+:  3]  ;
    assign  s_noc_49_axi4_awburst           = s_noc_axi4_awburst [  2*49+:  2]  ;
    assign  s_noc_49_axi4_awlock            = s_noc_axi4_awlock  [    49     ]  ;
    assign  s_noc_49_axi4_awprot            = s_noc_axi4_awprot  [  3*49+:  3]  ;
    assign  s_noc_49_axi4_awqos             = s_noc_axi4_awqos   [  4*49+:  4]  ;
    assign  s_noc_49_axi4_awuser            = s_noc_axi4_awuser  [ 11*49+: 11]  ;
    assign  s_noc_49_axi4_awvalid           = s_noc_axi4_awvalid [    49     ]  ;
    assign  s_noc_axi4_awready [    49     ]= s_noc_49_axi4_awready             ;
    assign  s_noc_49_axi4_wdata             = s_noc_axi4_wdata   [256*49+:256]  ;
    assign  s_noc_49_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*49+: 32]  ;
    assign  s_noc_49_axi4_wlast             = s_noc_axi4_wlast   [    49     ]  ;
    assign  s_noc_49_axi4_wuser             = s_noc_axi4_wuser   [ 32*49+: 32]  ;
    assign  s_noc_49_axi4_wvalid            = s_noc_axi4_wvalid  [    49     ]  ;
    assign  s_noc_axi4_wready  [    49     ]= s_noc_49_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*49+:  7]= s_noc_49_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*49+:  2]= s_noc_49_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    49     ]= s_noc_49_axi4_bvalid              ;
    assign  s_noc_49_axi4_bready            = s_noc_axi4_bready  [    49     ]  ;
    assign  s_noc_49_axi4_arid              = s_noc_axi4_arid    [  7*49+:  7]  ;
    assign  s_noc_49_axi4_araddr            = s_noc_axi4_araddr  [ 44*49+: 44]  ;
    assign  s_noc_49_axi4_arlen             = s_noc_axi4_arlen   [  8*49+:  8]  ;
    assign  s_noc_49_axi4_arsize            = s_noc_axi4_arsize  [  3*49+:  3]  ;
    assign  s_noc_49_axi4_arburst           = s_noc_axi4_arburst [  2*49+:  2]  ;
    assign  s_noc_49_axi4_arlock            = s_noc_axi4_arlock  [    49     ]  ;
    assign  s_noc_49_axi4_arprot            = s_noc_axi4_arprot  [  3*49+:  3]  ;
    assign  s_noc_49_axi4_arqos             = s_noc_axi4_arqos   [  4*49+:  4]  ;
    assign  s_noc_49_axi4_aruser            = s_noc_axi4_aruser  [ 11*49+: 11]  ;
    assign  s_noc_49_axi4_arvalid           = s_noc_axi4_arvalid [    49     ]  ;
    assign  s_noc_axi4_arready [    49     ]= s_noc_49_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*49+:  7]= s_noc_49_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*49+:256]= s_noc_49_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*49+:  2]= s_noc_49_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    49     ]= s_noc_49_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*49+: 32]= s_noc_49_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    49     ]= s_noc_49_axi4_rvalid              ;
    assign  s_noc_49_axi4_rready            = s_noc_axi4_rready  [    49     ]  ;
    //noc50
    assign  s_noc_50_axi4_awid              = s_noc_axi4_awid    [  7*50+:  7]  ;
    assign  s_noc_50_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*50+: 44]  ;
    assign  s_noc_50_axi4_awlen             = s_noc_axi4_awlen   [  8*50+:  8]  ;
    assign  s_noc_50_axi4_awsize            = s_noc_axi4_awsize  [  3*50+:  3]  ;
    assign  s_noc_50_axi4_awburst           = s_noc_axi4_awburst [  2*50+:  2]  ;
    assign  s_noc_50_axi4_awlock            = s_noc_axi4_awlock  [    50     ]  ;
    assign  s_noc_50_axi4_awprot            = s_noc_axi4_awprot  [  3*50+:  3]  ;
    assign  s_noc_50_axi4_awqos             = s_noc_axi4_awqos   [  4*50+:  4]  ;
    assign  s_noc_50_axi4_awuser            = s_noc_axi4_awuser  [ 11*50+: 11]  ;
    assign  s_noc_50_axi4_awvalid           = s_noc_axi4_awvalid [    50     ]  ;
    assign  s_noc_axi4_awready [    50     ]= s_noc_50_axi4_awready             ;
    assign  s_noc_50_axi4_wdata             = s_noc_axi4_wdata   [256*50+:256]  ;
    assign  s_noc_50_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*50+: 32]  ;
    assign  s_noc_50_axi4_wlast             = s_noc_axi4_wlast   [    50     ]  ;
    assign  s_noc_50_axi4_wuser             = s_noc_axi4_wuser   [ 32*50+: 32]  ;
    assign  s_noc_50_axi4_wvalid            = s_noc_axi4_wvalid  [    50     ]  ;
    assign  s_noc_axi4_wready  [    50     ]= s_noc_50_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*50+:  7]= s_noc_50_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*50+:  2]= s_noc_50_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    50     ]= s_noc_50_axi4_bvalid              ;
    assign  s_noc_50_axi4_bready            = s_noc_axi4_bready  [    50     ]  ;
    assign  s_noc_50_axi4_arid              = s_noc_axi4_arid    [  7*50+:  7]  ;
    assign  s_noc_50_axi4_araddr            = s_noc_axi4_araddr  [ 44*50+: 44]  ;
    assign  s_noc_50_axi4_arlen             = s_noc_axi4_arlen   [  8*50+:  8]  ;
    assign  s_noc_50_axi4_arsize            = s_noc_axi4_arsize  [  3*50+:  3]  ;
    assign  s_noc_50_axi4_arburst           = s_noc_axi4_arburst [  2*50+:  2]  ;
    assign  s_noc_50_axi4_arlock            = s_noc_axi4_arlock  [    50     ]  ;
    assign  s_noc_50_axi4_arprot            = s_noc_axi4_arprot  [  3*50+:  3]  ;
    assign  s_noc_50_axi4_arqos             = s_noc_axi4_arqos   [  4*50+:  4]  ;
    assign  s_noc_50_axi4_aruser            = s_noc_axi4_aruser  [ 11*50+: 11]  ;
    assign  s_noc_50_axi4_arvalid           = s_noc_axi4_arvalid [    50     ]  ;
    assign  s_noc_axi4_arready [    50     ]= s_noc_50_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*50+:  7]= s_noc_50_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*50+:256]= s_noc_50_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*50+:  2]= s_noc_50_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    50     ]= s_noc_50_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*50+: 32]= s_noc_50_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    50     ]= s_noc_50_axi4_rvalid              ;
    assign  s_noc_50_axi4_rready            = s_noc_axi4_rready  [    50     ]  ;
    //noc51
    assign  s_noc_51_axi4_awid              = s_noc_axi4_awid    [  7*51+:  7]  ;
    assign  s_noc_51_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*51+: 44]  ;
    assign  s_noc_51_axi4_awlen             = s_noc_axi4_awlen   [  8*51+:  8]  ;
    assign  s_noc_51_axi4_awsize            = s_noc_axi4_awsize  [  3*51+:  3]  ;
    assign  s_noc_51_axi4_awburst           = s_noc_axi4_awburst [  2*51+:  2]  ;
    assign  s_noc_51_axi4_awlock            = s_noc_axi4_awlock  [    51     ]  ;
    assign  s_noc_51_axi4_awprot            = s_noc_axi4_awprot  [  3*51+:  3]  ;
    assign  s_noc_51_axi4_awqos             = s_noc_axi4_awqos   [  4*51+:  4]  ;
    assign  s_noc_51_axi4_awuser            = s_noc_axi4_awuser  [ 11*51+: 11]  ;
    assign  s_noc_51_axi4_awvalid           = s_noc_axi4_awvalid [    51     ]  ;
    assign  s_noc_axi4_awready [    51     ]= s_noc_51_axi4_awready             ;
    assign  s_noc_51_axi4_wdata             = s_noc_axi4_wdata   [256*51+:256]  ;
    assign  s_noc_51_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*51+: 32]  ;
    assign  s_noc_51_axi4_wlast             = s_noc_axi4_wlast   [    51     ]  ;
    assign  s_noc_51_axi4_wuser             = s_noc_axi4_wuser   [ 32*51+: 32]  ;
    assign  s_noc_51_axi4_wvalid            = s_noc_axi4_wvalid  [    51     ]  ;
    assign  s_noc_axi4_wready  [    51     ]= s_noc_51_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*51+:  7]= s_noc_51_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*51+:  2]= s_noc_51_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    51     ]= s_noc_51_axi4_bvalid              ;
    assign  s_noc_51_axi4_bready            = s_noc_axi4_bready  [    51     ]  ;
    assign  s_noc_51_axi4_arid              = s_noc_axi4_arid    [  7*51+:  7]  ;
    assign  s_noc_51_axi4_araddr            = s_noc_axi4_araddr  [ 44*51+: 44]  ;
    assign  s_noc_51_axi4_arlen             = s_noc_axi4_arlen   [  8*51+:  8]  ;
    assign  s_noc_51_axi4_arsize            = s_noc_axi4_arsize  [  3*51+:  3]  ;
    assign  s_noc_51_axi4_arburst           = s_noc_axi4_arburst [  2*51+:  2]  ;
    assign  s_noc_51_axi4_arlock            = s_noc_axi4_arlock  [    51     ]  ;
    assign  s_noc_51_axi4_arprot            = s_noc_axi4_arprot  [  3*51+:  3]  ;
    assign  s_noc_51_axi4_arqos             = s_noc_axi4_arqos   [  4*51+:  4]  ;
    assign  s_noc_51_axi4_aruser            = s_noc_axi4_aruser  [ 11*51+: 11]  ;
    assign  s_noc_51_axi4_arvalid           = s_noc_axi4_arvalid [    51     ]  ;
    assign  s_noc_axi4_arready [    51     ]= s_noc_51_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*51+:  7]= s_noc_51_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*51+:256]= s_noc_51_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*51+:  2]= s_noc_51_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    51     ]= s_noc_51_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*51+: 32]= s_noc_51_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    51     ]= s_noc_51_axi4_rvalid              ;
    assign  s_noc_51_axi4_rready            = s_noc_axi4_rready  [    51     ]  ;
    //noc52
    assign  s_noc_52_axi4_awid              = s_noc_axi4_awid    [  7*52+:  7]  ;
    assign  s_noc_52_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*52+: 44]  ;
    assign  s_noc_52_axi4_awlen             = s_noc_axi4_awlen   [  8*52+:  8]  ;
    assign  s_noc_52_axi4_awsize            = s_noc_axi4_awsize  [  3*52+:  3]  ;
    assign  s_noc_52_axi4_awburst           = s_noc_axi4_awburst [  2*52+:  2]  ;
    assign  s_noc_52_axi4_awlock            = s_noc_axi4_awlock  [    52     ]  ;
    assign  s_noc_52_axi4_awprot            = s_noc_axi4_awprot  [  3*52+:  3]  ;
    assign  s_noc_52_axi4_awqos             = s_noc_axi4_awqos   [  4*52+:  4]  ;
    assign  s_noc_52_axi4_awuser            = s_noc_axi4_awuser  [ 11*52+: 11]  ;
    assign  s_noc_52_axi4_awvalid           = s_noc_axi4_awvalid [    52     ]  ;
    assign  s_noc_axi4_awready [    52     ]= s_noc_52_axi4_awready             ;
    assign  s_noc_52_axi4_wdata             = s_noc_axi4_wdata   [256*52+:256]  ;
    assign  s_noc_52_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*52+: 32]  ;
    assign  s_noc_52_axi4_wlast             = s_noc_axi4_wlast   [    52     ]  ;
    assign  s_noc_52_axi4_wuser             = s_noc_axi4_wuser   [ 32*52+: 32]  ;
    assign  s_noc_52_axi4_wvalid            = s_noc_axi4_wvalid  [    52     ]  ;
    assign  s_noc_axi4_wready  [    52     ]= s_noc_52_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*52+:  7]= s_noc_52_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*52+:  2]= s_noc_52_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    52     ]= s_noc_52_axi4_bvalid              ;
    assign  s_noc_52_axi4_bready            = s_noc_axi4_bready  [    52     ]  ;
    assign  s_noc_52_axi4_arid              = s_noc_axi4_arid    [  7*52+:  7]  ;
    assign  s_noc_52_axi4_araddr            = s_noc_axi4_araddr  [ 44*52+: 44]  ;
    assign  s_noc_52_axi4_arlen             = s_noc_axi4_arlen   [  8*52+:  8]  ;
    assign  s_noc_52_axi4_arsize            = s_noc_axi4_arsize  [  3*52+:  3]  ;
    assign  s_noc_52_axi4_arburst           = s_noc_axi4_arburst [  2*52+:  2]  ;
    assign  s_noc_52_axi4_arlock            = s_noc_axi4_arlock  [    52     ]  ;
    assign  s_noc_52_axi4_arprot            = s_noc_axi4_arprot  [  3*52+:  3]  ;
    assign  s_noc_52_axi4_arqos             = s_noc_axi4_arqos   [  4*52+:  4]  ;
    assign  s_noc_52_axi4_aruser            = s_noc_axi4_aruser  [ 11*52+: 11]  ;
    assign  s_noc_52_axi4_arvalid           = s_noc_axi4_arvalid [    52     ]  ;
    assign  s_noc_axi4_arready [    52     ]= s_noc_52_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*52+:  7]= s_noc_52_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*52+:256]= s_noc_52_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*52+:  2]= s_noc_52_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    52     ]= s_noc_52_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*52+: 32]= s_noc_52_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    52     ]= s_noc_52_axi4_rvalid              ;
    assign  s_noc_52_axi4_rready            = s_noc_axi4_rready  [    52     ]  ;
    //noc53
    assign  s_noc_53_axi4_awid              = s_noc_axi4_awid    [  7*53+:  7]  ;
    assign  s_noc_53_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*53+: 44]  ;
    assign  s_noc_53_axi4_awlen             = s_noc_axi4_awlen   [  8*53+:  8]  ;
    assign  s_noc_53_axi4_awsize            = s_noc_axi4_awsize  [  3*53+:  3]  ;
    assign  s_noc_53_axi4_awburst           = s_noc_axi4_awburst [  2*53+:  2]  ;
    assign  s_noc_53_axi4_awlock            = s_noc_axi4_awlock  [    53     ]  ;
    assign  s_noc_53_axi4_awprot            = s_noc_axi4_awprot  [  3*53+:  3]  ;
    assign  s_noc_53_axi4_awqos             = s_noc_axi4_awqos   [  4*53+:  4]  ;
    assign  s_noc_53_axi4_awuser            = s_noc_axi4_awuser  [ 11*53+: 11]  ;
    assign  s_noc_53_axi4_awvalid           = s_noc_axi4_awvalid [    53     ]  ;
    assign  s_noc_axi4_awready [    53     ]= s_noc_53_axi4_awready             ;
    assign  s_noc_53_axi4_wdata             = s_noc_axi4_wdata   [256*53+:256]  ;
    assign  s_noc_53_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*53+: 32]  ;
    assign  s_noc_53_axi4_wlast             = s_noc_axi4_wlast   [    53     ]  ;
    assign  s_noc_53_axi4_wuser             = s_noc_axi4_wuser   [ 32*53+: 32]  ;
    assign  s_noc_53_axi4_wvalid            = s_noc_axi4_wvalid  [    53     ]  ;
    assign  s_noc_axi4_wready  [    53     ]= s_noc_53_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*53+:  7]= s_noc_53_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*53+:  2]= s_noc_53_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    53     ]= s_noc_53_axi4_bvalid              ;
    assign  s_noc_53_axi4_bready            = s_noc_axi4_bready  [    53     ]  ;
    assign  s_noc_53_axi4_arid              = s_noc_axi4_arid    [  7*53+:  7]  ;
    assign  s_noc_53_axi4_araddr            = s_noc_axi4_araddr  [ 44*53+: 44]  ;
    assign  s_noc_53_axi4_arlen             = s_noc_axi4_arlen   [  8*53+:  8]  ;
    assign  s_noc_53_axi4_arsize            = s_noc_axi4_arsize  [  3*53+:  3]  ;
    assign  s_noc_53_axi4_arburst           = s_noc_axi4_arburst [  2*53+:  2]  ;
    assign  s_noc_53_axi4_arlock            = s_noc_axi4_arlock  [    53     ]  ;
    assign  s_noc_53_axi4_arprot            = s_noc_axi4_arprot  [  3*53+:  3]  ;
    assign  s_noc_53_axi4_arqos             = s_noc_axi4_arqos   [  4*53+:  4]  ;
    assign  s_noc_53_axi4_aruser            = s_noc_axi4_aruser  [ 11*53+: 11]  ;
    assign  s_noc_53_axi4_arvalid           = s_noc_axi4_arvalid [    53     ]  ;
    assign  s_noc_axi4_arready [    53     ]= s_noc_53_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*53+:  7]= s_noc_53_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*53+:256]= s_noc_53_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*53+:  2]= s_noc_53_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    53     ]= s_noc_53_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*53+: 32]= s_noc_53_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    53     ]= s_noc_53_axi4_rvalid              ;
    assign  s_noc_53_axi4_rready            = s_noc_axi4_rready  [    53     ]  ;
    //noc54
    assign  s_noc_54_axi4_awid              = s_noc_axi4_awid    [  7*54+:  7]  ;
    assign  s_noc_54_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*54+: 44]  ;
    assign  s_noc_54_axi4_awlen             = s_noc_axi4_awlen   [  8*54+:  8]  ;
    assign  s_noc_54_axi4_awsize            = s_noc_axi4_awsize  [  3*54+:  3]  ;
    assign  s_noc_54_axi4_awburst           = s_noc_axi4_awburst [  2*54+:  2]  ;
    assign  s_noc_54_axi4_awlock            = s_noc_axi4_awlock  [    54     ]  ;
    assign  s_noc_54_axi4_awprot            = s_noc_axi4_awprot  [  3*54+:  3]  ;
    assign  s_noc_54_axi4_awqos             = s_noc_axi4_awqos   [  4*54+:  4]  ;
    assign  s_noc_54_axi4_awuser            = s_noc_axi4_awuser  [ 11*54+: 11]  ;
    assign  s_noc_54_axi4_awvalid           = s_noc_axi4_awvalid [    54     ]  ;
    assign  s_noc_axi4_awready [    54     ]= s_noc_54_axi4_awready             ;
    assign  s_noc_54_axi4_wdata             = s_noc_axi4_wdata   [256*54+:256]  ;
    assign  s_noc_54_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*54+: 32]  ;
    assign  s_noc_54_axi4_wlast             = s_noc_axi4_wlast   [    54     ]  ;
    assign  s_noc_54_axi4_wuser             = s_noc_axi4_wuser   [ 32*54+: 32]  ;
    assign  s_noc_54_axi4_wvalid            = s_noc_axi4_wvalid  [    54     ]  ;
    assign  s_noc_axi4_wready  [    54     ]= s_noc_54_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*54+:  7]= s_noc_54_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*54+:  2]= s_noc_54_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    54     ]= s_noc_54_axi4_bvalid              ;
    assign  s_noc_54_axi4_bready            = s_noc_axi4_bready  [    54     ]  ;
    assign  s_noc_54_axi4_arid              = s_noc_axi4_arid    [  7*54+:  7]  ;
    assign  s_noc_54_axi4_araddr            = s_noc_axi4_araddr  [ 44*54+: 44]  ;
    assign  s_noc_54_axi4_arlen             = s_noc_axi4_arlen   [  8*54+:  8]  ;
    assign  s_noc_54_axi4_arsize            = s_noc_axi4_arsize  [  3*54+:  3]  ;
    assign  s_noc_54_axi4_arburst           = s_noc_axi4_arburst [  2*54+:  2]  ;
    assign  s_noc_54_axi4_arlock            = s_noc_axi4_arlock  [    54     ]  ;
    assign  s_noc_54_axi4_arprot            = s_noc_axi4_arprot  [  3*54+:  3]  ;
    assign  s_noc_54_axi4_arqos             = s_noc_axi4_arqos   [  4*54+:  4]  ;
    assign  s_noc_54_axi4_aruser            = s_noc_axi4_aruser  [ 11*54+: 11]  ;
    assign  s_noc_54_axi4_arvalid           = s_noc_axi4_arvalid [    54     ]  ;
    assign  s_noc_axi4_arready [    54     ]= s_noc_54_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*54+:  7]= s_noc_54_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*54+:256]= s_noc_54_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*54+:  2]= s_noc_54_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    54     ]= s_noc_54_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*54+: 32]= s_noc_54_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    54     ]= s_noc_54_axi4_rvalid              ;
    assign  s_noc_54_axi4_rready            = s_noc_axi4_rready  [    54     ]  ;
    //noc55
    assign  s_noc_55_axi4_awid              = s_noc_axi4_awid    [  7*55+:  7]  ;
    assign  s_noc_55_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*55+: 44]  ;
    assign  s_noc_55_axi4_awlen             = s_noc_axi4_awlen   [  8*55+:  8]  ;
    assign  s_noc_55_axi4_awsize            = s_noc_axi4_awsize  [  3*55+:  3]  ;
    assign  s_noc_55_axi4_awburst           = s_noc_axi4_awburst [  2*55+:  2]  ;
    assign  s_noc_55_axi4_awlock            = s_noc_axi4_awlock  [    55     ]  ;
    assign  s_noc_55_axi4_awprot            = s_noc_axi4_awprot  [  3*55+:  3]  ;
    assign  s_noc_55_axi4_awqos             = s_noc_axi4_awqos   [  4*55+:  4]  ;
    assign  s_noc_55_axi4_awuser            = s_noc_axi4_awuser  [ 11*55+: 11]  ;
    assign  s_noc_55_axi4_awvalid           = s_noc_axi4_awvalid [    55     ]  ;
    assign  s_noc_axi4_awready [    55     ]= s_noc_55_axi4_awready             ;
    assign  s_noc_55_axi4_wdata             = s_noc_axi4_wdata   [256*55+:256]  ;
    assign  s_noc_55_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*55+: 32]  ;
    assign  s_noc_55_axi4_wlast             = s_noc_axi4_wlast   [    55     ]  ;
    assign  s_noc_55_axi4_wuser             = s_noc_axi4_wuser   [ 32*55+: 32]  ;
    assign  s_noc_55_axi4_wvalid            = s_noc_axi4_wvalid  [    55     ]  ;
    assign  s_noc_axi4_wready  [    55     ]= s_noc_55_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*55+:  7]= s_noc_55_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*55+:  2]= s_noc_55_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    55     ]= s_noc_55_axi4_bvalid              ;
    assign  s_noc_55_axi4_bready            = s_noc_axi4_bready  [    55     ]  ;
    assign  s_noc_55_axi4_arid              = s_noc_axi4_arid    [  7*55+:  7]  ;
    assign  s_noc_55_axi4_araddr            = s_noc_axi4_araddr  [ 44*55+: 44]  ;
    assign  s_noc_55_axi4_arlen             = s_noc_axi4_arlen   [  8*55+:  8]  ;
    assign  s_noc_55_axi4_arsize            = s_noc_axi4_arsize  [  3*55+:  3]  ;
    assign  s_noc_55_axi4_arburst           = s_noc_axi4_arburst [  2*55+:  2]  ;
    assign  s_noc_55_axi4_arlock            = s_noc_axi4_arlock  [    55     ]  ;
    assign  s_noc_55_axi4_arprot            = s_noc_axi4_arprot  [  3*55+:  3]  ;
    assign  s_noc_55_axi4_arqos             = s_noc_axi4_arqos   [  4*55+:  4]  ;
    assign  s_noc_55_axi4_aruser            = s_noc_axi4_aruser  [ 11*55+: 11]  ;
    assign  s_noc_55_axi4_arvalid           = s_noc_axi4_arvalid [    55     ]  ;
    assign  s_noc_axi4_arready [    55     ]= s_noc_55_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*55+:  7]= s_noc_55_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*55+:256]= s_noc_55_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*55+:  2]= s_noc_55_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    55     ]= s_noc_55_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*55+: 32]= s_noc_55_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    55     ]= s_noc_55_axi4_rvalid              ;
    assign  s_noc_55_axi4_rready            = s_noc_axi4_rready  [    55     ]  ;
    //noc56
    assign  s_noc_56_axi4_awid              = s_noc_axi4_awid    [  7*56+:  7]  ;
    assign  s_noc_56_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*56+: 44]  ;
    assign  s_noc_56_axi4_awlen             = s_noc_axi4_awlen   [  8*56+:  8]  ;
    assign  s_noc_56_axi4_awsize            = s_noc_axi4_awsize  [  3*56+:  3]  ;
    assign  s_noc_56_axi4_awburst           = s_noc_axi4_awburst [  2*56+:  2]  ;
    assign  s_noc_56_axi4_awlock            = s_noc_axi4_awlock  [    56     ]  ;
    assign  s_noc_56_axi4_awprot            = s_noc_axi4_awprot  [  3*56+:  3]  ;
    assign  s_noc_56_axi4_awqos             = s_noc_axi4_awqos   [  4*56+:  4]  ;
    assign  s_noc_56_axi4_awuser            = s_noc_axi4_awuser  [ 11*56+: 11]  ;
    assign  s_noc_56_axi4_awvalid           = s_noc_axi4_awvalid [    56     ]  ;
    assign  s_noc_axi4_awready [    56     ]= s_noc_56_axi4_awready             ;
    assign  s_noc_56_axi4_wdata             = s_noc_axi4_wdata   [256*56+:256]  ;
    assign  s_noc_56_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*56+: 32]  ;
    assign  s_noc_56_axi4_wlast             = s_noc_axi4_wlast   [    56     ]  ;
    assign  s_noc_56_axi4_wuser             = s_noc_axi4_wuser   [ 32*56+: 32]  ;
    assign  s_noc_56_axi4_wvalid            = s_noc_axi4_wvalid  [    56     ]  ;
    assign  s_noc_axi4_wready  [    56     ]= s_noc_56_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*56+:  7]= s_noc_56_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*56+:  2]= s_noc_56_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    56     ]= s_noc_56_axi4_bvalid              ;
    assign  s_noc_56_axi4_bready            = s_noc_axi4_bready  [    56     ]  ;
    assign  s_noc_56_axi4_arid              = s_noc_axi4_arid    [  7*56+:  7]  ;
    assign  s_noc_56_axi4_araddr            = s_noc_axi4_araddr  [ 44*56+: 44]  ;
    assign  s_noc_56_axi4_arlen             = s_noc_axi4_arlen   [  8*56+:  8]  ;
    assign  s_noc_56_axi4_arsize            = s_noc_axi4_arsize  [  3*56+:  3]  ;
    assign  s_noc_56_axi4_arburst           = s_noc_axi4_arburst [  2*56+:  2]  ;
    assign  s_noc_56_axi4_arlock            = s_noc_axi4_arlock  [    56     ]  ;
    assign  s_noc_56_axi4_arprot            = s_noc_axi4_arprot  [  3*56+:  3]  ;
    assign  s_noc_56_axi4_arqos             = s_noc_axi4_arqos   [  4*56+:  4]  ;
    assign  s_noc_56_axi4_aruser            = s_noc_axi4_aruser  [ 11*56+: 11]  ;
    assign  s_noc_56_axi4_arvalid           = s_noc_axi4_arvalid [    56     ]  ;
    assign  s_noc_axi4_arready [    56     ]= s_noc_56_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*56+:  7]= s_noc_56_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*56+:256]= s_noc_56_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*56+:  2]= s_noc_56_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    56     ]= s_noc_56_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*56+: 32]= s_noc_56_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    56     ]= s_noc_56_axi4_rvalid              ;
    assign  s_noc_56_axi4_rready            = s_noc_axi4_rready  [    56     ]  ;
    //noc57
    assign  s_noc_57_axi4_awid              = s_noc_axi4_awid    [  7*57+:  7]  ;
    assign  s_noc_57_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*57+: 44]  ;
    assign  s_noc_57_axi4_awlen             = s_noc_axi4_awlen   [  8*57+:  8]  ;
    assign  s_noc_57_axi4_awsize            = s_noc_axi4_awsize  [  3*57+:  3]  ;
    assign  s_noc_57_axi4_awburst           = s_noc_axi4_awburst [  2*57+:  2]  ;
    assign  s_noc_57_axi4_awlock            = s_noc_axi4_awlock  [    57     ]  ;
    assign  s_noc_57_axi4_awprot            = s_noc_axi4_awprot  [  3*57+:  3]  ;
    assign  s_noc_57_axi4_awqos             = s_noc_axi4_awqos   [  4*57+:  4]  ;
    assign  s_noc_57_axi4_awuser            = s_noc_axi4_awuser  [ 11*57+: 11]  ;
    assign  s_noc_57_axi4_awvalid           = s_noc_axi4_awvalid [    57     ]  ;
    assign  s_noc_axi4_awready [    57     ]= s_noc_57_axi4_awready             ;
    assign  s_noc_57_axi4_wdata             = s_noc_axi4_wdata   [256*57+:256]  ;
    assign  s_noc_57_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*57+: 32]  ;
    assign  s_noc_57_axi4_wlast             = s_noc_axi4_wlast   [    57     ]  ;
    assign  s_noc_57_axi4_wuser             = s_noc_axi4_wuser   [ 32*57+: 32]  ;
    assign  s_noc_57_axi4_wvalid            = s_noc_axi4_wvalid  [    57     ]  ;
    assign  s_noc_axi4_wready  [    57     ]= s_noc_57_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*57+:  7]= s_noc_57_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*57+:  2]= s_noc_57_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    57     ]= s_noc_57_axi4_bvalid              ;
    assign  s_noc_57_axi4_bready            = s_noc_axi4_bready  [    57     ]  ;
    assign  s_noc_57_axi4_arid              = s_noc_axi4_arid    [  7*57+:  7]  ;
    assign  s_noc_57_axi4_araddr            = s_noc_axi4_araddr  [ 44*57+: 44]  ;
    assign  s_noc_57_axi4_arlen             = s_noc_axi4_arlen   [  8*57+:  8]  ;
    assign  s_noc_57_axi4_arsize            = s_noc_axi4_arsize  [  3*57+:  3]  ;
    assign  s_noc_57_axi4_arburst           = s_noc_axi4_arburst [  2*57+:  2]  ;
    assign  s_noc_57_axi4_arlock            = s_noc_axi4_arlock  [    57     ]  ;
    assign  s_noc_57_axi4_arprot            = s_noc_axi4_arprot  [  3*57+:  3]  ;
    assign  s_noc_57_axi4_arqos             = s_noc_axi4_arqos   [  4*57+:  4]  ;
    assign  s_noc_57_axi4_aruser            = s_noc_axi4_aruser  [ 11*57+: 11]  ;
    assign  s_noc_57_axi4_arvalid           = s_noc_axi4_arvalid [    57     ]  ;
    assign  s_noc_axi4_arready [    57     ]= s_noc_57_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*57+:  7]= s_noc_57_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*57+:256]= s_noc_57_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*57+:  2]= s_noc_57_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    57     ]= s_noc_57_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*57+: 32]= s_noc_57_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    57     ]= s_noc_57_axi4_rvalid              ;
    assign  s_noc_57_axi4_rready            = s_noc_axi4_rready  [    57     ]  ;
    //noc58
    assign  s_noc_58_axi4_awid              = s_noc_axi4_awid    [  7*58+:  7]  ;
    assign  s_noc_58_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*58+: 44]  ;
    assign  s_noc_58_axi4_awlen             = s_noc_axi4_awlen   [  8*58+:  8]  ;
    assign  s_noc_58_axi4_awsize            = s_noc_axi4_awsize  [  3*58+:  3]  ;
    assign  s_noc_58_axi4_awburst           = s_noc_axi4_awburst [  2*58+:  2]  ;
    assign  s_noc_58_axi4_awlock            = s_noc_axi4_awlock  [    58     ]  ;
    assign  s_noc_58_axi4_awprot            = s_noc_axi4_awprot  [  3*58+:  3]  ;
    assign  s_noc_58_axi4_awqos             = s_noc_axi4_awqos   [  4*58+:  4]  ;
    assign  s_noc_58_axi4_awuser            = s_noc_axi4_awuser  [ 11*58+: 11]  ;
    assign  s_noc_58_axi4_awvalid           = s_noc_axi4_awvalid [    58     ]  ;
    assign  s_noc_axi4_awready [    58     ]= s_noc_58_axi4_awready             ;
    assign  s_noc_58_axi4_wdata             = s_noc_axi4_wdata   [256*58+:256]  ;
    assign  s_noc_58_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*58+: 32]  ;
    assign  s_noc_58_axi4_wlast             = s_noc_axi4_wlast   [    58     ]  ;
    assign  s_noc_58_axi4_wuser             = s_noc_axi4_wuser   [ 32*58+: 32]  ;
    assign  s_noc_58_axi4_wvalid            = s_noc_axi4_wvalid  [    58     ]  ;
    assign  s_noc_axi4_wready  [    58     ]= s_noc_58_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*58+:  7]= s_noc_58_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*58+:  2]= s_noc_58_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    58     ]= s_noc_58_axi4_bvalid              ;
    assign  s_noc_58_axi4_bready            = s_noc_axi4_bready  [    58     ]  ;
    assign  s_noc_58_axi4_arid              = s_noc_axi4_arid    [  7*58+:  7]  ;
    assign  s_noc_58_axi4_araddr            = s_noc_axi4_araddr  [ 44*58+: 44]  ;
    assign  s_noc_58_axi4_arlen             = s_noc_axi4_arlen   [  8*58+:  8]  ;
    assign  s_noc_58_axi4_arsize            = s_noc_axi4_arsize  [  3*58+:  3]  ;
    assign  s_noc_58_axi4_arburst           = s_noc_axi4_arburst [  2*58+:  2]  ;
    assign  s_noc_58_axi4_arlock            = s_noc_axi4_arlock  [    58     ]  ;
    assign  s_noc_58_axi4_arprot            = s_noc_axi4_arprot  [  3*58+:  3]  ;
    assign  s_noc_58_axi4_arqos             = s_noc_axi4_arqos   [  4*58+:  4]  ;
    assign  s_noc_58_axi4_aruser            = s_noc_axi4_aruser  [ 11*58+: 11]  ;
    assign  s_noc_58_axi4_arvalid           = s_noc_axi4_arvalid [    58     ]  ;
    assign  s_noc_axi4_arready [    58     ]= s_noc_58_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*58+:  7]= s_noc_58_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*58+:256]= s_noc_58_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*58+:  2]= s_noc_58_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    58     ]= s_noc_58_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*58+: 32]= s_noc_58_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    58     ]= s_noc_58_axi4_rvalid              ;
    assign  s_noc_58_axi4_rready            = s_noc_axi4_rready  [    58     ]  ;
    //noc59
    assign  s_noc_59_axi4_awid              = s_noc_axi4_awid    [  7*59+:  7]  ;
    assign  s_noc_59_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*59+: 44]  ;
    assign  s_noc_59_axi4_awlen             = s_noc_axi4_awlen   [  8*59+:  8]  ;
    assign  s_noc_59_axi4_awsize            = s_noc_axi4_awsize  [  3*59+:  3]  ;
    assign  s_noc_59_axi4_awburst           = s_noc_axi4_awburst [  2*59+:  2]  ;
    assign  s_noc_59_axi4_awlock            = s_noc_axi4_awlock  [    59     ]  ;
    assign  s_noc_59_axi4_awprot            = s_noc_axi4_awprot  [  3*59+:  3]  ;
    assign  s_noc_59_axi4_awqos             = s_noc_axi4_awqos   [  4*59+:  4]  ;
    assign  s_noc_59_axi4_awuser            = s_noc_axi4_awuser  [ 11*59+: 11]  ;
    assign  s_noc_59_axi4_awvalid           = s_noc_axi4_awvalid [    59     ]  ;
    assign  s_noc_axi4_awready [    59     ]= s_noc_59_axi4_awready             ;
    assign  s_noc_59_axi4_wdata             = s_noc_axi4_wdata   [256*59+:256]  ;
    assign  s_noc_59_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*59+: 32]  ;
    assign  s_noc_59_axi4_wlast             = s_noc_axi4_wlast   [    59     ]  ;
    assign  s_noc_59_axi4_wuser             = s_noc_axi4_wuser   [ 32*59+: 32]  ;
    assign  s_noc_59_axi4_wvalid            = s_noc_axi4_wvalid  [    59     ]  ;
    assign  s_noc_axi4_wready  [    59     ]= s_noc_59_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*59+:  7]= s_noc_59_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*59+:  2]= s_noc_59_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    59     ]= s_noc_59_axi4_bvalid              ;
    assign  s_noc_59_axi4_bready            = s_noc_axi4_bready  [    59     ]  ;
    assign  s_noc_59_axi4_arid              = s_noc_axi4_arid    [  7*59+:  7]  ;
    assign  s_noc_59_axi4_araddr            = s_noc_axi4_araddr  [ 44*59+: 44]  ;
    assign  s_noc_59_axi4_arlen             = s_noc_axi4_arlen   [  8*59+:  8]  ;
    assign  s_noc_59_axi4_arsize            = s_noc_axi4_arsize  [  3*59+:  3]  ;
    assign  s_noc_59_axi4_arburst           = s_noc_axi4_arburst [  2*59+:  2]  ;
    assign  s_noc_59_axi4_arlock            = s_noc_axi4_arlock  [    59     ]  ;
    assign  s_noc_59_axi4_arprot            = s_noc_axi4_arprot  [  3*59+:  3]  ;
    assign  s_noc_59_axi4_arqos             = s_noc_axi4_arqos   [  4*59+:  4]  ;
    assign  s_noc_59_axi4_aruser            = s_noc_axi4_aruser  [ 11*59+: 11]  ;
    assign  s_noc_59_axi4_arvalid           = s_noc_axi4_arvalid [    59     ]  ;
    assign  s_noc_axi4_arready [    59     ]= s_noc_59_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*59+:  7]= s_noc_59_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*59+:256]= s_noc_59_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*59+:  2]= s_noc_59_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    59     ]= s_noc_59_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*59+: 32]= s_noc_59_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    59     ]= s_noc_59_axi4_rvalid              ;
    assign  s_noc_59_axi4_rready            = s_noc_axi4_rready  [    59     ]  ;
    //noc60
    assign  s_noc_60_axi4_awid              = s_noc_axi4_awid    [  7*60+:  7]  ;
    assign  s_noc_60_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*60+: 44]  ;
    assign  s_noc_60_axi4_awlen             = s_noc_axi4_awlen   [  8*60+:  8]  ;
    assign  s_noc_60_axi4_awsize            = s_noc_axi4_awsize  [  3*60+:  3]  ;
    assign  s_noc_60_axi4_awburst           = s_noc_axi4_awburst [  2*60+:  2]  ;
    assign  s_noc_60_axi4_awlock            = s_noc_axi4_awlock  [    60     ]  ;
    assign  s_noc_60_axi4_awprot            = s_noc_axi4_awprot  [  3*60+:  3]  ;
    assign  s_noc_60_axi4_awqos             = s_noc_axi4_awqos   [  4*60+:  4]  ;
    assign  s_noc_60_axi4_awuser            = s_noc_axi4_awuser  [ 11*60+: 11]  ;
    assign  s_noc_60_axi4_awvalid           = s_noc_axi4_awvalid [    60     ]  ;
    assign  s_noc_axi4_awready [    60     ]= s_noc_60_axi4_awready             ;
    assign  s_noc_60_axi4_wdata             = s_noc_axi4_wdata   [256*60+:256]  ;
    assign  s_noc_60_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*60+: 32]  ;
    assign  s_noc_60_axi4_wlast             = s_noc_axi4_wlast   [    60     ]  ;
    assign  s_noc_60_axi4_wuser             = s_noc_axi4_wuser   [ 32*60+: 32]  ;
    assign  s_noc_60_axi4_wvalid            = s_noc_axi4_wvalid  [    60     ]  ;
    assign  s_noc_axi4_wready  [    60     ]= s_noc_60_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*60+:  7]= s_noc_60_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*60+:  2]= s_noc_60_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    60     ]= s_noc_60_axi4_bvalid              ;
    assign  s_noc_60_axi4_bready            = s_noc_axi4_bready  [    60     ]  ;
    assign  s_noc_60_axi4_arid              = s_noc_axi4_arid    [  7*60+:  7]  ;
    assign  s_noc_60_axi4_araddr            = s_noc_axi4_araddr  [ 44*60+: 44]  ;
    assign  s_noc_60_axi4_arlen             = s_noc_axi4_arlen   [  8*60+:  8]  ;
    assign  s_noc_60_axi4_arsize            = s_noc_axi4_arsize  [  3*60+:  3]  ;
    assign  s_noc_60_axi4_arburst           = s_noc_axi4_arburst [  2*60+:  2]  ;
    assign  s_noc_60_axi4_arlock            = s_noc_axi4_arlock  [    60     ]  ;
    assign  s_noc_60_axi4_arprot            = s_noc_axi4_arprot  [  3*60+:  3]  ;
    assign  s_noc_60_axi4_arqos             = s_noc_axi4_arqos   [  4*60+:  4]  ;
    assign  s_noc_60_axi4_aruser            = s_noc_axi4_aruser  [ 11*60+: 11]  ;
    assign  s_noc_60_axi4_arvalid           = s_noc_axi4_arvalid [    60     ]  ;
    assign  s_noc_axi4_arready [    60     ]= s_noc_60_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*60+:  7]= s_noc_60_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*60+:256]= s_noc_60_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*60+:  2]= s_noc_60_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    60     ]= s_noc_60_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*60+: 32]= s_noc_60_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    60     ]= s_noc_60_axi4_rvalid              ;
    assign  s_noc_60_axi4_rready            = s_noc_axi4_rready  [    60     ]  ;
    //noc61
    assign  s_noc_61_axi4_awid              = s_noc_axi4_awid    [  7*61+:  7]  ;
    assign  s_noc_61_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*61+: 44]  ;
    assign  s_noc_61_axi4_awlen             = s_noc_axi4_awlen   [  8*61+:  8]  ;
    assign  s_noc_61_axi4_awsize            = s_noc_axi4_awsize  [  3*61+:  3]  ;
    assign  s_noc_61_axi4_awburst           = s_noc_axi4_awburst [  2*61+:  2]  ;
    assign  s_noc_61_axi4_awlock            = s_noc_axi4_awlock  [    61     ]  ;
    assign  s_noc_61_axi4_awprot            = s_noc_axi4_awprot  [  3*61+:  3]  ;
    assign  s_noc_61_axi4_awqos             = s_noc_axi4_awqos   [  4*61+:  4]  ;
    assign  s_noc_61_axi4_awuser            = s_noc_axi4_awuser  [ 11*61+: 11]  ;
    assign  s_noc_61_axi4_awvalid           = s_noc_axi4_awvalid [    61     ]  ;
    assign  s_noc_axi4_awready [    61     ]= s_noc_61_axi4_awready             ;
    assign  s_noc_61_axi4_wdata             = s_noc_axi4_wdata   [256*61+:256]  ;
    assign  s_noc_61_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*61+: 32]  ;
    assign  s_noc_61_axi4_wlast             = s_noc_axi4_wlast   [    61     ]  ;
    assign  s_noc_61_axi4_wuser             = s_noc_axi4_wuser   [ 32*61+: 32]  ;
    assign  s_noc_61_axi4_wvalid            = s_noc_axi4_wvalid  [    61     ]  ;
    assign  s_noc_axi4_wready  [    61     ]= s_noc_61_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*61+:  7]= s_noc_61_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*61+:  2]= s_noc_61_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    61     ]= s_noc_61_axi4_bvalid              ;
    assign  s_noc_61_axi4_bready            = s_noc_axi4_bready  [    61     ]  ;
    assign  s_noc_61_axi4_arid              = s_noc_axi4_arid    [  7*61+:  7]  ;
    assign  s_noc_61_axi4_araddr            = s_noc_axi4_araddr  [ 44*61+: 44]  ;
    assign  s_noc_61_axi4_arlen             = s_noc_axi4_arlen   [  8*61+:  8]  ;
    assign  s_noc_61_axi4_arsize            = s_noc_axi4_arsize  [  3*61+:  3]  ;
    assign  s_noc_61_axi4_arburst           = s_noc_axi4_arburst [  2*61+:  2]  ;
    assign  s_noc_61_axi4_arlock            = s_noc_axi4_arlock  [    61     ]  ;
    assign  s_noc_61_axi4_arprot            = s_noc_axi4_arprot  [  3*61+:  3]  ;
    assign  s_noc_61_axi4_arqos             = s_noc_axi4_arqos   [  4*61+:  4]  ;
    assign  s_noc_61_axi4_aruser            = s_noc_axi4_aruser  [ 11*61+: 11]  ;
    assign  s_noc_61_axi4_arvalid           = s_noc_axi4_arvalid [    61     ]  ;
    assign  s_noc_axi4_arready [    61     ]= s_noc_61_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*61+:  7]= s_noc_61_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*61+:256]= s_noc_61_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*61+:  2]= s_noc_61_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    61     ]= s_noc_61_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*61+: 32]= s_noc_61_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    61     ]= s_noc_61_axi4_rvalid              ;
    assign  s_noc_61_axi4_rready            = s_noc_axi4_rready  [    61     ]  ;
    //noc62
    assign  s_noc_62_axi4_awid              = s_noc_axi4_awid    [  7*62+:  7]  ;
    assign  s_noc_62_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*62+: 44]  ;
    assign  s_noc_62_axi4_awlen             = s_noc_axi4_awlen   [  8*62+:  8]  ;
    assign  s_noc_62_axi4_awsize            = s_noc_axi4_awsize  [  3*62+:  3]  ;
    assign  s_noc_62_axi4_awburst           = s_noc_axi4_awburst [  2*62+:  2]  ;
    assign  s_noc_62_axi4_awlock            = s_noc_axi4_awlock  [    62     ]  ;
    assign  s_noc_62_axi4_awprot            = s_noc_axi4_awprot  [  3*62+:  3]  ;
    assign  s_noc_62_axi4_awqos             = s_noc_axi4_awqos   [  4*62+:  4]  ;
    assign  s_noc_62_axi4_awuser            = s_noc_axi4_awuser  [ 11*62+: 11]  ;
    assign  s_noc_62_axi4_awvalid           = s_noc_axi4_awvalid [    62     ]  ;
    assign  s_noc_axi4_awready [    62     ]= s_noc_62_axi4_awready             ;
    assign  s_noc_62_axi4_wdata             = s_noc_axi4_wdata   [256*62+:256]  ;
    assign  s_noc_62_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*62+: 32]  ;
    assign  s_noc_62_axi4_wlast             = s_noc_axi4_wlast   [    62     ]  ;
    assign  s_noc_62_axi4_wuser             = s_noc_axi4_wuser   [ 32*62+: 32]  ;
    assign  s_noc_62_axi4_wvalid            = s_noc_axi4_wvalid  [    62     ]  ;
    assign  s_noc_axi4_wready  [    62     ]= s_noc_62_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*62+:  7]= s_noc_62_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*62+:  2]= s_noc_62_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    62     ]= s_noc_62_axi4_bvalid              ;
    assign  s_noc_62_axi4_bready            = s_noc_axi4_bready  [    62     ]  ;
    assign  s_noc_62_axi4_arid              = s_noc_axi4_arid    [  7*62+:  7]  ;
    assign  s_noc_62_axi4_araddr            = s_noc_axi4_araddr  [ 44*62+: 44]  ;
    assign  s_noc_62_axi4_arlen             = s_noc_axi4_arlen   [  8*62+:  8]  ;
    assign  s_noc_62_axi4_arsize            = s_noc_axi4_arsize  [  3*62+:  3]  ;
    assign  s_noc_62_axi4_arburst           = s_noc_axi4_arburst [  2*62+:  2]  ;
    assign  s_noc_62_axi4_arlock            = s_noc_axi4_arlock  [    62     ]  ;
    assign  s_noc_62_axi4_arprot            = s_noc_axi4_arprot  [  3*62+:  3]  ;
    assign  s_noc_62_axi4_arqos             = s_noc_axi4_arqos   [  4*62+:  4]  ;
    assign  s_noc_62_axi4_aruser            = s_noc_axi4_aruser  [ 11*62+: 11]  ;
    assign  s_noc_62_axi4_arvalid           = s_noc_axi4_arvalid [    62     ]  ;
    assign  s_noc_axi4_arready [    62     ]= s_noc_62_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*62+:  7]= s_noc_62_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*62+:256]= s_noc_62_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*62+:  2]= s_noc_62_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    62     ]= s_noc_62_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*62+: 32]= s_noc_62_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    62     ]= s_noc_62_axi4_rvalid              ;
    assign  s_noc_62_axi4_rready            = s_noc_axi4_rready  [    62     ]  ;
    //noc63
    assign  s_noc_63_axi4_awid              = s_noc_axi4_awid    [  7*63+:  7]  ;
    assign  s_noc_63_axi4_awaddr            = s_noc_axi4_awaddr  [ 44*63+: 44]  ;
    assign  s_noc_63_axi4_awlen             = s_noc_axi4_awlen   [  8*63+:  8]  ;
    assign  s_noc_63_axi4_awsize            = s_noc_axi4_awsize  [  3*63+:  3]  ;
    assign  s_noc_63_axi4_awburst           = s_noc_axi4_awburst [  2*63+:  2]  ;
    assign  s_noc_63_axi4_awlock            = s_noc_axi4_awlock  [    63     ]  ;
    assign  s_noc_63_axi4_awprot            = s_noc_axi4_awprot  [  3*63+:  3]  ;
    assign  s_noc_63_axi4_awqos             = s_noc_axi4_awqos   [  4*63+:  4]  ;
    assign  s_noc_63_axi4_awuser            = s_noc_axi4_awuser  [ 11*63+: 11]  ;
    assign  s_noc_63_axi4_awvalid           = s_noc_axi4_awvalid [    63     ]  ;
    assign  s_noc_axi4_awready [    63     ]= s_noc_63_axi4_awready             ;
    assign  s_noc_63_axi4_wdata             = s_noc_axi4_wdata   [256*63+:256]  ;
    assign  s_noc_63_axi4_wstrb             = s_noc_axi4_wstrb   [ 32*63+: 32]  ;
    assign  s_noc_63_axi4_wlast             = s_noc_axi4_wlast   [    63     ]  ;
    assign  s_noc_63_axi4_wuser             = s_noc_axi4_wuser   [ 32*63+: 32]  ;
    assign  s_noc_63_axi4_wvalid            = s_noc_axi4_wvalid  [    63     ]  ;
    assign  s_noc_axi4_wready  [    63     ]= s_noc_63_axi4_wready              ;
    assign  s_noc_axi4_bid     [  7*63+:  7]= s_noc_63_axi4_bid                 ;
    assign  s_noc_axi4_bresp   [  2*63+:  2]= s_noc_63_axi4_bresp               ;
    assign  s_noc_axi4_bvalid  [    63     ]= s_noc_63_axi4_bvalid              ;
    assign  s_noc_63_axi4_bready            = s_noc_axi4_bready  [    63     ]  ;
    assign  s_noc_63_axi4_arid              = s_noc_axi4_arid    [  7*63+:  7]  ;
    assign  s_noc_63_axi4_araddr            = s_noc_axi4_araddr  [ 44*63+: 44]  ;
    assign  s_noc_63_axi4_arlen             = s_noc_axi4_arlen   [  8*63+:  8]  ;
    assign  s_noc_63_axi4_arsize            = s_noc_axi4_arsize  [  3*63+:  3]  ;
    assign  s_noc_63_axi4_arburst           = s_noc_axi4_arburst [  2*63+:  2]  ;
    assign  s_noc_63_axi4_arlock            = s_noc_axi4_arlock  [    63     ]  ;
    assign  s_noc_63_axi4_arprot            = s_noc_axi4_arprot  [  3*63+:  3]  ;
    assign  s_noc_63_axi4_arqos             = s_noc_axi4_arqos   [  4*63+:  4]  ;
    assign  s_noc_63_axi4_aruser            = s_noc_axi4_aruser  [ 11*63+: 11]  ;
    assign  s_noc_63_axi4_arvalid           = s_noc_axi4_arvalid [    63     ]  ;
    assign  s_noc_axi4_arready [    63     ]= s_noc_63_axi4_arready             ;
    assign  s_noc_axi4_rid     [  7*63+:  7]= s_noc_63_axi4_rid                 ;
    assign  s_noc_axi4_rdata   [256*63+:256]= s_noc_63_axi4_rdata               ;
    assign  s_noc_axi4_rresp   [  2*63+:  2]= s_noc_63_axi4_rresp               ;
    assign  s_noc_axi4_rlast   [    63     ]= s_noc_63_axi4_rlast               ;
    assign  s_noc_axi4_ruser   [ 32*63+: 32]= s_noc_63_axi4_ruser               ;
    assign  s_noc_axi4_rvalid  [    63     ]= s_noc_63_axi4_rvalid              ;
    assign  s_noc_63_axi4_rready            = s_noc_axi4_rready  [    63     ]  ;


endmodule