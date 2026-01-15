// =============================================================================
// File Name      : hbm2e_wrapper.v
// Module         : hbm2e_wrapper
// Function       : hbm2e_wrapper
// Type           : RTL
// -----------------------------------------------------------------------------
// Update History :
// -----------------------------------------------------------------------------
// Rev.Level  Date         Coded by         Contents
// 0.0.1      2025/05/30   zhang.wp         Create new
//
// =============================================================================
// End Revision
// =============================================================================
//
// =============================================================================
// RTL Header
// =============================================================================

module hbm2e_wrapper (
    // clk rst
    input                                   reset_n                             ,
    input                                   core_pll_refclk_clk                 , // top hbm ref clock, 100M
    input                                   uibpll_refclk_clk                   ,
    input                                   noc_clk_ctrl_refclk_clk             ,
    input                                   hbm_cattrip_virtual                 ,
    input   [  2:0]                         hbm_temp_virtual                    ,
    input                                   clk_100m                            ,
    input                                   test_resetn                         ,
    // output status
    output                                  hbm_cal_pass
) ;

    //--------------------------------------------------------------------------
    // Defination of Parameters
    //--------------------------------------------------------------------------
    localparam                              p_sim                               =0;
    //--------------------------------------------------------------------------
    // Defination of Internal Signals
    //--------------------------------------------------------------------------

    wire                                    s_hbm_only_reset_reset              ;
    wire                                    s_mst_aclk                          ;
    wire                                    s_mst_aresetn                       ;


    // wire  [  7*16-1:0]                      s_mst_axi4_awid                     ;
    // wire  [ 44*16-1:0]                      s_mst_axi4_awaddr                   ;
    // wire  [  8*16-1:0]                      s_mst_axi4_awlen                    ;
    // wire  [  3*16-1:0]                      s_mst_axi4_awsize                   ;
    // wire  [  2*16-1:0]                      s_mst_axi4_awburst                  ;
    // wire  [  1*16-1:0]                      s_mst_axi4_awlock                   ;
    // wire  [  3*16-1:0]                      s_mst_axi4_awprot                   ;
    // wire  [  4*16-1:0]                      s_mst_axi4_awqos                    ;
    // wire  [ 11*16-1:0]                      s_mst_axi4_awuser                   ;
    // wire  [  1*16-1:0]                      s_mst_axi4_awvalid                  ;
    // wire  [  1*16-1:0]                      s_mst_axi4_awready                  ;

    // wire  [256*16-1:0]                      s_mst_axi4_wdata                    ;
    // wire  [ 32*16-1:0]                      s_mst_axi4_wstrb                    ;
    // wire  [  1*16-1:0]                      s_mst_axi4_wlast                    ;
    // wire  [ 32*16-1:0]                      s_mst_axi4_wuser                    ;
    // wire  [  1*16-1:0]                      s_mst_axi4_wvalid                   ;
    // wire  [  1*16-1:0]                      s_mst_axi4_wready                   ;

    // wire  [  7*16-1:0]                      s_mst_axi4_bid                      ;
    // wire  [  2*16-1:0]                      s_mst_axi4_bresp                    ;
    // wire  [  1*16-1:0]                      s_mst_axi4_bvalid                   ;
    // wire  [  1*16-1:0]                      s_mst_axi4_bready                   ;

    // wire  [  7*16-1:0]                      s_mst_axi4_arid                     ;
    // wire  [ 44*16-1:0]                      s_mst_axi4_araddr                   ;
    // wire  [  8*16-1:0]                      s_mst_axi4_arlen                    ;
    // wire  [  3*16-1:0]                      s_mst_axi4_arsize                   ;
    // wire  [  2*16-1:0]                      s_mst_axi4_arburst                  ;
    // wire  [  1*16-1:0]                      s_mst_axi4_arlock                   ;
    // wire  [  3*16-1:0]                      s_mst_axi4_arprot                   ;
    // wire  [  4*16-1:0]                      s_mst_axi4_arqos                    ;
    // wire  [ 11*16-1:0]                      s_mst_axi4_aruser                   ;
    // wire  [  1*16-1:0]                      s_mst_axi4_arvalid                  ;
    // wire  [  1*16-1:0]                      s_mst_axi4_arready                  ;

    // wire  [  7*16-1:0]                      s_mst_axi4_rid                      ;
    // wire  [256*16-1:0]                      s_mst_axi4_rdata                    ;
    // wire  [  2*16-1:0]                      s_mst_axi4_rresp                    ;
    // wire  [  1*16-1:0]                      s_mst_axi4_rlast                    ;
    // wire  [ 32*16-1:0]                      s_mst_axi4_ruser                    ;
    // wire  [  1*16-1:0]                      s_mst_axi4_rvalid                   ;
    // wire  [  1*16-1:0]                      s_mst_axi4_rready                   ;
    // to noc
    wire    [3:0]                           S_AXI_0_awqos                       [63:0];
    wire    [43:0]                          S_AXI_0_araddr                      [63:0];
    wire    [ 3:0]                          S_AXI_0_arqos                       [63:0];
    wire    [10:0]                          S_AXI_0_aruser                      [63:0];
    wire    [31:0]                          S_AXI_0_ruser                       [63:0];
    wire    [ 1:0]                          S_AXI_0_arburst                     [63:0];
    wire    [31:0]                          S_AXI_0_wuser                       [63:0];
    wire    [10:0]                          S_AXI_0_awuser                      [63:0];
    wire    [ 3:0]                          S_AXI_0_arcache                     [63:0];
    wire    [ 6:0]                          S_AXI_0_arid                        [63:0];
    wire    [ 7:0]                          S_AXI_0_arlen                       [63:0];
    wire    [63:0]                          S_AXI_0_arlock                      ;
    wire    [ 2:0]                          S_AXI_0_arprot                      [63:0];
    wire    [63:0]                          S_AXI_0_arready                     ;
    wire    [ 2:0]                          S_AXI_0_arsize                      [63:0];
    wire    [63:0]                          S_AXI_0_arvalid                     ;
    wire    [43:0]                          S_AXI_0_awaddr                      [63:0];
    wire    [ 1:0]                          S_AXI_0_awburst                     [63:0];
    wire    [ 3:0]                          S_AXI_0_awcache                     [63:0];
    wire    [ 6:0]                          S_AXI_0_awid                        [63:0];
    wire    [ 7:0]                          S_AXI_0_awlen                       [63:0];
    wire    [63:0]                          S_AXI_0_awlock                      ;
    wire    [ 2:0]                          S_AXI_0_awprot                      [63:0];
    wire    [63:0]                          S_AXI_0_awready                     ;
    wire    [ 2:0]                          S_AXI_0_awsize                      [63:0];
    wire    [63:0]                          S_AXI_0_awvalid                     ;
    wire    [ 6:0]                          S_AXI_0_bid                         [63:0];
    wire    [63:0]                          S_AXI_0_bready                      ;
    wire    [ 1:0]                          S_AXI_0_bresp                       [63:0];
    wire    [63:0]                          S_AXI_0_bvalid                      ;
    wire    [255:0]                         S_AXI_0_rdata                       [63:0];
    wire    [ 6:0]                          S_AXI_0_rid                         [63:0];
    wire    [63:0]                          S_AXI_0_rlast                       ;
    wire    [63:0]                          S_AXI_0_rready                      ;
    wire    [ 1:0]                          S_AXI_0_rresp                       [63:0];
    wire    [63:0]                          S_AXI_0_rvalid                      ;
    wire    [255:0]                         S_AXI_0_wdata                       [63:0];
    wire    [63:0]                          S_AXI_0_wlast                       ;
    wire    [63:0]                          S_AXI_0_wready                      ;
    wire    [31:0]                          S_AXI_0_wstrb                       [63:0];
    wire    [63:0]                          S_AXI_0_wvalid                      ;

    // axi wr
    // wire                                    axi4_wclk                           ,
    // wire                                    axi4_wclk_reset_n                   ,
    // wire                                    noc_ref_clk                         ,
    // wire                                    noc_ref_rstn                        ,

    wire    [ 63:0]                         axi4_awaddr                         [3:0];
    wire    [  7:0]                         axi4_awlen                          [3:0];
    wire    [  2:0]                         axi4_awsize                         [3:0];
    wire    [  1:0]                         axi4_awburst                        [3:0];
    wire    [  3:0]                         axi4_awvalid                        ;
    wire    [  3:0]                         axi4_awready                        ;
    wire    [1023:0]                        axi4_wdata                          [3:0];
    wire    [127:0]                         axi4_wstrb                          [3:0];
    wire    [  3:0]                         axi4_wlast                          ;
    wire    [127:0]                         axi4_wuser                          [3:0];
    wire    [  3:0]                         axi4_wvalid                         ;
    wire    [  3:0]                         axi4_wready                         ;
    wire    [  1:0]                         axi4_bresp                          [3:0];
    wire    [ 3:0]                          axi4_bvalid                         ;
    wire    [ 3:0]                          axi4_bready                         ;

    // wire                                    axi4_rclk                           ;
    // wire                                    axi4_rclk_reset_n                   ;

    wire    [ 63:0]                         axi4_araddr                         [3:0];
    wire    [  7:0]                         axi4_arlen                          [3:0];
    wire    [  2:0]                         axi4_arsize                         [3:0];
    wire    [  1:0]                         axi4_arburst                        [3:0];
    wire    [  3:0]                         axi4_arvalid                        ;
    wire    [  3:0]                         axi4_arready                        ;
    wire    [1023:0]                        axi4_rdata                          [3:0];
    wire    [  1:0]                         axi4_rresp                          [3:0];
    wire    [  3:0]                         axi4_rlast                          ;
    wire    [127:0]                         axi4_ruser                          [3:0];
    wire    [3:0]                           axi4_rvalid                         ;
    wire    [3:0]                           axi4_rready                         ;

    assign hbm_cal_pass = u_hbm_2e.hbm_fp_0.local_cal_success ;

    reg     [31:0]                          r_test_rst                          ;
    reg     [31:0]                          r_test_start                        ;
    wire                                    s_test_rst                          ;/*synthesis noprune*/
    wire                                    s_test_start                        ;/*synthesis noprune*/
    reg     [2:0]                           r_test_err                          = 3'b0;/*synthesis noprune*/
    reg     [2:0]                           r_test_end                          = 3'b0;/*synthesis noprune*/

    wire    [2:0]                           s_test_err                          ;
    wire    [2:0]                           s_test_end                          ;

    reg     [2:0]                           r_test_start_rr                     ;

// ======================================== ===============================
// RTL Body
// =============================================================================


    assign  s_test_rst                      =~r_test_rst[31]                    ;
    assign  s_test_start                    = ~r_test_start[31] &   r_test_start[30]               ;
    always @( posedge  clk_100m or negedge test_resetn ) begin
        if ( test_resetn == 1'b0  ) begin
            r_test_rst <= 32'h0;
        end else begin
            r_test_rst <= {r_test_rst[30:0],hbm_cal_pass & s_mst_aresetn };
        end
    end

    always @( posedge  clk_100m or negedge test_resetn  ) begin
        if ( test_resetn == 1'b0  ) begin
            r_test_start <= 32'h0;
        end else begin
            r_test_start <= {r_test_start[30:0],r_test_rst[31]};
        end
    end

    always@( posedge clk_100m ) begin
        r_test_err <= s_test_err ;
        r_test_end <= s_test_end ;
    end
    wire    [3:0]                           s_test_case_stop                         ;
    wire    [3:0]                           s_test_case_start                        ;
    wire    [3:0]                           s_test_write_en                     ;
    wire    [3:0]                           s_test_read_en                      ;
    generate
        if ( p_sim == 0 ) begin

            // vio u0 (
            //     .source     (s_test_case_stop),     //  output,  width = 4,    sources.source
            //     .source_clk (s_mst_aclk)  //   input,  width = 1, source_clk.clk
            // );

            vio u1 (
                .source     (s_test_case_start),     //  output,  width = 4,    sources.source
                .source_clk (s_mst_aclk)  //   input,  width = 1, source_clk.clk
            );

            vio u2 (
                .source     (s_test_write_en),     //  output,  width = 4,    sources.source
                .source_clk (s_mst_aclk)  //   input,  width = 1, source_clk.clk
            );

            vio u3 (
                .source     (s_test_read_en),     //  output,  width = 4,    sources.source
                .source_clk (s_mst_aclk)  //   input,  width = 1, source_clk.clk
            );
        end else begin
            assign  s_test_case_stop    = 4'b0000;
            assign  s_test_case_start   = {4{r_test_start}};

            assign  s_test_write_en     = 4'b1111;
            assign  s_test_read_en      = 4'b1111;
        end
    endgenerate


    // always @( posedge  clk_100m or negedge test_resetn ) begin
    //     if ( test_resetn == 1'b0 ) begin
    //         r_test_start_rr <= 3'b0;
    //     end else begin
    //         r_test_start_rr[0] <= s_test_start | ~r_test_end[0] & s_test_end[0] ;
    //         r_test_start_rr[1] <= s_test_start | ~r_test_end[1] & s_test_end[1] ;
    //         r_test_start_rr[2] <= s_test_start | ~r_test_end[2] & s_test_end[2] ;
    //     end
    // end

    // mem_test
    // MEM_TEST #(
    //     .P_1Ms_CNT                      ( 32'd200000                                        ), // 1 ms counter
    //     .P_AXI_MST_ID                   ( 0                                                 ), // AXI id parameter
    //     .P_DATA_WIDTH                   ( 16'd1024                                          ), // AXI bus data width (min: 32)
    //     .P_ID_WIDTH                     ( 16'd5                                             ), // AXI bus ID width
    //     .P_MEM_SIZE                     ( 16'd1024*1                                        ), // Memory size (M Byte)
    //     .P_ADDR_UNIT                    ( 8'd8                                              ), // Bit number of one address
    //     .P_AXI_AWLEN                    ( 9'd32                                             )  // length
    // ) u0_MEM_TEST (
    //     // input signals
    //     .REG_CLK                        ( clk_100m                                          ), // (i)
    //     .SYS_RST                        ( s_test_rst                                        ), // (i)
    //     // Register interface
    //     .REG_TST_DATA                   ( 32'h0                                             ), // (i) Memory test first data
    //     .REG_TST_ADDR                   ( 32'h0                                             ), // (i) Memory test start address
    //     .REG_TST_MODE                   ( 4'b0001                                           ), // (i) Memory test pattern
    //     .REG_TST_STR                    ( r_test_start_rr[0]                                ), // (i) Test start
    //     .REG_TST_ERR                    ( s_test_err[0]                                     ), // (o) Test error
    //     .REG_TST_END                    ( s_test_end[0]                                     ), // (o) Test end
    //     .REG_ERR_ADDR                   (                                                   ), // (o) Error address
    //     .REG_ERR_WDAT                   (                                                   ), // (o) Error write data
    //     .REG_ERR_RDAT                   (                                                   ), // (o) Error read data
    //     .REG_TST_ING                    (                                                   ), // (o) Testing
    //     // MIG signals
    //     .AXI_CLK                        ( s_mst_aclk                                        ), // (i)
    //     .AXI_AWID                       (                                                   ), // (i) Write Address Channel Transaction ID
    //     .AXI_AWADDR                     ( axi4_awaddr           [0]                         ), // (i) Write Address Channel Address
    //     .AXI_AWLEN                      ( axi4_awlen            [0]                         ), // (i) Write Address Channel Burst Length Code
    //     .AXI_AWSIZE                     ( axi4_awsize           [0]                         ), // (i) Write Address Channel Transfer Size Code
    //     .AXI_AWBURST                    ( axi4_awburst          [0]                         ), // (i) Write Address Channel Burst Type
    //     .AXI_AWLOCK                     (                                                   ), // (i) Write Address Channel Atomic Access Type
    //     .AXI_AWCACHE                    (                                                   ), // (i) Write Address Channel Cache Characteristics
    //     .AXI_AWPROT                     (                                                   ), // (i) Write Address Channel Protection Bits
    //     .AXI_AWQOS                      (                                                   ), // (i) Write Address Channel Quality of Service
    //     .AXI_AWVALID                    ( axi4_awvalid          [0]                         ), // (i) Write Address Channel Valid
    //     .AXI_AWREADY                    ( axi4_awready          [0]                         ), // (o) Write Address Channel Ready
    //     .AXI_WDATA                      ( axi4_wdata            [0]                         ), // (i) Write Data Channel Data
    //     .AXI_WSTRB                      ( axi4_wstrb            [0]                         ), // (i) Write Data Channel Data Byte Strobes
    //     .AXI_WLAST                      ( axi4_wlast            [0]                         ), // (i) Write Data Channel Last Data Beat
    //     .AXI_WUSER                      ( axi4_wuser            [0]                         ),
    //     .AXI_WVALID                     ( axi4_wvalid           [0]                         ), // (i) Write Data Channel Valid
    //     .AXI_WREADY                     ( axi4_wready           [0]                         ), // (o) Write Data Channel Ready
    //     .AXI_BID                        (                                                   ), // (o) Write Response Channel Transaction ID
    //     .AXI_BRESP                      ( axi4_bresp            [0]                         ), // (o) Write Response Channel Response Code
    //     .AXI_BVALID                     ( axi4_bvalid           [0]                         ), // (o) Write Response Channel Valid
    //     .AXI_BREADY                     ( axi4_bready           [0]                         ), // (i) Write Response Channel Ready
    //     .AXI_ARID                       (                                                   ), // (i) Read Address Channel Transaction ID
    //     .AXI_ARADDR                     ( axi4_araddr           [0]                         ), // (i) Read Address Channel Address
    //     .AXI_ARLEN                      ( axi4_arlen            [0]                         ), // (i) Read Address Channel Burst Length Code
    //     .AXI_ARSIZE                     ( axi4_arsize           [0]                         ), // (i) Read Address Channel Transfer Size Code
    //     .AXI_ARBURST                    ( axi4_arburst          [0]                         ), // (i) Read Address Channel Burst Type
    //     .AXI_ARLOCK                     (                                                   ), // (i) Read Address Channel Atomic Access Type
    //     .AXI_ARCACHE                    (                                                   ), // (i) Read Address Channel Cache Characteristics
    //     .AXI_ARPROT                     (                                                   ), // (i) Read Address Channel Protection Bits
    //     .AXI_ARQOS                      (                                                   ), // (i) Read Address Channel Quality of Service
    //     .AXI_ARVALID                    ( axi4_arvalid          [0]                         ), // (i) Read Address Channel Valid
    //     .AXI_ARREADY                    ( axi4_arready          [0]                         ), // (o) Read Address Channel Ready
    //     .AXI_RID                        (                                                   ), // (o) Read Data Channel Transaction ID
    //     .AXI_RDATA                      ( axi4_rdata            [0]                         ), // (o) Read Data Channel Data
    //     .AXI_RRESP                      (                                                   ), // (o) Read Data Channel Response Code
    //     .AXI_RLAST                      ( axi4_rlast            [0]                         ), // (o) Read Data Channel Last Data Beat
    //     .AXI_RUSER                      ( axi4_ruser            [0]                         ),
    //     .AXI_RVALID                     ( axi4_rvalid           [0]                         ), // (o) Read Data Channel Valid
    //     .AXI_RREADY                     ( axi4_rready           [0]                         )  // (i) Read Data Channel Ready
    // ) ;

    dma_wr_back #(
        .p_data_w                           ( 1024                              ),
        .p_data_l                           ( 64                                ),
        .p_addr_ba                          ( 2'b00                             ))
    u_dma_wr_back_0 (
        // rx clk rst
        .eth_rx_clk                         ( s_mst_aclk                        ),
        .eth_rx_rst                         (~s_test_case_start     [0]         ),

        .test_write_en                      ( s_test_write_en       [0]         ) ,
        .test_read_en                       ( s_test_read_en        [0]         ) ,

        .axi4_awaddr                        ( axi4_awaddr           [0]         ),
        .axi4_awlen                         ( axi4_awlen            [0]         ),
        .axi4_awsize                        ( axi4_awsize           [0]         ),
        .axi4_awburst                       ( axi4_awburst          [0]         ),
        .axi4_awvalid                       ( axi4_awvalid          [0]         ),
        .axi4_awready                       ( axi4_awready          [0]         ),
        .axi4_wdata                         ( axi4_wdata            [0]         ),
        .axi4_wstrb                         ( axi4_wstrb            [0]         ),
        .axi4_wlast                         ( axi4_wlast            [0]         ),
        .axi4_wuser                         ( axi4_wuser            [0]        ),
        .axi4_wvalid                        ( axi4_wvalid           [0]         ),
        .axi4_wready                        ( axi4_wready           [0]         ),
        .axi4_bresp                         ( axi4_bresp            [0]         ),
        .axi4_bvalid                        ( axi4_bvalid           [0]         ),
        .axi4_bready                        ( axi4_bready           [0]         ),

        .axi4_araddr                        ( axi4_araddr           [0]         ),
        .axi4_arlen                         ( axi4_arlen            [0]         ),
        .axi4_arsize                        ( axi4_arsize           [0]         ),
        .axi4_arburst                       ( axi4_arburst          [0]         ),
        .axi4_arvalid                       ( axi4_arvalid          [0]         ),
        .axi4_arready                       ( axi4_arready          [0]         ),
        .axi4_rdata                         ( axi4_rdata            [0]         ),
        .axi4_rresp                         ( axi4_rresp            [0]         ),
        .axi4_rlast                         ( axi4_rlast            [0]         ),
        .axi4_ruser                         ( axi4_ruser            [0]         ),
        .axi4_rvalid                        ( axi4_rvalid           [0]         ),
        .axi4_rready                        ( axi4_rready           [0]         )

    ) ;
    // mem_chk #(
	//     .P_MC_CNT_INIT	                    (/*34'h0_4000_0000*/34'h1_0000_00                    ),	// P_MC_CNT_INIT   = 4_0000_0000 test 16GB			P_MC_CNT_INIT   = 2_0000_0000 test 8GB
	//     .MEM_AXI_BASEADR	                (/*34'h0_0000_0000*/34'h0_0000_00                    ),	// MEM_AXI_BASEADR = 0_0000_0000 base address 0GB	MEM_AXI_BASEADR = 2_0000_0000 base address 8GB
	//     .P_ADR_WIDTH		                (34                                 ),	// addr width
	//     .P_DAT_WIDTH		                (1024                               )
	// ) u_mem_chk0(
    //     .RST						        ( s_test_rst                        ),	// (i)	async. reset (high active)
    //     .CLK						        ( s_mst_aclk                        ),	// (i)	clock
    //     // AXI4 Master
    //     .AXIM_AWID                          (                                   ),// (o)	Write Address Ports Write address ID
    //     .AXIM_AWADDR                        ( axi4_awaddr           [0]         ),// (o)	Write Address Ports Write address
    //     .AXIM_AWREGION                      (                                   ),// (o)	Write Address Ports Region identifier
    //     .AXIM_AWLEN                         ( axi4_awlen            [0]         ),// (o)	Write Address Ports Burst length
    //     .AXIM_AWSIZE                        ( axi4_awsize           [0]         ),// (o)	Write Address Ports Burst size
    //     .AXIM_AWBURST                       ( axi4_awburst          [0]         ),// (o)	Write Address Ports Burst type
    //     .AXIM_AWLOCK                        (                                   ),// (o)	Write Address Ports Lock type
    //     .AXIM_AWCACHE                       (                                   ),// (o)	Write Address Ports Cache type
    //     .AXIM_AWPROT                        (                                   ),// (o)	Write Address Ports Protection type
    //     .AXIM_AWQOS                         (                                   ),// (o)	Write Address Ports QoS identifier
    //     .AXIM_AWVALID                       ( axi4_awvalid          [0]         ),// (o)	Write Address Ports Write address valid
    //     .AXIM_AWREADY                       ( axi4_awready          [0]         ),// (i)	Write Address Ports Write address ready
    //     .AXIM_WDATA                         ( axi4_wdata            [0]         ),// (o)	Write Data Ports Write data
    //     .AXIM_WSTRB                         ( axi4_wstrb            [0]         ),// (o)	Write Data Ports Write strobes
    //     .AXIM_WLAST                         ( axi4_wlast            [0]         ),// (o)	Write Data Ports Write last
    //     .AXIM_WVALID                        ( axi4_wvalid           [0]         ),// (o)	Write Data Ports Write valid
    //     .AXIM_WREADY                        ( axi4_wready           [0]         ),// (i)	Write Data Ports Write ready
    //     .AXIM_BID                           (                                   ),// (i)	Write Response Ports Response ID
    //     .AXIM_BRESP                         (                                   ),// (i)	Write Response Ports Write response
    //     .AXIM_BVALID                        ( axi4_bvalid           [0]         ),// (i)	Write Response Ports Write response valid
    //     .AXIM_BREADY                        ( axi4_bready           [0]         ),// (o)	Write Response Ports Response ready
    //     .AXIM_ARID                          (                                   ),// (o)	Read Address Ports Read address ID
    //     .AXIM_ARADDR                        ( axi4_araddr           [0]         ),// (o)	Read Address Ports Read address
    //     .AXIM_ARREGION                      (                                   ),// (o)	Read Address Ports Region identifier
    //     .AXIM_ARLEN                         ( axi4_arlen            [0]         ),// (o)	Read Address Ports Burst length
    //     .AXIM_ARSIZE                        ( axi4_arsize           [0]         ),// (o)	Read Address Ports Burst size
    //     .AXIM_ARBURST                       ( axi4_arburst          [0]         ),// (o)	Read Address Ports Burst type
    //     .AXIM_ARLOCK                        (                                   ),// (o)	Read Address Ports Lock type
    //     .AXIM_ARCACHE                       (                                   ),// (o)	Read Address Ports Cache type
    //     .AXIM_ARPROT                        (                                   ),// (o)	Read Address Ports Protection type
    //     .AXIM_ARQOS                         (                                   ),// (o)	Read Address Ports QoS identifier
    //     .AXIM_ARVALID                       ( axi4_arvalid          [0]         ),// (o)	Read Address Ports Read address valid
    //     .AXIM_ARREADY                       ( axi4_arready          [0]         ),// (i)	Read Address Ports Read address ready
    //     .AXIM_RID                           (                                   ),// (i)	Read Data Ports Read ID tag
    //     .AXIM_RDATA                         ( axi4_rdata            [0]         ),// (i)	Read Data Ports Read data
    //     .AXIM_RRESP                         ( axi4_rresp            [0]         ),// (i)	Read Data Ports Read response
    //     .AXIM_RLAST                         ( axi4_rlast            [0]         ),// (i)	Read Data Ports Read last
    //     .AXIM_RVALID                        ( axi4_rvalid           [0]         ),// (i)	Read Data Ports Read valid
    //     .AXIM_RREADY                        ( axi4_rready           [0]         ),// (o)	Read Data Ports Read ready

    //     .REG_TEST_PTN                       (                                   ),// (i) test pattern
    //     .REG_TEST_START                     ( s_test_case_start     [0]         ),// (i) test start
    //     .REG_TEST_STOP                      ( s_test_case_stop      [0]         ),// (i) test stop
    //     .REG_TEST_ERR                       (                                   ),// (o) error
    //     .REG_TEST_TESTING                   (                                   ),// (o) testing
    //     .REG_EXP_DATA                       (                                   ),// (o) expected data
    //     .REG_ERR_DATA                       (                                   ) // (o) error data
    // ) ;
    // mem_test
    // MEM_TEST #(
    //     .P_1Ms_CNT                      ( 32'd200000                                        ), // 1 ms counter
    //     .P_AXI_MST_ID                   ( 0                                                 ), // AXI id parameter
    //     .P_DATA_WIDTH                   ( 16'd1024                                          ), // AXI bus data width (min: 32)
    //     .P_ID_WIDTH                     ( 16'd5                                             ), // AXI bus ID width
    //     .P_MEM_SIZE                     ( 16'd1024*2                                        ), // Memory size (M Byte)
    //     .P_ADDR_UNIT                    ( 8'd8                                              ), // Bit number of one address
    //     .P_AXI_AWLEN                    ( 9'd32                                             )  // length
    // ) u1_MEM_TEST (
    //     // input signals
    //     .REG_CLK                        ( clk_100m                                          ), // (i)
    //     .SYS_RST                        ( s_test_rst                                        ), // (i)
    //     // Register interface
    //     .REG_TST_DATA                   ( 32'h0                                             ), // (i) Memory test first data
    //     .REG_TST_ADDR                   ( 32'h1_1000_0                                      ), // (i) Memory test start address
    //     .REG_TST_MODE                   ( 4'b0001                                           ), // (i) Memory test pattern
    //     .REG_TST_STR                    ( r_test_start_rr[1]                                ), // (i) Test start
    //     .REG_TST_ERR                    ( s_test_err[1]                                        ), // (o) Test error
    //     .REG_TST_END                    ( s_test_end[1]                                        ), // (o) Test end
    //     .REG_ERR_ADDR                   (                                                   ), // (o) Error address
    //     .REG_ERR_WDAT                   (                                                   ), // (o) Error write data
    //     .REG_ERR_RDAT                   (                                                   ), // (o) Error read data
    //     .REG_TST_ING                    (                                                   ), // (o) Testing
    //     // MIG signals
    //     .AXI_CLK                        ( s_mst_aclk                                        ), // (i)
    //     .AXI_AWID                       (                                                   ), // (i) Write Address Channel Transaction ID
    //     .AXI_AWADDR                     ( axi4_awaddr           [1]                         ), // (i) Write Address Channel Address
    //     .AXI_AWLEN                      ( axi4_awlen            [1]                         ), // (i) Write Address Channel Burst Length Code
    //     .AXI_AWSIZE                     ( axi4_awsize           [1]                         ), // (i) Write Address Channel Transfer Size Code
    //     .AXI_AWBURST                    ( axi4_awburst          [1]                         ), // (i) Write Address Channel Burst Type
    //     .AXI_AWLOCK                     (                                                   ), // (i) Write Address Channel Atomic Access Type
    //     .AXI_AWCACHE                    (                                                   ), // (i) Write Address Channel Cache Characteristics
    //     .AXI_AWPROT                     (                                                   ), // (i) Write Address Channel Protection Bits
    //     .AXI_AWQOS                      (                                                   ), // (i) Write Address Channel Quality of Service
    //     .AXI_AWVALID                    ( axi4_awvalid          [1]                         ), // (i) Write Address Channel Valid
    //     .AXI_AWREADY                    ( axi4_awready          [1]                         ), // (o) Write Address Channel Ready
    //     .AXI_WDATA                      ( axi4_wdata            [1]                         ), // (i) Write Data Channel Data
    //     .AXI_WSTRB                      ( axi4_wstrb            [1]                         ), // (i) Write Data Channel Data Byte Strobes
    //     .AXI_WLAST                      ( axi4_wlast            [1]                         ), // (i) Write Data Channel Last Data Beat
    //     .AXI_WUSER                      ( axi4_wuser            [1]                         ),
    //     .AXI_WVALID                     ( axi4_wvalid           [1]                         ), // (i) Write Data Channel Valid
    //     .AXI_WREADY                     ( axi4_wready           [1]                         ), // (o) Write Data Channel Ready
    //     .AXI_BID                        (                                                   ), // (o) Write Response Channel Transaction ID
    //     .AXI_BRESP                      ( axi4_bresp            [1]                         ), // (o) Write Response Channel Response Code
    //     .AXI_BVALID                     ( axi4_bvalid           [1]                         ), // (o) Write Response Channel Valid
    //     .AXI_BREADY                     ( axi4_bready           [1]                         ), // (i) Write Response Channel Ready
    //     .AXI_ARID                       (                                                   ), // (i) Read Address Channel Transaction ID
    //     .AXI_ARADDR                     ( axi4_araddr           [1]                         ), // (i) Read Address Channel Address
    //     .AXI_ARLEN                      ( axi4_arlen            [1]                         ), // (i) Read Address Channel Burst Length Code
    //     .AXI_ARSIZE                     ( axi4_arsize           [1]                         ), // (i) Read Address Channel Transfer Size Code
    //     .AXI_ARBURST                    ( axi4_arburst          [1]                         ), // (i) Read Address Channel Burst Type
    //     .AXI_ARLOCK                     (                                                   ), // (i) Read Address Channel Atomic Access Type
    //     .AXI_ARCACHE                    (                                                   ), // (i) Read Address Channel Cache Characteristics
    //     .AXI_ARPROT                     (                                                   ), // (i) Read Address Channel Protection Bits
    //     .AXI_ARQOS                      (                                                   ), // (i) Read Address Channel Quality of Service
    //     .AXI_ARVALID                    ( axi4_arvalid          [1]                         ), // (i) Read Address Channel Valid
    //     .AXI_ARREADY                    ( axi4_arready          [1]                         ), // (o) Read Address Channel Ready
    //     .AXI_RID                        (                                                   ), // (o) Read Data Channel Transaction ID
    //     .AXI_RDATA                      ( axi4_rdata            [1]                         ), // (o) Read Data Channel Data
    //     .AXI_RRESP                      (                                                   ), // (o) Read Data Channel Response Code
    //     .AXI_RLAST                      ( axi4_rlast            [1]                         ), // (o) Read Data Channel Last Data Beat
    //     .AXI_RUSER                      ( axi4_ruser            [1]                         ),
    //     .AXI_RVALID                     ( axi4_rvalid           [1]                         ), // (o) Read Data Channel Valid
    //     .AXI_RREADY                     ( axi4_rready           [1]                         )  // (i) Read Data Channel Ready
    // ) ;
    dma_wr_back #(
        .p_data_w                           ( 1024                              ),
        .p_data_l                           ( 64                                ),
        .p_addr_ba                          ( 2'b01                             ))
    u_dma_wr_back_1 (
        // rx clk rst
        .eth_rx_clk                         ( s_mst_aclk                        ),
        .eth_rx_rst                         (~s_test_case_start     [1]         ),

        .test_write_en                      ( s_test_write_en       [1]         ) ,
        .test_read_en                       ( s_test_read_en        [1]         ) ,

        .axi4_awaddr                        ( axi4_awaddr           [1]         ),
        .axi4_awlen                         ( axi4_awlen            [1]         ),
        .axi4_awsize                        ( axi4_awsize           [1]         ),
        .axi4_awburst                       ( axi4_awburst          [1]         ),
        .axi4_awvalid                       ( axi4_awvalid          [1]         ),
        .axi4_awready                       ( axi4_awready          [1]         ),
        .axi4_wdata                         ( axi4_wdata            [1]         ),
        .axi4_wstrb                         ( axi4_wstrb            [1]         ),
        .axi4_wlast                         ( axi4_wlast            [1]         ),
        .axi4_wuser                         ( axi4_wuser            [1]        ),
        .axi4_wvalid                        ( axi4_wvalid           [1]         ),
        .axi4_wready                        ( axi4_wready           [1]         ),
        .axi4_bresp                         ( axi4_bresp            [1]         ),
        .axi4_bvalid                        ( axi4_bvalid           [1]         ),
        .axi4_bready                        ( axi4_bready           [1]         ),

        .axi4_araddr                        ( axi4_araddr           [1]         ),
        .axi4_arlen                         ( axi4_arlen            [1]         ),
        .axi4_arsize                        ( axi4_arsize           [1]         ),
        .axi4_arburst                       ( axi4_arburst          [1]         ),
        .axi4_arvalid                       ( axi4_arvalid          [1]         ),
        .axi4_arready                       ( axi4_arready          [1]         ),
        .axi4_rdata                         ( axi4_rdata            [1]         ),
        .axi4_rresp                         ( axi4_rresp            [1]         ),
        .axi4_rlast                         ( axi4_rlast            [1]         ),
        .axi4_ruser                         ( axi4_ruser            [1]         ),
        .axi4_rvalid                        ( axi4_rvalid           [1]         ),
        .axi4_rready                        ( axi4_rready           [1]         )

    ) ;
    // mem_chk #(
	//     .P_MC_CNT_INIT	                    (/*34'h0_4000_0000*//*34'h0_4000_0000*/34'h1_0000_00                   ),	// P_MC_CNT_INIT   = 4_0000_0000 test 16GB			P_MC_CNT_INIT   = 2_0000_0000 test 8GB
	//     .MEM_AXI_BASEADR	                (/*34'h0_0000_0000*//*34'h0_4000_0000*/34'h1_0000_00                   ),	// MEM_AXI_BASEADR = 0_0000_0000 base address 0GB	MEM_AXI_BASEADR = 2_0000_0000 base address 8GB
	//     .P_ADR_WIDTH		                (34                                 ),	// addr width
	//     .P_DAT_WIDTH		                (1024                               )
	// ) u_mem_chk1(
    //     .RST						        ( s_test_rst                        ),	// (i)	async. reset (high active)
    //     .CLK						        ( s_mst_aclk                        ),	// (i)	clock
    //     // AXI4 Master
    //     .AXIM_AWID                          (                                   ),// (o)	Write Address Ports Write address ID
    //     .AXIM_AWADDR                        ( axi4_awaddr           [1]         ),// (o)	Write Address Ports Write address
    //     .AXIM_AWREGION                      (                                   ),// (o)	Write Address Ports Region identifier
    //     .AXIM_AWLEN                         ( axi4_awlen            [1]         ),// (o)	Write Address Ports Burst length
    //     .AXIM_AWSIZE                        ( axi4_awsize           [1]         ),// (o)	Write Address Ports Burst size
    //     .AXIM_AWBURST                       ( axi4_awburst          [1]         ),// (o)	Write Address Ports Burst type
    //     .AXIM_AWLOCK                        (                                   ),// (o)	Write Address Ports Lock type
    //     .AXIM_AWCACHE                       (                                   ),// (o)	Write Address Ports Cache type
    //     .AXIM_AWPROT                        (                                   ),// (o)	Write Address Ports Protection type
    //     .AXIM_AWQOS                         (                                   ),// (o)	Write Address Ports QoS identifier
    //     .AXIM_AWVALID                       ( axi4_awvalid          [1]         ),// (o)	Write Address Ports Write address valid
    //     .AXIM_AWREADY                       ( axi4_awready          [1]         ),// (i)	Write Address Ports Write address ready
    //     .AXIM_WDATA                         ( axi4_wdata            [1]         ),// (o)	Write Data Ports Write data
    //     .AXIM_WSTRB                         ( axi4_wstrb            [1]         ),// (o)	Write Data Ports Write strobes
    //     .AXIM_WLAST                         ( axi4_wlast            [1]         ),// (o)	Write Data Ports Write last
    //     .AXIM_WVALID                        ( axi4_wvalid           [1]         ),// (o)	Write Data Ports Write valid
    //     .AXIM_WREADY                        ( axi4_wready           [1]         ),// (i)	Write Data Ports Write ready
    //     .AXIM_BID                           (                                   ),// (i)	Write Response Ports Response ID
    //     .AXIM_BRESP                         (                                   ),// (i)	Write Response Ports Write response
    //     .AXIM_BVALID                        ( axi4_bvalid           [1]         ),// (i)	Write Response Ports Write response valid
    //     .AXIM_BREADY                        ( axi4_bready           [1]         ),// (o)	Write Response Ports Response ready
    //     .AXIM_ARID                          (                                   ),// (o)	Read Address Ports Read address ID
    //     .AXIM_ARADDR                        ( axi4_araddr           [1]         ),// (o)	Read Address Ports Read address
    //     .AXIM_ARREGION                      (                                   ),// (o)	Read Address Ports Region identifier
    //     .AXIM_ARLEN                         ( axi4_arlen            [1]         ),// (o)	Read Address Ports Burst length
    //     .AXIM_ARSIZE                        ( axi4_arsize           [1]         ),// (o)	Read Address Ports Burst size
    //     .AXIM_ARBURST                       ( axi4_arburst          [1]         ),// (o)	Read Address Ports Burst type
    //     .AXIM_ARLOCK                        (                                   ),// (o)	Read Address Ports Lock type
    //     .AXIM_ARCACHE                       (                                   ),// (o)	Read Address Ports Cache type
    //     .AXIM_ARPROT                        (                                   ),// (o)	Read Address Ports Protection type
    //     .AXIM_ARQOS                         (                                   ),// (o)	Read Address Ports QoS identifier
    //     .AXIM_ARVALID                       ( axi4_arvalid          [1]         ),// (o)	Read Address Ports Read address valid
    //     .AXIM_ARREADY                       ( axi4_arready          [1]         ),// (i)	Read Address Ports Read address ready
    //     .AXIM_RID                           (                                   ),// (i)	Read Data Ports Read ID tag
    //     .AXIM_RDATA                         ( axi4_rdata            [1]         ),// (i)	Read Data Ports Read data
    //     .AXIM_RRESP                         ( axi4_rresp            [1]         ),// (i)	Read Data Ports Read response
    //     .AXIM_RLAST                         ( axi4_rlast            [1]         ),// (i)	Read Data Ports Read last
    //     .AXIM_RVALID                        ( axi4_rvalid           [1]         ),// (i)	Read Data Ports Read valid
    //     .AXIM_RREADY                        ( axi4_rready           [1]         ),// (o)	Read Data Ports Read ready

    //     .REG_TEST_PTN                       (                                   ),// (i) test pattern
    //     .REG_TEST_START                     ( s_test_case_start[1]                      ),// (i) test start
    //     .REG_TEST_STOP                      ( s_test_case_stop[1]                              ),// (i) test stop
    //     .REG_TEST_ERR                       (                                   ),// (o) error
    //     .REG_TEST_TESTING                   (                                   ),// (o) testing
    //     .REG_EXP_DATA                       (                                   ),// (o) expected data
    //     .REG_ERR_DATA                       (                                   ) // (o) error data
    // ) ;
    // mem_test
    // MEM_TEST #(
    //     .P_1Ms_CNT                      ( 32'd200000                                        ), // 1 ms counter
    //     .P_AXI_MST_ID                   ( 0                                                 ), // AXI id parameter
    //     .P_DATA_WIDTH                   ( 16'd1024                                          ), // AXI bus data width (min: 32)
    //     .P_ID_WIDTH                     ( 16'd5                                             ), // AXI bus ID width
    //     .P_MEM_SIZE                     ( 16'd1024*3                                        ), // Memory size (M Byte)
    //     .P_ADDR_UNIT                    ( 8'd8                                              ), // Bit number of one address
    //     .P_AXI_AWLEN                    ( 9'd32                                             )  // length
    // ) u2_MEM_TEST (
    //     // input signals
    //     .REG_CLK                        ( clk_100m                                          ), // (i)
    //     .SYS_RST                        ( s_test_rst                                        ), // (i)
    //     // Register interface
    //     .REG_TST_DATA                   ( 32'h0                                             ), // (i) Memory test first data
    //     .REG_TST_ADDR                   ( 32'h2_3000_0                                      ), // (i) Memory test start address
    //     .REG_TST_MODE                   ( 4'b0001                                           ), // (i) Memory test pattern
    //     .REG_TST_STR                    ( r_test_start_rr[2]                                      ), // (i) Test start
    //     .REG_TST_ERR                    ( s_test_err[2]                                     ), // (o) Test error
    //     .REG_TST_END                    ( s_test_end[2]                                     ), // (o) Test end
    //     .REG_ERR_ADDR                   (                                                   ), // (o) Error address
    //     .REG_ERR_WDAT                   (                                                   ), // (o) Error write data
    //     .REG_ERR_RDAT                   (                                                   ), // (o) Error read data
    //     .REG_TST_ING                    (                                                   ), // (o) Testing
    //     // MIG signals
    //     .AXI_CLK                        ( s_mst_aclk                                        ), // (i)
    //     .AXI_AWID                       (                                                   ), // (i) Write Address Channel Transaction ID
    //     .AXI_AWADDR                     ( axi4_awaddr           [2]                         ), // (i) Write Address Channel Address
    //     .AXI_AWLEN                      ( axi4_awlen            [2]                         ), // (i) Write Address Channel Burst Length Code
    //     .AXI_AWSIZE                     ( axi4_awsize           [2]                         ), // (i) Write Address Channel Transfer Size Code
    //     .AXI_AWBURST                    ( axi4_awburst          [2]                         ), // (i) Write Address Channel Burst Type
    //     .AXI_AWLOCK                     (                                                   ), // (i) Write Address Channel Atomic Access Type
    //     .AXI_AWCACHE                    (                                                   ), // (i) Write Address Channel Cache Characteristics
    //     .AXI_AWPROT                     (                                                   ), // (i) Write Address Channel Protection Bits
    //     .AXI_AWQOS                      (                                                   ), // (i) Write Address Channel Quality of Service
    //     .AXI_AWVALID                    ( axi4_awvalid          [2]                         ), // (i) Write Address Channel Valid
    //     .AXI_AWREADY                    ( axi4_awready          [2]                         ), // (o) Write Address Channel Ready
    //     .AXI_WDATA                      ( axi4_wdata            [2]                         ), // (i) Write Data Channel Data
    //     .AXI_WSTRB                      ( axi4_wstrb            [2]                         ), // (i) Write Data Channel Data Byte Strobes
    //     .AXI_WLAST                      ( axi4_wlast            [2]                         ), // (i) Write Data Channel Last Data Beat
    //     .AXI_WUSER                      ( axi4_wuser            [2]                         ),
    //     .AXI_WVALID                     ( axi4_wvalid           [2]                         ), // (i) Write Data Channel Valid
    //     .AXI_WREADY                     ( axi4_wready           [2]                         ), // (o) Write Data Channel Ready
    //     .AXI_BID                        (                                                   ), // (o) Write Response Channel Transaction ID
    //     .AXI_BRESP                      ( axi4_bresp            [2]                         ), // (o) Write Response Channel Response Code
    //     .AXI_BVALID                     ( axi4_bvalid           [2]                         ), // (o) Write Response Channel Valid
    //     .AXI_BREADY                     ( axi4_bready           [2]                         ), // (i) Write Response Channel Ready
    //     .AXI_ARID                       (                                                   ), // (i) Read Address Channel Transaction ID
    //     .AXI_ARADDR                     ( axi4_araddr           [2]                         ), // (i) Read Address Channel Address
    //     .AXI_ARLEN                      ( axi4_arlen            [2]                         ), // (i) Read Address Channel Burst Length Code
    //     .AXI_ARSIZE                     ( axi4_arsize           [2]                         ), // (i) Read Address Channel Transfer Size Code
    //     .AXI_ARBURST                    ( axi4_arburst          [2]                         ), // (i) Read Address Channel Burst Type
    //     .AXI_ARLOCK                     (                                                   ), // (i) Read Address Channel Atomic Access Type
    //     .AXI_ARCACHE                    (                                                   ), // (i) Read Address Channel Cache Characteristics
    //     .AXI_ARPROT                     (                                                   ), // (i) Read Address Channel Protection Bits
    //     .AXI_ARQOS                      (                                                   ), // (i) Read Address Channel Quality of Service
    //     .AXI_ARVALID                    ( axi4_arvalid          [2]                         ), // (i) Read Address Channel Valid
    //     .AXI_ARREADY                    ( axi4_arready          [2]                         ), // (o) Read Address Channel Ready
    //     .AXI_RID                        (                                                   ), // (o) Read Data Channel Transaction ID
    //     .AXI_RDATA                      ( axi4_rdata            [2]                         ), // (o) Read Data Channel Data
    //     .AXI_RRESP                      (                                                   ), // (o) Read Data Channel Response Code
    //     .AXI_RLAST                      ( axi4_rlast            [2]                         ), // (o) Read Data Channel Last Data Beat
    //     .AXI_RUSER                      ( axi4_ruser            [2]                         ),
    //     .AXI_RVALID                     ( axi4_rvalid           [2]                         ), // (o) Read Data Channel Valid
    //     .AXI_RREADY                     ( axi4_rready           [2]                         )  // (i) Read Data Channel Ready
    // ) ;

    dma_wr_back #(
        .p_data_w                           ( 1024                              ),
        .p_data_l                           ( 64                                ),
        .p_addr_ba                          ( 2'b00                             ))
    u_dma_wr_back_2 (
        // rx clk rst
        .eth_rx_clk                         ( s_mst_aclk                        ),
        .eth_rx_rst                         (~s_test_case_start     [2]         ),

        .test_write_en                      ( s_test_write_en       [2]         ) ,
        .test_read_en                       ( s_test_read_en        [2]         ) ,

        .axi4_awaddr                        ( axi4_awaddr           [2]         ),
        .axi4_awlen                         ( axi4_awlen            [2]         ),
        .axi4_awsize                        ( axi4_awsize           [2]         ),
        .axi4_awburst                       ( axi4_awburst          [2]         ),
        .axi4_awvalid                       ( axi4_awvalid          [2]         ),
        .axi4_awready                       ( axi4_awready          [2]         ),
        .axi4_wdata                         ( axi4_wdata            [2]         ),
        .axi4_wstrb                         ( axi4_wstrb            [2]         ),
        .axi4_wlast                         ( axi4_wlast            [2]         ),
        .axi4_wuser                         ( axi4_wuser            [2]         ),
        .axi4_wvalid                        ( axi4_wvalid           [2]         ),
        .axi4_wready                        ( axi4_wready           [2]         ),
        .axi4_bresp                         ( axi4_bresp            [2]         ),
        .axi4_bvalid                        ( axi4_bvalid           [2]         ),
        .axi4_bready                        ( axi4_bready           [2]         ),

        .axi4_araddr                        ( axi4_araddr           [2]         ),
        .axi4_arlen                         ( axi4_arlen            [2]         ),
        .axi4_arsize                        ( axi4_arsize           [2]         ),
        .axi4_arburst                       ( axi4_arburst          [2]         ),
        .axi4_arvalid                       ( axi4_arvalid          [2]         ),
        .axi4_arready                       ( axi4_arready          [2]         ),
        .axi4_rdata                         ( axi4_rdata            [2]         ),
        .axi4_rresp                         ( axi4_rresp            [2]         ),
        .axi4_rlast                         ( axi4_rlast            [2]         ),
        .axi4_ruser                         ( axi4_ruser            [2]         ),
        .axi4_rvalid                        ( axi4_rvalid           [2]         ),
        .axi4_rready                        ( axi4_rready           [2]         )

    ) ;
    // mem_chk #(
	//     .P_MC_CNT_INIT	                    (/*34'h0_4000_0000*//*34'h0_4000_0000*/34'h1_0000_00                    ),	// P_MC_CNT_INIT   = 4_0000_0000 test 16GB			P_MC_CNT_INIT   = 2_0000_0000 test 8GB
	//     .MEM_AXI_BASEADR	                (/*34'h0_0000_0000*//*34'h0_8000_0000*/34'h2_0000_00                    ),	// MEM_AXI_BASEADR = 0_0000_0000 base address 0GB	MEM_AXI_BASEADR = 2_0000_0000 base address 8GB
	//     .P_ADR_WIDTH		                (34                                 ),	// addr width
	//     .P_DAT_WIDTH		                (1024                               )
	// ) u_mem_chk2(
    //     .RST						        ( s_test_rst                        ),	// (i)	async. reset (high active)
    //     .CLK						        ( s_mst_aclk                        ),	// (i)	clock
    //     // AXI4 Master
    //     .AXIM_AWID                          (                                   ),// (o)	Write Address Ports Write address ID
    //     .AXIM_AWADDR                        ( axi4_awaddr           [2]         ),// (o)	Write Address Ports Write address
    //     .AXIM_AWREGION                      (                                   ),// (o)	Write Address Ports Region identifier
    //     .AXIM_AWLEN                         ( axi4_awlen            [2]         ),// (o)	Write Address Ports Burst length
    //     .AXIM_AWSIZE                        ( axi4_awsize           [2]         ),// (o)	Write Address Ports Burst size
    //     .AXIM_AWBURST                       ( axi4_awburst          [2]         ),// (o)	Write Address Ports Burst type
    //     .AXIM_AWLOCK                        (                                   ),// (o)	Write Address Ports Lock type
    //     .AXIM_AWCACHE                       (                                   ),// (o)	Write Address Ports Cache type
    //     .AXIM_AWPROT                        (                                   ),// (o)	Write Address Ports Protection type
    //     .AXIM_AWQOS                         (                                   ),// (o)	Write Address Ports QoS identifier
    //     .AXIM_AWVALID                       ( axi4_awvalid          [2]         ),// (o)	Write Address Ports Write address valid
    //     .AXIM_AWREADY                       ( axi4_awready          [2]         ),// (i)	Write Address Ports Write address ready
    //     .AXIM_WDATA                         ( axi4_wdata            [2]         ),// (o)	Write Data Ports Write data
    //     .AXIM_WSTRB                         ( axi4_wstrb            [2]         ),// (o)	Write Data Ports Write strobes
    //     .AXIM_WLAST                         ( axi4_wlast            [2]         ),// (o)	Write Data Ports Write last
    //     .AXIM_WVALID                        ( axi4_wvalid           [2]         ),// (o)	Write Data Ports Write valid
    //     .AXIM_WREADY                        ( axi4_wready           [2]         ),// (i)	Write Data Ports Write ready
    //     .AXIM_BID                           (                                   ),// (i)	Write Response Ports Response ID
    //     .AXIM_BRESP                         (                                   ),// (i)	Write Response Ports Write response
    //     .AXIM_BVALID                        ( axi4_bvalid           [2]         ),// (i)	Write Response Ports Write response valid
    //     .AXIM_BREADY                        ( axi4_bready           [2]         ),// (o)	Write Response Ports Response ready
    //     .AXIM_ARID                          (                                   ),// (o)	Read Address Ports Read address ID
    //     .AXIM_ARADDR                        ( axi4_araddr           [2]         ),// (o)	Read Address Ports Read address
    //     .AXIM_ARREGION                      (                                   ),// (o)	Read Address Ports Region identifier
    //     .AXIM_ARLEN                         ( axi4_arlen            [2]         ),// (o)	Read Address Ports Burst length
    //     .AXIM_ARSIZE                        ( axi4_arsize           [2]         ),// (o)	Read Address Ports Burst size
    //     .AXIM_ARBURST                       ( axi4_arburst          [2]         ),// (o)	Read Address Ports Burst type
    //     .AXIM_ARLOCK                        (                                   ),// (o)	Read Address Ports Lock type
    //     .AXIM_ARCACHE                       (                                   ),// (o)	Read Address Ports Cache type
    //     .AXIM_ARPROT                        (                                   ),// (o)	Read Address Ports Protection type
    //     .AXIM_ARQOS                         (                                   ),// (o)	Read Address Ports QoS identifier
    //     .AXIM_ARVALID                       ( axi4_arvalid          [2]         ),// (o)	Read Address Ports Read address valid
    //     .AXIM_ARREADY                       ( axi4_arready          [2]         ),// (i)	Read Address Ports Read address ready
    //     .AXIM_RID                           (                                   ),// (i)	Read Data Ports Read ID tag
    //     .AXIM_RDATA                         ( axi4_rdata            [2]         ),// (i)	Read Data Ports Read data
    //     .AXIM_RRESP                         ( axi4_rresp            [2]         ),// (i)	Read Data Ports Read response
    //     .AXIM_RLAST                         ( axi4_rlast            [2]         ),// (i)	Read Data Ports Read last
    //     .AXIM_RVALID                        ( axi4_rvalid           [2]         ),// (i)	Read Data Ports Read valid
    //     .AXIM_RREADY                        ( axi4_rready           [2]         ),// (o)	Read Data Ports Read ready

    //     .REG_TEST_PTN                       (                                   ),// (i) test pattern
    //     .REG_TEST_START                     ( s_test_case_start[2]                      ),// (i) test start
    //     .REG_TEST_STOP                      ( s_test_case_stop[2]                              ),// (i) test stop
    //     .REG_TEST_ERR                       (                                   ),// (o) error
    //     .REG_TEST_TESTING                   (                                   ),// (o) testing
    //     .REG_EXP_DATA                       (                                   ),// (o) expected data
    //     .REG_ERR_DATA                       (                                   ) // (o) error data
    // ) ;
    dma_wr_back #(
        .p_data_w                           ( 1024                              ),
        .p_data_l                           ( 64                                ),
        .p_addr_ba                          ( 2'b01                             ))
    u_dma_wr_back_3 (
        // rx clk rst
        .eth_rx_clk                         ( s_mst_aclk                        ),
        .eth_rx_rst                         (~s_test_case_start     [3]         ),

        .test_write_en                      ( s_test_write_en       [3]         ) ,
        .test_read_en                       ( s_test_read_en        [3]         ) ,

        .axi4_awaddr                        ( axi4_awaddr           [3]         ),
        .axi4_awlen                         ( axi4_awlen            [3]         ),
        .axi4_awsize                        ( axi4_awsize           [3]         ),
        .axi4_awburst                       ( axi4_awburst          [3]         ),
        .axi4_awvalid                       ( axi4_awvalid          [3]         ),
        .axi4_awready                       ( axi4_awready          [3]         ),
        .axi4_wdata                         ( axi4_wdata            [3]         ),
        .axi4_wstrb                         ( axi4_wstrb            [3]         ),
        .axi4_wlast                         ( axi4_wlast            [3]         ),
        .axi4_wuser                         ( axi4_wuser            [3]         ),
        .axi4_wvalid                        ( axi4_wvalid           [3]         ),
        .axi4_wready                        ( axi4_wready           [3]         ),
        .axi4_bresp                         ( axi4_bresp            [3]         ),
        .axi4_bvalid                        ( axi4_bvalid           [3]         ),
        .axi4_bready                        ( axi4_bready           [3]         ),

        .axi4_araddr                        ( axi4_araddr           [3]         ),
        .axi4_arlen                         ( axi4_arlen            [3]         ),
        .axi4_arsize                        ( axi4_arsize           [3]         ),
        .axi4_arburst                       ( axi4_arburst          [3]         ),
        .axi4_arvalid                       ( axi4_arvalid          [3]         ),
        .axi4_arready                       ( axi4_arready          [3]         ),
        .axi4_rdata                         ( axi4_rdata            [3]         ),
        .axi4_rresp                         ( axi4_rresp            [3]         ),
        .axi4_rlast                         ( axi4_rlast            [3]         ),
        .axi4_ruser                         ( axi4_ruser            [3]         ),
        .axi4_rvalid                        ( axi4_rvalid           [3]         ),
        .axi4_rready                        ( axi4_rready           [3]         )
    ) ;
    // mem_chk #(
	//     .P_MC_CNT_INIT	                    (/*34'h0_4000_0000*//*34'h0_4000_0000*/34'h1_0000_00                    ),	// P_MC_CNT_INIT   = 4_0000_0000 test 16GB			P_MC_CNT_INIT   = 2_0000_0000 test 8GB
	//     .MEM_AXI_BASEADR	                (/*34'h0_0000_0000*//*34'h0_c000_0000*/34'h3_0000_00                    ),	// MEM_AXI_BASEADR = 0_0000_0000 base address 0GB	MEM_AXI_BASEADR = 2_0000_0000 base address 8GB
	//     .P_ADR_WIDTH		                (34                                 ),	// addr width
	//     .P_DAT_WIDTH		                (1024                               )
	// ) u_mem_chk3(
    //     .RST						        ( s_test_rst                        ),	// (i)	async. reset (high active)
    //     .CLK						        ( s_mst_aclk                        ),	// (i)	clock
    //     // AXI4 Master
    //     .AXIM_AWID                          (                                   ),// (o)	Write Address Ports Write address ID
    //     .AXIM_AWADDR                        ( axi4_awaddr           [3]         ),// (o)	Write Address Ports Write address
    //     .AXIM_AWREGION                      (                                   ),// (o)	Write Address Ports Region identifier
    //     .AXIM_AWLEN                         ( axi4_awlen            [3]         ),// (o)	Write Address Ports Burst length
    //     .AXIM_AWSIZE                        ( axi4_awsize           [3]         ),// (o)	Write Address Ports Burst size
    //     .AXIM_AWBURST                       ( axi4_awburst          [3]         ),// (o)	Write Address Ports Burst type
    //     .AXIM_AWLOCK                        (                                   ),// (o)	Write Address Ports Lock type
    //     .AXIM_AWCACHE                       (                                   ),// (o)	Write Address Ports Cache type
    //     .AXIM_AWPROT                        (                                   ),// (o)	Write Address Ports Protection type
    //     .AXIM_AWQOS                         (                                   ),// (o)	Write Address Ports QoS identifier
    //     .AXIM_AWVALID                       ( axi4_awvalid          [3]         ),// (o)	Write Address Ports Write address valid
    //     .AXIM_AWREADY                       ( axi4_awready          [3]         ),// (i)	Write Address Ports Write address ready
    //     .AXIM_WDATA                         ( axi4_wdata            [3]         ),// (o)	Write Data Ports Write data
    //     .AXIM_WSTRB                         ( axi4_wstrb            [3]         ),// (o)	Write Data Ports Write strobes
    //     .AXIM_WLAST                         ( axi4_wlast            [3]         ),// (o)	Write Data Ports Write last
    //     .AXIM_WVALID                        ( axi4_wvalid           [3]         ),// (o)	Write Data Ports Write valid
    //     .AXIM_WREADY                        ( axi4_wready           [3]         ),// (i)	Write Data Ports Write ready
    //     .AXIM_BID                           (                                   ),// (i)	Write Response Ports Response ID
    //     .AXIM_BRESP                         (                                   ),// (i)	Write Response Ports Write response
    //     .AXIM_BVALID                        ( axi4_bvalid           [3]         ),// (i)	Write Response Ports Write response valid
    //     .AXIM_BREADY                        ( axi4_bready           [3]         ),// (o)	Write Response Ports Response ready
    //     .AXIM_ARID                          (                                   ),// (o)	Read Address Ports Read address ID
    //     .AXIM_ARADDR                        ( axi4_araddr           [3]         ),// (o)	Read Address Ports Read address
    //     .AXIM_ARREGION                      (                                   ),// (o)	Read Address Ports Region identifier
    //     .AXIM_ARLEN                         ( axi4_arlen            [3]         ),// (o)	Read Address Ports Burst length
    //     .AXIM_ARSIZE                        ( axi4_arsize           [3]         ),// (o)	Read Address Ports Burst size
    //     .AXIM_ARBURST                       ( axi4_arburst          [3]         ),// (o)	Read Address Ports Burst type
    //     .AXIM_ARLOCK                        (                                   ),// (o)	Read Address Ports Lock type
    //     .AXIM_ARCACHE                       (                                   ),// (o)	Read Address Ports Cache type
    //     .AXIM_ARPROT                        (                                   ),// (o)	Read Address Ports Protection type
    //     .AXIM_ARQOS                         (                                   ),// (o)	Read Address Ports QoS identifier
    //     .AXIM_ARVALID                       ( axi4_arvalid          [3]         ),// (o)	Read Address Ports Read address valid
    //     .AXIM_ARREADY                       ( axi4_arready          [3]         ),// (i)	Read Address Ports Read address ready
    //     .AXIM_RID                           (                                   ),// (i)	Read Data Ports Read ID tag
    //     .AXIM_RDATA                         ( axi4_rdata            [3]         ),// (i)	Read Data Ports Read data
    //     .AXIM_RRESP                         ( axi4_rresp            [3]         ),// (i)	Read Data Ports Read response
    //     .AXIM_RLAST                         ( axi4_rlast            [3]         ),// (i)	Read Data Ports Read last
    //     .AXIM_RVALID                        ( axi4_rvalid           [3]         ),// (i)	Read Data Ports Read valid
    //     .AXIM_RREADY                        ( axi4_rready           [3]         ),// (o)	Read Data Ports Read ready

    //     .REG_TEST_PTN                       (                                   ),// (i) test pattern
    //     .REG_TEST_START                     ( s_test_case_start[3]                      ),// (i) test start
    //     .REG_TEST_STOP                      ( s_test_case_stop[3]                             ),// (i) test stop
    //     .REG_TEST_ERR                       (                                   ),// (o) error
    //     .REG_TEST_TESTING                   (                                   ),// (o) testing
    //     .REG_EXP_DATA                       (                                   ),// (o) expected data
    //     .REG_ERR_DATA                       (                                   ) // (o) error data
    // ) ;
     hbm_hub #(
        .p_noc_num                          ( 8                                )
    )u_hbm_hub_0_7(
        .axi4_0_clk                         ( s_mst_aclk                        ),//(i)
        .axi4_0_reset_n                     ( s_mst_aresetn                     ),//(i)
        // .noc_clk                            ( s_mst_aclk                        ),//(i)
        // .noc_reset_n                        ( s_mst_aresetn                     ),//(i)
    // axi0
        .s_axi4_0_awid                      ( 5'd0                              ),//(i)[4:0]
        .s_axi4_0_awaddr                    ( /*{32'h0,axi4_awaddr[0][31:0]}*/  {30'h0,axi4_awaddr[0][33:0]}    ),//(i)[63:0]
        .s_axi4_0_awlen                     ( axi4_awlen        [0]             ),//(i)[7:0]
        .s_axi4_0_awsize                    ( axi4_awsize       [0]             ),//(i)[2:0]
        .s_axi4_0_awburst                   ( axi4_awburst      [0]             ),//(i)[1:0]
        .s_axi4_0_awvalid                   ( axi4_awvalid      [0]             ),//(i)
        .s_axi4_0_awready                   ( axi4_awready      [0]             ),//(o)
        .s_axi4_0_wdata                     ( axi4_wdata        [0]             ),//(i)[1023:0]
        .s_axi4_0_wstrb                     ( axi4_wstrb        [0]             ),//(i)[127:0]
        .s_axi4_0_wlast                     ( axi4_wlast        [0]             ),//(i)
        .s_axi4_0_wuser                     ( /*{96'h0,axi4_wuser [0][31:0]}*/ 128'h0     ),//(i)[127:0]
        .s_axi4_0_wvalid                    ( axi4_wvalid       [0]             ),//(i)
        .s_axi4_0_wready                    ( axi4_wready       [0]             ),//(o)
        .s_axi4_0_bid                       (                                   ),//(o)[4:0]
        .s_axi4_0_bresp                     ( axi4_bresp        [0]             ),//(o)[1:0]
        .s_axi4_0_bvalid                    ( axi4_bvalid       [0]             ),//(o)
        .s_axi4_0_bready                    ( axi4_bready       [0]             ),//(i)
        .s_axi4_0_arid                      ( 5'd0                              ),//(i)[4:0]
        .s_axi4_0_araddr                    ( /*{32'h0,axi4_araddr[0][31:0]}*/{30'h0,axi4_araddr[0][33:0]}      ),//(i)[63:0]
        .s_axi4_0_arlen                     ( axi4_arlen        [0]             ),//(i)[7:0]
        .s_axi4_0_arsize                    ( axi4_arsize       [0]             ),//(i)[2:0]
        .s_axi4_0_arburst                   ( axi4_arburst      [0]             ),//(i)[1:0]
        .s_axi4_0_arvalid                   ( axi4_arvalid      [0]             ),//(i)
        .s_axi4_0_arready                   ( axi4_arready      [0]             ),//(o)
        .s_axi4_0_rid                       (   ),//(o)[4:0]
        .s_axi4_0_rdata                     ( axi4_rdata        [0]             ),//(o)[1023:0]
        .s_axi4_0_rresp                     ( axi4_rresp        [0]             ),//(o)[1:0]
        .s_axi4_0_rlast                     ( axi4_rlast        [0]             ),//(o)
        .s_axi4_0_ruser                     ( axi4_ruser        [0]             ),//(o)[127:0]
        .s_axi4_0_rvalid                    ( axi4_rvalid       [0]             ),//(o)
        .s_axi4_0_rready                    ( axi4_rready       [0]             ),//(i)

        // .s_axi4_0_awid                      ( 5'b0                              ),//(i)[4:0]
        // .s_axi4_0_awaddr                    ( 64'h0                             ),//(i)[63:0]
        // .s_axi4_0_awlen                     ( 8'h0                              ),//(i)[7:0]
        // .s_axi4_0_awsize                    ( 3'b0                              ),//(i)[2:0]
        // .s_axi4_0_awburst                   ( 2'b0                              ),//(i)[1:0]
        // .s_axi4_0_awvalid                   ( 1'b0                              ),//(i)
        // .s_axi4_0_awready                   ( ),//(o)
        // .s_axi4_0_wdata                     ( 1024'h0                           ),//(i)[1023:0]
        // .s_axi4_0_wstrb                     ( 128'h0                            ),//(i)[127:0]
        // .s_axi4_0_wlast                     ( 1'b0                              ),//(i)
        // .s_axi4_0_wuser                     ( 128'd0                            ),//(i)[127:0]
        // .s_axi4_0_wvalid                    ( 1'b0                              ),//(i)
        // .s_axi4_0_wready                    ( ),//(o)
        // .s_axi4_0_bid                       ( ),//(o)[4:0]
        // .s_axi4_0_bresp                     ( ),//(o)[1:0]
        // .s_axi4_0_bvalid                    ( ),//(o)
        // .s_axi4_0_bready                    ( 1'b0                              ),//(i)

        // .s_axi4_0_arid                      ( 5'h0                              ),//(i)[4:0]
        // .s_axi4_0_araddr                    ( 64'h0                             ),//(i)[63:0]
        // .s_axi4_0_arlen                     ( 8'h0                              ),//(i)[7:0]
        // .s_axi4_0_arsize                    ( 3'b0                              ),//(i)[2:0]
        // .s_axi4_0_arburst                   ( 2'b0                              ),//(i)[1:0]
        // .s_axi4_0_arvalid                   ( 1'b0                              ),//(i)
        // .s_axi4_0_arready                   ( ),//(o)
        // .s_axi4_0_rid                       ( ),//(o)[4:0]
        // .s_axi4_0_rdata                     ( ),//(o)[1023:0]
        // .s_axi4_0_rresp                     ( ),//(o)[1:0]
        // .s_axi4_0_rlast                     ( ),//(o)
        // .s_axi4_0_ruser                     ( ),//(o)[127:0]
        // .s_axi4_0_rvalid                    ( ),//(o)
        // .s_axi4_0_rready                    ( 1'b0                              ),//(i)
    //axi1
        .s_axi4_1_awid                      (5'd0                               ),//(i)[4:0]
        .s_axi4_1_awaddr                    (/*{32'h0,axi4_awaddr[1][31:0]}*/{30'h0,axi4_awaddr[1][33:0]}       ),//(i)[63:0]
        .s_axi4_1_awlen                     (axi4_awlen        [1]              ),//(i)[7:0]
        .s_axi4_1_awsize                    (axi4_awsize       [1]              ),//(i)[2:0]
        .s_axi4_1_awburst                   (axi4_awburst      [1]              ),//(i)[1:0]
        .s_axi4_1_awvalid                   (axi4_awvalid      [1]              ),//(i)
        .s_axi4_1_awready                   (axi4_awready      [1]              ),//(o)
        .s_axi4_1_wdata                     (axi4_wdata        [1]              ),//(i)[1023:0]
        .s_axi4_1_wstrb                     (axi4_wstrb        [1]              ),//(i)[127:0]
        .s_axi4_1_wlast                     (axi4_wlast        [1]              ),//(i)
        .s_axi4_1_wuser                     (/*{96'h0,axi4_wuser [1][31:0]}*/128'h0       ),//(i)[127:0]
        .s_axi4_1_wvalid                    (axi4_wvalid       [1]              ),//(i)
        .s_axi4_1_wready                    (axi4_wready       [1]              ),//(o)
        .s_axi4_1_bid                       (                                   ),//(o)[4:0]
        .s_axi4_1_bresp                     (axi4_bresp        [1]              ),//(o)[1:0]
        .s_axi4_1_bvalid                    (axi4_bvalid       [1]              ),//(o)
        .s_axi4_1_bready                    (axi4_bready       [1]              ),//(i)
        .s_axi4_1_arid                      (5'd0                               ),//(i)[4:0]
        .s_axi4_1_araddr                    (/*{32'h0,axi4_araddr[1][31:0]}*/{30'h0,axi4_araddr[1][33:0]}       ),//(i)[63:0]
        .s_axi4_1_arlen                     (axi4_arlen        [1]              ),//(i)[7:0]
        .s_axi4_1_arsize                    (axi4_arsize       [1]              ),//(i)[2:0]
        .s_axi4_1_arburst                   (axi4_arburst      [1]              ),//(i)[1:0]
        .s_axi4_1_arvalid                   (axi4_arvalid      [1]              ),//(i)
        .s_axi4_1_arready                   (axi4_arready      [1]              ),//(o)
        .s_axi4_1_rid                       (  ),//(o)[4:0]
        .s_axi4_1_rdata                     (axi4_rdata        [1]              ),//(o)[1023:0]
        .s_axi4_1_rresp                     (axi4_rresp        [1]              ),//(o)[1:0]
        .s_axi4_1_rlast                     (axi4_rlast        [1]              ),//(o)
        .s_axi4_1_ruser                     (axi4_ruser        [1]              ),//(o)[127:0]
        .s_axi4_1_rvalid                    (axi4_rvalid       [1]              ),//(o)
        .s_axi4_1_rready                    (axi4_rready       [1]              ),//(i)

        // .s_axi4_1_awid                      ( 5'b0                              ),//(i)[4:0]
        // .s_axi4_1_awaddr                    ( 64'h0                             ),//(i)[63:0]
        // .s_axi4_1_awlen                     ( 8'h0                              ),//(i)[7:0]
        // .s_axi4_1_awsize                    ( 3'b0                              ),//(i)[2:0]
        // .s_axi4_1_awburst                   ( 2'b0                              ),//(i)[1:0]
        // .s_axi4_1_awvalid                   ( 1'b0                              ),//(i)
        // .s_axi4_1_awready                   ( ),//(o)
        // .s_axi4_1_wdata                     ( 1024'h0                           ),//(i)[1023:0]
        // .s_axi4_1_wstrb                     ( 128'h0                            ),//(i)[127:0]
        // .s_axi4_1_wlast                     ( 1'b0                              ),//(i)
        // .s_axi4_1_wuser                     ( 128'd0                            ),//(i)[127:0]
        // .s_axi4_1_wvalid                    ( 1'b0                              ),//(i)
        // .s_axi4_1_wready                    ( ),//(o)
        // .s_axi4_1_bid                       ( ),//(o)[4:0]
        // .s_axi4_1_bresp                     ( ),//(o)[1:0]
        // .s_axi4_1_bvalid                    ( ),//(o)
        // .s_axi4_1_bready                    ( 1'b0                              ),//(i)
        // .s_axi4_1_arid                      ( 5'h0                              ),//(i)[4:0]
        // .s_axi4_1_araddr                    ( 64'h0                             ),//(i)[63:0]
        // .s_axi4_1_arlen                     ( 8'h0                              ),//(i)[7:0]
        // .s_axi4_1_arsize                    ( 3'b0                              ),//(i)[2:0]
        // .s_axi4_1_arburst                   ( 2'b0                              ),//(i)[1:0]
        // .s_axi4_1_arvalid                   ( 1'b0                              ),//(i)
        // .s_axi4_1_arready                   ( ),//(o)
        // .s_axi4_1_rid                       ( ),//(o)[4:0]
        // .s_axi4_1_rdata                     ( ),//(o)[1023:0]
        // .s_axi4_1_rresp                     ( ),//(o)[1:0]
        // .s_axi4_1_rlast                     ( ),//(o)
        // .s_axi4_1_ruser                     ( ),//(o)[127:0]
        // .s_axi4_1_rvalid                    ( ),//(o)
        // .s_axi4_1_rready                    ( 1'b0                              ),//(i)
    // axi2
        // .s_axi4_2_awid                      ( 5'd0                              ),//(i)[4:0]
        // .s_axi4_2_awaddr                    ( /*{32'h0,axi4_awaddr[2][31:0]}*/{30'h0,axi4_awaddr[2][33:0]}      ),//(i)[63:0]
        // .s_axi4_2_awlen                     ( axi4_awlen        [2]             ),//(i)[7:0]
        // .s_axi4_2_awsize                    ( axi4_awsize       [2]             ),//(i)[2:0]
        // .s_axi4_2_awburst                   ( axi4_awburst      [2]             ),//(i)[1:0]
        // .s_axi4_2_awvalid                   ( axi4_awvalid      [2]             ),//(i)
        // .s_axi4_2_awready                   ( axi4_awready      [2]             ),//(o)
        // .s_axi4_2_wdata                     ( axi4_wdata        [2]             ),//(i)[1023:0]
        // .s_axi4_2_wstrb                     ( axi4_wstrb        [2]             ),//(i)[127:0]
        // .s_axi4_2_wlast                     ( axi4_wlast        [2]             ),//(i)
        // .s_axi4_2_wuser                     ( /*{96'h0,axi4_wuser [2][31:0]}*/128'h0      ),//(i)[127:0]
        // .s_axi4_2_wvalid                    ( axi4_wvalid       [2]             ),//(i)
        // .s_axi4_2_wready                    ( axi4_wready       [2]             ),//(o)
        // .s_axi4_2_bid                       (                                   ),//(o)[4:0]
        // .s_axi4_2_bresp                     ( axi4_bresp        [2]             ),//(o)[1:0]
        // .s_axi4_2_bvalid                    ( axi4_bvalid       [2]             ),//(o)
        // .s_axi4_2_bready                    ( axi4_bready       [2]             ),//(i)
        // .s_axi4_2_arid                      ( 5'd0                              ),//(i)[4:0]
        // .s_axi4_2_araddr                    ( /*{32'h0,axi4_araddr[2][31:0]}*/{30'h0,axi4_araddr[2][33:0]}      ),//(i)[63:0]
        // .s_axi4_2_arlen                     ( axi4_arlen        [2]             ),//(i)[7:0]
        // .s_axi4_2_arsize                    ( axi4_arsize       [2]             ),//(i)[2:0]
        // .s_axi4_2_arburst                   ( axi4_arburst      [2]             ),//(i)[1:0]
        // .s_axi4_2_arvalid                   ( axi4_arvalid      [2]             ),//(i)
        // .s_axi4_2_arready                   ( axi4_arready      [2]             ),//(o)
        // .s_axi4_2_rid                       (                                   ),//(o)[4:0])
        // .s_axi4_2_rdata                     ( axi4_rdata        [2]             ),//(o)[1023:0]
        // .s_axi4_2_rresp                     ( axi4_rresp        [2]             ),//(o)[1:0]
        // .s_axi4_2_rlast                     ( axi4_rlast        [2]             ),//(o)
        // .s_axi4_2_ruser                     ( axi4_ruser        [2]             ),//(o)[127:0]
        // .s_axi4_2_rvalid                    ( axi4_rvalid       [2]             ),//(o)
        // .s_axi4_2_rready                    ( axi4_rready       [2]             ),//(i)

        .s_axi4_2_awid                      ( 5'b0                              ),//(i)[4:0]
        .s_axi4_2_awaddr                    ( 64'h0                             ),//(i)[63:0]
        .s_axi4_2_awlen                     ( 8'h0                              ),//(i)[7:0]
        .s_axi4_2_awsize                    ( 3'b0                              ),//(i)[2:0]
        .s_axi4_2_awburst                   ( 2'b0                              ),//(i)[1:0]
        .s_axi4_2_awvalid                   ( 1'b0                              ),//(i)
        .s_axi4_2_awready                   ( ),//(o)
        .s_axi4_2_wdata                     ( 1024'h0                           ),//(i)[1023:0]
        .s_axi4_2_wstrb                     ( 128'h0                            ),//(i)[127:0]
        .s_axi4_2_wlast                     ( 1'b0                              ),//(i)
        .s_axi4_2_wuser                     ( 128'd0                            ),//(i)[127:0]
        .s_axi4_2_wvalid                    ( 1'b0                              ),//(i)
        .s_axi4_2_wready                    ( ),//(o)
        .s_axi4_2_bid                       ( ),//(o)[4:0]
        .s_axi4_2_bresp                     ( ),//(o)[1:0]
        .s_axi4_2_bvalid                    ( ),//(o)
        .s_axi4_2_bready                    ( 1'b0                              ),//(i)
        .s_axi4_2_arid                      ( 5'h0                              ),//(i)[4:0]
        .s_axi4_2_araddr                    ( 64'h0                             ),//(i)[63:0]
        .s_axi4_2_arlen                     ( 8'h0                              ),//(i)[7:0]
        .s_axi4_2_arsize                    ( 3'b0                              ),//(i)[2:0]
        .s_axi4_2_arburst                   ( 2'b0                              ),//(i)[1:0]
        .s_axi4_2_arvalid                   ( 1'b0                              ),//(i)
        .s_axi4_2_arready                   ( ),//(o)
        .s_axi4_2_rid                       ( ),//(o)[4:0]
        .s_axi4_2_rdata                     ( ),//(o)[1023:0]
        .s_axi4_2_rresp                     ( ),//(o)[1:0]
        .s_axi4_2_rlast                     ( ),//(o)
        .s_axi4_2_ruser                     ( ),//(o)[127:0]
        .s_axi4_2_rvalid                    ( ),//(o)
        .s_axi4_2_rready                    ( 1'b0                              ),//(i)
    // axi3
        // .s_axi4_3_awid                      ( 5'd0                              ),//(i)[4:0]
        // .s_axi4_3_awaddr                    ( /*{32'b0,s_M00_AXI_awaddr      [3][31:0] }*/{30'h0,axi4_awaddr[3][33:0]} ),//(i)[63:0]
        // .s_axi4_3_awlen                     ( axi4_awlen        [3]         ),//(i)[7:0]
        // .s_axi4_3_awsize                    ( axi4_awsize       [3]         ),//(i)[2:0]
        // .s_axi4_3_awburst                   ( axi4_awburst      [3]         ),//(i)[1:0]
        // .s_axi4_3_awvalid                   ( axi4_awvalid      [3]         ),//(i)
        // .s_axi4_3_awready                   ( axi4_awready      [3]         ),//(o)
        // .s_axi4_3_wdata                     ( axi4_wdata        [3]         ),//(i)[1023:0]
        // .s_axi4_3_wstrb                     ( axi4_wstrb        [3]         ),//(i)[127:0]
        // .s_axi4_3_wlast                     ( axi4_wlast        [3]         ),//(i)
        // .s_axi4_3_wuser                     ( 128'd0                            ),//(i)[127:0]
        // .s_axi4_3_wvalid                    ( axi4_wvalid       [3]         ),//(i)
        // .s_axi4_3_wready                    ( axi4_wready       [3]         ),//(o)
        // .s_axi4_3_bid                       (                               ),//(o)[4:0]
        // .s_axi4_3_bresp                     ( axi4_bresp        [3]         ),//(o)[1:0]
        // .s_axi4_3_bvalid                    ( axi4_bvalid       [3]         ),//(o)
        // .s_axi4_3_bready                    ( axi4_bready       [3]         ),//(i)
        // .s_axi4_3_arid                      ( 5'd0         ),//(i)[4:0]
        // .s_axi4_3_araddr                    ( /*{32'h0,s_M00_AXI_araddr      [3][31:0] }*/{30'h0,axi4_araddr[3][33:0]}),//(i)[63:0]
        // .s_axi4_3_arlen                     ( axi4_arlen        [3]         ),//(i)[7:0]
        // .s_axi4_3_arsize                    ( axi4_arsize       [3]         ),//(i)[2:0]
        // .s_axi4_3_arburst                   ( axi4_arburst      [3]         ),//(i)[1:0]
        // .s_axi4_3_arvalid                   ( axi4_arvalid      [3]         ),//(i)
        // .s_axi4_3_arready                   ( axi4_arready      [3]         ),//(o)
        // .s_axi4_3_rid                       (         ),//(o)[4:0]
        // .s_axi4_3_rdata                     ( axi4_rdata        [3]         ),//(o)[1023:0]
        // .s_axi4_3_rresp                     ( axi4_rresp        [3]         ),//(o)[1:0]
        // .s_axi4_3_rlast                     ( axi4_rlast        [3]         ),//(o)
        // .s_axi4_3_ruser                     ( axi4_ruser        [3]         ),//(o)[127:0]
        // .s_axi4_3_rvalid                    ( axi4_rvalid       [3]         ),//(o)
        // .s_axi4_3_rready                    ( axi4_rready       [3]         ),//(i)
        // no use
        .s_axi4_3_awid                      ( 5'b0                              ),//(i)[4:0]
        .s_axi4_3_awaddr                    ( 64'h0                             ),//(i)[63:0]
        .s_axi4_3_awlen                     ( 8'h0                              ),//(i)[7:0]
        .s_axi4_3_awsize                    ( 3'b0                              ),//(i)[2:0]
        .s_axi4_3_awburst                   ( 2'b0                              ),//(i)[1:0]
        .s_axi4_3_awvalid                   ( 1'b0                              ),//(i)
        .s_axi4_3_awready                   ( ),//(o)
        .s_axi4_3_wdata                     ( 1024'h0                           ),//(i)[1023:0]
        .s_axi4_3_wstrb                     ( 128'h0                            ),//(i)[127:0]
        .s_axi4_3_wlast                     ( 1'b0                              ),//(i)
        .s_axi4_3_wuser                     ( 128'd0                            ),//(i)[127:0]
        .s_axi4_3_wvalid                    ( 1'b0                              ),//(i)
        .s_axi4_3_wready                    ( ),//(o)
        .s_axi4_3_bid                       ( ),//(o)[4:0]
        .s_axi4_3_bresp                     ( ),//(o)[1:0]
        .s_axi4_3_bvalid                    ( ),//(o)
        .s_axi4_3_bready                    ( 1'b0                              ),//(i)
        .s_axi4_3_arid                      ( 5'h0                              ),//(i)[4:0]
        .s_axi4_3_araddr                    ( 64'h0                             ),//(i)[63:0]
        .s_axi4_3_arlen                     ( 8'h0                              ),//(i)[7:0]
        .s_axi4_3_arsize                    ( 3'b0                              ),//(i)[2:0]
        .s_axi4_3_arburst                   ( 2'b0                              ),//(i)[1:0]
        .s_axi4_3_arvalid                   ( 1'b0                              ),//(i)
        .s_axi4_3_arready                   ( ),//(o)
        .s_axi4_3_rid                       ( ),//(o)[4:0]
        .s_axi4_3_rdata                     ( ),//(o)[1023:0]
        .s_axi4_3_rresp                     ( ),//(o)[1:0]
        .s_axi4_3_rlast                     ( ),//(o)
        .s_axi4_3_ruser                     ( ),//(o)[127:0]
        .s_axi4_3_rvalid                    ( ),//(o)
        .s_axi4_3_rready                    ( 1'b0                              ),//(i)
    //noc 0
        .s_noc_0_axi4_awid                  ( S_AXI_0_awid          [0]         ),//(o)[6:0]
        .s_noc_0_axi4_awaddr                ( S_AXI_0_awaddr        [0]         ),//(o)[43:0]
        .s_noc_0_axi4_awlen                 ( S_AXI_0_awlen         [0]         ),//(o)[7:0]
        .s_noc_0_axi4_awsize                ( S_AXI_0_awsize        [0]         ),//(o)[2:0]
        .s_noc_0_axi4_awburst               ( S_AXI_0_awburst       [0]         ),//(o)[1:0]
        .s_noc_0_axi4_awlock                ( S_AXI_0_awlock        [0]         ),//(o)
        .s_noc_0_axi4_awprot                ( S_AXI_0_awprot        [0]         ),//(o)[2:0]
        .s_noc_0_axi4_awqos                 ( S_AXI_0_awqos         [0]         ),//(o)[3:0]
        .s_noc_0_axi4_awuser                ( S_AXI_0_awuser        [0]         ),//(o)[10:0]
        .s_noc_0_axi4_awvalid               ( S_AXI_0_awvalid       [0]         ),//(o)
        .s_noc_0_axi4_awready               ( S_AXI_0_awready       [0]         ),//(i)
        .s_noc_0_axi4_wdata                 ( S_AXI_0_wdata         [0]         ),//(o)[255:0]
        .s_noc_0_axi4_wstrb                 ( S_AXI_0_wstrb         [0]         ),//(o)[31:0]
        .s_noc_0_axi4_wlast                 ( S_AXI_0_wlast         [0]         ),//(o)
        .s_noc_0_axi4_wuser                 ( S_AXI_0_wuser         [0]         ),//(o)[31:0]
        .s_noc_0_axi4_wvalid                ( S_AXI_0_wvalid        [0]         ),//(o)
        .s_noc_0_axi4_wready                ( S_AXI_0_wready        [0]         ),//(i)
        .s_noc_0_axi4_bid                   ( S_AXI_0_bid           [0]         ),//(i)[6:0]
        .s_noc_0_axi4_bresp                 ( S_AXI_0_bresp         [0]         ),//(i)[1:0]
        .s_noc_0_axi4_bvalid                ( S_AXI_0_bvalid        [0]         ),//(i)
        .s_noc_0_axi4_bready                ( S_AXI_0_bready        [0]         ),//(o)
        .s_noc_0_axi4_arid                  ( S_AXI_0_arid          [0]         ),//(o)[6:0]
        .s_noc_0_axi4_araddr                ( S_AXI_0_araddr        [0]         ),//(o)[43:0]
        .s_noc_0_axi4_arlen                 ( S_AXI_0_arlen         [0]         ),//(o)[7:0]
        .s_noc_0_axi4_arsize                ( S_AXI_0_arsize        [0]         ),//(o)[2:0]
        .s_noc_0_axi4_arburst               ( S_AXI_0_arburst       [0]         ),//(o)[1:0]
        .s_noc_0_axi4_arlock                ( S_AXI_0_arlock        [0]         ),//(o)
        .s_noc_0_axi4_arprot                ( S_AXI_0_arprot        [0]         ),//(o)[  2:0]
        .s_noc_0_axi4_arqos                 ( S_AXI_0_arqos         [0]         ),//(o)[  3:0]
        .s_noc_0_axi4_aruser                ( S_AXI_0_aruser        [0]         ),//(o)[ 10:0]
        .s_noc_0_axi4_arvalid               ( S_AXI_0_arvalid       [0]         ),//(o)
        .s_noc_0_axi4_arready               ( S_AXI_0_arready       [0]         ),//(i)
        .s_noc_0_axi4_rid                   ( S_AXI_0_rid           [0]         ),//(i)[6:0]
        .s_noc_0_axi4_rdata                 ( S_AXI_0_rdata         [0]         ),//(i)[255:0]
        .s_noc_0_axi4_rresp                 ( S_AXI_0_rresp         [0]         ),//(i)[1:0]
        .s_noc_0_axi4_rlast                 ( S_AXI_0_rlast         [0]         ),//(i)[  0:0]
        .s_noc_0_axi4_ruser                 ( S_AXI_0_ruser         [0]         ),//(i)[ 31:0]
        .s_noc_0_axi4_rvalid                ( S_AXI_0_rvalid        [0]         ),//(i)
        .s_noc_0_axi4_rready                ( S_AXI_0_rready        [0]         ),//(o)
    //noc 1
        .s_noc_1_axi4_awid                  ( S_AXI_0_awid          [1]         ),//(o)[6:0]
        .s_noc_1_axi4_awaddr                ( S_AXI_0_awaddr        [1]         ),//(o)[43:0]
        .s_noc_1_axi4_awlen                 ( S_AXI_0_awlen         [1]         ),//(o)[7:0]
        .s_noc_1_axi4_awsize                ( S_AXI_0_awsize        [1]         ),//(o)[2:0]
        .s_noc_1_axi4_awburst               ( S_AXI_0_awburst       [1]         ),//(o)[1:0]
        .s_noc_1_axi4_awlock                ( S_AXI_0_awlock        [1]         ),//(o)
        .s_noc_1_axi4_awprot                ( S_AXI_0_awprot        [1]         ),//(o)[2:0]
        .s_noc_1_axi4_awqos                 ( S_AXI_0_awqos         [1]         ),//(o)[3:0]
        .s_noc_1_axi4_awuser                ( S_AXI_0_awuser        [1]         ),//(o)[10:0]
        .s_noc_1_axi4_awvalid               ( S_AXI_0_awvalid       [1]         ),//(o)
        .s_noc_1_axi4_awready               ( S_AXI_0_awready       [1]         ),//(i)
        .s_noc_1_axi4_wdata                 ( S_AXI_0_wdata         [1]         ),//(o)[255:0]
        .s_noc_1_axi4_wstrb                 ( S_AXI_0_wstrb         [1]         ),//(o)[31:0]
        .s_noc_1_axi4_wlast                 ( S_AXI_0_wlast         [1]         ),//(o)
        .s_noc_1_axi4_wuser                 ( S_AXI_0_wuser         [1]         ),//(o)[31:0]
        .s_noc_1_axi4_wvalid                ( S_AXI_0_wvalid        [1]         ),//(o)
        .s_noc_1_axi4_wready                ( S_AXI_0_wready        [1]         ),//(i)
        .s_noc_1_axi4_bid                   ( S_AXI_0_bid           [1]         ),//(i)[6:0]
        .s_noc_1_axi4_bresp                 ( S_AXI_0_bresp         [1]         ),//(i)[1:0]
        .s_noc_1_axi4_bvalid                ( S_AXI_0_bvalid        [1]         ),//(i)
        .s_noc_1_axi4_bready                ( S_AXI_0_bready        [1]         ),//(o)
        .s_noc_1_axi4_arid                  ( S_AXI_0_arid          [1]         ),//(o)[6:0]
        .s_noc_1_axi4_araddr                ( S_AXI_0_araddr        [1]         ),//(o)[43:0]
        .s_noc_1_axi4_arlen                 ( S_AXI_0_arlen         [1]         ),//(o)[7:0]
        .s_noc_1_axi4_arsize                ( S_AXI_0_arsize        [1]         ),//(o)[2:0]
        .s_noc_1_axi4_arburst               ( S_AXI_0_arburst       [1]         ),//(o)[1:0]
        .s_noc_1_axi4_arlock                ( S_AXI_0_arlock        [1]         ),//(o)
        .s_noc_1_axi4_arprot                ( S_AXI_0_arprot        [1]         ),//(o)[  2:0]
        .s_noc_1_axi4_arqos                 ( S_AXI_0_arqos         [1]         ),//(o)[  3:0]
        .s_noc_1_axi4_aruser                ( S_AXI_0_aruser        [1]         ),//(o)[ 10:0]
        .s_noc_1_axi4_arvalid               ( S_AXI_0_arvalid       [1]         ),//(o)
        .s_noc_1_axi4_arready               ( S_AXI_0_arready       [1]         ),//(i)
        .s_noc_1_axi4_rid                   ( S_AXI_0_rid           [1]         ),//(i)[6:0]
        .s_noc_1_axi4_rdata                 ( S_AXI_0_rdata         [1]         ),//(i)[255:0]
        .s_noc_1_axi4_rresp                 ( S_AXI_0_rresp         [1]         ),//(i)[1:0]
        .s_noc_1_axi4_rlast                 ( S_AXI_0_rlast         [1]         ),//(i)[  0:0]
        .s_noc_1_axi4_ruser                 ( S_AXI_0_ruser         [1]         ),//(i)[ 31:0]
        .s_noc_1_axi4_rvalid                ( S_AXI_0_rvalid        [1]         ),//(i)
        .s_noc_1_axi4_rready                ( S_AXI_0_rready        [1]         ),//(o)
    //noc 2
        .s_noc_2_axi4_awid                  ( S_AXI_0_awid          [2]         ),//(o)[6:0]
        .s_noc_2_axi4_awaddr                ( S_AXI_0_awaddr        [2]         ),//(o)[43:0]
        .s_noc_2_axi4_awlen                 ( S_AXI_0_awlen         [2]         ),//(o)[7:0]
        .s_noc_2_axi4_awsize                ( S_AXI_0_awsize        [2]         ),//(o)[2:0]
        .s_noc_2_axi4_awburst               ( S_AXI_0_awburst       [2]         ),//(o)[1:0]
        .s_noc_2_axi4_awlock                ( S_AXI_0_awlock        [2]         ),//(o)
        .s_noc_2_axi4_awprot                ( S_AXI_0_awprot        [2]         ),//(o)[2:0]
        .s_noc_2_axi4_awqos                 ( S_AXI_0_awqos         [2]         ),//(o)[3:0]
        .s_noc_2_axi4_awuser                ( S_AXI_0_awuser        [2]         ),//(o)[10:0]
        .s_noc_2_axi4_awvalid               ( S_AXI_0_awvalid       [2]         ),//(o)
        .s_noc_2_axi4_awready               ( S_AXI_0_awready       [2]         ),//(i)
        .s_noc_2_axi4_wdata                 ( S_AXI_0_wdata         [2]         ),//(o)[255:0]
        .s_noc_2_axi4_wstrb                 ( S_AXI_0_wstrb         [2]         ),//(o)[31:0]
        .s_noc_2_axi4_wlast                 ( S_AXI_0_wlast         [2]         ),//(o)
        .s_noc_2_axi4_wuser                 ( S_AXI_0_wuser         [2]         ),//(o)[31:0]
        .s_noc_2_axi4_wvalid                ( S_AXI_0_wvalid        [2]         ),//(o)
        .s_noc_2_axi4_wready                ( S_AXI_0_wready        [2]         ),//(i)
        .s_noc_2_axi4_bid                   ( S_AXI_0_bid           [2]         ),//(i)[6:0]
        .s_noc_2_axi4_bresp                 ( S_AXI_0_bresp         [2]         ),//(i)[1:0]
        .s_noc_2_axi4_bvalid                ( S_AXI_0_bvalid        [2]         ),//(i)
        .s_noc_2_axi4_bready                ( S_AXI_0_bready        [2]         ),//(o)
        .s_noc_2_axi4_arid                  ( S_AXI_0_arid          [2]         ),//(o)[6:0]
        .s_noc_2_axi4_araddr                ( S_AXI_0_araddr        [2]         ),//(o)[43:0]
        .s_noc_2_axi4_arlen                 ( S_AXI_0_arlen         [2]         ),//(o)[7:0]
        .s_noc_2_axi4_arsize                ( S_AXI_0_arsize        [2]         ),//(o)[2:0]
        .s_noc_2_axi4_arburst               ( S_AXI_0_arburst       [2]         ),//(o)[1:0]
        .s_noc_2_axi4_arlock                ( S_AXI_0_arlock        [2]         ),//(o)
        .s_noc_2_axi4_arprot                ( S_AXI_0_arprot        [2]         ),//(o)[  2:0]
        .s_noc_2_axi4_arqos                 ( S_AXI_0_arqos         [2]         ),//(o)[  3:0]
        .s_noc_2_axi4_aruser                ( S_AXI_0_aruser        [2]         ),//(o)[ 10:0]
        .s_noc_2_axi4_arvalid               ( S_AXI_0_arvalid       [2]         ),//(o)
        .s_noc_2_axi4_arready               ( S_AXI_0_arready       [2]         ),//(i)
        .s_noc_2_axi4_rid                   ( S_AXI_0_rid           [2]         ),//(i)[6:0]
        .s_noc_2_axi4_rdata                 ( S_AXI_0_rdata         [2]         ),//(i)[255:0]
        .s_noc_2_axi4_rresp                 ( S_AXI_0_rresp         [2]         ),//(i)[1:0]
        .s_noc_2_axi4_rlast                 ( S_AXI_0_rlast         [2]         ),//(i)[  0:0]
        .s_noc_2_axi4_ruser                 ( S_AXI_0_ruser         [2]         ),//(i)[ 31:0]
        .s_noc_2_axi4_rvalid                ( S_AXI_0_rvalid        [2]         ),//(i)
        .s_noc_2_axi4_rready                ( S_AXI_0_rready        [2]         ),//(o)
    //noc 3
        .s_noc_3_axi4_awid                  ( S_AXI_0_awid          [3]         ),//(o)[6:0]
        .s_noc_3_axi4_awaddr                ( S_AXI_0_awaddr        [3]         ),//(o)[43:0]
        .s_noc_3_axi4_awlen                 ( S_AXI_0_awlen         [3]         ),//(o)[7:0]
        .s_noc_3_axi4_awsize                ( S_AXI_0_awsize        [3]         ),//(o)[2:0]
        .s_noc_3_axi4_awburst               ( S_AXI_0_awburst       [3]         ),//(o)[1:0]
        .s_noc_3_axi4_awlock                ( S_AXI_0_awlock        [3]         ),//(o)
        .s_noc_3_axi4_awprot                ( S_AXI_0_awprot        [3]         ),//(o)[2:0]
        .s_noc_3_axi4_awqos                 ( S_AXI_0_awqos         [3]         ),//(o)[3:0]
        .s_noc_3_axi4_awuser                ( S_AXI_0_awuser        [3]         ),//(o)[10:0]
        .s_noc_3_axi4_awvalid               ( S_AXI_0_awvalid       [3]         ),//(o)
        .s_noc_3_axi4_awready               ( S_AXI_0_awready       [3]         ),//(i)
        .s_noc_3_axi4_wdata                 ( S_AXI_0_wdata         [3]         ),//(o)[255:0]
        .s_noc_3_axi4_wstrb                 ( S_AXI_0_wstrb         [3]         ),//(o)[31:0]
        .s_noc_3_axi4_wlast                 ( S_AXI_0_wlast         [3]         ),//(o)
        .s_noc_3_axi4_wuser                 ( S_AXI_0_wuser         [3]         ),//(o)[31:0]
        .s_noc_3_axi4_wvalid                ( S_AXI_0_wvalid        [3]         ),//(o)
        .s_noc_3_axi4_wready                ( S_AXI_0_wready        [3]         ),//(i)
        .s_noc_3_axi4_bid                   ( S_AXI_0_bid           [3]         ),//(i)[6:0]
        .s_noc_3_axi4_bresp                 ( S_AXI_0_bresp         [3]         ),//(i)[1:0]
        .s_noc_3_axi4_bvalid                ( S_AXI_0_bvalid        [3]         ),//(i)
        .s_noc_3_axi4_bready                ( S_AXI_0_bready        [3]         ),//(o)
        .s_noc_3_axi4_arid                  ( S_AXI_0_arid          [3]         ),//(o)[6:0]
        .s_noc_3_axi4_araddr                ( S_AXI_0_araddr        [3]         ),//(o)[43:0]
        .s_noc_3_axi4_arlen                 ( S_AXI_0_arlen         [3]         ),//(o)[7:0]
        .s_noc_3_axi4_arsize                ( S_AXI_0_arsize        [3]         ),//(o)[2:0]
        .s_noc_3_axi4_arburst               ( S_AXI_0_arburst       [3]         ),//(o)[1:0]
        .s_noc_3_axi4_arlock                ( S_AXI_0_arlock        [3]         ),//(o)
        .s_noc_3_axi4_arprot                ( S_AXI_0_arprot        [3]         ),//(o)[  2:0]
        .s_noc_3_axi4_arqos                 ( S_AXI_0_arqos         [3]         ),//(o)[  3:0]
        .s_noc_3_axi4_aruser                ( S_AXI_0_aruser        [3]         ),//(o)[ 10:0]
        .s_noc_3_axi4_arvalid               ( S_AXI_0_arvalid       [3]         ),//(o)
        .s_noc_3_axi4_arready               ( S_AXI_0_arready       [3]         ),//(i)
        .s_noc_3_axi4_rid                   ( S_AXI_0_rid           [3]         ),//(i)[6:0]
        .s_noc_3_axi4_rdata                 ( S_AXI_0_rdata         [3]         ),//(i)[255:0]
        .s_noc_3_axi4_rresp                 ( S_AXI_0_rresp         [3]         ),//(i)[1:0]
        .s_noc_3_axi4_rlast                 ( S_AXI_0_rlast         [3]         ),//(i)[  0:0]
        .s_noc_3_axi4_ruser                 ( S_AXI_0_ruser         [3]         ),//(i)[ 31:0]
        .s_noc_3_axi4_rvalid                ( S_AXI_0_rvalid        [3]         ),//(i)
        .s_noc_3_axi4_rready                ( S_AXI_0_rready        [3]         ),//(o)
    //noc 4
        .s_noc_4_axi4_awid                  ( S_AXI_0_awid          [4]         ),//(o)[6:0]
        .s_noc_4_axi4_awaddr                ( S_AXI_0_awaddr        [4]         ),//(o)[43:0]
        .s_noc_4_axi4_awlen                 ( S_AXI_0_awlen         [4]         ),//(o)[7:0]
        .s_noc_4_axi4_awsize                ( S_AXI_0_awsize        [4]         ),//(o)[2:0]
        .s_noc_4_axi4_awburst               ( S_AXI_0_awburst       [4]         ),//(o)[1:0]
        .s_noc_4_axi4_awlock                ( S_AXI_0_awlock        [4]         ),//(o)
        .s_noc_4_axi4_awprot                ( S_AXI_0_awprot        [4]         ),//(o)[2:0]
        .s_noc_4_axi4_awqos                 ( S_AXI_0_awqos         [4]         ),//(o)[3:0]
        .s_noc_4_axi4_awuser                ( S_AXI_0_awuser        [4]         ),//(o)[10:0]
        .s_noc_4_axi4_awvalid               ( S_AXI_0_awvalid       [4]         ),//(o)
        .s_noc_4_axi4_awready               ( S_AXI_0_awready       [4]         ),//(i)
        .s_noc_4_axi4_wdata                 ( S_AXI_0_wdata         [4]         ),//(o)[255:0]
        .s_noc_4_axi4_wstrb                 ( S_AXI_0_wstrb         [4]         ),//(o)[31:0]
        .s_noc_4_axi4_wlast                 ( S_AXI_0_wlast         [4]         ),//(o)
        .s_noc_4_axi4_wuser                 ( S_AXI_0_wuser         [4]         ),//(o)[31:0]
        .s_noc_4_axi4_wvalid                ( S_AXI_0_wvalid        [4]         ),//(o)
        .s_noc_4_axi4_wready                ( S_AXI_0_wready        [4]         ),//(i)
        .s_noc_4_axi4_bid                   ( S_AXI_0_bid           [4]         ),//(i)[6:0]
        .s_noc_4_axi4_bresp                 ( S_AXI_0_bresp         [4]         ),//(i)[1:0]
        .s_noc_4_axi4_bvalid                ( S_AXI_0_bvalid        [4]         ),//(i)
        .s_noc_4_axi4_bready                ( S_AXI_0_bready        [4]         ),//(o)
        .s_noc_4_axi4_arid                  ( S_AXI_0_arid          [4]         ),//(o)[6:0]
        .s_noc_4_axi4_araddr                ( S_AXI_0_araddr        [4]         ),//(o)[43:0]
        .s_noc_4_axi4_arlen                 ( S_AXI_0_arlen         [4]         ),//(o)[7:0]
        .s_noc_4_axi4_arsize                ( S_AXI_0_arsize        [4]         ),//(o)[2:0]
        .s_noc_4_axi4_arburst               ( S_AXI_0_arburst       [4]         ),//(o)[1:0]
        .s_noc_4_axi4_arlock                ( S_AXI_0_arlock        [4]         ),//(o)
        .s_noc_4_axi4_arprot                ( S_AXI_0_arprot        [4]         ),//(o)[  2:0]
        .s_noc_4_axi4_arqos                 ( S_AXI_0_arqos         [4]         ),//(o)[  3:0]
        .s_noc_4_axi4_aruser                ( S_AXI_0_aruser        [4]         ),//(o)[ 10:0]
        .s_noc_4_axi4_arvalid               ( S_AXI_0_arvalid       [4]         ),//(o)
        .s_noc_4_axi4_arready               ( S_AXI_0_arready       [4]         ),//(i)
        .s_noc_4_axi4_rid                   ( S_AXI_0_rid           [4]         ),//(i)[6:0]
        .s_noc_4_axi4_rdata                 ( S_AXI_0_rdata         [4]         ),//(i)[255:0]
        .s_noc_4_axi4_rresp                 ( S_AXI_0_rresp         [4]         ),//(i)[1:0]
        .s_noc_4_axi4_rlast                 ( S_AXI_0_rlast         [4]         ),//(i)[  0:0]
        .s_noc_4_axi4_ruser                 ( S_AXI_0_ruser         [4]         ),//(i)[ 31:0]
        .s_noc_4_axi4_rvalid                ( S_AXI_0_rvalid        [4]         ),//(i)
        .s_noc_4_axi4_rready                ( S_AXI_0_rready        [4]         ),//(o)
    //noc 5
        .s_noc_5_axi4_awid                  ( S_AXI_0_awid          [5]         ),//(o)[6:0]
        .s_noc_5_axi4_awaddr                ( S_AXI_0_awaddr        [5]         ),//(o)[43:0]
        .s_noc_5_axi4_awlen                 ( S_AXI_0_awlen         [5]         ),//(o)[7:0]
        .s_noc_5_axi4_awsize                ( S_AXI_0_awsize        [5]         ),//(o)[2:0]
        .s_noc_5_axi4_awburst               ( S_AXI_0_awburst       [5]         ),//(o)[1:0]
        .s_noc_5_axi4_awlock                ( S_AXI_0_awlock        [5]         ),//(o)
        .s_noc_5_axi4_awprot                ( S_AXI_0_awprot        [5]         ),//(o)[2:0]
        .s_noc_5_axi4_awqos                 ( S_AXI_0_awqos         [5]         ),//(o)[3:0]
        .s_noc_5_axi4_awuser                ( S_AXI_0_awuser        [5]         ),//(o)[10:0]
        .s_noc_5_axi4_awvalid               ( S_AXI_0_awvalid       [5]         ),//(o)
        .s_noc_5_axi4_awready               ( S_AXI_0_awready       [5]         ),//(i)
        .s_noc_5_axi4_wdata                 ( S_AXI_0_wdata         [5]         ),//(o)[255:0]
        .s_noc_5_axi4_wstrb                 ( S_AXI_0_wstrb         [5]         ),//(o)[31:0]
        .s_noc_5_axi4_wlast                 ( S_AXI_0_wlast         [5]         ),//(o)
        .s_noc_5_axi4_wuser                 ( S_AXI_0_wuser         [5]         ),//(o)[31:0]
        .s_noc_5_axi4_wvalid                ( S_AXI_0_wvalid        [5]         ),//(o)
        .s_noc_5_axi4_wready                ( S_AXI_0_wready        [5]         ),//(i)
        .s_noc_5_axi4_bid                   ( S_AXI_0_bid           [5]         ),//(i)[6:0]
        .s_noc_5_axi4_bresp                 ( S_AXI_0_bresp         [5]         ),//(i)[1:0]
        .s_noc_5_axi4_bvalid                ( S_AXI_0_bvalid        [5]         ),//(i)
        .s_noc_5_axi4_bready                ( S_AXI_0_bready        [5]         ),//(o)
        .s_noc_5_axi4_arid                  ( S_AXI_0_arid          [5]         ),//(o)[6:0]
        .s_noc_5_axi4_araddr                ( S_AXI_0_araddr        [5]         ),//(o)[43:0]
        .s_noc_5_axi4_arlen                 ( S_AXI_0_arlen         [5]         ),//(o)[7:0]
        .s_noc_5_axi4_arsize                ( S_AXI_0_arsize        [5]         ),//(o)[2:0]
        .s_noc_5_axi4_arburst               ( S_AXI_0_arburst       [5]         ),//(o)[1:0]
        .s_noc_5_axi4_arlock                ( S_AXI_0_arlock        [5]         ),//(o)
        .s_noc_5_axi4_arprot                ( S_AXI_0_arprot        [5]         ),//(o)[  2:0]
        .s_noc_5_axi4_arqos                 ( S_AXI_0_arqos         [5]         ),//(o)[  3:0]
        .s_noc_5_axi4_aruser                ( S_AXI_0_aruser        [5]         ),//(o)[ 10:0]
        .s_noc_5_axi4_arvalid               ( S_AXI_0_arvalid       [5]         ),//(o)
        .s_noc_5_axi4_arready               ( S_AXI_0_arready       [5]         ),//(i)
        .s_noc_5_axi4_rid                   ( S_AXI_0_rid           [5]         ),//(i)[6:0]
        .s_noc_5_axi4_rdata                 ( S_AXI_0_rdata         [5]         ),//(i)[255:0]
        .s_noc_5_axi4_rresp                 ( S_AXI_0_rresp         [5]         ),//(i)[1:0]
        .s_noc_5_axi4_rlast                 ( S_AXI_0_rlast         [5]         ),//(i)[  0:0]
        .s_noc_5_axi4_ruser                 ( S_AXI_0_ruser         [5]         ),//(i)[ 31:0]
        .s_noc_5_axi4_rvalid                ( S_AXI_0_rvalid        [5]         ),//(i)
        .s_noc_5_axi4_rready                ( S_AXI_0_rready        [5]         ),//(o)
    //noc 6
        .s_noc_6_axi4_awid                  ( S_AXI_0_awid          [6]         ),//(o)[6:0]
        .s_noc_6_axi4_awaddr                ( S_AXI_0_awaddr        [6]         ),//(o)[43:0]
        .s_noc_6_axi4_awlen                 ( S_AXI_0_awlen         [6]         ),//(o)[7:0]
        .s_noc_6_axi4_awsize                ( S_AXI_0_awsize        [6]         ),//(o)[2:0]
        .s_noc_6_axi4_awburst               ( S_AXI_0_awburst       [6]         ),//(o)[1:0]
        .s_noc_6_axi4_awlock                ( S_AXI_0_awlock        [6]         ),//(o)
        .s_noc_6_axi4_awprot                ( S_AXI_0_awprot        [6]         ),//(o)[2:0]
        .s_noc_6_axi4_awqos                 ( S_AXI_0_awqos         [6]         ),//(o)[3:0]
        .s_noc_6_axi4_awuser                ( S_AXI_0_awuser        [6]         ),//(o)[10:0]
        .s_noc_6_axi4_awvalid               ( S_AXI_0_awvalid       [6]         ),//(o)
        .s_noc_6_axi4_awready               ( S_AXI_0_awready       [6]         ),//(i)
        .s_noc_6_axi4_wdata                 ( S_AXI_0_wdata         [6]         ),//(o)[255:0]
        .s_noc_6_axi4_wstrb                 ( S_AXI_0_wstrb         [6]         ),//(o)[31:0]
        .s_noc_6_axi4_wlast                 ( S_AXI_0_wlast         [6]         ),//(o)
        .s_noc_6_axi4_wuser                 ( S_AXI_0_wuser         [6]         ),//(o)[31:0]
        .s_noc_6_axi4_wvalid                ( S_AXI_0_wvalid        [6]         ),//(o)
        .s_noc_6_axi4_wready                ( S_AXI_0_wready        [6]         ),//(i)
        .s_noc_6_axi4_bid                   ( S_AXI_0_bid           [6]         ),//(i)[6:0]
        .s_noc_6_axi4_bresp                 ( S_AXI_0_bresp         [6]         ),//(i)[1:0]
        .s_noc_6_axi4_bvalid                ( S_AXI_0_bvalid        [6]         ),//(i)
        .s_noc_6_axi4_bready                ( S_AXI_0_bready        [6]         ),//(o)
        .s_noc_6_axi4_arid                  ( S_AXI_0_arid          [6]         ),//(o)[6:0]
        .s_noc_6_axi4_araddr                ( S_AXI_0_araddr        [6]         ),//(o)[43:0]
        .s_noc_6_axi4_arlen                 ( S_AXI_0_arlen         [6]         ),//(o)[7:0]
        .s_noc_6_axi4_arsize                ( S_AXI_0_arsize        [6]         ),//(o)[2:0]
        .s_noc_6_axi4_arburst               ( S_AXI_0_arburst       [6]         ),//(o)[1:0]
        .s_noc_6_axi4_arlock                ( S_AXI_0_arlock        [6]         ),//(o)
        .s_noc_6_axi4_arprot                ( S_AXI_0_arprot        [6]         ),//(o)[  2:0]
        .s_noc_6_axi4_arqos                 ( S_AXI_0_arqos         [6]         ),//(o)[  3:0]
        .s_noc_6_axi4_aruser                ( S_AXI_0_aruser        [6]         ),//(o)[ 10:0]
        .s_noc_6_axi4_arvalid               ( S_AXI_0_arvalid       [6]         ),//(o)
        .s_noc_6_axi4_arready               ( S_AXI_0_arready       [6]         ),//(i)
        .s_noc_6_axi4_rid                   ( S_AXI_0_rid           [6]         ),//(i)[6:0]
        .s_noc_6_axi4_rdata                 ( S_AXI_0_rdata         [6]         ),//(i)[255:0]
        .s_noc_6_axi4_rresp                 ( S_AXI_0_rresp         [6]         ),//(i)[1:0]
        .s_noc_6_axi4_rlast                 ( S_AXI_0_rlast         [6]         ),//(i)[  0:0]
        .s_noc_6_axi4_ruser                 ( S_AXI_0_ruser         [6]         ),//(i)[ 31:0]
        .s_noc_6_axi4_rvalid                ( S_AXI_0_rvalid        [6]         ),//(i)
        .s_noc_6_axi4_rready                ( S_AXI_0_rready        [6]         ),//(o)
    //noc 7
        .s_noc_7_axi4_awid                  ( S_AXI_0_awid          [7]         ),//(o)[6:0]
        .s_noc_7_axi4_awaddr                ( S_AXI_0_awaddr        [7]         ),//(o)[43:0]
        .s_noc_7_axi4_awlen                 ( S_AXI_0_awlen         [7]         ),//(o)[7:0]
        .s_noc_7_axi4_awsize                ( S_AXI_0_awsize        [7]         ),//(o)[2:0]
        .s_noc_7_axi4_awburst               ( S_AXI_0_awburst       [7]         ),//(o)[1:0]
        .s_noc_7_axi4_awlock                ( S_AXI_0_awlock        [7]         ),//(o)
        .s_noc_7_axi4_awprot                ( S_AXI_0_awprot        [7]         ),//(o)[2:0]
        .s_noc_7_axi4_awqos                 ( S_AXI_0_awqos         [7]         ),//(o)[3:0]
        .s_noc_7_axi4_awuser                ( S_AXI_0_awuser        [7]         ),//(o)[10:0]
        .s_noc_7_axi4_awvalid               ( S_AXI_0_awvalid       [7]         ),//(o)
        .s_noc_7_axi4_awready               ( S_AXI_0_awready       [7]         ),//(i)
        .s_noc_7_axi4_wdata                 ( S_AXI_0_wdata         [7]         ),//(o)[255:0]
        .s_noc_7_axi4_wstrb                 ( S_AXI_0_wstrb         [7]         ),//(o)[31:0]
        .s_noc_7_axi4_wlast                 ( S_AXI_0_wlast         [7]         ),//(o)
        .s_noc_7_axi4_wuser                 ( S_AXI_0_wuser         [7]         ),//(o)[31:0]
        .s_noc_7_axi4_wvalid                ( S_AXI_0_wvalid        [7]         ),//(o)
        .s_noc_7_axi4_wready                ( S_AXI_0_wready        [7]         ),//(i)
        .s_noc_7_axi4_bid                   ( S_AXI_0_bid           [7]         ),//(i)[6:0]
        .s_noc_7_axi4_bresp                 ( S_AXI_0_bresp         [7]         ),//(i)[1:0]
        .s_noc_7_axi4_bvalid                ( S_AXI_0_bvalid        [7]         ),//(i)
        .s_noc_7_axi4_bready                ( S_AXI_0_bready        [7]         ),//(o)
        .s_noc_7_axi4_arid                  ( S_AXI_0_arid          [7]         ),//(o)[6:0]
        .s_noc_7_axi4_araddr                ( S_AXI_0_araddr        [7]         ),//(o)[43:0]
        .s_noc_7_axi4_arlen                 ( S_AXI_0_arlen         [7]         ),//(o)[7:0]
        .s_noc_7_axi4_arsize                ( S_AXI_0_arsize        [7]         ),//(o)[2:0]
        .s_noc_7_axi4_arburst               ( S_AXI_0_arburst       [7]         ),//(o)[1:0]
        .s_noc_7_axi4_arlock                ( S_AXI_0_arlock        [7]         ),//(o)
        .s_noc_7_axi4_arprot                ( S_AXI_0_arprot        [7]         ),//(o)[  2:0]
        .s_noc_7_axi4_arqos                 ( S_AXI_0_arqos         [7]         ),//(o)[  3:0]
        .s_noc_7_axi4_aruser                ( S_AXI_0_aruser        [7]         ),//(o)[ 10:0]
        .s_noc_7_axi4_arvalid               ( S_AXI_0_arvalid       [7]         ),//(o)
        .s_noc_7_axi4_arready               ( S_AXI_0_arready       [7]         ),//(i)
        .s_noc_7_axi4_rid                   ( S_AXI_0_rid           [7]         ),//(i)[6:0]
        .s_noc_7_axi4_rdata                 ( S_AXI_0_rdata         [7]         ),//(i)[255:0]
        .s_noc_7_axi4_rresp                 ( S_AXI_0_rresp         [7]         ),//(i)[1:0]
        .s_noc_7_axi4_rlast                 ( S_AXI_0_rlast         [7]         ),//(i)[  0:0]
        .s_noc_7_axi4_ruser                 ( S_AXI_0_ruser         [7]         ),//(i)[ 31:0]
        .s_noc_7_axi4_rvalid                ( S_AXI_0_rvalid        [7]         ),//(i)
        .s_noc_7_axi4_rready                ( S_AXI_0_rready        [7]         ) //(o)
    );

     hbm_hub #(
        .p_noc_num                          ( 8                                )
    )u_hbm_hub_8_15(
        .axi4_0_clk                         ( s_mst_aclk                        ),//(i)
        .axi4_0_reset_n                     ( s_mst_aresetn                     ),//(i)
        // .noc_clk                            ( s_mst_aclk                        ),//(i)
        // .noc_reset_n                        ( s_mst_aresetn                     ),//(i)
    // axi0
        .s_axi4_0_awid                      ( 5'd0                              ),//(i)[4:0]
        .s_axi4_0_awaddr                    ( /*{32'h0,axi4_awaddr[0][31:0]}*/  {30'h0,axi4_awaddr[2][33:0]}    ),//(i)[63:0]
        .s_axi4_0_awlen                     ( axi4_awlen        [2]             ),//(i)[7:0]
        .s_axi4_0_awsize                    ( axi4_awsize       [2]             ),//(i)[2:0]
        .s_axi4_0_awburst                   ( axi4_awburst      [2]             ),//(i)[1:0]
        .s_axi4_0_awvalid                   ( axi4_awvalid      [2]             ),//(i)
        .s_axi4_0_awready                   ( axi4_awready      [2]             ),//(o)
        .s_axi4_0_wdata                     ( axi4_wdata        [2]             ),//(i)[1023:0]
        .s_axi4_0_wstrb                     ( axi4_wstrb        [2]             ),//(i)[127:0]
        .s_axi4_0_wlast                     ( axi4_wlast        [2]             ),//(i)
        .s_axi4_0_wuser                     ( /*{96'h0,axi4_wuser [0][31:0]}*/ 128'h0     ),//(i)[127:0]
        .s_axi4_0_wvalid                    ( axi4_wvalid       [2]             ),//(i)
        .s_axi4_0_wready                    ( axi4_wready       [2]             ),//(o)
        .s_axi4_0_bid                       (                                   ),//(o)[4:0]
        .s_axi4_0_bresp                     ( axi4_bresp        [2]             ),//(o)[1:0]
        .s_axi4_0_bvalid                    ( axi4_bvalid       [2]             ),//(o)
        .s_axi4_0_bready                    ( axi4_bready       [2]             ),//(i)
        .s_axi4_0_arid                      ( 5'd0                              ),//(i)[4:0]
        .s_axi4_0_araddr                    ( /*{32'h0,axi4_araddr[0][31:0]}*/{30'h0,axi4_araddr[2][33:0]}      ),//(i)[63:0]
        .s_axi4_0_arlen                     ( axi4_arlen        [2]             ),//(i)[7:0]
        .s_axi4_0_arsize                    ( axi4_arsize       [2]             ),//(i)[2:0]
        .s_axi4_0_arburst                   ( axi4_arburst      [2]             ),//(i)[1:0]
        .s_axi4_0_arvalid                   ( axi4_arvalid      [2]             ),//(i)
        .s_axi4_0_arready                   ( axi4_arready      [2]             ),//(o)
        .s_axi4_0_rid                       (   ),//(o)[4:0]
        .s_axi4_0_rdata                     ( axi4_rdata        [2]             ),//(o)[1023:0]
        .s_axi4_0_rresp                     ( axi4_rresp        [2]             ),//(o)[1:0]
        .s_axi4_0_rlast                     ( axi4_rlast        [2]             ),//(o)
        .s_axi4_0_ruser                     ( axi4_ruser        [2]             ),//(o)[127:0]
        .s_axi4_0_rvalid                    ( axi4_rvalid       [2]             ),//(o)
        .s_axi4_0_rready                    ( axi4_rready       [2]             ),//(i)

        // .s_axi4_0_awid                      ( 5'b0                              ),//(i)[4:0]
        // .s_axi4_0_awaddr                    ( 64'h0                             ),//(i)[63:0]
        // .s_axi4_0_awlen                     ( 8'h0                              ),//(i)[7:0]
        // .s_axi4_0_awsize                    ( 3'b0                              ),//(i)[2:0]
        // .s_axi4_0_awburst                   ( 2'b0                              ),//(i)[1:0]
        // .s_axi4_0_awvalid                   ( 1'b0                              ),//(i)
        // .s_axi4_0_awready                   ( ),//(o)
        // .s_axi4_0_wdata                     ( 1024'h0                           ),//(i)[1023:0]
        // .s_axi4_0_wstrb                     ( 128'h0                            ),//(i)[127:0]
        // .s_axi4_0_wlast                     ( 1'b0                              ),//(i)
        // .s_axi4_0_wuser                     ( 128'd0                            ),//(i)[127:0]
        // .s_axi4_0_wvalid                    ( 1'b0                              ),//(i)
        // .s_axi4_0_wready                    ( ),//(o)
        // .s_axi4_0_bid                       ( ),//(o)[4:0]
        // .s_axi4_0_bresp                     ( ),//(o)[1:0]
        // .s_axi4_0_bvalid                    ( ),//(o)
        // .s_axi4_0_bready                    ( 1'b0                              ),//(i)

        // .s_axi4_0_arid                      ( 5'h0                              ),//(i)[4:0]
        // .s_axi4_0_araddr                    ( 64'h0                             ),//(i)[63:0]
        // .s_axi4_0_arlen                     ( 8'h0                              ),//(i)[7:0]
        // .s_axi4_0_arsize                    ( 3'b0                              ),//(i)[2:0]
        // .s_axi4_0_arburst                   ( 2'b0                              ),//(i)[1:0]
        // .s_axi4_0_arvalid                   ( 1'b0                              ),//(i)
        // .s_axi4_0_arready                   ( ),//(o)
        // .s_axi4_0_rid                       ( ),//(o)[4:0]
        // .s_axi4_0_rdata                     ( ),//(o)[1023:0]
        // .s_axi4_0_rresp                     ( ),//(o)[1:0]
        // .s_axi4_0_rlast                     ( ),//(o)
        // .s_axi4_0_ruser                     ( ),//(o)[127:0]
        // .s_axi4_0_rvalid                    ( ),//(o)
        // .s_axi4_0_rready                    ( 1'b0                              ),//(i)
    //axi1
        .s_axi4_1_awid                      (5'd0                               ),//(i)[4:0]
        .s_axi4_1_awaddr                    (/*{32'h0,axi4_awaddr[1][31:0]}*/{30'h0,axi4_awaddr[3][33:0]}       ),//(i)[63:0]
        .s_axi4_1_awlen                     (axi4_awlen        [3]              ),//(i)[7:0]
        .s_axi4_1_awsize                    (axi4_awsize       [3]              ),//(i)[2:0]
        .s_axi4_1_awburst                   (axi4_awburst      [3]              ),//(i)[1:0]
        .s_axi4_1_awvalid                   (axi4_awvalid      [3]              ),//(i)
        .s_axi4_1_awready                   (axi4_awready      [3]              ),//(o)
        .s_axi4_1_wdata                     (axi4_wdata        [3]              ),//(i)[1023:0]
        .s_axi4_1_wstrb                     (axi4_wstrb        [3]              ),//(i)[127:0]
        .s_axi4_1_wlast                     (axi4_wlast        [3]              ),//(i)
        .s_axi4_1_wuser                     (/*{96'h0,axi4_wuser [1][31:0]}*/128'h0       ),//(i)[127:0]
        .s_axi4_1_wvalid                    (axi4_wvalid       [3]              ),//(i)
        .s_axi4_1_wready                    (axi4_wready       [3]              ),//(o)
        .s_axi4_1_bid                       (                                   ),//(o)[4:0]
        .s_axi4_1_bresp                     (axi4_bresp        [3]              ),//(o)[1:0]
        .s_axi4_1_bvalid                    (axi4_bvalid       [3]              ),//(o)
        .s_axi4_1_bready                    (axi4_bready       [3]              ),//(i)
        .s_axi4_1_arid                      (5'd0                               ),//(i)[4:0]
        .s_axi4_1_araddr                    (/*{32'h0,axi4_araddr[1][31:0]}*/{30'h0,axi4_araddr[3][33:0]}       ),//(i)[63:0]
        .s_axi4_1_arlen                     (axi4_arlen        [3]              ),//(i)[7:0]
        .s_axi4_1_arsize                    (axi4_arsize       [3]              ),//(i)[2:0]
        .s_axi4_1_arburst                   (axi4_arburst      [3]              ),//(i)[1:0]
        .s_axi4_1_arvalid                   (axi4_arvalid      [3]              ),//(i)
        .s_axi4_1_arready                   (axi4_arready      [3]              ),//(o)
        .s_axi4_1_rid                       (  ),//(o)[4:0]
        .s_axi4_1_rdata                     (axi4_rdata        [3]              ),//(o)[1023:0]
        .s_axi4_1_rresp                     (axi4_rresp        [3]              ),//(o)[1:0]
        .s_axi4_1_rlast                     (axi4_rlast        [3]              ),//(o)
        .s_axi4_1_ruser                     (axi4_ruser        [3]              ),//(o)[127:0]
        .s_axi4_1_rvalid                    (axi4_rvalid       [3]              ),//(o)
        .s_axi4_1_rready                    (axi4_rready       [3]              ),//(i)

        // .s_axi4_1_awid                      ( 5'b0                              ),//(i)[4:0]
        // .s_axi4_1_awaddr                    ( 64'h0                             ),//(i)[63:0]
        // .s_axi4_1_awlen                     ( 8'h0                              ),//(i)[7:0]
        // .s_axi4_1_awsize                    ( 3'b0                              ),//(i)[2:0]
        // .s_axi4_1_awburst                   ( 2'b0                              ),//(i)[1:0]
        // .s_axi4_1_awvalid                   ( 1'b0                              ),//(i)
        // .s_axi4_1_awready                   ( ),//(o)
        // .s_axi4_1_wdata                     ( 1024'h0                           ),//(i)[1023:0]
        // .s_axi4_1_wstrb                     ( 128'h0                            ),//(i)[127:0]
        // .s_axi4_1_wlast                     ( 1'b0                              ),//(i)
        // .s_axi4_1_wuser                     ( 128'd0                            ),//(i)[127:0]
        // .s_axi4_1_wvalid                    ( 1'b0                              ),//(i)
        // .s_axi4_1_wready                    ( ),//(o)
        // .s_axi4_1_bid                       ( ),//(o)[4:0]
        // .s_axi4_1_bresp                     ( ),//(o)[1:0]
        // .s_axi4_1_bvalid                    ( ),//(o)
        // .s_axi4_1_bready                    ( 1'b0                              ),//(i)
        // .s_axi4_1_arid                      ( 5'h0                              ),//(i)[4:0]
        // .s_axi4_1_araddr                    ( 64'h0                             ),//(i)[63:0]
        // .s_axi4_1_arlen                     ( 8'h0                              ),//(i)[7:0]
        // .s_axi4_1_arsize                    ( 3'b0                              ),//(i)[2:0]
        // .s_axi4_1_arburst                   ( 2'b0                              ),//(i)[1:0]
        // .s_axi4_1_arvalid                   ( 1'b0                              ),//(i)
        // .s_axi4_1_arready                   ( ),//(o)
        // .s_axi4_1_rid                       ( ),//(o)[4:0]
        // .s_axi4_1_rdata                     ( ),//(o)[1023:0]
        // .s_axi4_1_rresp                     ( ),//(o)[1:0]
        // .s_axi4_1_rlast                     ( ),//(o)
        // .s_axi4_1_ruser                     ( ),//(o)[127:0]
        // .s_axi4_1_rvalid                    ( ),//(o)
        // .s_axi4_1_rready                    ( 1'b0                              ),//(i)
    // axi2
        // .s_axi4_2_awid                      ( 5'd0                              ),//(i)[4:0]
        // .s_axi4_2_awaddr                    ( /*{32'h0,axi4_awaddr[2][31:0]}*/{30'h0,axi4_awaddr[2][33:0]}      ),//(i)[63:0]
        // .s_axi4_2_awlen                     ( axi4_awlen        [2]             ),//(i)[7:0]
        // .s_axi4_2_awsize                    ( axi4_awsize       [2]             ),//(i)[2:0]
        // .s_axi4_2_awburst                   ( axi4_awburst      [2]             ),//(i)[1:0]
        // .s_axi4_2_awvalid                   ( axi4_awvalid      [2]             ),//(i)
        // .s_axi4_2_awready                   ( axi4_awready      [2]             ),//(o)
        // .s_axi4_2_wdata                     ( axi4_wdata        [2]             ),//(i)[1023:0]
        // .s_axi4_2_wstrb                     ( axi4_wstrb        [2]             ),//(i)[127:0]
        // .s_axi4_2_wlast                     ( axi4_wlast        [2]             ),//(i)
        // .s_axi4_2_wuser                     ( /*{96'h0,axi4_wuser [2][31:0]}*/128'h0      ),//(i)[127:0]
        // .s_axi4_2_wvalid                    ( axi4_wvalid       [2]             ),//(i)
        // .s_axi4_2_wready                    ( axi4_wready       [2]             ),//(o)
        // .s_axi4_2_bid                       (                                   ),//(o)[4:0]
        // .s_axi4_2_bresp                     ( axi4_bresp        [2]             ),//(o)[1:0]
        // .s_axi4_2_bvalid                    ( axi4_bvalid       [2]             ),//(o)
        // .s_axi4_2_bready                    ( axi4_bready       [2]             ),//(i)
        // .s_axi4_2_arid                      ( 5'd0                              ),//(i)[4:0]
        // .s_axi4_2_araddr                    ( /*{32'h0,axi4_araddr[2][31:0]}*/{30'h0,axi4_araddr[2][33:0]}      ),//(i)[63:0]
        // .s_axi4_2_arlen                     ( axi4_arlen        [2]             ),//(i)[7:0]
        // .s_axi4_2_arsize                    ( axi4_arsize       [2]             ),//(i)[2:0]
        // .s_axi4_2_arburst                   ( axi4_arburst      [2]             ),//(i)[1:0]
        // .s_axi4_2_arvalid                   ( axi4_arvalid      [2]             ),//(i)
        // .s_axi4_2_arready                   ( axi4_arready      [2]             ),//(o)
        // .s_axi4_2_rid                       (                                   ),//(o)[4:0])
        // .s_axi4_2_rdata                     ( axi4_rdata        [2]             ),//(o)[1023:0]
        // .s_axi4_2_rresp                     ( axi4_rresp        [2]             ),//(o)[1:0]
        // .s_axi4_2_rlast                     ( axi4_rlast        [2]             ),//(o)
        // .s_axi4_2_ruser                     ( axi4_ruser        [2]             ),//(o)[127:0]
        // .s_axi4_2_rvalid                    ( axi4_rvalid       [2]             ),//(o)
        // .s_axi4_2_rready                    ( axi4_rready       [2]             ),//(i)

        .s_axi4_2_awid                      ( 5'b0                              ),//(i)[4:0]
        .s_axi4_2_awaddr                    ( 64'h0                             ),//(i)[63:0]
        .s_axi4_2_awlen                     ( 8'h0                              ),//(i)[7:0]
        .s_axi4_2_awsize                    ( 3'b0                              ),//(i)[2:0]
        .s_axi4_2_awburst                   ( 2'b0                              ),//(i)[1:0]
        .s_axi4_2_awvalid                   ( 1'b0                              ),//(i)
        .s_axi4_2_awready                   ( ),//(o)
        .s_axi4_2_wdata                     ( 1024'h0                           ),//(i)[1023:0]
        .s_axi4_2_wstrb                     ( 128'h0                            ),//(i)[127:0]
        .s_axi4_2_wlast                     ( 1'b0                              ),//(i)
        .s_axi4_2_wuser                     ( 128'd0                            ),//(i)[127:0]
        .s_axi4_2_wvalid                    ( 1'b0                              ),//(i)
        .s_axi4_2_wready                    ( ),//(o)
        .s_axi4_2_bid                       ( ),//(o)[4:0]
        .s_axi4_2_bresp                     ( ),//(o)[1:0]
        .s_axi4_2_bvalid                    ( ),//(o)
        .s_axi4_2_bready                    ( 1'b0                              ),//(i)
        .s_axi4_2_arid                      ( 5'h0                              ),//(i)[4:0]
        .s_axi4_2_araddr                    ( 64'h0                             ),//(i)[63:0]
        .s_axi4_2_arlen                     ( 8'h0                              ),//(i)[7:0]
        .s_axi4_2_arsize                    ( 3'b0                              ),//(i)[2:0]
        .s_axi4_2_arburst                   ( 2'b0                              ),//(i)[1:0]
        .s_axi4_2_arvalid                   ( 1'b0                              ),//(i)
        .s_axi4_2_arready                   ( ),//(o)
        .s_axi4_2_rid                       ( ),//(o)[4:0]
        .s_axi4_2_rdata                     ( ),//(o)[1023:0]
        .s_axi4_2_rresp                     ( ),//(o)[1:0]
        .s_axi4_2_rlast                     ( ),//(o)
        .s_axi4_2_ruser                     ( ),//(o)[127:0]
        .s_axi4_2_rvalid                    ( ),//(o)
        .s_axi4_2_rready                    ( 1'b0                              ),//(i)
    // axi3
        // .s_axi4_3_awid                      ( 5'd0                              ),//(i)[4:0]
        // .s_axi4_3_awaddr                    ( /*{32'b0,s_M00_AXI_awaddr      [3][31:0] }*/{30'h0,axi4_awaddr[3][33:0]} ),//(i)[63:0]
        // .s_axi4_3_awlen                     ( axi4_awlen        [3]         ),//(i)[7:0]
        // .s_axi4_3_awsize                    ( axi4_awsize       [3]         ),//(i)[2:0]
        // .s_axi4_3_awburst                   ( axi4_awburst      [3]         ),//(i)[1:0]
        // .s_axi4_3_awvalid                   ( axi4_awvalid      [3]         ),//(i)
        // .s_axi4_3_awready                   ( axi4_awready      [3]         ),//(o)
        // .s_axi4_3_wdata                     ( axi4_wdata        [3]         ),//(i)[1023:0]
        // .s_axi4_3_wstrb                     ( axi4_wstrb        [3]         ),//(i)[127:0]
        // .s_axi4_3_wlast                     ( axi4_wlast        [3]         ),//(i)
        // .s_axi4_3_wuser                     ( 128'd0                            ),//(i)[127:0]
        // .s_axi4_3_wvalid                    ( axi4_wvalid       [3]         ),//(i)
        // .s_axi4_3_wready                    ( axi4_wready       [3]         ),//(o)
        // .s_axi4_3_bid                       (                               ),//(o)[4:0]
        // .s_axi4_3_bresp                     ( axi4_bresp        [3]         ),//(o)[1:0]
        // .s_axi4_3_bvalid                    ( axi4_bvalid       [3]         ),//(o)
        // .s_axi4_3_bready                    ( axi4_bready       [3]         ),//(i)
        // .s_axi4_3_arid                      ( 5'd0         ),//(i)[4:0]
        // .s_axi4_3_araddr                    ( /*{32'h0,s_M00_AXI_araddr      [3][31:0] }*/{30'h0,axi4_araddr[3][33:0]}),//(i)[63:0]
        // .s_axi4_3_arlen                     ( axi4_arlen        [3]         ),//(i)[7:0]
        // .s_axi4_3_arsize                    ( axi4_arsize       [3]         ),//(i)[2:0]
        // .s_axi4_3_arburst                   ( axi4_arburst      [3]         ),//(i)[1:0]
        // .s_axi4_3_arvalid                   ( axi4_arvalid      [3]         ),//(i)
        // .s_axi4_3_arready                   ( axi4_arready      [3]         ),//(o)
        // .s_axi4_3_rid                       (         ),//(o)[4:0]
        // .s_axi4_3_rdata                     ( axi4_rdata        [3]         ),//(o)[1023:0]
        // .s_axi4_3_rresp                     ( axi4_rresp        [3]         ),//(o)[1:0]
        // .s_axi4_3_rlast                     ( axi4_rlast        [3]         ),//(o)
        // .s_axi4_3_ruser                     ( axi4_ruser        [3]         ),//(o)[127:0]
        // .s_axi4_3_rvalid                    ( axi4_rvalid       [3]         ),//(o)
        // .s_axi4_3_rready                    ( axi4_rready       [3]         ),//(i)
        // no use
        .s_axi4_3_awid                      ( 5'b0                              ),//(i)[4:0]
        .s_axi4_3_awaddr                    ( 64'h0                             ),//(i)[63:0]
        .s_axi4_3_awlen                     ( 8'h0                              ),//(i)[7:0]
        .s_axi4_3_awsize                    ( 3'b0                              ),//(i)[2:0]
        .s_axi4_3_awburst                   ( 2'b0                              ),//(i)[1:0]
        .s_axi4_3_awvalid                   ( 1'b0                              ),//(i)
        .s_axi4_3_awready                   ( ),//(o)
        .s_axi4_3_wdata                     ( 1024'h0                           ),//(i)[1023:0]
        .s_axi4_3_wstrb                     ( 128'h0                            ),//(i)[127:0]
        .s_axi4_3_wlast                     ( 1'b0                              ),//(i)
        .s_axi4_3_wuser                     ( 128'd0                            ),//(i)[127:0]
        .s_axi4_3_wvalid                    ( 1'b0                              ),//(i)
        .s_axi4_3_wready                    ( ),//(o)
        .s_axi4_3_bid                       ( ),//(o)[4:0]
        .s_axi4_3_bresp                     ( ),//(o)[1:0]
        .s_axi4_3_bvalid                    ( ),//(o)
        .s_axi4_3_bready                    ( 1'b0                              ),//(i)
        .s_axi4_3_arid                      ( 5'h0                              ),//(i)[4:0]
        .s_axi4_3_araddr                    ( 64'h0                             ),//(i)[63:0]
        .s_axi4_3_arlen                     ( 8'h0                              ),//(i)[7:0]
        .s_axi4_3_arsize                    ( 3'b0                              ),//(i)[2:0]
        .s_axi4_3_arburst                   ( 2'b0                              ),//(i)[1:0]
        .s_axi4_3_arvalid                   ( 1'b0                              ),//(i)
        .s_axi4_3_arready                   ( ),//(o)
        .s_axi4_3_rid                       ( ),//(o)[4:0]
        .s_axi4_3_rdata                     ( ),//(o)[1023:0]
        .s_axi4_3_rresp                     ( ),//(o)[1:0]
        .s_axi4_3_rlast                     ( ),//(o)
        .s_axi4_3_ruser                     ( ),//(o)[127:0]
        .s_axi4_3_rvalid                    ( ),//(o)
        .s_axi4_3_rready                    ( 1'b0                              ),//(i)
    //noc 0
        .s_noc_0_axi4_awid                  ( S_AXI_0_awid          [8]         ),//(o)[6:0]
        .s_noc_0_axi4_awaddr                ( S_AXI_0_awaddr        [8]         ),//(o)[43:0]
        .s_noc_0_axi4_awlen                 ( S_AXI_0_awlen         [8]         ),//(o)[7:0]
        .s_noc_0_axi4_awsize                ( S_AXI_0_awsize        [8]         ),//(o)[2:0]
        .s_noc_0_axi4_awburst               ( S_AXI_0_awburst       [8]         ),//(o)[1:0]
        .s_noc_0_axi4_awlock                ( S_AXI_0_awlock        [8]         ),//(o)
        .s_noc_0_axi4_awprot                ( S_AXI_0_awprot        [8]         ),//(o)[2:0]
        .s_noc_0_axi4_awqos                 ( S_AXI_0_awqos         [8]         ),//(o)[3:0]
        .s_noc_0_axi4_awuser                ( S_AXI_0_awuser        [8]         ),//(o)[10:0]
        .s_noc_0_axi4_awvalid               ( S_AXI_0_awvalid       [8]         ),//(o)
        .s_noc_0_axi4_awready               ( S_AXI_0_awready       [8]         ),//(i)
        .s_noc_0_axi4_wdata                 ( S_AXI_0_wdata         [8]         ),//(o)[255:0]
        .s_noc_0_axi4_wstrb                 ( S_AXI_0_wstrb         [8]         ),//(o)[31:0]
        .s_noc_0_axi4_wlast                 ( S_AXI_0_wlast         [8]         ),//(o)
        .s_noc_0_axi4_wuser                 ( S_AXI_0_wuser         [8]         ),//(o)[31:0]
        .s_noc_0_axi4_wvalid                ( S_AXI_0_wvalid        [8]         ),//(o)
        .s_noc_0_axi4_wready                ( S_AXI_0_wready        [8]         ),//(i)
        .s_noc_0_axi4_bid                   ( S_AXI_0_bid           [8]         ),//(i)[6:0]
        .s_noc_0_axi4_bresp                 ( S_AXI_0_bresp         [8]         ),//(i)[1:0]
        .s_noc_0_axi4_bvalid                ( S_AXI_0_bvalid        [8]         ),//(i)
        .s_noc_0_axi4_bready                ( S_AXI_0_bready        [8]         ),//(o)
        .s_noc_0_axi4_arid                  ( S_AXI_0_arid          [8]         ),//(o)[6:0]
        .s_noc_0_axi4_araddr                ( S_AXI_0_araddr        [8]         ),//(o)[43:0]
        .s_noc_0_axi4_arlen                 ( S_AXI_0_arlen         [8]         ),//(o)[7:0]
        .s_noc_0_axi4_arsize                ( S_AXI_0_arsize        [8]         ),//(o)[2:0]
        .s_noc_0_axi4_arburst               ( S_AXI_0_arburst       [8]         ),//(o)[1:0]
        .s_noc_0_axi4_arlock                ( S_AXI_0_arlock        [8]         ),//(o)
        .s_noc_0_axi4_arprot                ( S_AXI_0_arprot        [8]         ),//(o)[  2:0]
        .s_noc_0_axi4_arqos                 ( S_AXI_0_arqos         [8]         ),//(o)[  3:0]
        .s_noc_0_axi4_aruser                ( S_AXI_0_aruser        [8]         ),//(o)[ 10:0]
        .s_noc_0_axi4_arvalid               ( S_AXI_0_arvalid       [8]         ),//(o)
        .s_noc_0_axi4_arready               ( S_AXI_0_arready       [8]         ),//(i)
        .s_noc_0_axi4_rid                   ( S_AXI_0_rid           [8]         ),//(i)[6:0]
        .s_noc_0_axi4_rdata                 ( S_AXI_0_rdata         [8]         ),//(i)[255:0]
        .s_noc_0_axi4_rresp                 ( S_AXI_0_rresp         [8]         ),//(i)[1:0]
        .s_noc_0_axi4_rlast                 ( S_AXI_0_rlast         [8]         ),//(i)[  0:0]
        .s_noc_0_axi4_ruser                 ( S_AXI_0_ruser         [8]         ),//(i)[ 31:0]
        .s_noc_0_axi4_rvalid                ( S_AXI_0_rvalid        [8]         ),//(i)
        .s_noc_0_axi4_rready                ( S_AXI_0_rready        [8]         ),//(o)
    //noc 1
        .s_noc_1_axi4_awid                  ( S_AXI_0_awid          [9]         ),//(o)[6:0]
        .s_noc_1_axi4_awaddr                ( S_AXI_0_awaddr        [9]         ),//(o)[43:0]
        .s_noc_1_axi4_awlen                 ( S_AXI_0_awlen         [9]         ),//(o)[7:0]
        .s_noc_1_axi4_awsize                ( S_AXI_0_awsize        [9]         ),//(o)[2:0]
        .s_noc_1_axi4_awburst               ( S_AXI_0_awburst       [9]         ),//(o)[1:0]
        .s_noc_1_axi4_awlock                ( S_AXI_0_awlock        [9]         ),//(o)
        .s_noc_1_axi4_awprot                ( S_AXI_0_awprot        [9]         ),//(o)[2:0]
        .s_noc_1_axi4_awqos                 ( S_AXI_0_awqos         [9]         ),//(o)[3:0]
        .s_noc_1_axi4_awuser                ( S_AXI_0_awuser        [9]         ),//(o)[10:0]
        .s_noc_1_axi4_awvalid               ( S_AXI_0_awvalid       [9]         ),//(o)
        .s_noc_1_axi4_awready               ( S_AXI_0_awready       [9]         ),//(i)
        .s_noc_1_axi4_wdata                 ( S_AXI_0_wdata         [9]         ),//(o)[255:0]
        .s_noc_1_axi4_wstrb                 ( S_AXI_0_wstrb         [9]         ),//(o)[31:0]
        .s_noc_1_axi4_wlast                 ( S_AXI_0_wlast         [9]         ),//(o)
        .s_noc_1_axi4_wuser                 ( S_AXI_0_wuser         [9]         ),//(o)[31:0]
        .s_noc_1_axi4_wvalid                ( S_AXI_0_wvalid        [9]         ),//(o)
        .s_noc_1_axi4_wready                ( S_AXI_0_wready        [9]         ),//(i)
        .s_noc_1_axi4_bid                   ( S_AXI_0_bid           [9]         ),//(i)[6:0]
        .s_noc_1_axi4_bresp                 ( S_AXI_0_bresp         [9]         ),//(i)[1:0]
        .s_noc_1_axi4_bvalid                ( S_AXI_0_bvalid        [9]         ),//(i)
        .s_noc_1_axi4_bready                ( S_AXI_0_bready        [9]         ),//(o)
        .s_noc_1_axi4_arid                  ( S_AXI_0_arid          [9]         ),//(o)[6:0]
        .s_noc_1_axi4_araddr                ( S_AXI_0_araddr        [9]         ),//(o)[43:0]
        .s_noc_1_axi4_arlen                 ( S_AXI_0_arlen         [9]         ),//(o)[7:0]
        .s_noc_1_axi4_arsize                ( S_AXI_0_arsize        [9]         ),//(o)[2:0]
        .s_noc_1_axi4_arburst               ( S_AXI_0_arburst       [9]         ),//(o)[1:0]
        .s_noc_1_axi4_arlock                ( S_AXI_0_arlock        [9]         ),//(o)
        .s_noc_1_axi4_arprot                ( S_AXI_0_arprot        [9]         ),//(o)[  2:0]
        .s_noc_1_axi4_arqos                 ( S_AXI_0_arqos         [9]         ),//(o)[  3:0]
        .s_noc_1_axi4_aruser                ( S_AXI_0_aruser        [9]         ),//(o)[ 10:0]
        .s_noc_1_axi4_arvalid               ( S_AXI_0_arvalid       [9]         ),//(o)
        .s_noc_1_axi4_arready               ( S_AXI_0_arready       [9]         ),//(i)
        .s_noc_1_axi4_rid                   ( S_AXI_0_rid           [9]         ),//(i)[6:0]
        .s_noc_1_axi4_rdata                 ( S_AXI_0_rdata         [9]         ),//(i)[255:0]
        .s_noc_1_axi4_rresp                 ( S_AXI_0_rresp         [9]         ),//(i)[1:0]
        .s_noc_1_axi4_rlast                 ( S_AXI_0_rlast         [9]         ),//(i)[  0:0]
        .s_noc_1_axi4_ruser                 ( S_AXI_0_ruser         [9]         ),//(i)[ 31:0]
        .s_noc_1_axi4_rvalid                ( S_AXI_0_rvalid        [9]         ),//(i)
        .s_noc_1_axi4_rready                ( S_AXI_0_rready        [9]         ),//(o)
    //noc 2
        .s_noc_2_axi4_awid                  ( S_AXI_0_awid          [10]         ),//(o)[6:0]
        .s_noc_2_axi4_awaddr                ( S_AXI_0_awaddr        [10]         ),//(o)[43:0]
        .s_noc_2_axi4_awlen                 ( S_AXI_0_awlen         [10]         ),//(o)[7:0]
        .s_noc_2_axi4_awsize                ( S_AXI_0_awsize        [10]         ),//(o)[2:0]
        .s_noc_2_axi4_awburst               ( S_AXI_0_awburst       [10]         ),//(o)[1:0]
        .s_noc_2_axi4_awlock                ( S_AXI_0_awlock        [10]         ),//(o)
        .s_noc_2_axi4_awprot                ( S_AXI_0_awprot        [10]         ),//(o)[2:0]
        .s_noc_2_axi4_awqos                 ( S_AXI_0_awqos         [10]         ),//(o)[3:0]
        .s_noc_2_axi4_awuser                ( S_AXI_0_awuser        [10]         ),//(o)[10:0]
        .s_noc_2_axi4_awvalid               ( S_AXI_0_awvalid       [10]         ),//(o)
        .s_noc_2_axi4_awready               ( S_AXI_0_awready       [10]         ),//(i)
        .s_noc_2_axi4_wdata                 ( S_AXI_0_wdata         [10]         ),//(o)[255:0]
        .s_noc_2_axi4_wstrb                 ( S_AXI_0_wstrb         [10]         ),//(o)[31:0]
        .s_noc_2_axi4_wlast                 ( S_AXI_0_wlast         [10]         ),//(o)
        .s_noc_2_axi4_wuser                 ( S_AXI_0_wuser         [10]         ),//(o)[31:0]
        .s_noc_2_axi4_wvalid                ( S_AXI_0_wvalid        [10]         ),//(o)
        .s_noc_2_axi4_wready                ( S_AXI_0_wready        [10]         ),//(i)
        .s_noc_2_axi4_bid                   ( S_AXI_0_bid           [10]         ),//(i)[6:0]
        .s_noc_2_axi4_bresp                 ( S_AXI_0_bresp         [10]         ),//(i)[1:0]
        .s_noc_2_axi4_bvalid                ( S_AXI_0_bvalid        [10]         ),//(i)
        .s_noc_2_axi4_bready                ( S_AXI_0_bready        [10]         ),//(o)
        .s_noc_2_axi4_arid                  ( S_AXI_0_arid          [10]         ),//(o)[6:0]
        .s_noc_2_axi4_araddr                ( S_AXI_0_araddr        [10]         ),//(o)[43:0]
        .s_noc_2_axi4_arlen                 ( S_AXI_0_arlen         [10]         ),//(o)[7:0]
        .s_noc_2_axi4_arsize                ( S_AXI_0_arsize        [10]         ),//(o)[2:0]
        .s_noc_2_axi4_arburst               ( S_AXI_0_arburst       [10]         ),//(o)[1:0]
        .s_noc_2_axi4_arlock                ( S_AXI_0_arlock        [10]         ),//(o)
        .s_noc_2_axi4_arprot                ( S_AXI_0_arprot        [10]         ),//(o)[  2:0]
        .s_noc_2_axi4_arqos                 ( S_AXI_0_arqos         [10]         ),//(o)[  3:0]
        .s_noc_2_axi4_aruser                ( S_AXI_0_aruser        [10]         ),//(o)[ 10:0]
        .s_noc_2_axi4_arvalid               ( S_AXI_0_arvalid       [10]         ),//(o)
        .s_noc_2_axi4_arready               ( S_AXI_0_arready       [10]         ),//(i)
        .s_noc_2_axi4_rid                   ( S_AXI_0_rid           [10]         ),//(i)[6:0]
        .s_noc_2_axi4_rdata                 ( S_AXI_0_rdata         [10]         ),//(i)[255:0]
        .s_noc_2_axi4_rresp                 ( S_AXI_0_rresp         [10]         ),//(i)[1:0]
        .s_noc_2_axi4_rlast                 ( S_AXI_0_rlast         [10]         ),//(i)[  0:0]
        .s_noc_2_axi4_ruser                 ( S_AXI_0_ruser         [10]         ),//(i)[ 31:0]
        .s_noc_2_axi4_rvalid                ( S_AXI_0_rvalid        [10]         ),//(i)
        .s_noc_2_axi4_rready                ( S_AXI_0_rready        [10]         ),//(o)
    //noc 3
        .s_noc_3_axi4_awid                  ( S_AXI_0_awid          [11]         ),//(o)[6:0]
        .s_noc_3_axi4_awaddr                ( S_AXI_0_awaddr        [11]         ),//(o)[43:0]
        .s_noc_3_axi4_awlen                 ( S_AXI_0_awlen         [11]         ),//(o)[7:0]
        .s_noc_3_axi4_awsize                ( S_AXI_0_awsize        [11]         ),//(o)[2:0]
        .s_noc_3_axi4_awburst               ( S_AXI_0_awburst       [11]         ),//(o)[1:0]
        .s_noc_3_axi4_awlock                ( S_AXI_0_awlock        [11]         ),//(o)
        .s_noc_3_axi4_awprot                ( S_AXI_0_awprot        [11]         ),//(o)[2:0]
        .s_noc_3_axi4_awqos                 ( S_AXI_0_awqos         [11]         ),//(o)[3:0]
        .s_noc_3_axi4_awuser                ( S_AXI_0_awuser        [11]         ),//(o)[10:0]
        .s_noc_3_axi4_awvalid               ( S_AXI_0_awvalid       [11]         ),//(o)
        .s_noc_3_axi4_awready               ( S_AXI_0_awready       [11]         ),//(i)
        .s_noc_3_axi4_wdata                 ( S_AXI_0_wdata         [11]         ),//(o)[255:0]
        .s_noc_3_axi4_wstrb                 ( S_AXI_0_wstrb         [11]         ),//(o)[31:0]
        .s_noc_3_axi4_wlast                 ( S_AXI_0_wlast         [11]         ),//(o)
        .s_noc_3_axi4_wuser                 ( S_AXI_0_wuser         [11]         ),//(o)[31:0]
        .s_noc_3_axi4_wvalid                ( S_AXI_0_wvalid        [11]         ),//(o)
        .s_noc_3_axi4_wready                ( S_AXI_0_wready        [11]         ),//(i)
        .s_noc_3_axi4_bid                   ( S_AXI_0_bid           [11]         ),//(i)[6:0]
        .s_noc_3_axi4_bresp                 ( S_AXI_0_bresp         [11]         ),//(i)[1:0]
        .s_noc_3_axi4_bvalid                ( S_AXI_0_bvalid        [11]         ),//(i)
        .s_noc_3_axi4_bready                ( S_AXI_0_bready        [11]         ),//(o)
        .s_noc_3_axi4_arid                  ( S_AXI_0_arid          [11]         ),//(o)[6:0]
        .s_noc_3_axi4_araddr                ( S_AXI_0_araddr        [11]         ),//(o)[43:0]
        .s_noc_3_axi4_arlen                 ( S_AXI_0_arlen         [11]         ),//(o)[7:0]
        .s_noc_3_axi4_arsize                ( S_AXI_0_arsize        [11]         ),//(o)[2:0]
        .s_noc_3_axi4_arburst               ( S_AXI_0_arburst       [11]         ),//(o)[1:0]
        .s_noc_3_axi4_arlock                ( S_AXI_0_arlock        [11]         ),//(o)
        .s_noc_3_axi4_arprot                ( S_AXI_0_arprot        [11]         ),//(o)[  2:0]
        .s_noc_3_axi4_arqos                 ( S_AXI_0_arqos         [11]         ),//(o)[  3:0]
        .s_noc_3_axi4_aruser                ( S_AXI_0_aruser        [11]         ),//(o)[ 10:0]
        .s_noc_3_axi4_arvalid               ( S_AXI_0_arvalid       [11]         ),//(o)
        .s_noc_3_axi4_arready               ( S_AXI_0_arready       [11]         ),//(i)
        .s_noc_3_axi4_rid                   ( S_AXI_0_rid           [11]         ),//(i)[6:0]
        .s_noc_3_axi4_rdata                 ( S_AXI_0_rdata         [11]         ),//(i)[255:0]
        .s_noc_3_axi4_rresp                 ( S_AXI_0_rresp         [11]         ),//(i)[1:0]
        .s_noc_3_axi4_rlast                 ( S_AXI_0_rlast         [11]         ),//(i)[  0:0]
        .s_noc_3_axi4_ruser                 ( S_AXI_0_ruser         [11]         ),//(i)[ 31:0]
        .s_noc_3_axi4_rvalid                ( S_AXI_0_rvalid        [11]         ),//(i)
        .s_noc_3_axi4_rready                ( S_AXI_0_rready        [11]         ),//(o)
    //noc 4
        .s_noc_4_axi4_awid                  ( S_AXI_0_awid          [12]         ),//(o)[6:0]
        .s_noc_4_axi4_awaddr                ( S_AXI_0_awaddr        [12]         ),//(o)[43:0]
        .s_noc_4_axi4_awlen                 ( S_AXI_0_awlen         [12]         ),//(o)[7:0]
        .s_noc_4_axi4_awsize                ( S_AXI_0_awsize        [12]         ),//(o)[2:0]
        .s_noc_4_axi4_awburst               ( S_AXI_0_awburst       [12]         ),//(o)[1:0]
        .s_noc_4_axi4_awlock                ( S_AXI_0_awlock        [12]         ),//(o)
        .s_noc_4_axi4_awprot                ( S_AXI_0_awprot        [12]         ),//(o)[2:0]
        .s_noc_4_axi4_awqos                 ( S_AXI_0_awqos         [12]         ),//(o)[3:0]
        .s_noc_4_axi4_awuser                ( S_AXI_0_awuser        [12]         ),//(o)[10:0]
        .s_noc_4_axi4_awvalid               ( S_AXI_0_awvalid       [12]         ),//(o)
        .s_noc_4_axi4_awready               ( S_AXI_0_awready       [12]         ),//(i)
        .s_noc_4_axi4_wdata                 ( S_AXI_0_wdata         [12]         ),//(o)[255:0]
        .s_noc_4_axi4_wstrb                 ( S_AXI_0_wstrb         [12]         ),//(o)[31:0]
        .s_noc_4_axi4_wlast                 ( S_AXI_0_wlast         [12]         ),//(o)
        .s_noc_4_axi4_wuser                 ( S_AXI_0_wuser         [12]         ),//(o)[31:0]
        .s_noc_4_axi4_wvalid                ( S_AXI_0_wvalid        [12]         ),//(o)
        .s_noc_4_axi4_wready                ( S_AXI_0_wready        [12]         ),//(i)
        .s_noc_4_axi4_bid                   ( S_AXI_0_bid           [12]         ),//(i)[6:0]
        .s_noc_4_axi4_bresp                 ( S_AXI_0_bresp         [12]         ),//(i)[1:0]
        .s_noc_4_axi4_bvalid                ( S_AXI_0_bvalid        [12]         ),//(i)
        .s_noc_4_axi4_bready                ( S_AXI_0_bready        [12]         ),//(o)
        .s_noc_4_axi4_arid                  ( S_AXI_0_arid          [12]         ),//(o)[6:0]
        .s_noc_4_axi4_araddr                ( S_AXI_0_araddr        [12]         ),//(o)[43:0]
        .s_noc_4_axi4_arlen                 ( S_AXI_0_arlen         [12]         ),//(o)[7:0]
        .s_noc_4_axi4_arsize                ( S_AXI_0_arsize        [12]         ),//(o)[2:0]
        .s_noc_4_axi4_arburst               ( S_AXI_0_arburst       [12]         ),//(o)[1:0]
        .s_noc_4_axi4_arlock                ( S_AXI_0_arlock        [12]         ),//(o)
        .s_noc_4_axi4_arprot                ( S_AXI_0_arprot        [12]         ),//(o)[  2:0]
        .s_noc_4_axi4_arqos                 ( S_AXI_0_arqos         [12]         ),//(o)[  3:0]
        .s_noc_4_axi4_aruser                ( S_AXI_0_aruser        [12]         ),//(o)[ 10:0]
        .s_noc_4_axi4_arvalid               ( S_AXI_0_arvalid       [12]         ),//(o)
        .s_noc_4_axi4_arready               ( S_AXI_0_arready       [12]         ),//(i)
        .s_noc_4_axi4_rid                   ( S_AXI_0_rid           [12]         ),//(i)[6:0]
        .s_noc_4_axi4_rdata                 ( S_AXI_0_rdata         [12]         ),//(i)[255:0]
        .s_noc_4_axi4_rresp                 ( S_AXI_0_rresp         [12]         ),//(i)[1:0]
        .s_noc_4_axi4_rlast                 ( S_AXI_0_rlast         [12]         ),//(i)[  0:0]
        .s_noc_4_axi4_ruser                 ( S_AXI_0_ruser         [12]         ),//(i)[ 31:0]
        .s_noc_4_axi4_rvalid                ( S_AXI_0_rvalid        [12]         ),//(i)
        .s_noc_4_axi4_rready                ( S_AXI_0_rready        [12]         ),//(o)
    //noc 5
        .s_noc_5_axi4_awid                  ( S_AXI_0_awid          [13]         ),//(o)[6:0]
        .s_noc_5_axi4_awaddr                ( S_AXI_0_awaddr        [13]         ),//(o)[43:0]
        .s_noc_5_axi4_awlen                 ( S_AXI_0_awlen         [13]         ),//(o)[7:0]
        .s_noc_5_axi4_awsize                ( S_AXI_0_awsize        [13]         ),//(o)[2:0]
        .s_noc_5_axi4_awburst               ( S_AXI_0_awburst       [13]         ),//(o)[1:0]
        .s_noc_5_axi4_awlock                ( S_AXI_0_awlock        [13]         ),//(o)
        .s_noc_5_axi4_awprot                ( S_AXI_0_awprot        [13]         ),//(o)[2:0]
        .s_noc_5_axi4_awqos                 ( S_AXI_0_awqos         [13]         ),//(o)[3:0]
        .s_noc_5_axi4_awuser                ( S_AXI_0_awuser        [13]         ),//(o)[10:0]
        .s_noc_5_axi4_awvalid               ( S_AXI_0_awvalid       [13]         ),//(o)
        .s_noc_5_axi4_awready               ( S_AXI_0_awready       [13]         ),//(i)
        .s_noc_5_axi4_wdata                 ( S_AXI_0_wdata         [13]         ),//(o)[255:0]
        .s_noc_5_axi4_wstrb                 ( S_AXI_0_wstrb         [13]         ),//(o)[31:0]
        .s_noc_5_axi4_wlast                 ( S_AXI_0_wlast         [13]         ),//(o)
        .s_noc_5_axi4_wuser                 ( S_AXI_0_wuser         [13]         ),//(o)[31:0]
        .s_noc_5_axi4_wvalid                ( S_AXI_0_wvalid        [13]         ),//(o)
        .s_noc_5_axi4_wready                ( S_AXI_0_wready        [13]         ),//(i)
        .s_noc_5_axi4_bid                   ( S_AXI_0_bid           [13]         ),//(i)[6:0]
        .s_noc_5_axi4_bresp                 ( S_AXI_0_bresp         [13]         ),//(i)[1:0]
        .s_noc_5_axi4_bvalid                ( S_AXI_0_bvalid        [13]         ),//(i)
        .s_noc_5_axi4_bready                ( S_AXI_0_bready        [13]         ),//(o)
        .s_noc_5_axi4_arid                  ( S_AXI_0_arid          [13]         ),//(o)[6:0]
        .s_noc_5_axi4_araddr                ( S_AXI_0_araddr        [13]         ),//(o)[43:0]
        .s_noc_5_axi4_arlen                 ( S_AXI_0_arlen         [13]         ),//(o)[7:0]
        .s_noc_5_axi4_arsize                ( S_AXI_0_arsize        [13]         ),//(o)[2:0]
        .s_noc_5_axi4_arburst               ( S_AXI_0_arburst       [13]         ),//(o)[1:0]
        .s_noc_5_axi4_arlock                ( S_AXI_0_arlock        [13]         ),//(o)
        .s_noc_5_axi4_arprot                ( S_AXI_0_arprot        [13]         ),//(o)[  2:0]
        .s_noc_5_axi4_arqos                 ( S_AXI_0_arqos         [13]         ),//(o)[  3:0]
        .s_noc_5_axi4_aruser                ( S_AXI_0_aruser        [13]         ),//(o)[ 10:0]
        .s_noc_5_axi4_arvalid               ( S_AXI_0_arvalid       [13]         ),//(o)
        .s_noc_5_axi4_arready               ( S_AXI_0_arready       [13]         ),//(i)
        .s_noc_5_axi4_rid                   ( S_AXI_0_rid           [13]         ),//(i)[6:0]
        .s_noc_5_axi4_rdata                 ( S_AXI_0_rdata         [13]         ),//(i)[255:0]
        .s_noc_5_axi4_rresp                 ( S_AXI_0_rresp         [13]         ),//(i)[1:0]
        .s_noc_5_axi4_rlast                 ( S_AXI_0_rlast         [13]         ),//(i)[  0:0]
        .s_noc_5_axi4_ruser                 ( S_AXI_0_ruser         [13]         ),//(i)[ 31:0]
        .s_noc_5_axi4_rvalid                ( S_AXI_0_rvalid        [13]         ),//(i)
        .s_noc_5_axi4_rready                ( S_AXI_0_rready        [13]         ),//(o)
    //noc 6
        .s_noc_6_axi4_awid                  ( S_AXI_0_awid          [14]         ),//(o)[6:0]
        .s_noc_6_axi4_awaddr                ( S_AXI_0_awaddr        [14]         ),//(o)[43:0]
        .s_noc_6_axi4_awlen                 ( S_AXI_0_awlen         [14]         ),//(o)[7:0]
        .s_noc_6_axi4_awsize                ( S_AXI_0_awsize        [14]         ),//(o)[2:0]
        .s_noc_6_axi4_awburst               ( S_AXI_0_awburst       [14]         ),//(o)[1:0]
        .s_noc_6_axi4_awlock                ( S_AXI_0_awlock        [14]         ),//(o)
        .s_noc_6_axi4_awprot                ( S_AXI_0_awprot        [14]         ),//(o)[2:0]
        .s_noc_6_axi4_awqos                 ( S_AXI_0_awqos         [14]         ),//(o)[3:0]
        .s_noc_6_axi4_awuser                ( S_AXI_0_awuser        [14]         ),//(o)[10:0]
        .s_noc_6_axi4_awvalid               ( S_AXI_0_awvalid       [14]         ),//(o)
        .s_noc_6_axi4_awready               ( S_AXI_0_awready       [14]         ),//(i)
        .s_noc_6_axi4_wdata                 ( S_AXI_0_wdata         [14]         ),//(o)[255:0]
        .s_noc_6_axi4_wstrb                 ( S_AXI_0_wstrb         [14]         ),//(o)[31:0]
        .s_noc_6_axi4_wlast                 ( S_AXI_0_wlast         [14]         ),//(o)
        .s_noc_6_axi4_wuser                 ( S_AXI_0_wuser         [14]         ),//(o)[31:0]
        .s_noc_6_axi4_wvalid                ( S_AXI_0_wvalid        [14]         ),//(o)
        .s_noc_6_axi4_wready                ( S_AXI_0_wready        [14]         ),//(i)
        .s_noc_6_axi4_bid                   ( S_AXI_0_bid           [14]         ),//(i)[6:0]
        .s_noc_6_axi4_bresp                 ( S_AXI_0_bresp         [14]         ),//(i)[1:0]
        .s_noc_6_axi4_bvalid                ( S_AXI_0_bvalid        [14]         ),//(i)
        .s_noc_6_axi4_bready                ( S_AXI_0_bready        [14]         ),//(o)
        .s_noc_6_axi4_arid                  ( S_AXI_0_arid          [14]         ),//(o)[6:0]
        .s_noc_6_axi4_araddr                ( S_AXI_0_araddr        [14]         ),//(o)[43:0]
        .s_noc_6_axi4_arlen                 ( S_AXI_0_arlen         [14]         ),//(o)[7:0]
        .s_noc_6_axi4_arsize                ( S_AXI_0_arsize        [14]         ),//(o)[2:0]
        .s_noc_6_axi4_arburst               ( S_AXI_0_arburst       [14]         ),//(o)[1:0]
        .s_noc_6_axi4_arlock                ( S_AXI_0_arlock        [14]         ),//(o)
        .s_noc_6_axi4_arprot                ( S_AXI_0_arprot        [14]         ),//(o)[  2:0]
        .s_noc_6_axi4_arqos                 ( S_AXI_0_arqos         [14]         ),//(o)[  3:0]
        .s_noc_6_axi4_aruser                ( S_AXI_0_aruser        [14]         ),//(o)[ 10:0]
        .s_noc_6_axi4_arvalid               ( S_AXI_0_arvalid       [14]         ),//(o)
        .s_noc_6_axi4_arready               ( S_AXI_0_arready       [14]         ),//(i)
        .s_noc_6_axi4_rid                   ( S_AXI_0_rid           [14]         ),//(i)[6:0]
        .s_noc_6_axi4_rdata                 ( S_AXI_0_rdata         [14]         ),//(i)[255:0]
        .s_noc_6_axi4_rresp                 ( S_AXI_0_rresp         [14]         ),//(i)[1:0]
        .s_noc_6_axi4_rlast                 ( S_AXI_0_rlast         [14]         ),//(i)[  0:0]
        .s_noc_6_axi4_ruser                 ( S_AXI_0_ruser         [14]         ),//(i)[ 31:0]
        .s_noc_6_axi4_rvalid                ( S_AXI_0_rvalid        [14]         ),//(i)
        .s_noc_6_axi4_rready                ( S_AXI_0_rready        [14]         ),//(o)
    //noc 7
        .s_noc_7_axi4_awid                  ( S_AXI_0_awid          [15]         ),//(o)[6:0]
        .s_noc_7_axi4_awaddr                ( S_AXI_0_awaddr        [15]         ),//(o)[43:0]
        .s_noc_7_axi4_awlen                 ( S_AXI_0_awlen         [15]         ),//(o)[7:0]
        .s_noc_7_axi4_awsize                ( S_AXI_0_awsize        [15]         ),//(o)[2:0]
        .s_noc_7_axi4_awburst               ( S_AXI_0_awburst       [15]         ),//(o)[1:0]
        .s_noc_7_axi4_awlock                ( S_AXI_0_awlock        [15]         ),//(o)
        .s_noc_7_axi4_awprot                ( S_AXI_0_awprot        [15]         ),//(o)[2:0]
        .s_noc_7_axi4_awqos                 ( S_AXI_0_awqos         [15]         ),//(o)[3:0]
        .s_noc_7_axi4_awuser                ( S_AXI_0_awuser        [15]         ),//(o)[10:0]
        .s_noc_7_axi4_awvalid               ( S_AXI_0_awvalid       [15]         ),//(o)
        .s_noc_7_axi4_awready               ( S_AXI_0_awready       [15]         ),//(i)
        .s_noc_7_axi4_wdata                 ( S_AXI_0_wdata         [15]         ),//(o)[255:0]
        .s_noc_7_axi4_wstrb                 ( S_AXI_0_wstrb         [15]         ),//(o)[31:0]
        .s_noc_7_axi4_wlast                 ( S_AXI_0_wlast         [15]         ),//(o)
        .s_noc_7_axi4_wuser                 ( S_AXI_0_wuser         [15]         ),//(o)[31:0]
        .s_noc_7_axi4_wvalid                ( S_AXI_0_wvalid        [15]         ),//(o)
        .s_noc_7_axi4_wready                ( S_AXI_0_wready        [15]         ),//(i)
        .s_noc_7_axi4_bid                   ( S_AXI_0_bid           [15]         ),//(i)[6:0]
        .s_noc_7_axi4_bresp                 ( S_AXI_0_bresp         [15]         ),//(i)[1:0]
        .s_noc_7_axi4_bvalid                ( S_AXI_0_bvalid        [15]         ),//(i)
        .s_noc_7_axi4_bready                ( S_AXI_0_bready        [15]         ),//(o)
        .s_noc_7_axi4_arid                  ( S_AXI_0_arid          [15]         ),//(o)[6:0]
        .s_noc_7_axi4_araddr                ( S_AXI_0_araddr        [15]         ),//(o)[43:0]
        .s_noc_7_axi4_arlen                 ( S_AXI_0_arlen         [15]         ),//(o)[7:0]
        .s_noc_7_axi4_arsize                ( S_AXI_0_arsize        [15]         ),//(o)[2:0]
        .s_noc_7_axi4_arburst               ( S_AXI_0_arburst       [15]         ),//(o)[1:0]
        .s_noc_7_axi4_arlock                ( S_AXI_0_arlock        [15]         ),//(o)
        .s_noc_7_axi4_arprot                ( S_AXI_0_arprot        [15]         ),//(o)[  2:0]
        .s_noc_7_axi4_arqos                 ( S_AXI_0_arqos         [15]         ),//(o)[  3:0]
        .s_noc_7_axi4_aruser                ( S_AXI_0_aruser        [15]         ),//(o)[ 10:0]
        .s_noc_7_axi4_arvalid               ( S_AXI_0_arvalid       [15]         ),//(o)
        .s_noc_7_axi4_arready               ( S_AXI_0_arready       [15]         ),//(i)
        .s_noc_7_axi4_rid                   ( S_AXI_0_rid           [15]         ),//(i)[6:0]
        .s_noc_7_axi4_rdata                 ( S_AXI_0_rdata         [15]         ),//(i)[255:0]
        .s_noc_7_axi4_rresp                 ( S_AXI_0_rresp         [15]         ),//(i)[1:0]
        .s_noc_7_axi4_rlast                 ( S_AXI_0_rlast         [15]         ),//(i)[  0:0]
        .s_noc_7_axi4_ruser                 ( S_AXI_0_ruser         [15]         ),//(i)[ 31:0]
        .s_noc_7_axi4_rvalid                ( S_AXI_0_rvalid        [15]         ),//(i)
        .s_noc_7_axi4_rready                ( S_AXI_0_rready        [15]         ) //(o)
    );

    ed_synth u_hbm_2e (

        // output
        .core_pll_refclk_clk                                ( core_pll_refclk_clk                               ) ,
        .global_user_reset_reset_n                          ( reset_n                                           ) ,
        .hbm_cattrip_virtual_i_conduit                      ( hbm_cattrip_virtual                               ) ,
        .hbm_temp_virtual_i_conduit                         ( hbm_temp_virtual                                  ) ,
        .uibpll_refclk_clk                                  ( uibpll_refclk_clk                                 ) ,
        .hbm_only_reset_reset                               ( s_hbm_only_reset_reset                            ) ,
        .noc_clk_ctrl_refclk_clk                            ( noc_clk_ctrl_refclk_clk                           ) ,
        .csr_reset_fanout_helper_sresetn_out_17_reset_n     ( s_mst_aresetn                                     ) ,
        .clock_bridge_0_out_clk_clk                         ( s_mst_aclk                                        ) ,

        // status

        // axi lite
        // .noc_initiator_sb_s_axi4lite_aclk_clk            ( axil_aclk                                         ) ,
        // .noc_initiator_sb_s_axi4lite_aresetn_reset_n     ( axil_reset_n                                      ) ,
        // .noc_initiator_sb_s0_axi4lite_awaddr             ( axil_awaddr                                       ) ,
        // .noc_initiator_sb_s0_axi4lite_awvalid            ( axil_awvalid                                      ) ,
        // .noc_initiator_sb_s0_axi4lite_awready            ( axil_awready                                      ) ,
        // .noc_initiator_sb_s0_axi4lite_wdata              ( axil_wdata                                        ) ,
        // .noc_initiator_sb_s0_axi4lite_wstrb              ( axil_wstrb                                        ) ,
        // .noc_initiator_sb_s0_axi4lite_wvalid             ( axil_wvalid                                       ) ,
        // .noc_initiator_sb_s0_axi4lite_wready             ( axil_wready                                       ) ,
        // .noc_initiator_sb_s0_axi4lite_bresp              ( axil_bresp                                        ) ,
        // .noc_initiator_sb_s0_axi4lite_bvalid             ( axil_bvalid                                       ) ,
        // .noc_initiator_sb_s0_axi4lite_bready             ( axil_bready                                       ) ,
        // .noc_initiator_sb_s0_axi4lite_araddr             ( axil_araddr                                       ) ,
        // .noc_initiator_sb_s0_axi4lite_arvalid            ( axil_arvalid                                      ) ,
        // .noc_initiator_sb_s0_axi4lite_arready            ( axil_arready                                      ) ,
        // .noc_initiator_sb_s0_axi4lite_rdata              ( axil_rdata                                        ) ,
        // .noc_initiator_sb_s0_axi4lite_rresp              ( axil_rresp                                        ) ,
        // .noc_initiator_sb_s0_axi4lite_rvalid             ( axil_rvalid                                       ) ,
        // .noc_initiator_sb_s0_axi4lite_rready             ( axil_rready                                       ) ,
        // .noc_initiator_sb_s0_axi4lite_awprot             ( axil_awprot                                       ) ,
        // .noc_initiator_sb_s0_axi4lite_arprot             ( axil_arprot                                       ) ,

        .noc_initiator_with_axi4_user_data_s0_axi4_arid     ( S_AXI_0_arid      [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_araddr   ( S_AXI_0_araddr    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_arlen    ( S_AXI_0_arlen     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_arsize   ( S_AXI_0_arsize    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_arburst  ( S_AXI_0_arburst   [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_arlock   ( S_AXI_0_arlock    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_arprot   ( S_AXI_0_arprot    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_arqos    ( S_AXI_0_arqos     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_aruser   ( S_AXI_0_aruser    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_arvalid  ( S_AXI_0_arvalid   [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_arready  ( S_AXI_0_arready   [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_rid      ( S_AXI_0_rid       [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_rdata    ( S_AXI_0_rdata     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_rresp    ( S_AXI_0_rresp     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_rlast    ( S_AXI_0_rlast     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_ruser    ( S_AXI_0_ruser     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_rvalid   ( S_AXI_0_rvalid    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_rready   ( S_AXI_0_rready    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_awid     ( S_AXI_0_awid      [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_awaddr   ( S_AXI_0_awaddr    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_awlen    ( S_AXI_0_awlen     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_awsize   ( S_AXI_0_awsize    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_awburst  ( S_AXI_0_awburst   [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_awlock   ( S_AXI_0_awlock    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_awprot   ( S_AXI_0_awprot    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_awqos    ( S_AXI_0_awqos     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_awuser   ( S_AXI_0_awuser    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_awvalid  ( S_AXI_0_awvalid   [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_awready  ( S_AXI_0_awready   [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_wdata    ( S_AXI_0_wdata     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_wstrb    ( S_AXI_0_wstrb     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_wlast    ( S_AXI_0_wlast     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_wuser    ( S_AXI_0_wuser     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_wvalid   ( S_AXI_0_wvalid    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_wready   ( S_AXI_0_wready    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_bid      ( S_AXI_0_bid       [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_bresp    ( S_AXI_0_bresp     [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_bvalid   ( S_AXI_0_bvalid    [0]                             ) ,
        .noc_initiator_with_axi4_user_data_s0_axi4_bready   ( S_AXI_0_bready    [0]                             ) ,


        .noc_initiator_with_axi4_user_data_s1_axi4_arid     ( S_AXI_0_arid      [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_araddr   ( S_AXI_0_araddr    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_arlen    ( S_AXI_0_arlen     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_arsize   ( S_AXI_0_arsize    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_arburst  ( S_AXI_0_arburst   [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_arlock   ( S_AXI_0_arlock    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_arprot   ( S_AXI_0_arprot    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_arqos    ( S_AXI_0_arqos     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_aruser   ( S_AXI_0_aruser    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_arvalid  ( S_AXI_0_arvalid   [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_arready  ( S_AXI_0_arready   [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_rid      ( S_AXI_0_rid       [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_rdata    ( S_AXI_0_rdata     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_rresp    ( S_AXI_0_rresp     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_rlast    ( S_AXI_0_rlast     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_ruser    ( S_AXI_0_ruser     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_rvalid   ( S_AXI_0_rvalid    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_rready   ( S_AXI_0_rready    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_awid     ( S_AXI_0_awid      [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_awaddr   ( S_AXI_0_awaddr    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_awlen    ( S_AXI_0_awlen     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_awsize   ( S_AXI_0_awsize    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_awburst  ( S_AXI_0_awburst   [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_awlock   ( S_AXI_0_awlock    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_awprot   ( S_AXI_0_awprot    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_awqos    ( S_AXI_0_awqos     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_awuser   ( S_AXI_0_awuser    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_awvalid  ( S_AXI_0_awvalid   [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_awready  ( S_AXI_0_awready   [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_wdata    ( S_AXI_0_wdata     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_wstrb    ( S_AXI_0_wstrb     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_wlast    ( S_AXI_0_wlast     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_wuser    ( S_AXI_0_wuser     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_wvalid   ( S_AXI_0_wvalid    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_wready   ( S_AXI_0_wready    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_bid      ( S_AXI_0_bid       [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_bresp    ( S_AXI_0_bresp     [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_bvalid   ( S_AXI_0_bvalid    [1]                             ) ,
        .noc_initiator_with_axi4_user_data_s1_axi4_bready   ( S_AXI_0_bready    [1]                             ) ,

        .noc_initiator_with_axi4_user_data_s2_axi4_arid     ( S_AXI_0_arid      [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_araddr   ( S_AXI_0_araddr    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_arlen    ( S_AXI_0_arlen     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_arsize   ( S_AXI_0_arsize    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_arburst  ( S_AXI_0_arburst   [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_arlock   ( S_AXI_0_arlock    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_arprot   ( S_AXI_0_arprot    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_arqos    ( S_AXI_0_arqos     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_aruser   ( S_AXI_0_aruser    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_arvalid  ( S_AXI_0_arvalid   [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_arready  ( S_AXI_0_arready   [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_rid      ( S_AXI_0_rid       [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_rdata    ( S_AXI_0_rdata     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_rresp    ( S_AXI_0_rresp     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_rlast    ( S_AXI_0_rlast     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_ruser    ( S_AXI_0_ruser     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_rvalid   ( S_AXI_0_rvalid    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_rready   ( S_AXI_0_rready    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_awid     ( S_AXI_0_awid      [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_awaddr   ( S_AXI_0_awaddr    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_awlen    ( S_AXI_0_awlen     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_awsize   ( S_AXI_0_awsize    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_awburst  ( S_AXI_0_awburst   [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_awlock   ( S_AXI_0_awlock    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_awprot   ( S_AXI_0_awprot    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_awqos    ( S_AXI_0_awqos     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_awuser   ( S_AXI_0_awuser    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_awvalid  ( S_AXI_0_awvalid   [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_awready  ( S_AXI_0_awready   [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_wdata    ( S_AXI_0_wdata     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_wstrb    ( S_AXI_0_wstrb     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_wlast    ( S_AXI_0_wlast     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_wuser    ( S_AXI_0_wuser     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_wvalid   ( S_AXI_0_wvalid    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_wready   ( S_AXI_0_wready    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_bid      ( S_AXI_0_bid       [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_bresp    ( S_AXI_0_bresp     [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_bvalid   ( S_AXI_0_bvalid    [2]                             ) ,
        .noc_initiator_with_axi4_user_data_s2_axi4_bready   ( S_AXI_0_bready    [2]                             ) ,

        .noc_initiator_with_axi4_user_data_s3_axi4_arid     ( S_AXI_0_arid      [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_araddr   ( S_AXI_0_araddr    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_arlen    ( S_AXI_0_arlen     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_arsize   ( S_AXI_0_arsize    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_arburst  ( S_AXI_0_arburst   [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_arlock   ( S_AXI_0_arlock    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_arprot   ( S_AXI_0_arprot    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_arqos    ( S_AXI_0_arqos     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_aruser   ( S_AXI_0_aruser    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_arvalid  ( S_AXI_0_arvalid   [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_arready  ( S_AXI_0_arready   [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_rid      ( S_AXI_0_rid       [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_rdata    ( S_AXI_0_rdata     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_rresp    ( S_AXI_0_rresp     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_rlast    ( S_AXI_0_rlast     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_ruser    ( S_AXI_0_ruser     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_rvalid   ( S_AXI_0_rvalid    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_rready   ( S_AXI_0_rready    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_awid     ( S_AXI_0_awid      [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_awaddr   ( S_AXI_0_awaddr    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_awlen    ( S_AXI_0_awlen     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_awsize   ( S_AXI_0_awsize    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_awburst  ( S_AXI_0_awburst   [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_awlock   ( S_AXI_0_awlock    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_awprot   ( S_AXI_0_awprot    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_awqos    ( S_AXI_0_awqos     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_awuser   ( S_AXI_0_awuser    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_awvalid  ( S_AXI_0_awvalid   [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_awready  ( S_AXI_0_awready   [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_wdata    ( S_AXI_0_wdata     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_wstrb    ( S_AXI_0_wstrb     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_wlast    ( S_AXI_0_wlast     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_wuser    ( S_AXI_0_wuser     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_wvalid   ( S_AXI_0_wvalid    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_wready   ( S_AXI_0_wready    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_bid      ( S_AXI_0_bid       [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_bresp    ( S_AXI_0_bresp     [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_bvalid   ( S_AXI_0_bvalid    [3]                             ) ,
        .noc_initiator_with_axi4_user_data_s3_axi4_bready   ( S_AXI_0_bready    [3]                             ) ,

        .noc_initiator_with_axi4_user_data_s4_axi4_arid     ( S_AXI_0_arid      [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_araddr   ( S_AXI_0_araddr    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_arlen    ( S_AXI_0_arlen     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_arsize   ( S_AXI_0_arsize    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_arburst  ( S_AXI_0_arburst   [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_arlock   ( S_AXI_0_arlock    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_arprot   ( S_AXI_0_arprot    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_arqos    ( S_AXI_0_arqos     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_aruser   ( S_AXI_0_aruser    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_arvalid  ( S_AXI_0_arvalid   [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_arready  ( S_AXI_0_arready   [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_rid      ( S_AXI_0_rid       [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_rdata    ( S_AXI_0_rdata     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_rresp    ( S_AXI_0_rresp     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_rlast    ( S_AXI_0_rlast     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_ruser    ( S_AXI_0_ruser     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_rvalid   ( S_AXI_0_rvalid    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_rready   ( S_AXI_0_rready    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_awid     ( S_AXI_0_awid      [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_awaddr   ( S_AXI_0_awaddr    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_awlen    ( S_AXI_0_awlen     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_awsize   ( S_AXI_0_awsize    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_awburst  ( S_AXI_0_awburst   [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_awlock   ( S_AXI_0_awlock    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_awprot   ( S_AXI_0_awprot    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_awqos    ( S_AXI_0_awqos     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_awuser   ( S_AXI_0_awuser    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_awvalid  ( S_AXI_0_awvalid   [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_awready  ( S_AXI_0_awready   [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_wdata    ( S_AXI_0_wdata     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_wstrb    ( S_AXI_0_wstrb     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_wlast    ( S_AXI_0_wlast     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_wuser    ( S_AXI_0_wuser     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_wvalid   ( S_AXI_0_wvalid    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_wready   ( S_AXI_0_wready    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_bid      ( S_AXI_0_bid       [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_bresp    ( S_AXI_0_bresp     [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_bvalid   ( S_AXI_0_bvalid    [4]                             ) ,
        .noc_initiator_with_axi4_user_data_s4_axi4_bready   ( S_AXI_0_bready    [4]                             ) ,

        .noc_initiator_with_axi4_user_data_s5_axi4_arid     ( S_AXI_0_arid      [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_araddr   ( S_AXI_0_araddr    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_arlen    ( S_AXI_0_arlen     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_arsize   ( S_AXI_0_arsize    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_arburst  ( S_AXI_0_arburst   [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_arlock   ( S_AXI_0_arlock    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_arprot   ( S_AXI_0_arprot    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_arqos    ( S_AXI_0_arqos     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_aruser   ( S_AXI_0_aruser    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_arvalid  ( S_AXI_0_arvalid   [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_arready  ( S_AXI_0_arready   [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_rid      ( S_AXI_0_rid       [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_rdata    ( S_AXI_0_rdata     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_rresp    ( S_AXI_0_rresp     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_rlast    ( S_AXI_0_rlast     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_ruser    ( S_AXI_0_ruser     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_rvalid   ( S_AXI_0_rvalid    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_rready   ( S_AXI_0_rready    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_awid     ( S_AXI_0_awid      [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_awaddr   ( S_AXI_0_awaddr    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_awlen    ( S_AXI_0_awlen     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_awsize   ( S_AXI_0_awsize    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_awburst  ( S_AXI_0_awburst   [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_awlock   ( S_AXI_0_awlock    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_awprot   ( S_AXI_0_awprot    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_awqos    ( S_AXI_0_awqos     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_awuser   ( S_AXI_0_awuser    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_awvalid  ( S_AXI_0_awvalid   [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_awready  ( S_AXI_0_awready   [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_wdata    ( S_AXI_0_wdata     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_wstrb    ( S_AXI_0_wstrb     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_wlast    ( S_AXI_0_wlast     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_wuser    ( S_AXI_0_wuser     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_wvalid   ( S_AXI_0_wvalid    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_wready   ( S_AXI_0_wready    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_bid      ( S_AXI_0_bid       [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_bresp    ( S_AXI_0_bresp     [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_bvalid   ( S_AXI_0_bvalid    [5]                             ) ,
        .noc_initiator_with_axi4_user_data_s5_axi4_bready   ( S_AXI_0_bready    [5]                             ) ,

        .noc_initiator_with_axi4_user_data_s6_axi4_arid     ( S_AXI_0_arid      [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_araddr   ( S_AXI_0_araddr    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_arlen    ( S_AXI_0_arlen     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_arsize   ( S_AXI_0_arsize    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_arburst  ( S_AXI_0_arburst   [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_arlock   ( S_AXI_0_arlock    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_arprot   ( S_AXI_0_arprot    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_arqos    ( S_AXI_0_arqos     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_aruser   ( S_AXI_0_aruser    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_arvalid  ( S_AXI_0_arvalid   [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_arready  ( S_AXI_0_arready   [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_rid      ( S_AXI_0_rid       [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_rdata    ( S_AXI_0_rdata     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_rresp    ( S_AXI_0_rresp     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_rlast    ( S_AXI_0_rlast     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_ruser    ( S_AXI_0_ruser     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_rvalid   ( S_AXI_0_rvalid    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_rready   ( S_AXI_0_rready    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_awid     ( S_AXI_0_awid      [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_awaddr   ( S_AXI_0_awaddr    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_awlen    ( S_AXI_0_awlen     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_awsize   ( S_AXI_0_awsize    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_awburst  ( S_AXI_0_awburst   [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_awlock   ( S_AXI_0_awlock    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_awprot   ( S_AXI_0_awprot    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_awqos    ( S_AXI_0_awqos     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_awuser   ( S_AXI_0_awuser    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_awvalid  ( S_AXI_0_awvalid   [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_awready  ( S_AXI_0_awready   [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_wdata    ( S_AXI_0_wdata     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_wstrb    ( S_AXI_0_wstrb     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_wlast    ( S_AXI_0_wlast     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_wuser    ( S_AXI_0_wuser     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_wvalid   ( S_AXI_0_wvalid    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_wready   ( S_AXI_0_wready    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_bid      ( S_AXI_0_bid       [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_bresp    ( S_AXI_0_bresp     [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_bvalid   ( S_AXI_0_bvalid    [6]                             ) ,
        .noc_initiator_with_axi4_user_data_s6_axi4_bready   ( S_AXI_0_bready    [6]                             ) ,

        .noc_initiator_with_axi4_user_data_s7_axi4_arid     ( S_AXI_0_arid      [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_araddr   ( S_AXI_0_araddr    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_arlen    ( S_AXI_0_arlen     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_arsize   ( S_AXI_0_arsize    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_arburst  ( S_AXI_0_arburst   [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_arlock   ( S_AXI_0_arlock    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_arprot   ( S_AXI_0_arprot    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_arqos    ( S_AXI_0_arqos     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_aruser   ( S_AXI_0_aruser    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_arvalid  ( S_AXI_0_arvalid   [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_arready  ( S_AXI_0_arready   [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_rid      ( S_AXI_0_rid       [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_rdata    ( S_AXI_0_rdata     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_rresp    ( S_AXI_0_rresp     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_rlast    ( S_AXI_0_rlast     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_ruser    ( S_AXI_0_ruser     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_rvalid   ( S_AXI_0_rvalid    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_rready   ( S_AXI_0_rready    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_awid     ( S_AXI_0_awid      [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_awaddr   ( S_AXI_0_awaddr    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_awlen    ( S_AXI_0_awlen     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_awsize   ( S_AXI_0_awsize    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_awburst  ( S_AXI_0_awburst   [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_awlock   ( S_AXI_0_awlock    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_awprot   ( S_AXI_0_awprot    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_awqos    ( S_AXI_0_awqos     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_awuser   ( S_AXI_0_awuser    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_awvalid  ( S_AXI_0_awvalid   [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_awready  ( S_AXI_0_awready   [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_wdata    ( S_AXI_0_wdata     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_wstrb    ( S_AXI_0_wstrb     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_wlast    ( S_AXI_0_wlast     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_wuser    ( S_AXI_0_wuser     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_wvalid   ( S_AXI_0_wvalid    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_wready   ( S_AXI_0_wready    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_bid      ( S_AXI_0_bid       [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_bresp    ( S_AXI_0_bresp     [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_bvalid   ( S_AXI_0_bvalid    [7]                             ) ,
        .noc_initiator_with_axi4_user_data_s7_axi4_bready   ( S_AXI_0_bready    [7]                             ) ,

        .noc_initiator_with_axi4_user_data_s8_axi4_arid     ( S_AXI_0_arid      [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_araddr   ( S_AXI_0_araddr    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_arlen    ( S_AXI_0_arlen     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_arsize   ( S_AXI_0_arsize    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_arburst  ( S_AXI_0_arburst   [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_arlock   ( S_AXI_0_arlock    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_arprot   ( S_AXI_0_arprot    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_arqos    ( S_AXI_0_arqos     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_aruser   ( S_AXI_0_aruser    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_arvalid  ( S_AXI_0_arvalid   [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_arready  ( S_AXI_0_arready   [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_rid      ( S_AXI_0_rid       [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_rdata    ( S_AXI_0_rdata     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_rresp    ( S_AXI_0_rresp     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_rlast    ( S_AXI_0_rlast     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_ruser    ( S_AXI_0_ruser     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_rvalid   ( S_AXI_0_rvalid    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_rready   ( S_AXI_0_rready    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_awid     ( S_AXI_0_awid      [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_awaddr   ( S_AXI_0_awaddr    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_awlen    ( S_AXI_0_awlen     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_awsize   ( S_AXI_0_awsize    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_awburst  ( S_AXI_0_awburst   [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_awlock   ( S_AXI_0_awlock    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_awprot   ( S_AXI_0_awprot    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_awqos    ( S_AXI_0_awqos     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_awuser   ( S_AXI_0_awuser    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_awvalid  ( S_AXI_0_awvalid   [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_awready  ( S_AXI_0_awready   [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_wdata    ( S_AXI_0_wdata     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_wstrb    ( S_AXI_0_wstrb     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_wlast    ( S_AXI_0_wlast     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_wuser    ( S_AXI_0_wuser     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_wvalid   ( S_AXI_0_wvalid    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_wready   ( S_AXI_0_wready    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_bid      ( S_AXI_0_bid       [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_bresp    ( S_AXI_0_bresp     [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_bvalid   ( S_AXI_0_bvalid    [8]                             ) ,
        .noc_initiator_with_axi4_user_data_s8_axi4_bready   ( S_AXI_0_bready    [8]                             ) ,

        .noc_initiator_with_axi4_user_data_s9_axi4_arid     ( S_AXI_0_arid      [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_araddr   ( S_AXI_0_araddr    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_arlen    ( S_AXI_0_arlen     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_arsize   ( S_AXI_0_arsize    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_arburst  ( S_AXI_0_arburst   [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_arlock   ( S_AXI_0_arlock    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_arprot   ( S_AXI_0_arprot    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_arqos    ( S_AXI_0_arqos     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_aruser   ( S_AXI_0_aruser    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_arvalid  ( S_AXI_0_arvalid   [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_arready  ( S_AXI_0_arready   [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_rid      ( S_AXI_0_rid       [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_rdata    ( S_AXI_0_rdata     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_rresp    ( S_AXI_0_rresp     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_rlast    ( S_AXI_0_rlast     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_ruser    ( S_AXI_0_ruser     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_rvalid   ( S_AXI_0_rvalid    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_rready   ( S_AXI_0_rready    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_awid     ( S_AXI_0_awid      [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_awaddr   ( S_AXI_0_awaddr    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_awlen    ( S_AXI_0_awlen     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_awsize   ( S_AXI_0_awsize    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_awburst  ( S_AXI_0_awburst   [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_awlock   ( S_AXI_0_awlock    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_awprot   ( S_AXI_0_awprot    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_awqos    ( S_AXI_0_awqos     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_awuser   ( S_AXI_0_awuser    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_awvalid  ( S_AXI_0_awvalid   [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_awready  ( S_AXI_0_awready   [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_wdata    ( S_AXI_0_wdata     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_wstrb    ( S_AXI_0_wstrb     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_wlast    ( S_AXI_0_wlast     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_wuser    ( S_AXI_0_wuser     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_wvalid   ( S_AXI_0_wvalid    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_wready   ( S_AXI_0_wready    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_bid      ( S_AXI_0_bid       [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_bresp    ( S_AXI_0_bresp     [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_bvalid   ( S_AXI_0_bvalid    [9]                             ) ,
        .noc_initiator_with_axi4_user_data_s9_axi4_bready   ( S_AXI_0_bready    [9]                             ) ,

        .noc_initiator_with_axi4_user_data_s10_axi4_arid    ( S_AXI_0_arid      [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_araddr  ( S_AXI_0_araddr    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_arlen   ( S_AXI_0_arlen     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_arsize  ( S_AXI_0_arsize    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_arburst ( S_AXI_0_arburst   [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_arlock  ( S_AXI_0_arlock    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_arprot  ( S_AXI_0_arprot    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_arqos   ( S_AXI_0_arqos     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_aruser  ( S_AXI_0_aruser    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_arvalid ( S_AXI_0_arvalid   [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_arready ( S_AXI_0_arready   [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_rid     ( S_AXI_0_rid       [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_rdata   ( S_AXI_0_rdata     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_rresp   ( S_AXI_0_rresp     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_rlast   ( S_AXI_0_rlast     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_ruser   ( S_AXI_0_ruser     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_rvalid  ( S_AXI_0_rvalid    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_rready  ( S_AXI_0_rready    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_awid    ( S_AXI_0_awid      [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_awaddr  ( S_AXI_0_awaddr    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_awlen   ( S_AXI_0_awlen     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_awsize  ( S_AXI_0_awsize    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_awburst ( S_AXI_0_awburst   [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_awlock  ( S_AXI_0_awlock    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_awprot  ( S_AXI_0_awprot    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_awqos   ( S_AXI_0_awqos     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_awuser  ( S_AXI_0_awuser    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_awvalid ( S_AXI_0_awvalid   [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_awready ( S_AXI_0_awready   [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_wdata   ( S_AXI_0_wdata     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_wstrb   ( S_AXI_0_wstrb     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_wlast   ( S_AXI_0_wlast     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_wuser   ( S_AXI_0_wuser     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_wvalid  ( S_AXI_0_wvalid    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_wready  ( S_AXI_0_wready    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_bid     ( S_AXI_0_bid       [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_bresp   ( S_AXI_0_bresp     [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_bvalid  ( S_AXI_0_bvalid    [10]                            ) ,
        .noc_initiator_with_axi4_user_data_s10_axi4_bready  ( S_AXI_0_bready    [10]                            ) ,

        .noc_initiator_with_axi4_user_data_s11_axi4_arid    ( S_AXI_0_arid      [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_araddr  ( S_AXI_0_araddr    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_arlen   ( S_AXI_0_arlen     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_arsize  ( S_AXI_0_arsize    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_arburst ( S_AXI_0_arburst   [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_arlock  ( S_AXI_0_arlock    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_arprot  ( S_AXI_0_arprot    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_arqos   ( S_AXI_0_arqos     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_aruser  ( S_AXI_0_aruser    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_arvalid ( S_AXI_0_arvalid   [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_arready ( S_AXI_0_arready   [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_rid     ( S_AXI_0_rid       [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_rdata   ( S_AXI_0_rdata     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_rresp   ( S_AXI_0_rresp     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_rlast   ( S_AXI_0_rlast     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_ruser   ( S_AXI_0_ruser     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_rvalid  ( S_AXI_0_rvalid    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_rready  ( S_AXI_0_rready    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_awid    ( S_AXI_0_awid      [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_awaddr  ( S_AXI_0_awaddr    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_awlen   ( S_AXI_0_awlen     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_awsize  ( S_AXI_0_awsize    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_awburst ( S_AXI_0_awburst   [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_awlock  ( S_AXI_0_awlock    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_awprot  ( S_AXI_0_awprot    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_awqos   ( S_AXI_0_awqos     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_awuser  ( S_AXI_0_awuser    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_awvalid ( S_AXI_0_awvalid   [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_awready ( S_AXI_0_awready   [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_wdata   ( S_AXI_0_wdata     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_wstrb   ( S_AXI_0_wstrb     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_wlast   ( S_AXI_0_wlast     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_wuser   ( S_AXI_0_wuser     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_wvalid  ( S_AXI_0_wvalid    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_wready  ( S_AXI_0_wready    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_bid     ( S_AXI_0_bid       [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_bresp   ( S_AXI_0_bresp     [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_bvalid  ( S_AXI_0_bvalid    [11]                            ) ,
        .noc_initiator_with_axi4_user_data_s11_axi4_bready  ( S_AXI_0_bready    [11]                            ) ,

        .noc_initiator_with_axi4_user_data_s12_axi4_arid    ( S_AXI_0_arid      [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_araddr  ( S_AXI_0_araddr    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_arlen   ( S_AXI_0_arlen     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_arsize  ( S_AXI_0_arsize    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_arburst ( S_AXI_0_arburst   [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_arlock  ( S_AXI_0_arlock    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_arprot  ( S_AXI_0_arprot    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_arqos   ( S_AXI_0_arqos     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_aruser  ( S_AXI_0_aruser    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_arvalid ( S_AXI_0_arvalid   [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_arready ( S_AXI_0_arready   [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_rid     ( S_AXI_0_rid       [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_rdata   ( S_AXI_0_rdata     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_rresp   ( S_AXI_0_rresp     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_rlast   ( S_AXI_0_rlast     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_ruser   ( S_AXI_0_ruser     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_rvalid  ( S_AXI_0_rvalid    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_rready  ( S_AXI_0_rready    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_awid    ( S_AXI_0_awid      [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_awaddr  ( S_AXI_0_awaddr    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_awlen   ( S_AXI_0_awlen     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_awsize  ( S_AXI_0_awsize    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_awburst ( S_AXI_0_awburst   [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_awlock  ( S_AXI_0_awlock    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_awprot  ( S_AXI_0_awprot    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_awqos   ( S_AXI_0_awqos     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_awuser  ( S_AXI_0_awuser    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_awvalid ( S_AXI_0_awvalid   [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_awready ( S_AXI_0_awready   [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_wdata   ( S_AXI_0_wdata     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_wstrb   ( S_AXI_0_wstrb     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_wlast   ( S_AXI_0_wlast     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_wuser   ( S_AXI_0_wuser     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_wvalid  ( S_AXI_0_wvalid    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_wready  ( S_AXI_0_wready    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_bid     ( S_AXI_0_bid       [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_bresp   ( S_AXI_0_bresp     [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_bvalid  ( S_AXI_0_bvalid    [12]                            ) ,
        .noc_initiator_with_axi4_user_data_s12_axi4_bready  ( S_AXI_0_bready    [12]                            ) ,

        .noc_initiator_with_axi4_user_data_s13_axi4_arid    ( S_AXI_0_arid      [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_araddr  ( S_AXI_0_araddr    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_arlen   ( S_AXI_0_arlen     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_arsize  ( S_AXI_0_arsize    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_arburst ( S_AXI_0_arburst   [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_arlock  ( S_AXI_0_arlock    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_arprot  ( S_AXI_0_arprot    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_arqos   ( S_AXI_0_arqos     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_aruser  ( S_AXI_0_aruser    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_arvalid ( S_AXI_0_arvalid   [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_arready ( S_AXI_0_arready   [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_rid     ( S_AXI_0_rid       [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_rdata   ( S_AXI_0_rdata     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_rresp   ( S_AXI_0_rresp     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_rlast   ( S_AXI_0_rlast     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_ruser   ( S_AXI_0_ruser     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_rvalid  ( S_AXI_0_rvalid    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_rready  ( S_AXI_0_rready    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_awid    ( S_AXI_0_awid      [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_awaddr  ( S_AXI_0_awaddr    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_awlen   ( S_AXI_0_awlen     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_awsize  ( S_AXI_0_awsize    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_awburst ( S_AXI_0_awburst   [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_awlock  ( S_AXI_0_awlock    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_awprot  ( S_AXI_0_awprot    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_awqos   ( S_AXI_0_awqos     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_awuser  ( S_AXI_0_awuser    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_awvalid ( S_AXI_0_awvalid   [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_awready ( S_AXI_0_awready   [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_wdata   ( S_AXI_0_wdata     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_wstrb   ( S_AXI_0_wstrb     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_wlast   ( S_AXI_0_wlast     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_wuser   ( S_AXI_0_wuser     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_wvalid  ( S_AXI_0_wvalid    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_wready  ( S_AXI_0_wready    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_bid     ( S_AXI_0_bid       [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_bresp   ( S_AXI_0_bresp     [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_bvalid  ( S_AXI_0_bvalid    [13]                            ) ,
        .noc_initiator_with_axi4_user_data_s13_axi4_bready  ( S_AXI_0_bready    [13]                            ) ,

        .noc_initiator_with_axi4_user_data_s14_axi4_arid    ( S_AXI_0_arid      [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_araddr  ( S_AXI_0_araddr    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_arlen   ( S_AXI_0_arlen     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_arsize  ( S_AXI_0_arsize    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_arburst ( S_AXI_0_arburst   [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_arlock  ( S_AXI_0_arlock    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_arprot  ( S_AXI_0_arprot    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_arqos   ( S_AXI_0_arqos     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_aruser  ( S_AXI_0_aruser    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_arvalid ( S_AXI_0_arvalid   [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_arready ( S_AXI_0_arready   [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_rid     ( S_AXI_0_rid       [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_rdata   ( S_AXI_0_rdata     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_rresp   ( S_AXI_0_rresp     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_rlast   ( S_AXI_0_rlast     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_ruser   ( S_AXI_0_ruser     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_rvalid  ( S_AXI_0_rvalid    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_rready  ( S_AXI_0_rready    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_awid    ( S_AXI_0_awid      [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_awaddr  ( S_AXI_0_awaddr    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_awlen   ( S_AXI_0_awlen     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_awsize  ( S_AXI_0_awsize    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_awburst ( S_AXI_0_awburst   [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_awlock  ( S_AXI_0_awlock    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_awprot  ( S_AXI_0_awprot    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_awqos   ( S_AXI_0_awqos     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_awuser  ( S_AXI_0_awuser    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_awvalid ( S_AXI_0_awvalid   [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_awready ( S_AXI_0_awready   [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_wdata   ( S_AXI_0_wdata     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_wstrb   ( S_AXI_0_wstrb     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_wlast   ( S_AXI_0_wlast     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_wuser   ( S_AXI_0_wuser     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_wvalid  ( S_AXI_0_wvalid    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_wready  ( S_AXI_0_wready    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_bid     ( S_AXI_0_bid       [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_bresp   ( S_AXI_0_bresp     [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_bvalid  ( S_AXI_0_bvalid    [14]                            ) ,
        .noc_initiator_with_axi4_user_data_s14_axi4_bready  ( S_AXI_0_bready    [14]                            ) ,

        .noc_initiator_with_axi4_user_data_s15_axi4_arid    ( S_AXI_0_arid      [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_araddr  ( S_AXI_0_araddr    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_arlen   ( S_AXI_0_arlen     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_arsize  ( S_AXI_0_arsize    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_arburst ( S_AXI_0_arburst   [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_arlock  ( S_AXI_0_arlock    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_arprot  ( S_AXI_0_arprot    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_arqos   ( S_AXI_0_arqos     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_aruser  ( S_AXI_0_aruser    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_arvalid ( S_AXI_0_arvalid   [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_arready ( S_AXI_0_arready   [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_rid     ( S_AXI_0_rid       [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_rdata   ( S_AXI_0_rdata     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_rresp   ( S_AXI_0_rresp     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_rlast   ( S_AXI_0_rlast     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_ruser   ( S_AXI_0_ruser     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_rvalid  ( S_AXI_0_rvalid    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_rready  ( S_AXI_0_rready    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_awid    ( S_AXI_0_awid      [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_awaddr  ( S_AXI_0_awaddr    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_awlen   ( S_AXI_0_awlen     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_awsize  ( S_AXI_0_awsize    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_awburst ( S_AXI_0_awburst   [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_awlock  ( S_AXI_0_awlock    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_awprot  ( S_AXI_0_awprot    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_awqos   ( S_AXI_0_awqos     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_awuser  ( S_AXI_0_awuser    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_awvalid ( S_AXI_0_awvalid   [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_awready ( S_AXI_0_awready   [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_wdata   ( S_AXI_0_wdata     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_wstrb   ( S_AXI_0_wstrb     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_wlast   ( S_AXI_0_wlast     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_wuser   ( S_AXI_0_wuser     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_wvalid  ( S_AXI_0_wvalid    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_wready  ( S_AXI_0_wready    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_bid     ( S_AXI_0_bid       [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_bresp   ( S_AXI_0_bresp     [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_bvalid  ( S_AXI_0_bvalid    [15]                            ) ,
        .noc_initiator_with_axi4_user_data_s15_axi4_bready  ( S_AXI_0_bready    [15]                            )

        // .noc_initiator_with_axi4_user_data_s0_axi4_aclk_clk         ( axi4_wclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s0_axi4_aresetn_reset_n  ( axi4_wclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s1_axi4_aclk_clk         ( axi4_rclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s1_axi4_aresetn_reset_n  ( axi4_rclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s2_axi4_aclk_clk         ( axi4_wclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s2_axi4_aresetn_reset_n  ( axi4_wclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s3_axi4_aclk_clk         ( axi4_rclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s3_axi4_aresetn_reset_n  ( axi4_rclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s4_axi4_aclk_clk         ( axi4_wclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s4_axi4_aresetn_reset_n  ( axi4_wclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s5_axi4_aclk_clk         ( axi4_rclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s5_axi4_aresetn_reset_n  ( axi4_rclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s6_axi4_aclk_clk         ( axi4_wclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s6_axi4_aresetn_reset_n  ( axi4_wclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s7_axi4_aclk_clk         ( axi4_rclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s7_axi4_aresetn_reset_n  ( axi4_rclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s8_axi4_aclk_clk         ( axi4_wclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s8_axi4_aresetn_reset_n  ( axi4_wclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s9_axi4_aclk_clk         ( axi4_rclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s9_axi4_aresetn_reset_n  ( axi4_rclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s10_axi4_aclk_clk        ( axi4_wclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s10_axi4_aresetn_reset_n ( axi4_wclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s11_axi4_aclk_clk        ( axi4_rclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s11_axi4_aresetn_reset_n ( axi4_rclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s12_axi4_aclk_clk        ( axi4_wclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s12_axi4_aresetn_reset_n ( axi4_wclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s13_axi4_aclk_clk        ( axi4_rclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s13_axi4_aresetn_reset_n ( axi4_rclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s14_axi4_aclk_clk        ( axi4_wclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s14_axi4_aresetn_reset_n ( axi4_wclk_reset_n                      ) ,
        // .noc_initiator_with_axi4_user_data_s15_axi4_aclk_clk        ( axi4_rclk                              ) ,
        // .noc_initiator_with_axi4_user_data_s15_axi4_aresetn_reset_n ( axi4_rclk_reset_n                      )
    );

    // debug
    reg     [3:0]                           r_debug_noc_0_awqos                 ;
    reg     [43:0]                          r_debug_noc_0_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_0_arqos                 ;
    reg     [10:0]                          r_debug_noc_0_aruser                ;
    reg     [31:0]                          r_debug_noc_0_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_0_arburst               ;
    reg     [31:0]                          r_debug_noc_0_wuser                 ;
    reg     [10:0]                          r_debug_noc_0_awuser                ;
    reg     [ 3:0]                          r_debug_noc_0_arcache               ;
    reg     [ 6:0]                          r_debug_noc_0_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_0_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_0_arlock                ;
    reg     [ 2:0]                          r_debug_noc_0_arprot                ;
    reg                                     r_debug_noc_0_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_0_arsize                ;
    reg                                     r_debug_noc_0_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_0_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_0_awburst               ;
    reg     [ 3:0]                          r_debug_noc_0_awcache               ;
    reg     [ 6:0]                          r_debug_noc_0_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_0_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_0_awlock                ;
    reg     [ 2:0]                          r_debug_noc_0_awprot                ;
    reg                                     r_debug_noc_0_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_0_awsize                ;
    reg                                     r_debug_noc_0_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_0_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_0_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_0_bresp                 ;
    reg                                     r_debug_noc_0_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_0_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_0_rid                   ;
    reg                                     r_debug_noc_0_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_0_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_0_rresp                 ;
    reg                                     r_debug_noc_0_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_0_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_0_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_0_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_0_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_0_wvalid                ;/*synthesis noprune*/

    reg     [3:0]                           r_debug_noc_1_awqos                 ;
    reg     [43:0]                          r_debug_noc_1_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_1_arqos                 ;
    reg     [10:0]                          r_debug_noc_1_aruser                ;
    reg     [31:0]                          r_debug_noc_1_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_1_arburst               ;
    reg     [31:0]                          r_debug_noc_1_wuser                 ;
    reg     [10:0]                          r_debug_noc_1_awuser                ;
    reg     [ 3:0]                          r_debug_noc_1_arcache               ;
    reg     [ 6:0]                          r_debug_noc_1_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_1_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_1_arlock                ;
    reg     [ 2:0]                          r_debug_noc_1_arprot                ;
    reg                                     r_debug_noc_1_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_1_arsize                ;
    reg                                     r_debug_noc_1_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_1_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_1_awburst               ;
    reg     [ 3:0]                          r_debug_noc_1_awcache               ;
    reg     [ 6:0]                          r_debug_noc_1_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_1_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_1_awlock                ;
    reg     [ 2:0]                          r_debug_noc_1_awprot                ;
    reg                                     r_debug_noc_1_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_1_awsize                ;
    reg                                     r_debug_noc_1_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_1_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_1_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_1_bresp                 ;
    reg                                     r_debug_noc_1_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_1_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_1_rid                   ;
    reg                                     r_debug_noc_1_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_1_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_1_rresp                 ;
    reg                                     r_debug_noc_1_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_1_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_1_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_1_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_1_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_1_wvalid                ;/*synthesis noprune*/

    reg     [3:0]                           r_debug_noc_2_awqos                 ;
    reg     [43:0]                          r_debug_noc_2_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_2_arqos                 ;
    reg     [10:0]                          r_debug_noc_2_aruser                ;
    reg     [31:0]                          r_debug_noc_2_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_2_arburst               ;
    reg     [31:0]                          r_debug_noc_2_wuser                 ;
    reg     [10:0]                          r_debug_noc_2_awuser                ;
    reg     [ 3:0]                          r_debug_noc_2_arcache               ;
    reg     [ 6:0]                          r_debug_noc_2_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_2_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_2_arlock                ;
    reg     [ 2:0]                          r_debug_noc_2_arprot                ;
    reg                                     r_debug_noc_2_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_2_arsize                ;
    reg                                     r_debug_noc_2_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_2_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_2_awburst               ;
    reg     [ 3:0]                          r_debug_noc_2_awcache               ;
    reg     [ 6:0]                          r_debug_noc_2_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_2_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_2_awlock                ;
    reg     [ 2:0]                          r_debug_noc_2_awprot                ;
    reg                                     r_debug_noc_2_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_2_awsize                ;
    reg                                     r_debug_noc_2_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_2_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_2_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_2_bresp                 ;
    reg                                     r_debug_noc_2_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_2_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_2_rid                   ;
    reg                                     r_debug_noc_2_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_2_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_2_rresp                 ;
    reg                                     r_debug_noc_2_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_2_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_2_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_2_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_2_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_2_wvalid                ;/*synthesis noprune*/


    reg     [3:0]                           r_debug_noc_3_awqos                 ;
    reg     [43:0]                          r_debug_noc_3_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_3_arqos                 ;
    reg     [10:0]                          r_debug_noc_3_aruser                ;
    reg     [31:0]                          r_debug_noc_3_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_3_arburst               ;
    reg     [31:0]                          r_debug_noc_3_wuser                 ;
    reg     [10:0]                          r_debug_noc_3_awuser                ;
    reg     [ 3:0]                          r_debug_noc_3_arcache               ;
    reg     [ 6:0]                          r_debug_noc_3_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_3_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_3_arlock                ;
    reg     [ 2:0]                          r_debug_noc_3_arprot                ;
    reg                                     r_debug_noc_3_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_3_arsize                ;
    reg                                     r_debug_noc_3_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_3_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_3_awburst               ;
    reg     [ 3:0]                          r_debug_noc_3_awcache               ;
    reg     [ 6:0]                          r_debug_noc_3_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_3_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_3_awlock                ;
    reg     [ 2:0]                          r_debug_noc_3_awprot                ;
    reg                                     r_debug_noc_3_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_3_awsize                ;
    reg                                     r_debug_noc_3_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_3_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_3_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_3_bresp                 ;
    reg                                     r_debug_noc_3_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_3_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_3_rid                   ;
    reg                                     r_debug_noc_3_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_3_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_3_rresp                 ;
    reg                                     r_debug_noc_3_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_3_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_3_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_3_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_3_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_3_wvalid                ;/*synthesis noprune*/

    reg     [3:0]                           r_debug_noc_4_awqos                 ;
    reg     [43:0]                          r_debug_noc_4_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_4_arqos                 ;
    reg     [10:0]                          r_debug_noc_4_aruser                ;
    reg     [31:0]                          r_debug_noc_4_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_4_arburst               ;
    reg     [31:0]                          r_debug_noc_4_wuser                 ;
    reg     [10:0]                          r_debug_noc_4_awuser                ;
    reg     [ 3:0]                          r_debug_noc_4_arcache               ;
    reg     [ 6:0]                          r_debug_noc_4_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_4_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_4_arlock                ;
    reg     [ 2:0]                          r_debug_noc_4_arprot                ;
    reg                                     r_debug_noc_4_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_4_arsize                ;
    reg                                     r_debug_noc_4_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_4_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_4_awburst               ;
    reg     [ 3:0]                          r_debug_noc_4_awcache               ;
    reg     [ 6:0]                          r_debug_noc_4_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_4_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_4_awlock                ;
    reg     [ 2:0]                          r_debug_noc_4_awprot                ;
    reg                                     r_debug_noc_4_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_4_awsize                ;
    reg                                     r_debug_noc_4_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_4_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_4_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_4_bresp                 ;
    reg                                     r_debug_noc_4_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_4_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_4_rid                   ;
    reg                                     r_debug_noc_4_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_4_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_4_rresp                 ;
    reg                                     r_debug_noc_4_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_4_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_4_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_4_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_4_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_4_wvalid                ;/*synthesis noprune*/

    reg     [3:0]                           r_debug_noc_5_awqos                 ;
    reg     [43:0]                          r_debug_noc_5_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_5_arqos                 ;
    reg     [10:0]                          r_debug_noc_5_aruser                ;
    reg     [31:0]                          r_debug_noc_5_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_5_arburst               ;
    reg     [31:0]                          r_debug_noc_5_wuser                 ;
    reg     [10:0]                          r_debug_noc_5_awuser                ;
    reg     [ 3:0]                          r_debug_noc_5_arcache               ;
    reg     [ 6:0]                          r_debug_noc_5_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_5_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_5_arlock                ;
    reg     [ 2:0]                          r_debug_noc_5_arprot                ;
    reg                                     r_debug_noc_5_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_5_arsize                ;
    reg                                     r_debug_noc_5_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_5_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_5_awburst               ;
    reg     [ 3:0]                          r_debug_noc_5_awcache               ;
    reg     [ 6:0]                          r_debug_noc_5_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_5_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_5_awlock                ;
    reg     [ 2:0]                          r_debug_noc_5_awprot                ;
    reg                                     r_debug_noc_5_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_5_awsize                ;
    reg                                     r_debug_noc_5_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_5_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_5_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_5_bresp                 ;
    reg                                     r_debug_noc_5_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_5_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_5_rid                   ;
    reg                                     r_debug_noc_5_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_5_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_5_rresp                 ;
    reg                                     r_debug_noc_5_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_5_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_5_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_5_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_5_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_5_wvalid                ;/*synthesis noprune*/


    reg     [3:0]                           r_debug_noc_6_awqos                 ;
    reg     [43:0]                          r_debug_noc_6_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_6_arqos                 ;
    reg     [10:0]                          r_debug_noc_6_aruser                ;
    reg     [31:0]                          r_debug_noc_6_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_6_arburst               ;
    reg     [31:0]                          r_debug_noc_6_wuser                 ;
    reg     [10:0]                          r_debug_noc_6_awuser                ;
    reg     [ 3:0]                          r_debug_noc_6_arcache               ;
    reg     [ 6:0]                          r_debug_noc_6_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_6_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_6_arlock                ;
    reg     [ 2:0]                          r_debug_noc_6_arprot                ;
    reg                                     r_debug_noc_6_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_6_arsize                ;
    reg                                     r_debug_noc_6_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_6_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_6_awburst               ;
    reg     [ 3:0]                          r_debug_noc_6_awcache               ;
    reg     [ 6:0]                          r_debug_noc_6_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_6_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_6_awlock                ;
    reg     [ 2:0]                          r_debug_noc_6_awprot                ;
    reg                                     r_debug_noc_6_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_6_awsize                ;
    reg                                     r_debug_noc_6_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_6_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_6_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_6_bresp                 ;
    reg                                     r_debug_noc_6_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_6_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_6_rid                   ;
    reg                                     r_debug_noc_6_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_6_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_6_rresp                 ;
    reg                                     r_debug_noc_6_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_6_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_6_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_6_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_6_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_6_wvalid                ;/*synthesis noprune*/


    reg     [3:0]                           r_debug_noc_7_awqos                 ;
    reg     [43:0]                          r_debug_noc_7_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_7_arqos                 ;
    reg     [10:0]                          r_debug_noc_7_aruser                ;
    reg     [31:0]                          r_debug_noc_7_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_7_arburst               ;
    reg     [31:0]                          r_debug_noc_7_wuser                 ;
    reg     [10:0]                          r_debug_noc_7_awuser                ;
    reg     [ 3:0]                          r_debug_noc_7_arcache               ;
    reg     [ 6:0]                          r_debug_noc_7_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_7_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_7_arlock                ;
    reg     [ 2:0]                          r_debug_noc_7_arprot                ;
    reg                                     r_debug_noc_7_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_7_arsize                ;
    reg                                     r_debug_noc_7_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_7_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_7_awburst               ;
    reg     [ 3:0]                          r_debug_noc_7_awcache               ;
    reg     [ 6:0]                          r_debug_noc_7_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_7_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_7_awlock                ;
    reg     [ 2:0]                          r_debug_noc_7_awprot                ;
    reg                                     r_debug_noc_7_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_7_awsize                ;
    reg                                     r_debug_noc_7_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_7_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_7_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_7_bresp                 ;
    reg                                     r_debug_noc_7_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_7_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_7_rid                   ;
    reg                                     r_debug_noc_7_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_7_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_7_rresp                 ;
    reg                                     r_debug_noc_7_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_7_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_7_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_7_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_7_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_7_wvalid                ;/*synthesis noprune*/


    reg     [3:0]                           r_debug_noc_8_awqos                 ;
    reg     [43:0]                          r_debug_noc_8_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_8_arqos                 ;
    reg     [10:0]                          r_debug_noc_8_aruser                ;
    reg     [31:0]                          r_debug_noc_8_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_8_arburst               ;
    reg     [31:0]                          r_debug_noc_8_wuser                 ;
    reg     [10:0]                          r_debug_noc_8_awuser                ;
    reg     [ 3:0]                          r_debug_noc_8_arcache               ;
    reg     [ 6:0]                          r_debug_noc_8_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_8_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_8_arlock                ;
    reg     [ 2:0]                          r_debug_noc_8_arprot                ;
    reg                                     r_debug_noc_8_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_8_arsize                ;
    reg                                     r_debug_noc_8_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_8_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_8_awburst               ;
    reg     [ 3:0]                          r_debug_noc_8_awcache               ;
    reg     [ 6:0]                          r_debug_noc_8_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_8_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_8_awlock                ;
    reg     [ 2:0]                          r_debug_noc_8_awprot                ;
    reg                                     r_debug_noc_8_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_8_awsize                ;
    reg                                     r_debug_noc_8_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_8_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_8_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_8_bresp                 ;
    reg                                     r_debug_noc_8_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_8_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_8_rid                   ;
    reg                                     r_debug_noc_8_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_8_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_8_rresp                 ;
    reg                                     r_debug_noc_8_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_8_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_8_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_8_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_8_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_8_wvalid                ;/*synthesis noprune*/


    reg     [3:0]                           r_debug_noc_9_awqos                 ;
    reg     [43:0]                          r_debug_noc_9_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_9_arqos                 ;
    reg     [10:0]                          r_debug_noc_9_aruser                ;
    reg     [31:0]                          r_debug_noc_9_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_9_arburst               ;
    reg     [31:0]                          r_debug_noc_9_wuser                 ;
    reg     [10:0]                          r_debug_noc_9_awuser                ;
    reg     [ 3:0]                          r_debug_noc_9_arcache               ;
    reg     [ 6:0]                          r_debug_noc_9_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_9_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_9_arlock                ;
    reg     [ 2:0]                          r_debug_noc_9_arprot                ;
    reg                                     r_debug_noc_9_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_9_arsize                ;
    reg                                     r_debug_noc_9_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_9_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_9_awburst               ;
    reg     [ 3:0]                          r_debug_noc_9_awcache               ;
    reg     [ 6:0]                          r_debug_noc_9_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_9_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_9_awlock                ;
    reg     [ 2:0]                          r_debug_noc_9_awprot                ;
    reg                                     r_debug_noc_9_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_9_awsize                ;
    reg                                     r_debug_noc_9_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_9_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_9_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_9_bresp                 ;
    reg                                     r_debug_noc_9_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_9_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_9_rid                   ;
    reg                                     r_debug_noc_9_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_9_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_9_rresp                 ;
    reg                                     r_debug_noc_9_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_9_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_9_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_9_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_9_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_9_wvalid                ;/*synthesis noprune*/

    reg     [3:0]                           r_debug_noc_10_awqos                 ;
    reg     [43:0]                          r_debug_noc_10_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_10_arqos                 ;
    reg     [10:0]                          r_debug_noc_10_aruser                ;
    reg     [31:0]                          r_debug_noc_10_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_10_arburst               ;
    reg     [31:0]                          r_debug_noc_10_wuser                 ;
    reg     [10:0]                          r_debug_noc_10_awuser                ;
    reg     [ 3:0]                          r_debug_noc_10_arcache               ;
    reg     [ 6:0]                          r_debug_noc_10_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_10_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_10_arlock                ;
    reg     [ 2:0]                          r_debug_noc_10_arprot                ;
    reg                                     r_debug_noc_10_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_10_arsize                ;
    reg                                     r_debug_noc_10_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_10_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_10_awburst               ;
    reg     [ 3:0]                          r_debug_noc_10_awcache               ;
    reg     [ 6:0]                          r_debug_noc_10_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_10_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_10_awlock                ;
    reg     [ 2:0]                          r_debug_noc_10_awprot                ;
    reg                                     r_debug_noc_10_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_10_awsize                ;
    reg                                     r_debug_noc_10_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_10_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_10_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_10_bresp                 ;
    reg                                     r_debug_noc_10_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_10_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_10_rid                   ;
    reg                                     r_debug_noc_10_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_10_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_10_rresp                 ;
    reg                                     r_debug_noc_10_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_10_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_10_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_10_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_10_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_10_wvalid                ;/*synthesis noprune*/


    reg     [3:0]                           r_debug_noc_11_awqos                 ;
    reg     [43:0]                          r_debug_noc_11_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_11_arqos                 ;
    reg     [10:0]                          r_debug_noc_11_aruser                ;
    reg     [31:0]                          r_debug_noc_11_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_11_arburst               ;
    reg     [31:0]                          r_debug_noc_11_wuser                 ;
    reg     [10:0]                          r_debug_noc_11_awuser                ;
    reg     [ 3:0]                          r_debug_noc_11_arcache               ;
    reg     [ 6:0]                          r_debug_noc_11_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_11_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_11_arlock                ;
    reg     [ 2:0]                          r_debug_noc_11_arprot                ;
    reg                                     r_debug_noc_11_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_11_arsize                ;
    reg                                     r_debug_noc_11_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_11_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_11_awburst               ;
    reg     [ 3:0]                          r_debug_noc_11_awcache               ;
    reg     [ 6:0]                          r_debug_noc_11_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_11_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_11_awlock                ;
    reg     [ 2:0]                          r_debug_noc_11_awprot                ;
    reg                                     r_debug_noc_11_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_11_awsize                ;
    reg                                     r_debug_noc_11_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_11_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_11_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_11_bresp                 ;
    reg                                     r_debug_noc_11_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_11_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_11_rid                   ;
    reg                                     r_debug_noc_11_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_11_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_11_rresp                 ;
    reg                                     r_debug_noc_11_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_11_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_11_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_11_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_11_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_11_wvalid                ;/*synthesis noprune*/

    reg     [3:0]                           r_debug_noc_12_awqos                 ;
    reg     [43:0]                          r_debug_noc_12_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_12_arqos                 ;
    reg     [10:0]                          r_debug_noc_12_aruser                ;
    reg     [31:0]                          r_debug_noc_12_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_12_arburst               ;
    reg     [31:0]                          r_debug_noc_12_wuser                 ;
    reg     [10:0]                          r_debug_noc_12_awuser                ;
    reg     [ 3:0]                          r_debug_noc_12_arcache               ;
    reg     [ 6:0]                          r_debug_noc_12_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_12_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_12_arlock                ;
    reg     [ 2:0]                          r_debug_noc_12_arprot                ;
    reg                                     r_debug_noc_12_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_12_arsize                ;
    reg                                     r_debug_noc_12_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_12_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_12_awburst               ;
    reg     [ 3:0]                          r_debug_noc_12_awcache               ;
    reg     [ 6:0]                          r_debug_noc_12_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_12_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_12_awlock                ;
    reg     [ 2:0]                          r_debug_noc_12_awprot                ;
    reg                                     r_debug_noc_12_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_12_awsize                ;
    reg                                     r_debug_noc_12_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_12_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_12_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_12_bresp                 ;
    reg                                     r_debug_noc_12_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_12_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_12_rid                   ;
    reg                                     r_debug_noc_12_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_12_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_12_rresp                 ;
    reg                                     r_debug_noc_12_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_12_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_12_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_12_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_12_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_12_wvalid                ;/*synthesis noprune*/


    reg     [3:0]                           r_debug_noc_13_awqos                 ;
    reg     [43:0]                          r_debug_noc_13_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_13_arqos                 ;
    reg     [10:0]                          r_debug_noc_13_aruser                ;
    reg     [31:0]                          r_debug_noc_13_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_13_arburst               ;
    reg     [31:0]                          r_debug_noc_13_wuser                 ;
    reg     [10:0]                          r_debug_noc_13_awuser                ;
    reg     [ 3:0]                          r_debug_noc_13_arcache               ;
    reg     [ 6:0]                          r_debug_noc_13_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_13_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_13_arlock                ;
    reg     [ 2:0]                          r_debug_noc_13_arprot                ;
    reg                                     r_debug_noc_13_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_13_arsize                ;
    reg                                     r_debug_noc_13_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_13_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_13_awburst               ;
    reg     [ 3:0]                          r_debug_noc_13_awcache               ;
    reg     [ 6:0]                          r_debug_noc_13_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_13_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_13_awlock                ;
    reg     [ 2:0]                          r_debug_noc_13_awprot                ;
    reg                                     r_debug_noc_13_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_13_awsize                ;
    reg                                     r_debug_noc_13_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_13_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_13_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_13_bresp                 ;
    reg                                     r_debug_noc_13_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_13_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_13_rid                   ;
    reg                                     r_debug_noc_13_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_13_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_13_rresp                 ;
    reg                                     r_debug_noc_13_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_13_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_13_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_13_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_13_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_13_wvalid                ;/*synthesis noprune*/

    reg     [3:0]                           r_debug_noc_14_awqos                 ;
    reg     [43:0]                          r_debug_noc_14_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_14_arqos                 ;
    reg     [10:0]                          r_debug_noc_14_aruser                ;
    reg     [31:0]                          r_debug_noc_14_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_14_arburst               ;
    reg     [31:0]                          r_debug_noc_14_wuser                 ;
    reg     [10:0]                          r_debug_noc_14_awuser                ;
    reg     [ 3:0]                          r_debug_noc_14_arcache               ;
    reg     [ 6:0]                          r_debug_noc_14_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_14_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_14_arlock                ;
    reg     [ 2:0]                          r_debug_noc_14_arprot                ;
    reg                                     r_debug_noc_14_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_14_arsize                ;
    reg                                     r_debug_noc_14_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_14_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_14_awburst               ;
    reg     [ 3:0]                          r_debug_noc_14_awcache               ;
    reg     [ 6:0]                          r_debug_noc_14_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_14_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_14_awlock                ;
    reg     [ 2:0]                          r_debug_noc_14_awprot                ;
    reg                                     r_debug_noc_14_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_14_awsize                ;
    reg                                     r_debug_noc_14_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_14_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_14_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_14_bresp                 ;
    reg                                     r_debug_noc_14_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_14_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_14_rid                   ;
    reg                                     r_debug_noc_14_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_14_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_14_rresp                 ;
    reg                                     r_debug_noc_14_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_14_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_14_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_14_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_14_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_14_wvalid                ;/*synthesis noprune*/

    reg     [3:0]                           r_debug_noc_15_awqos                 ;
    reg     [43:0]                          r_debug_noc_15_araddr                ;/*synthesis noprune*/
    reg     [ 3:0]                          r_debug_noc_15_arqos                 ;
    reg     [10:0]                          r_debug_noc_15_aruser                ;
    reg     [31:0]                          r_debug_noc_15_ruser                 ;
    reg     [ 1:0]                          r_debug_noc_15_arburst               ;
    reg     [31:0]                          r_debug_noc_15_wuser                 ;
    reg     [10:0]                          r_debug_noc_15_awuser                ;
    reg     [ 3:0]                          r_debug_noc_15_arcache               ;
    reg     [ 6:0]                          r_debug_noc_15_arid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_15_arlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_15_arlock                ;
    reg     [ 2:0]                          r_debug_noc_15_arprot                ;
    reg                                     r_debug_noc_15_arready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_15_arsize                ;
    reg                                     r_debug_noc_15_arvalid               ;/*synthesis noprune*/
    reg     [43:0]                          r_debug_noc_15_awaddr                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_15_awburst               ;
    reg     [ 3:0]                          r_debug_noc_15_awcache               ;
    reg     [ 6:0]                          r_debug_noc_15_awid                  ;/*synthesis noprune*/
    reg     [ 7:0]                          r_debug_noc_15_awlen                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_15_awlock                ;
    reg     [ 2:0]                          r_debug_noc_15_awprot                ;
    reg                                     r_debug_noc_15_awready               ;/*synthesis noprune*/
    reg     [ 2:0]                          r_debug_noc_15_awsize                ;
    reg                                     r_debug_noc_15_awvalid               ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_15_bid                   ;/*synthesis noprune*/
    reg                                     r_debug_noc_15_bready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_15_bresp                 ;
    reg                                     r_debug_noc_15_bvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_15_rdata                 ;/*synthesis noprune*/
    reg     [ 6:0]                          r_debug_noc_15_rid                   ;
    reg                                     r_debug_noc_15_rlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_15_rready                ;/*synthesis noprune*/
    reg     [ 1:0]                          r_debug_noc_15_rresp                 ;
    reg                                     r_debug_noc_15_rvalid                ;/*synthesis noprune*/
    reg     [255:0]                         r_debug_noc_15_wdata                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_15_wlast                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_15_wready                ;/*synthesis noprune*/
    reg     [31:0]                          r_debug_noc_15_wstrb                 ;/*synthesis noprune*/
    reg                                     r_debug_noc_15_wvalid                ;/*synthesis noprune*/
    always @( posedge s_mst_aclk ) begin
        r_debug_noc_0_awqos     <= S_AXI_0_awqos     [0]    ;
        r_debug_noc_0_araddr    <= S_AXI_0_araddr    [0]    ;
        r_debug_noc_0_arqos     <= S_AXI_0_arqos     [0]    ;
        r_debug_noc_0_aruser    <= S_AXI_0_aruser    [0]    ;
        r_debug_noc_0_ruser     <= S_AXI_0_ruser     [0]    ;
        r_debug_noc_0_arburst   <= S_AXI_0_arburst   [0]    ;
        r_debug_noc_0_wuser     <= S_AXI_0_wuser     [0]    ;
        r_debug_noc_0_awuser    <= S_AXI_0_awuser    [0]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_0_arid      <= S_AXI_0_arid      [0]    ;
        r_debug_noc_0_arlen     <= S_AXI_0_arlen     [0]    ;
        r_debug_noc_0_arlock    <= S_AXI_0_arlock    [0]    ;
        r_debug_noc_0_arprot    <= S_AXI_0_arprot    [0]    ;
        r_debug_noc_0_arready   <= S_AXI_0_arready   [0]    ;
        r_debug_noc_0_arsize    <= S_AXI_0_arsize    [0]    ;
        r_debug_noc_0_arvalid   <= S_AXI_0_arvalid   [0]    ;
        r_debug_noc_0_awaddr    <= S_AXI_0_awaddr    [0]    ;
        r_debug_noc_0_awburst   <= S_AXI_0_awburst   [0]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_0_awid      <= S_AXI_0_awid      [0]    ;
        r_debug_noc_0_awlen     <= S_AXI_0_awlen     [0]    ;
        r_debug_noc_0_awlock    <= S_AXI_0_awlock    [0]    ;
        r_debug_noc_0_awprot    <= S_AXI_0_awprot    [0]    ;
        r_debug_noc_0_awready   <= S_AXI_0_awready   [0]    ;
        r_debug_noc_0_awsize    <= S_AXI_0_awsize    [0]    ;
        r_debug_noc_0_awvalid   <= S_AXI_0_awvalid   [0]    ;
        r_debug_noc_0_bid       <= S_AXI_0_bid       [0]    ;
        r_debug_noc_0_bready    <= S_AXI_0_bready    [0]    ;
        r_debug_noc_0_bresp     <= S_AXI_0_bresp     [0]    ;
        r_debug_noc_0_bvalid    <= S_AXI_0_bvalid    [0]    ;
        r_debug_noc_0_rdata     <= S_AXI_0_rdata     [0]    ;
        r_debug_noc_0_rid       <= S_AXI_0_rid       [0]    ;
        r_debug_noc_0_rlast     <= S_AXI_0_rlast     [0]    ;
        r_debug_noc_0_rready    <= S_AXI_0_rready    [0]    ;
        r_debug_noc_0_rresp     <= S_AXI_0_rresp     [0]    ;
        r_debug_noc_0_rvalid    <= S_AXI_0_rvalid    [0]    ;
        r_debug_noc_0_wdata     <= S_AXI_0_wdata     [0]    ;
        r_debug_noc_0_wlast     <= S_AXI_0_wlast     [0]    ;
        r_debug_noc_0_wready    <= S_AXI_0_wready    [0]    ;
        r_debug_noc_0_wstrb     <= S_AXI_0_wstrb     [0]    ;
        r_debug_noc_0_wvalid    <= S_AXI_0_wvalid    [0]    ;

        r_debug_noc_1_awqos     <= S_AXI_0_awqos     [1]    ;
        r_debug_noc_1_araddr    <= S_AXI_0_araddr    [1]    ;
        r_debug_noc_1_arqos     <= S_AXI_0_arqos     [1]    ;
        r_debug_noc_1_aruser    <= S_AXI_0_aruser    [1]    ;
        r_debug_noc_1_ruser     <= S_AXI_0_ruser     [1]    ;
        r_debug_noc_1_arburst   <= S_AXI_0_arburst   [1]    ;
        r_debug_noc_1_wuser     <= S_AXI_0_wuser     [1]    ;
        r_debug_noc_1_awuser    <= S_AXI_0_awuser    [1]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_1_arid      <= S_AXI_0_arid      [1]    ;
        r_debug_noc_1_arlen     <= S_AXI_0_arlen     [1]    ;
        r_debug_noc_1_arlock    <= S_AXI_0_arlock    [1]    ;
        r_debug_noc_1_arprot    <= S_AXI_0_arprot    [1]    ;
        r_debug_noc_1_arready   <= S_AXI_0_arready   [1]    ;
        r_debug_noc_1_arsize    <= S_AXI_0_arsize    [1]    ;
        r_debug_noc_1_arvalid   <= S_AXI_0_arvalid   [1]    ;
        r_debug_noc_1_awaddr    <= S_AXI_0_awaddr    [1]    ;
        r_debug_noc_1_awburst   <= S_AXI_0_awburst   [1]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_1_awid      <= S_AXI_0_awid      [1]    ;
        r_debug_noc_1_awlen     <= S_AXI_0_awlen     [1]    ;
        r_debug_noc_1_awlock    <= S_AXI_0_awlock    [1]    ;
        r_debug_noc_1_awprot    <= S_AXI_0_awprot    [1]    ;
        r_debug_noc_1_awready   <= S_AXI_0_awready   [1]    ;
        r_debug_noc_1_awsize    <= S_AXI_0_awsize    [1]    ;
        r_debug_noc_1_awvalid   <= S_AXI_0_awvalid   [1]    ;
        r_debug_noc_1_bid       <= S_AXI_0_bid       [1]    ;
        r_debug_noc_1_bready    <= S_AXI_0_bready    [1]    ;
        r_debug_noc_1_bresp     <= S_AXI_0_bresp     [1]    ;
        r_debug_noc_1_bvalid    <= S_AXI_0_bvalid    [1]    ;
        r_debug_noc_1_rdata     <= S_AXI_0_rdata     [1]    ;
        r_debug_noc_1_rid       <= S_AXI_0_rid       [1]    ;
        r_debug_noc_1_rlast     <= S_AXI_0_rlast     [1]    ;
        r_debug_noc_1_rready    <= S_AXI_0_rready    [1]    ;
        r_debug_noc_1_rresp     <= S_AXI_0_rresp     [1]    ;
        r_debug_noc_1_rvalid    <= S_AXI_0_rvalid    [1]    ;
        r_debug_noc_1_wdata     <= S_AXI_0_wdata     [1]    ;
        r_debug_noc_1_wlast     <= S_AXI_0_wlast     [1]    ;
        r_debug_noc_1_wready    <= S_AXI_0_wready    [1]    ;
        r_debug_noc_1_wstrb     <= S_AXI_0_wstrb     [1]    ;
        r_debug_noc_1_wvalid    <= S_AXI_0_wvalid    [1]    ;


        r_debug_noc_2_awqos     <= S_AXI_0_awqos     [2]    ;
        r_debug_noc_2_araddr    <= S_AXI_0_araddr    [2]    ;
        r_debug_noc_2_arqos     <= S_AXI_0_arqos     [2]    ;
        r_debug_noc_2_aruser    <= S_AXI_0_aruser    [2]    ;
        r_debug_noc_2_ruser     <= S_AXI_0_ruser     [2]    ;
        r_debug_noc_2_arburst   <= S_AXI_0_arburst   [2]    ;
        r_debug_noc_2_wuser     <= S_AXI_0_wuser     [2]    ;
        r_debug_noc_2_awuser    <= S_AXI_0_awuser    [2]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_2_arid      <= S_AXI_0_arid      [2]    ;
        r_debug_noc_2_arlen     <= S_AXI_0_arlen     [2]    ;
        r_debug_noc_2_arlock    <= S_AXI_0_arlock    [2]    ;
        r_debug_noc_2_arprot    <= S_AXI_0_arprot    [2]    ;
        r_debug_noc_2_arready   <= S_AXI_0_arready   [2]    ;
        r_debug_noc_2_arsize    <= S_AXI_0_arsize    [2]    ;
        r_debug_noc_2_arvalid   <= S_AXI_0_arvalid   [2]    ;
        r_debug_noc_2_awaddr    <= S_AXI_0_awaddr    [2]    ;
        r_debug_noc_2_awburst   <= S_AXI_0_awburst   [2]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_2_awid      <= S_AXI_0_awid      [2]    ;
        r_debug_noc_2_awlen     <= S_AXI_0_awlen     [2]    ;
        r_debug_noc_2_awlock    <= S_AXI_0_awlock    [2]    ;
        r_debug_noc_2_awprot    <= S_AXI_0_awprot    [2]    ;
        r_debug_noc_2_awready   <= S_AXI_0_awready   [2]    ;
        r_debug_noc_2_awsize    <= S_AXI_0_awsize    [2]    ;
        r_debug_noc_2_awvalid   <= S_AXI_0_awvalid   [2]    ;
        r_debug_noc_2_bid       <= S_AXI_0_bid       [2]    ;
        r_debug_noc_2_bready    <= S_AXI_0_bready    [2]    ;
        r_debug_noc_2_bresp     <= S_AXI_0_bresp     [2]    ;
        r_debug_noc_2_bvalid    <= S_AXI_0_bvalid    [2]    ;
        r_debug_noc_2_rdata     <= S_AXI_0_rdata     [2]    ;
        r_debug_noc_2_rid       <= S_AXI_0_rid       [2]    ;
        r_debug_noc_2_rlast     <= S_AXI_0_rlast     [2]    ;
        r_debug_noc_2_rready    <= S_AXI_0_rready    [2]    ;
        r_debug_noc_2_rresp     <= S_AXI_0_rresp     [2]    ;
        r_debug_noc_2_rvalid    <= S_AXI_0_rvalid    [2]    ;
        r_debug_noc_2_wdata     <= S_AXI_0_wdata     [2]    ;
        r_debug_noc_2_wlast     <= S_AXI_0_wlast     [2]    ;
        r_debug_noc_2_wready    <= S_AXI_0_wready    [2]    ;
        r_debug_noc_2_wstrb     <= S_AXI_0_wstrb     [2]    ;
        r_debug_noc_2_wvalid    <= S_AXI_0_wvalid    [2]    ;

        r_debug_noc_3_awqos     <= S_AXI_0_awqos     [3]    ;
        r_debug_noc_3_araddr    <= S_AXI_0_araddr    [3]    ;
        r_debug_noc_3_arqos     <= S_AXI_0_arqos     [3]    ;
        r_debug_noc_3_aruser    <= S_AXI_0_aruser    [3]    ;
        r_debug_noc_3_ruser     <= S_AXI_0_ruser     [3]    ;
        r_debug_noc_3_arburst   <= S_AXI_0_arburst   [3]    ;
        r_debug_noc_3_wuser     <= S_AXI_0_wuser     [3]    ;
        r_debug_noc_3_awuser    <= S_AXI_0_awuser    [3]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_3_arid      <= S_AXI_0_arid      [3]    ;
        r_debug_noc_3_arlen     <= S_AXI_0_arlen     [3]    ;
        r_debug_noc_3_arlock    <= S_AXI_0_arlock    [3]    ;
        r_debug_noc_3_arprot    <= S_AXI_0_arprot    [3]    ;
        r_debug_noc_3_arready   <= S_AXI_0_arready   [3]    ;
        r_debug_noc_3_arsize    <= S_AXI_0_arsize    [3]    ;
        r_debug_noc_3_arvalid   <= S_AXI_0_arvalid   [3]    ;
        r_debug_noc_3_awaddr    <= S_AXI_0_awaddr    [3]    ;
        r_debug_noc_3_awburst   <= S_AXI_0_awburst   [3]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_3_awid      <= S_AXI_0_awid      [3]    ;
        r_debug_noc_3_awlen     <= S_AXI_0_awlen     [3]    ;
        r_debug_noc_3_awlock    <= S_AXI_0_awlock    [3]    ;
        r_debug_noc_3_awprot    <= S_AXI_0_awprot    [3]    ;
        r_debug_noc_3_awready   <= S_AXI_0_awready   [3]    ;
        r_debug_noc_3_awsize    <= S_AXI_0_awsize    [3]    ;
        r_debug_noc_3_awvalid   <= S_AXI_0_awvalid   [3]    ;
        r_debug_noc_3_bid       <= S_AXI_0_bid       [3]    ;
        r_debug_noc_3_bready    <= S_AXI_0_bready    [3]    ;
        r_debug_noc_3_bresp     <= S_AXI_0_bresp     [3]    ;
        r_debug_noc_3_bvalid    <= S_AXI_0_bvalid    [3]    ;
        r_debug_noc_3_rdata     <= S_AXI_0_rdata     [3]    ;
        r_debug_noc_3_rid       <= S_AXI_0_rid       [3]    ;
        r_debug_noc_3_rlast     <= S_AXI_0_rlast     [3]    ;
        r_debug_noc_3_rready    <= S_AXI_0_rready    [3]    ;
        r_debug_noc_3_rresp     <= S_AXI_0_rresp     [3]    ;
        r_debug_noc_3_rvalid    <= S_AXI_0_rvalid    [3]    ;
        r_debug_noc_3_wdata     <= S_AXI_0_wdata     [3]    ;
        r_debug_noc_3_wlast     <= S_AXI_0_wlast     [3]    ;
        r_debug_noc_3_wready    <= S_AXI_0_wready    [3]    ;
        r_debug_noc_3_wstrb     <= S_AXI_0_wstrb     [3]    ;
        r_debug_noc_3_wvalid    <= S_AXI_0_wvalid    [3]    ;

        r_debug_noc_4_awqos     <= S_AXI_0_awqos     [4]    ;
        r_debug_noc_4_araddr    <= S_AXI_0_araddr    [4]    ;
        r_debug_noc_4_arqos     <= S_AXI_0_arqos     [4]    ;
        r_debug_noc_4_aruser    <= S_AXI_0_aruser    [4]    ;
        r_debug_noc_4_ruser     <= S_AXI_0_ruser     [4]    ;
        r_debug_noc_4_arburst   <= S_AXI_0_arburst   [4]    ;
        r_debug_noc_4_wuser     <= S_AXI_0_wuser     [4]    ;
        r_debug_noc_4_awuser    <= S_AXI_0_awuser    [4]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_4_arid      <= S_AXI_0_arid      [4]    ;
        r_debug_noc_4_arlen     <= S_AXI_0_arlen     [4]    ;
        r_debug_noc_4_arlock    <= S_AXI_0_arlock    [4]    ;
        r_debug_noc_4_arprot    <= S_AXI_0_arprot    [4]    ;
        r_debug_noc_4_arready   <= S_AXI_0_arready   [4]    ;
        r_debug_noc_4_arsize    <= S_AXI_0_arsize    [4]    ;
        r_debug_noc_4_arvalid   <= S_AXI_0_arvalid   [4]    ;
        r_debug_noc_4_awaddr    <= S_AXI_0_awaddr    [4]    ;
        r_debug_noc_4_awburst   <= S_AXI_0_awburst   [4]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_4_awid      <= S_AXI_0_awid      [4]    ;
        r_debug_noc_4_awlen     <= S_AXI_0_awlen     [4]    ;
        r_debug_noc_4_awlock    <= S_AXI_0_awlock    [4]    ;
        r_debug_noc_4_awprot    <= S_AXI_0_awprot    [4]    ;
        r_debug_noc_4_awready   <= S_AXI_0_awready   [4]    ;
        r_debug_noc_4_awsize    <= S_AXI_0_awsize    [4]    ;
        r_debug_noc_4_awvalid   <= S_AXI_0_awvalid   [4]    ;
        r_debug_noc_4_bid       <= S_AXI_0_bid       [4]    ;
        r_debug_noc_4_bready    <= S_AXI_0_bready    [4]    ;
        r_debug_noc_4_bresp     <= S_AXI_0_bresp     [4]    ;
        r_debug_noc_4_bvalid    <= S_AXI_0_bvalid    [4]    ;
        r_debug_noc_4_rdata     <= S_AXI_0_rdata     [4]    ;
        r_debug_noc_4_rid       <= S_AXI_0_rid       [4]    ;
        r_debug_noc_4_rlast     <= S_AXI_0_rlast     [4]    ;
        r_debug_noc_4_rready    <= S_AXI_0_rready    [4]    ;
        r_debug_noc_4_rresp     <= S_AXI_0_rresp     [4]    ;
        r_debug_noc_4_rvalid    <= S_AXI_0_rvalid    [4]    ;
        r_debug_noc_4_wdata     <= S_AXI_0_wdata     [4]    ;
        r_debug_noc_4_wlast     <= S_AXI_0_wlast     [4]    ;
        r_debug_noc_4_wready    <= S_AXI_0_wready    [4]    ;
        r_debug_noc_4_wstrb     <= S_AXI_0_wstrb     [4]    ;
        r_debug_noc_4_wvalid    <= S_AXI_0_wvalid    [4]    ;

        r_debug_noc_5_awqos     <= S_AXI_0_awqos     [5]    ;
        r_debug_noc_5_araddr    <= S_AXI_0_araddr    [5]    ;
        r_debug_noc_5_arqos     <= S_AXI_0_arqos     [5]    ;
        r_debug_noc_5_aruser    <= S_AXI_0_aruser    [5]    ;
        r_debug_noc_5_ruser     <= S_AXI_0_ruser     [5]    ;
        r_debug_noc_5_arburst   <= S_AXI_0_arburst   [5]    ;
        r_debug_noc_5_wuser     <= S_AXI_0_wuser     [5]    ;
        r_debug_noc_5_awuser    <= S_AXI_0_awuser    [5]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_5_arid      <= S_AXI_0_arid      [5]    ;
        r_debug_noc_5_arlen     <= S_AXI_0_arlen     [5]    ;
        r_debug_noc_5_arlock    <= S_AXI_0_arlock    [5]    ;
        r_debug_noc_5_arprot    <= S_AXI_0_arprot    [5]    ;
        r_debug_noc_5_arready   <= S_AXI_0_arready   [5]    ;
        r_debug_noc_5_arsize    <= S_AXI_0_arsize    [5]    ;
        r_debug_noc_5_arvalid   <= S_AXI_0_arvalid   [5]    ;
        r_debug_noc_5_awaddr    <= S_AXI_0_awaddr    [5]    ;
        r_debug_noc_5_awburst   <= S_AXI_0_awburst   [5]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_5_awid      <= S_AXI_0_awid      [5]    ;
        r_debug_noc_5_awlen     <= S_AXI_0_awlen     [5]    ;
        r_debug_noc_5_awlock    <= S_AXI_0_awlock    [5]    ;
        r_debug_noc_5_awprot    <= S_AXI_0_awprot    [5]    ;
        r_debug_noc_5_awready   <= S_AXI_0_awready   [5]    ;
        r_debug_noc_5_awsize    <= S_AXI_0_awsize    [5]    ;
        r_debug_noc_5_awvalid   <= S_AXI_0_awvalid   [5]    ;
        r_debug_noc_5_bid       <= S_AXI_0_bid       [5]    ;
        r_debug_noc_5_bready    <= S_AXI_0_bready    [5]    ;
        r_debug_noc_5_bresp     <= S_AXI_0_bresp     [5]    ;
        r_debug_noc_5_bvalid    <= S_AXI_0_bvalid    [5]    ;
        r_debug_noc_5_rdata     <= S_AXI_0_rdata     [5]    ;
        r_debug_noc_5_rid       <= S_AXI_0_rid       [5]    ;
        r_debug_noc_5_rlast     <= S_AXI_0_rlast     [5]    ;
        r_debug_noc_5_rready    <= S_AXI_0_rready    [5]    ;
        r_debug_noc_5_rresp     <= S_AXI_0_rresp     [5]    ;
        r_debug_noc_5_rvalid    <= S_AXI_0_rvalid    [5]    ;
        r_debug_noc_5_wdata     <= S_AXI_0_wdata     [5]    ;
        r_debug_noc_5_wlast     <= S_AXI_0_wlast     [5]    ;
        r_debug_noc_5_wready    <= S_AXI_0_wready    [5]    ;
        r_debug_noc_5_wstrb     <= S_AXI_0_wstrb     [5]    ;
        r_debug_noc_5_wvalid    <= S_AXI_0_wvalid    [5]    ;

        r_debug_noc_6_awqos     <= S_AXI_0_awqos     [6]    ;
        r_debug_noc_6_araddr    <= S_AXI_0_araddr    [6]    ;
        r_debug_noc_6_arqos     <= S_AXI_0_arqos     [6]    ;
        r_debug_noc_6_aruser    <= S_AXI_0_aruser    [6]    ;
        r_debug_noc_6_ruser     <= S_AXI_0_ruser     [6]    ;
        r_debug_noc_6_arburst   <= S_AXI_0_arburst   [6]    ;
        r_debug_noc_6_wuser     <= S_AXI_0_wuser     [6]    ;
        r_debug_noc_6_awuser    <= S_AXI_0_awuser    [6]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_6_arid      <= S_AXI_0_arid      [6]    ;
        r_debug_noc_6_arlen     <= S_AXI_0_arlen     [6]    ;
        r_debug_noc_6_arlock    <= S_AXI_0_arlock    [6]    ;
        r_debug_noc_6_arprot    <= S_AXI_0_arprot    [6]    ;
        r_debug_noc_6_arready   <= S_AXI_0_arready   [6]    ;
        r_debug_noc_6_arsize    <= S_AXI_0_arsize    [6]    ;
        r_debug_noc_6_arvalid   <= S_AXI_0_arvalid   [6]    ;
        r_debug_noc_6_awaddr    <= S_AXI_0_awaddr    [6]    ;
        r_debug_noc_6_awburst   <= S_AXI_0_awburst   [6]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_6_awid      <= S_AXI_0_awid      [6]    ;
        r_debug_noc_6_awlen     <= S_AXI_0_awlen     [6]    ;
        r_debug_noc_6_awlock    <= S_AXI_0_awlock    [6]    ;
        r_debug_noc_6_awprot    <= S_AXI_0_awprot    [6]    ;
        r_debug_noc_6_awready   <= S_AXI_0_awready   [6]    ;
        r_debug_noc_6_awsize    <= S_AXI_0_awsize    [6]    ;
        r_debug_noc_6_awvalid   <= S_AXI_0_awvalid   [6]    ;
        r_debug_noc_6_bid       <= S_AXI_0_bid       [6]    ;
        r_debug_noc_6_bready    <= S_AXI_0_bready    [6]    ;
        r_debug_noc_6_bresp     <= S_AXI_0_bresp     [6]    ;
        r_debug_noc_6_bvalid    <= S_AXI_0_bvalid    [6]    ;
        r_debug_noc_6_rdata     <= S_AXI_0_rdata     [6]    ;
        r_debug_noc_6_rid       <= S_AXI_0_rid       [6]    ;
        r_debug_noc_6_rlast     <= S_AXI_0_rlast     [6]    ;
        r_debug_noc_6_rready    <= S_AXI_0_rready    [6]    ;
        r_debug_noc_6_rresp     <= S_AXI_0_rresp     [6]    ;
        r_debug_noc_6_rvalid    <= S_AXI_0_rvalid    [6]    ;
        r_debug_noc_6_wdata     <= S_AXI_0_wdata     [6]    ;
        r_debug_noc_6_wlast     <= S_AXI_0_wlast     [6]    ;
        r_debug_noc_6_wready    <= S_AXI_0_wready    [6]    ;
        r_debug_noc_6_wstrb     <= S_AXI_0_wstrb     [6]    ;
        r_debug_noc_6_wvalid    <= S_AXI_0_wvalid    [6]    ;

        r_debug_noc_7_awqos     <= S_AXI_0_awqos     [7]    ;
        r_debug_noc_7_araddr    <= S_AXI_0_araddr    [7]    ;
        r_debug_noc_7_arqos     <= S_AXI_0_arqos     [7]    ;
        r_debug_noc_7_aruser    <= S_AXI_0_aruser    [7]    ;
        r_debug_noc_7_ruser     <= S_AXI_0_ruser     [7]    ;
        r_debug_noc_7_arburst   <= S_AXI_0_arburst   [7]    ;
        r_debug_noc_7_wuser     <= S_AXI_0_wuser     [7]    ;
        r_debug_noc_7_awuser    <= S_AXI_0_awuser    [7]    ;
        // r_debug_n7c_0_arcache   <=
        r_debug_noc_7_arid      <= S_AXI_0_arid      [7]    ;
        r_debug_noc_7_arlen     <= S_AXI_0_arlen     [7]    ;
        r_debug_noc_7_arlock    <= S_AXI_0_arlock    [7]    ;
        r_debug_noc_7_arprot    <= S_AXI_0_arprot    [7]    ;
        r_debug_noc_7_arready   <= S_AXI_0_arready   [7]    ;
        r_debug_noc_7_arsize    <= S_AXI_0_arsize    [7]    ;
        r_debug_noc_7_arvalid   <= S_AXI_0_arvalid   [7]    ;
        r_debug_noc_7_awaddr    <= S_AXI_0_awaddr    [7]    ;
        r_debug_noc_7_awburst   <= S_AXI_0_awburst   [7]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_7_awid      <= S_AXI_0_awid      [7]    ;
        r_debug_noc_7_awlen     <= S_AXI_0_awlen     [7]    ;
        r_debug_noc_7_awlock    <= S_AXI_0_awlock    [7]    ;
        r_debug_noc_7_awprot    <= S_AXI_0_awprot    [7]    ;
        r_debug_noc_7_awready   <= S_AXI_0_awready   [7]    ;
        r_debug_noc_7_awsize    <= S_AXI_0_awsize    [7]    ;
        r_debug_noc_7_awvalid   <= S_AXI_0_awvalid   [7]    ;
        r_debug_noc_7_bid       <= S_AXI_0_bid       [7]    ;
        r_debug_noc_7_bready    <= S_AXI_0_bready    [7]    ;
        r_debug_noc_7_bresp     <= S_AXI_0_bresp     [7]    ;
        r_debug_noc_7_bvalid    <= S_AXI_0_bvalid    [7]    ;
        r_debug_noc_7_rdata     <= S_AXI_0_rdata     [7]    ;
        r_debug_noc_7_rid       <= S_AXI_0_rid       [7]    ;
        r_debug_noc_7_rlast     <= S_AXI_0_rlast     [7]    ;
        r_debug_noc_7_rready    <= S_AXI_0_rready    [7]    ;
        r_debug_noc_7_rresp     <= S_AXI_0_rresp     [7]    ;
        r_debug_noc_7_rvalid    <= S_AXI_0_rvalid    [7]    ;
        r_debug_noc_7_wdata     <= S_AXI_0_wdata     [7]    ;
        r_debug_noc_7_wlast     <= S_AXI_0_wlast     [7]    ;
        r_debug_noc_7_wready    <= S_AXI_0_wready    [7]    ;
        r_debug_noc_7_wstrb     <= S_AXI_0_wstrb     [7]    ;
        r_debug_noc_7_wvalid    <= S_AXI_0_wvalid    [7]    ;

        r_debug_noc_8_awqos     <= S_AXI_0_awqos     [8]    ;
        r_debug_noc_8_araddr    <= S_AXI_0_araddr    [8]    ;
        r_debug_noc_8_arqos     <= S_AXI_0_arqos     [8]    ;
        r_debug_noc_8_aruser    <= S_AXI_0_aruser    [8]    ;
        r_debug_noc_8_ruser     <= S_AXI_0_ruser     [8]    ;
        r_debug_noc_8_arburst   <= S_AXI_0_arburst   [8]    ;
        r_debug_noc_8_wuser     <= S_AXI_0_wuser     [8]    ;
        r_debug_noc_8_awuser    <= S_AXI_0_awuser    [8]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_8_arid      <= S_AXI_0_arid      [8]    ;
        r_debug_noc_8_arlen     <= S_AXI_0_arlen     [8]    ;
        r_debug_noc_8_arlock    <= S_AXI_0_arlock    [8]    ;
        r_debug_noc_8_arprot    <= S_AXI_0_arprot    [8]    ;
        r_debug_noc_8_arready   <= S_AXI_0_arready   [8]    ;
        r_debug_noc_8_arsize    <= S_AXI_0_arsize    [8]    ;
        r_debug_noc_8_arvalid   <= S_AXI_0_arvalid   [8]    ;
        r_debug_noc_8_awaddr    <= S_AXI_0_awaddr    [8]    ;
        r_debug_noc_8_awburst   <= S_AXI_0_awburst   [8]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_8_awid      <= S_AXI_0_awid      [8]    ;
        r_debug_noc_8_awlen     <= S_AXI_0_awlen     [8]    ;
        r_debug_noc_8_awlock    <= S_AXI_0_awlock    [8]    ;
        r_debug_noc_8_awprot    <= S_AXI_0_awprot    [8]    ;
        r_debug_noc_8_awready   <= S_AXI_0_awready   [8]    ;
        r_debug_noc_8_awsize    <= S_AXI_0_awsize    [8]    ;
        r_debug_noc_8_awvalid   <= S_AXI_0_awvalid   [8]    ;
        r_debug_noc_8_bid       <= S_AXI_0_bid       [8]    ;
        r_debug_noc_8_bready    <= S_AXI_0_bready    [8]    ;
        r_debug_noc_8_bresp     <= S_AXI_0_bresp     [8]    ;
        r_debug_noc_8_bvalid    <= S_AXI_0_bvalid    [8]    ;
        r_debug_noc_8_rdata     <= S_AXI_0_rdata     [8]    ;
        r_debug_noc_8_rid       <= S_AXI_0_rid       [8]    ;
        r_debug_noc_8_rlast     <= S_AXI_0_rlast     [8]    ;
        r_debug_noc_8_rready    <= S_AXI_0_rready    [8]    ;
        r_debug_noc_8_rresp     <= S_AXI_0_rresp     [8]    ;
        r_debug_noc_8_rvalid    <= S_AXI_0_rvalid    [8]    ;
        r_debug_noc_8_wdata     <= S_AXI_0_wdata     [8]    ;
        r_debug_noc_8_wlast     <= S_AXI_0_wlast     [8]    ;
        r_debug_noc_8_wready    <= S_AXI_0_wready    [8]    ;
        r_debug_noc_8_wstrb     <= S_AXI_0_wstrb     [8]    ;
        r_debug_noc_8_wvalid    <= S_AXI_0_wvalid    [8]    ;

        r_debug_noc_9_awqos     <= S_AXI_0_awqos     [9]    ;
        r_debug_noc_9_araddr    <= S_AXI_0_araddr    [9]    ;
        r_debug_noc_9_arqos     <= S_AXI_0_arqos     [9]    ;
        r_debug_noc_9_aruser    <= S_AXI_0_aruser    [9]    ;
        r_debug_noc_9_ruser     <= S_AXI_0_ruser     [9]    ;
        r_debug_noc_9_arburst   <= S_AXI_0_arburst   [9]    ;
        r_debug_noc_9_wuser     <= S_AXI_0_wuser     [9]    ;
        r_debug_noc_9_awuser    <= S_AXI_0_awuser    [9]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_9_arid      <= S_AXI_0_arid      [9]    ;
        r_debug_noc_9_arlen     <= S_AXI_0_arlen     [9]    ;
        r_debug_noc_9_arlock    <= S_AXI_0_arlock    [9]    ;
        r_debug_noc_9_arprot    <= S_AXI_0_arprot    [9]    ;
        r_debug_noc_9_arready   <= S_AXI_0_arready   [9]    ;
        r_debug_noc_9_arsize    <= S_AXI_0_arsize    [9]    ;
        r_debug_noc_9_arvalid   <= S_AXI_0_arvalid   [9]    ;
        r_debug_noc_9_awaddr    <= S_AXI_0_awaddr    [9]    ;
        r_debug_noc_9_awburst   <= S_AXI_0_awburst   [9]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_9_awid      <= S_AXI_0_awid      [9]    ;
        r_debug_noc_9_awlen     <= S_AXI_0_awlen     [9]    ;
        r_debug_noc_9_awlock    <= S_AXI_0_awlock    [9]    ;
        r_debug_noc_9_awprot    <= S_AXI_0_awprot    [9]    ;
        r_debug_noc_9_awready   <= S_AXI_0_awready   [9]    ;
        r_debug_noc_9_awsize    <= S_AXI_0_awsize    [9]    ;
        r_debug_noc_9_awvalid   <= S_AXI_0_awvalid   [9]    ;
        r_debug_noc_9_bid       <= S_AXI_0_bid       [9]    ;
        r_debug_noc_9_bready    <= S_AXI_0_bready    [9]    ;
        r_debug_noc_9_bresp     <= S_AXI_0_bresp     [9]    ;
        r_debug_noc_9_bvalid    <= S_AXI_0_bvalid    [9]    ;
        r_debug_noc_9_rdata     <= S_AXI_0_rdata     [9]    ;
        r_debug_noc_9_rid       <= S_AXI_0_rid       [9]    ;
        r_debug_noc_9_rlast     <= S_AXI_0_rlast     [9]    ;
        r_debug_noc_9_rready    <= S_AXI_0_rready    [9]    ;
        r_debug_noc_9_rresp     <= S_AXI_0_rresp     [9]    ;
        r_debug_noc_9_rvalid    <= S_AXI_0_rvalid    [9]    ;
        r_debug_noc_9_wdata     <= S_AXI_0_wdata     [9]    ;
        r_debug_noc_9_wlast     <= S_AXI_0_wlast     [9]    ;
        r_debug_noc_9_wready    <= S_AXI_0_wready    [9]    ;
        r_debug_noc_9_wstrb     <= S_AXI_0_wstrb     [9]    ;
        r_debug_noc_9_wvalid    <= S_AXI_0_wvalid    [9]    ;

        r_debug_noc_10_awqos     <= S_AXI_0_awqos     [10]    ;
        r_debug_noc_10_araddr    <= S_AXI_0_araddr    [10]    ;
        r_debug_noc_10_arqos     <= S_AXI_0_arqos     [10]    ;
        r_debug_noc_10_aruser    <= S_AXI_0_aruser    [10]    ;
        r_debug_noc_10_ruser     <= S_AXI_0_ruser     [10]    ;
        r_debug_noc_10_arburst   <= S_AXI_0_arburst   [10]    ;
        r_debug_noc_10_wuser     <= S_AXI_0_wuser     [10]    ;
        r_debug_noc_10_awuser    <= S_AXI_0_awuser    [10]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_10_arid      <= S_AXI_0_arid      [10]    ;
        r_debug_noc_10_arlen     <= S_AXI_0_arlen     [10]    ;
        r_debug_noc_10_arlock    <= S_AXI_0_arlock    [10]    ;
        r_debug_noc_10_arprot    <= S_AXI_0_arprot    [10]    ;
        r_debug_noc_10_arready   <= S_AXI_0_arready   [10]    ;
        r_debug_noc_10_arsize    <= S_AXI_0_arsize    [10]    ;
        r_debug_noc_10_arvalid   <= S_AXI_0_arvalid   [10]    ;
        r_debug_noc_10_awaddr    <= S_AXI_0_awaddr    [10]    ;
        r_debug_noc_10_awburst   <= S_AXI_0_awburst   [10]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_10_awid      <= S_AXI_0_awid      [10]    ;
        r_debug_noc_10_awlen     <= S_AXI_0_awlen     [10]    ;
        r_debug_noc_10_awlock    <= S_AXI_0_awlock    [10]    ;
        r_debug_noc_10_awprot    <= S_AXI_0_awprot    [10]    ;
        r_debug_noc_10_awready   <= S_AXI_0_awready   [10]    ;
        r_debug_noc_10_awsize    <= S_AXI_0_awsize    [10]    ;
        r_debug_noc_10_awvalid   <= S_AXI_0_awvalid   [10]    ;
        r_debug_noc_10_bid       <= S_AXI_0_bid       [10]    ;
        r_debug_noc_10_bready    <= S_AXI_0_bready    [10]    ;
        r_debug_noc_10_bresp     <= S_AXI_0_bresp     [10]    ;
        r_debug_noc_10_bvalid    <= S_AXI_0_bvalid    [10]    ;
        r_debug_noc_10_rdata     <= S_AXI_0_rdata     [10]    ;
        r_debug_noc_10_rid       <= S_AXI_0_rid       [10]    ;
        r_debug_noc_10_rlast     <= S_AXI_0_rlast     [10]    ;
        r_debug_noc_10_rready    <= S_AXI_0_rready    [10]    ;
        r_debug_noc_10_rresp     <= S_AXI_0_rresp     [10]    ;
        r_debug_noc_10_rvalid    <= S_AXI_0_rvalid    [10]    ;
        r_debug_noc_10_wdata     <= S_AXI_0_wdata     [10]    ;
        r_debug_noc_10_wlast     <= S_AXI_0_wlast     [10]    ;
        r_debug_noc_10_wready    <= S_AXI_0_wready    [10]    ;
        r_debug_noc_10_wstrb     <= S_AXI_0_wstrb     [10]    ;
        r_debug_noc_10_wvalid    <= S_AXI_0_wvalid    [10]    ;

        r_debug_noc_11_awqos     <= S_AXI_0_awqos     [11]    ;
        r_debug_noc_11_araddr    <= S_AXI_0_araddr    [11]    ;
        r_debug_noc_11_arqos     <= S_AXI_0_arqos     [11]    ;
        r_debug_noc_11_aruser    <= S_AXI_0_aruser    [11]    ;
        r_debug_noc_11_ruser     <= S_AXI_0_ruser     [11]    ;
        r_debug_noc_11_arburst   <= S_AXI_0_arburst   [11]    ;
        r_debug_noc_11_wuser     <= S_AXI_0_wuser     [11]    ;
        r_debug_noc_11_awuser    <= S_AXI_0_awuser    [11]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_11_arid      <= S_AXI_0_arid      [11]    ;
        r_debug_noc_11_arlen     <= S_AXI_0_arlen     [11]    ;
        r_debug_noc_11_arlock    <= S_AXI_0_arlock    [11]    ;
        r_debug_noc_11_arprot    <= S_AXI_0_arprot    [11]    ;
        r_debug_noc_11_arready   <= S_AXI_0_arready   [11]    ;
        r_debug_noc_11_arsize    <= S_AXI_0_arsize    [11]    ;
        r_debug_noc_11_arvalid   <= S_AXI_0_arvalid   [11]    ;
        r_debug_noc_11_awaddr    <= S_AXI_0_awaddr    [11]    ;
        r_debug_noc_11_awburst   <= S_AXI_0_awburst   [11]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_11_awid      <= S_AXI_0_awid      [11]    ;
        r_debug_noc_11_awlen     <= S_AXI_0_awlen     [11]    ;
        r_debug_noc_11_awlock    <= S_AXI_0_awlock    [11]    ;
        r_debug_noc_11_awprot    <= S_AXI_0_awprot    [11]    ;
        r_debug_noc_11_awready   <= S_AXI_0_awready   [11]    ;
        r_debug_noc_11_awsize    <= S_AXI_0_awsize    [11]    ;
        r_debug_noc_11_awvalid   <= S_AXI_0_awvalid   [11]    ;
        r_debug_noc_11_bid       <= S_AXI_0_bid       [11]    ;
        r_debug_noc_11_bready    <= S_AXI_0_bready    [11]    ;
        r_debug_noc_11_bresp     <= S_AXI_0_bresp     [11]    ;
        r_debug_noc_11_bvalid    <= S_AXI_0_bvalid    [11]    ;
        r_debug_noc_11_rdata     <= S_AXI_0_rdata     [11]    ;
        r_debug_noc_11_rid       <= S_AXI_0_rid       [11]    ;
        r_debug_noc_11_rlast     <= S_AXI_0_rlast     [11]    ;
        r_debug_noc_11_rready    <= S_AXI_0_rready    [11]    ;
        r_debug_noc_11_rresp     <= S_AXI_0_rresp     [11]    ;
        r_debug_noc_11_rvalid    <= S_AXI_0_rvalid    [11]    ;
        r_debug_noc_11_wdata     <= S_AXI_0_wdata     [11]    ;
        r_debug_noc_11_wlast     <= S_AXI_0_wlast     [11]    ;
        r_debug_noc_11_wready    <= S_AXI_0_wready    [11]    ;
        r_debug_noc_11_wstrb     <= S_AXI_0_wstrb     [11]    ;
        r_debug_noc_11_wvalid    <= S_AXI_0_wvalid    [11]    ;

        r_debug_noc_12_awqos     <= S_AXI_0_awqos     [12]    ;
        r_debug_noc_12_araddr    <= S_AXI_0_araddr    [12]    ;
        r_debug_noc_12_arqos     <= S_AXI_0_arqos     [12]    ;
        r_debug_noc_12_aruser    <= S_AXI_0_aruser    [12]    ;
        r_debug_noc_12_ruser     <= S_AXI_0_ruser     [12]    ;
        r_debug_noc_12_arburst   <= S_AXI_0_arburst   [12]    ;
        r_debug_noc_12_wuser     <= S_AXI_0_wuser     [12]    ;
        r_debug_noc_12_awuser    <= S_AXI_0_awuser    [12]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_12_arid      <= S_AXI_0_arid      [12]    ;
        r_debug_noc_12_arlen     <= S_AXI_0_arlen     [12]    ;
        r_debug_noc_12_arlock    <= S_AXI_0_arlock    [12]    ;
        r_debug_noc_12_arprot    <= S_AXI_0_arprot    [12]    ;
        r_debug_noc_12_arready   <= S_AXI_0_arready   [12]    ;
        r_debug_noc_12_arsize    <= S_AXI_0_arsize    [12]    ;
        r_debug_noc_12_arvalid   <= S_AXI_0_arvalid   [12]    ;
        r_debug_noc_12_awaddr    <= S_AXI_0_awaddr    [12]    ;
        r_debug_noc_12_awburst   <= S_AXI_0_awburst   [12]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_12_awid      <= S_AXI_0_awid      [12]    ;
        r_debug_noc_12_awlen     <= S_AXI_0_awlen     [12]    ;
        r_debug_noc_12_awlock    <= S_AXI_0_awlock    [12]    ;
        r_debug_noc_12_awprot    <= S_AXI_0_awprot    [12]    ;
        r_debug_noc_12_awready   <= S_AXI_0_awready   [12]    ;
        r_debug_noc_12_awsize    <= S_AXI_0_awsize    [12]    ;
        r_debug_noc_12_awvalid   <= S_AXI_0_awvalid   [12]    ;
        r_debug_noc_12_bid       <= S_AXI_0_bid       [12]    ;
        r_debug_noc_12_bready    <= S_AXI_0_bready    [12]    ;
        r_debug_noc_12_bresp     <= S_AXI_0_bresp     [12]    ;
        r_debug_noc_12_bvalid    <= S_AXI_0_bvalid    [12]    ;
        r_debug_noc_12_rdata     <= S_AXI_0_rdata     [12]    ;
        r_debug_noc_12_rid       <= S_AXI_0_rid       [12]    ;
        r_debug_noc_12_rlast     <= S_AXI_0_rlast     [12]    ;
        r_debug_noc_12_rready    <= S_AXI_0_rready    [12]    ;
        r_debug_noc_12_rresp     <= S_AXI_0_rresp     [12]    ;
        r_debug_noc_12_rvalid    <= S_AXI_0_rvalid    [12]    ;
        r_debug_noc_12_wdata     <= S_AXI_0_wdata     [12]    ;
        r_debug_noc_12_wlast     <= S_AXI_0_wlast     [12]    ;
        r_debug_noc_12_wready    <= S_AXI_0_wready    [12]    ;
        r_debug_noc_12_wstrb     <= S_AXI_0_wstrb     [12]    ;
        r_debug_noc_12_wvalid    <= S_AXI_0_wvalid    [12]    ;

        r_debug_noc_13_awqos     <= S_AXI_0_awqos     [13]    ;
        r_debug_noc_13_araddr    <= S_AXI_0_araddr    [13]    ;
        r_debug_noc_13_arqos     <= S_AXI_0_arqos     [13]    ;
        r_debug_noc_13_aruser    <= S_AXI_0_aruser    [13]    ;
        r_debug_noc_13_ruser     <= S_AXI_0_ruser     [13]    ;
        r_debug_noc_13_arburst   <= S_AXI_0_arburst   [13]    ;
        r_debug_noc_13_wuser     <= S_AXI_0_wuser     [13]    ;
        r_debug_noc_13_awuser    <= S_AXI_0_awuser    [13]    ;
        // r_debug_noc_0_arcache   <=
        r_debug_noc_13_arid      <= S_AXI_0_arid      [13]    ;
        r_debug_noc_13_arlen     <= S_AXI_0_arlen     [13]    ;
        r_debug_noc_13_arlock    <= S_AXI_0_arlock    [13]    ;
        r_debug_noc_13_arprot    <= S_AXI_0_arprot    [13]    ;
        r_debug_noc_13_arready   <= S_AXI_0_arready   [13]    ;
        r_debug_noc_13_arsize    <= S_AXI_0_arsize    [13]    ;
        r_debug_noc_13_arvalid   <= S_AXI_0_arvalid   [13]    ;
        r_debug_noc_13_awaddr    <= S_AXI_0_awaddr    [13]    ;
        r_debug_noc_13_awburst   <= S_AXI_0_awburst   [13]    ;
        // r_debug_noc_0_awcache   <=
        r_debug_noc_13_awid      <= S_AXI_0_awid      [13]    ;
        r_debug_noc_13_awlen     <= S_AXI_0_awlen     [13]    ;
        r_debug_noc_13_awlock    <= S_AXI_0_awlock    [13]    ;
        r_debug_noc_13_awprot    <= S_AXI_0_awprot    [13]    ;
        r_debug_noc_13_awready   <= S_AXI_0_awready   [13]    ;
        r_debug_noc_13_awsize    <= S_AXI_0_awsize    [13]    ;
        r_debug_noc_13_awvalid   <= S_AXI_0_awvalid   [13]    ;
        r_debug_noc_13_bid       <= S_AXI_0_bid       [13]    ;
        r_debug_noc_13_bready    <= S_AXI_0_bready    [13]    ;
        r_debug_noc_13_bresp     <= S_AXI_0_bresp     [13]    ;
        r_debug_noc_13_bvalid    <= S_AXI_0_bvalid    [13]    ;
        r_debug_noc_13_rdata     <= S_AXI_0_rdata     [13]    ;
        r_debug_noc_13_rid       <= S_AXI_0_rid       [13]    ;
        r_debug_noc_13_rlast     <= S_AXI_0_rlast     [13]    ;
        r_debug_noc_13_rready    <= S_AXI_0_rready    [13]    ;
        r_debug_noc_13_rresp     <= S_AXI_0_rresp     [13]    ;
        r_debug_noc_13_rvalid    <= S_AXI_0_rvalid    [13]    ;
        r_debug_noc_13_wdata     <= S_AXI_0_wdata     [13]    ;
        r_debug_noc_13_wlast     <= S_AXI_0_wlast     [13]    ;
        r_debug_noc_13_wready    <= S_AXI_0_wready    [13]    ;
        r_debug_noc_13_wstrb     <= S_AXI_0_wstrb     [13]    ;
        r_debug_noc_13_wvalid    <= S_AXI_0_wvalid    [13]    ;

        r_debug_noc_14_awqos     <= S_AXI_0_awqos     [14]    ;
        r_debug_noc_14_araddr    <= S_AXI_0_araddr    [14]    ;
        r_debug_noc_14_arqos     <= S_AXI_0_arqos     [14]    ;
        r_debug_noc_14_aruser    <= S_AXI_0_aruser    [14]    ;
        r_debug_noc_14_ruser     <= S_AXI_0_ruser     [14]    ;
        r_debug_noc_14_arburst   <= S_AXI_0_arburst   [14]    ;
        r_debug_noc_14_wuser     <= S_AXI_0_wuser     [14]    ;
        r_debug_noc_14_awuser    <= S_AXI_0_awuser    [14]    ;
        // r_debug_n14c_0_arcache   <14
        r_debug_noc_14_arid      <= S_AXI_0_arid      [14]    ;
        r_debug_noc_14_arlen     <= S_AXI_0_arlen     [14]    ;
        r_debug_noc_14_arlock    <= S_AXI_0_arlock    [14]    ;
        r_debug_noc_14_arprot    <= S_AXI_0_arprot    [14]    ;
        r_debug_noc_14_arready   <= S_AXI_0_arready   [14]    ;
        r_debug_noc_14_arsize    <= S_AXI_0_arsize    [14]    ;
        r_debug_noc_14_arvalid   <= S_AXI_0_arvalid   [14]    ;
        r_debug_noc_14_awaddr    <= S_AXI_0_awaddr    [14]    ;
        r_debug_noc_14_awburst   <= S_AXI_0_awburst   [14]    ;
        // r_debug_n14c_0_awcache   <14
        r_debug_noc_14_awid      <= S_AXI_0_awid      [14]    ;
        r_debug_noc_14_awlen     <= S_AXI_0_awlen     [14]    ;
        r_debug_noc_14_awlock    <= S_AXI_0_awlock    [14]    ;
        r_debug_noc_14_awprot    <= S_AXI_0_awprot    [14]    ;
        r_debug_noc_14_awready   <= S_AXI_0_awready   [14]    ;
        r_debug_noc_14_awsize    <= S_AXI_0_awsize    [14]    ;
        r_debug_noc_14_awvalid   <= S_AXI_0_awvalid   [14]    ;
        r_debug_noc_14_bid       <= S_AXI_0_bid       [14]    ;
        r_debug_noc_14_bready    <= S_AXI_0_bready    [14]    ;
        r_debug_noc_14_bresp     <= S_AXI_0_bresp     [14]    ;
        r_debug_noc_14_bvalid    <= S_AXI_0_bvalid    [14]    ;
        r_debug_noc_14_rdata     <= S_AXI_0_rdata     [14]    ;
        r_debug_noc_14_rid       <= S_AXI_0_rid       [14]    ;
        r_debug_noc_14_rlast     <= S_AXI_0_rlast     [14]    ;
        r_debug_noc_14_rready    <= S_AXI_0_rready    [14]    ;
        r_debug_noc_14_rresp     <= S_AXI_0_rresp     [14]    ;
        r_debug_noc_14_rvalid    <= S_AXI_0_rvalid    [14]    ;
        r_debug_noc_14_wdata     <= S_AXI_0_wdata     [14]    ;
        r_debug_noc_14_wlast     <= S_AXI_0_wlast     [14]    ;
        r_debug_noc_14_wready    <= S_AXI_0_wready    [14]    ;
        r_debug_noc_14_wstrb     <= S_AXI_0_wstrb     [14]    ;
        r_debug_noc_14_wvalid    <= S_AXI_0_wvalid    [14]    ;

        r_debug_noc_15_awqos     <= S_AXI_0_awqos     [15]    ;
        r_debug_noc_15_araddr    <= S_AXI_0_araddr    [15]    ;
        r_debug_noc_15_arqos     <= S_AXI_0_arqos     [15]    ;
        r_debug_noc_15_aruser    <= S_AXI_0_aruser    [15]    ;
        r_debug_noc_15_ruser     <= S_AXI_0_ruser     [15]    ;
        r_debug_noc_15_arburst   <= S_AXI_0_arburst   [15]    ;
        r_debug_noc_15_wuser     <= S_AXI_0_wuser     [15]    ;
        r_debug_noc_15_awuser    <= S_AXI_0_awuser    [15]    ;
        // r_debug_n15c_0_arcache  15<=
        r_debug_noc_15_arid      <= S_AXI_0_arid      [15]    ;
        r_debug_noc_15_arlen     <= S_AXI_0_arlen     [15]    ;
        r_debug_noc_15_arlock    <= S_AXI_0_arlock    [15]    ;
        r_debug_noc_15_arprot    <= S_AXI_0_arprot    [15]    ;
        r_debug_noc_15_arready   <= S_AXI_0_arready   [15]    ;
        r_debug_noc_15_arsize    <= S_AXI_0_arsize    [15]    ;
        r_debug_noc_15_arvalid   <= S_AXI_0_arvalid   [15]    ;
        r_debug_noc_15_awaddr    <= S_AXI_0_awaddr    [15]    ;
        r_debug_noc_15_awburst   <= S_AXI_0_awburst   [15]    ;
        // r_debug_n15c_0_awcache  15<=
        r_debug_noc_15_awid      <= S_AXI_0_awid      [15]    ;
        r_debug_noc_15_awlen     <= S_AXI_0_awlen     [15]    ;
        r_debug_noc_15_awlock    <= S_AXI_0_awlock    [15]    ;
        r_debug_noc_15_awprot    <= S_AXI_0_awprot    [15]    ;
        r_debug_noc_15_awready   <= S_AXI_0_awready   [15]    ;
        r_debug_noc_15_awsize    <= S_AXI_0_awsize    [15]    ;
        r_debug_noc_15_awvalid   <= S_AXI_0_awvalid   [15]    ;
        r_debug_noc_15_bid       <= S_AXI_0_bid       [15]    ;
        r_debug_noc_15_bready    <= S_AXI_0_bready    [15]    ;
        r_debug_noc_15_bresp     <= S_AXI_0_bresp     [15]    ;
        r_debug_noc_15_bvalid    <= S_AXI_0_bvalid    [15]    ;
        r_debug_noc_15_rdata     <= S_AXI_0_rdata     [15]    ;
        r_debug_noc_15_rid       <= S_AXI_0_rid       [15]    ;
        r_debug_noc_15_rlast     <= S_AXI_0_rlast     [15]    ;
        r_debug_noc_15_rready    <= S_AXI_0_rready    [15]    ;
        r_debug_noc_15_rresp     <= S_AXI_0_rresp     [15]    ;
        r_debug_noc_15_rvalid    <= S_AXI_0_rvalid    [15]    ;
        r_debug_noc_15_wdata     <= S_AXI_0_wdata     [15]    ;
        r_debug_noc_15_wlast     <= S_AXI_0_wlast     [15]    ;
        r_debug_noc_15_wready    <= S_AXI_0_wready    [15]    ;
        r_debug_noc_15_wstrb     <= S_AXI_0_wstrb     [15]    ;
        r_debug_noc_15_wvalid    <= S_AXI_0_wvalid    [15]    ;
    end


    // noc debug
    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc0(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [0]             ), //
        .axi_awready                        ( S_AXI_0_awready   [0]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [0]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [0]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [0]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [0]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [0]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [0]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [0]             ), //
        .axi_wready                         ( S_AXI_0_wready    [0]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [0]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [0]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [0]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [0]             ), //
        .axi_bid                            ( S_AXI_0_bid       [0]             ), //
        .axi_bready                         ( S_AXI_0_bready    [0]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [0]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [0]             )  //
    ) ;

    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc1(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [1]             ), //
        .axi_awready                        ( S_AXI_0_awready   [1]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [1]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [1]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [1]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [1]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [1]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [1]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [1]             ), //
        .axi_wready                         ( S_AXI_0_wready    [1]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [1]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [1]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [1]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [1]             ), //
        .axi_bid                            ( S_AXI_0_bid       [1]             ), //
        .axi_bready                         ( S_AXI_0_bready    [1]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [1]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [1]             )  //
    ) ;


    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc2(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [2]             ), //
        .axi_awready                        ( S_AXI_0_awready   [2]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [2]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [2]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [2]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [2]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [2]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [2]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [2]             ), //
        .axi_wready                         ( S_AXI_0_wready    [2]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [2]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [2]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [2]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [2]             ), //
        .axi_bid                            ( S_AXI_0_bid       [2]             ), //
        .axi_bready                         ( S_AXI_0_bready    [2]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [2]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [2]             )  //
    ) ;

    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc3(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [3]             ), //
        .axi_awready                        ( S_AXI_0_awready   [3]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [3]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [3]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [3]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [3]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [3]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [3]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [3]             ), //
        .axi_wready                         ( S_AXI_0_wready    [3]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [3]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [3]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [3]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [3]             ), //
        .axi_bid                            ( S_AXI_0_bid       [3]             ), //
        .axi_bready                         ( S_AXI_0_bready    [3]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [3]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [3]             )  //
    ) ;

    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc4(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [4]             ), //
        .axi_awready                        ( S_AXI_0_awready   [4]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [4]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [4]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [4]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [4]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [4]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [4]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [4]             ), //
        .axi_wready                         ( S_AXI_0_wready    [4]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [4]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [4]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [4]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [4]             ), //
        .axi_bid                            ( S_AXI_0_bid       [4]             ), //
        .axi_bready                         ( S_AXI_0_bready    [4]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [4]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [4]             )  //
    ) ;

    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc5(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [5]             ), //
        .axi_awready                        ( S_AXI_0_awready   [5]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [5]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [5]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [5]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [5]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [5]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [5]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [5]             ), //
        .axi_wready                         ( S_AXI_0_wready    [5]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [5]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [5]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [5]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [5]             ), //
        .axi_bid                            ( S_AXI_0_bid       [5]             ), //
        .axi_bready                         ( S_AXI_0_bready    [5]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [5]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [5]             )  //
    ) ;
    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc6(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [6]             ), //
        .axi_awready                        ( S_AXI_0_awready   [6]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [6]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [6]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [6]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [6]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [6]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [6]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [6]             ), //
        .axi_wready                         ( S_AXI_0_wready    [6]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [6]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [6]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [6]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [6]             ), //
        .axi_bid                            ( S_AXI_0_bid       [6]             ), //
        .axi_bready                         ( S_AXI_0_bready    [6]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [6]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [6]             )  //
    ) ;


    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc7(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [7]             ), //
        .axi_awready                        ( S_AXI_0_awready   [7]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [7]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [7]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [7]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [7]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [7]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [7]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [7]             ), //
        .axi_wready                         ( S_AXI_0_wready    [7]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [7]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [7]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [7]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [7]             ), //
        .axi_bid                            ( S_AXI_0_bid       [7]             ), //
        .axi_bready                         ( S_AXI_0_bready    [7]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [7]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [7]             )  //
    ) ;

    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc8(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [8]             ), //
        .axi_awready                        ( S_AXI_0_awready   [8]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [8]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [8]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [8]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [8]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [8]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [8]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [8]             ), //
        .axi_wready                         ( S_AXI_0_wready    [8]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [8]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [8]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [8]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [8]             ), //
        .axi_bid                            ( S_AXI_0_bid       [8]             ), //
        .axi_bready                         ( S_AXI_0_bready    [8]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [8]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [8]             )  //
    ) ;

    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc9(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [9]             ), //
        .axi_awready                        ( S_AXI_0_awready   [9]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [9]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [9]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [9]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [9]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [9]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [9]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [9]             ), //
        .axi_wready                         ( S_AXI_0_wready    [9]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [9]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [9]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [9]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [9]             ), //
        .axi_bid                            ( S_AXI_0_bid       [9]             ), //
        .axi_bready                         ( S_AXI_0_bready    [9]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [9]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [9]             )  //
    ) ;

    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc10(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [10]             ), //
        .axi_awready                        ( S_AXI_0_awready   [10]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [10]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [10]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [10]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [10]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [10]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [10]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [10]             ), //
        .axi_wready                         ( S_AXI_0_wready    [10]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [10]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [10]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [10]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [10]             ), //
        .axi_bid                            ( S_AXI_0_bid       [10]             ), //
        .axi_bready                         ( S_AXI_0_bready    [10]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [10]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [10]             )  //
    ) ;


    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc11(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [11]             ), //
        .axi_awready                        ( S_AXI_0_awready   [11]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [11]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [11]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [11]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [11]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [11]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [11]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [11]             ), //
        .axi_wready                         ( S_AXI_0_wready    [11]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [11]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [11]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [11]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [11]             ), //
        .axi_bid                            ( S_AXI_0_bid       [11]             ), //
        .axi_bready                         ( S_AXI_0_bready    [11]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [11]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [11]             )  //
    ) ;

    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc12(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [12]             ), //
        .axi_awready                        ( S_AXI_0_awready   [12]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [12]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [12]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [12]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [12]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [12]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [12]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [12]             ), //
        .axi_wready                         ( S_AXI_0_wready    [12]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [12]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [12]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [12]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [12]             ), //
        .axi_bid                            ( S_AXI_0_bid       [12]             ), //
        .axi_bready                         ( S_AXI_0_bready    [12]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [12]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [12]             )  //
    ) ;

    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc13(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [13]             ), //
        .axi_awready                        ( S_AXI_0_awready   [13]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [13]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [13]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [13]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [13]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [13]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [13]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [13]             ), //
        .axi_wready                         ( S_AXI_0_wready    [13]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [13]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [13]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [13]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [13]             ), //
        .axi_bid                            ( S_AXI_0_bid       [13]             ), //
        .axi_bready                         ( S_AXI_0_bready    [13]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [13]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [13]             )  //
    ) ;

    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc14(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [14]             ), //
        .axi_awready                        ( S_AXI_0_awready   [14]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [14]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [14]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [14]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [14]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [14]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [14]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [14]             ), //
        .axi_wready                         ( S_AXI_0_wready    [14]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [14]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [14]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [14]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [14]             ), //
        .axi_bid                            ( S_AXI_0_bid       [14]             ), //
        .axi_bready                         ( S_AXI_0_bready    [14]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [14]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [14]             )  //
    ) ;

    axi_w_monitor #(
        .p_m_axi_id_w                       ( 7                                 ),
        .p_m_axi_addr_w                     ( 64                                )
        )
    u_axi_w_monitor_noc15(
        //
        .reg_stat_clr                       (  1'b0                             ), //

        .stat_wbusy                         (                                   ), // (o)
        .stat_bresp_err                     (                                   ), // (o)
        .axi_aclk                           ( s_mst_aclk                        ), //
        .axi_aresetn                        ( s_mst_aresetn                     ), //
        .axi_awid                           ( S_AXI_0_awid      [15]             ), //
        .axi_awready                        ( S_AXI_0_awready   [15]             ), //
        .axi_awvalid                        ( S_AXI_0_awvalid   [15]             ), //
        .axi_awaddr                         ( S_AXI_0_awaddr    [15]             ), //
        .axi_awlen                          ( S_AXI_0_awlen     [15]             ), //
        .axi_awsize                         ( S_AXI_0_awsize    [15]             ), //
        .axi_awburst                        ( S_AXI_0_awburst   [15]             ), //
        .axi_awcache                        (                                   ), //
        .axi_awprot                         ( S_AXI_0_awprot    [15]             ), //
        .axi_awlock                         ( S_AXI_0_awlock    [15]             ), //
        .axi_wready                         ( S_AXI_0_wready    [15]             ), //
        .axi_wvalid                         ( S_AXI_0_wvalid    [15]             ), //
        .axi_wdata                          ( S_AXI_0_wdata     [15]             ), //
        .axi_wstrb                          ( S_AXI_0_wstrb     [15]             ), //
        .axi_wlast                          ( S_AXI_0_wlast     [15]             ), //
        .axi_bid                            ( S_AXI_0_bid       [15]             ), //
        .axi_bready                         ( S_AXI_0_bready    [15]             ), //
        .axi_bvalid                         ( S_AXI_0_bvalid    [15]             ), //
        .axi_bresp                          ( S_AXI_0_bresp     [15]             )  //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor0(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [0]      ),//
        .axi_arready                       (S_AXI_0_arready     [0]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [0]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [0]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [0]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [0]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [0]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [0]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [0]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [0]      ),//
        .axi_rid                           (S_AXI_0_rid         [0]      ),//
        .axi_rready                        (S_AXI_0_rready      [0]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [0]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [0]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [0]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [0]      ) //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor1(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [1]      ),//
        .axi_arready                       (S_AXI_0_arready     [1]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [1]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [1]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [1]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [1]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [1]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [1]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [1]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [1]      ),//
        .axi_rid                           (S_AXI_0_rid         [1]      ),//
        .axi_rready                        (S_AXI_0_rready      [1]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [1]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [1]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [1]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [1]      ) //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor2(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [2]      ),//
        .axi_arready                       (S_AXI_0_arready     [2]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [2]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [2]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [2]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [2]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [2]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [2]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [2]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [2]      ),//
        .axi_rid                           (S_AXI_0_rid         [2]      ),//
        .axi_rready                        (S_AXI_0_rready      [2]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [2]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [2]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [2]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [2]      ) //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor3(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                ),
        .axi_aresetn                       (s_mst_aresetn             ),
        .axi_arid                          (S_AXI_0_arid        [3]      ),//
        .axi_arready                       (S_AXI_0_arready     [3]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [3]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [3]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [3]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [3]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [3]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [3]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [3]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [3]      ),//
        .axi_rid                           (S_AXI_0_rid         [3]      ),//
        .axi_rready                        (S_AXI_0_rready      [3]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [3]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [3]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [3]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [3]      ) //
    ) ;


    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor4(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [4]      ),//
        .axi_arready                       (S_AXI_0_arready     [4]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [4]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [4]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [4]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [4]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [4]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [4]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [4]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [4]      ),//
        .axi_rid                           (S_AXI_0_rid         [4]      ),//
        .axi_rready                        (S_AXI_0_rready      [4]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [4]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [4]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [4]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [4]      ) //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor5(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [5]      ),//
        .axi_arready                       (S_AXI_0_arready     [5]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [5]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [5]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [5]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [5]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [5]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [5]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [5]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [5]      ),//
        .axi_rid                           (S_AXI_0_rid         [5]      ),//
        .axi_rready                        (S_AXI_0_rready      [5]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [5]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [5]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [5]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [5]      ) //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor6(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [6]      ),//
        .axi_arready                       (S_AXI_0_arready     [6]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [6]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [6]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [6]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [6]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [6]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [6]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [6]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [6]      ),//
        .axi_rid                           (S_AXI_0_rid         [6]      ),//
        .axi_rready                        (S_AXI_0_rready      [6]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [6]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [6]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [6]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [6]      ) //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor7(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [7]      ),//
        .axi_arready                       (S_AXI_0_arready     [7]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [7]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [7]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [7]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [7]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [7]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [7]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [7]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [7]      ),//
        .axi_rid                           (S_AXI_0_rid         [7]      ),//
        .axi_rready                        (S_AXI_0_rready      [7]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [7]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [7]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [7]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [7]      ) //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor8(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [8]      ),//
        .axi_arready                       (S_AXI_0_arready     [8]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [8]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [8]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [8]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [8]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [8]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [8]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [8]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [8]      ),//
        .axi_rid                           (S_AXI_0_rid         [8]      ),//
        .axi_rready                        (S_AXI_0_rready      [8]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [8]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [8]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [8]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [8]      ) //
    ) ;


    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor9(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [9]      ),//
        .axi_arready                       (S_AXI_0_arready     [9]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [9]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [9]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [9]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [9]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [9]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [9]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [9]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [9]      ),//
        .axi_rid                           (S_AXI_0_rid         [9]      ),//
        .axi_rready                        (S_AXI_0_rready      [9]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [9]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [9]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [9]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [9]      ) //
    ) ;


    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor10(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [10]      ),//
        .axi_arready                       (S_AXI_0_arready     [10]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [10]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [10]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [10]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [10]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [10]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [10]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [10]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [10]      ),//
        .axi_rid                           (S_AXI_0_rid         [10]      ),//
        .axi_rready                        (S_AXI_0_rready      [10]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [10]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [10]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [10]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [10]      ) //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor11(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [11]      ),//
        .axi_arready                       (S_AXI_0_arready     [11]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [11]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [11]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [11]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [11]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [11]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [11]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [11]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [11]      ),//
        .axi_rid                           (S_AXI_0_rid         [11]      ),//
        .axi_rready                        (S_AXI_0_rready      [11]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [11]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [11]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [11]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [11]      ) //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor12(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [12]      ),//
        .axi_arready                       (S_AXI_0_arready     [12]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [12]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [12]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [12]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [12]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [12]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [12]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [12]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [12]      ),//
        .axi_rid                           (S_AXI_0_rid         [12]      ),//
        .axi_rready                        (S_AXI_0_rready      [12]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [12]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [12]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [12]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [12]      ) //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor13(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk               ),
        .axi_aresetn                       (s_mst_aresetn            ),
        .axi_arid                          (S_AXI_0_arid        [13]      ),//
        .axi_arready                       (S_AXI_0_arready     [13]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [13]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [13]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [13]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [13]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [13]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [13]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [13]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [13]      ),//
        .axi_rid                           (S_AXI_0_rid         [13]      ),//
        .axi_rready                        (S_AXI_0_rready      [13]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [13]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [13]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [13]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [13]      ) //
    ) ;


    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor14(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                    ),
        .axi_aresetn                       (s_mst_aresetn                 ),
        .axi_arid                          (S_AXI_0_arid        [14]      ),//
        .axi_arready                       (S_AXI_0_arready     [14]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [14]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [14]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [14]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [14]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [14]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [14]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [14]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [14]      ),//
        .axi_rid                           (S_AXI_0_rid         [14]      ),//
        .axi_rready                        (S_AXI_0_rready      [14]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [14]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [14]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [14]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [14]      ) //
    ) ;

    axi_r_monitor #(
        .p_m_axi_id_w                      (7                         ),
        .p_m_axi_addr_w                    (64                                  ))
    u_axi_r_monitor15(
            //
        .reg_stat_clr                      (1'b0                      ),
        .stat_rbusy                        (                          ),// (o)
        .stat_rresp_err                    (                          ),// (o)

        .axi_aclk                          (s_mst_aclk                ),
        .axi_aresetn                       (s_mst_aresetn             ),
        .axi_arid                          (S_AXI_0_arid        [15]      ),//
        .axi_arready                       (S_AXI_0_arready     [15]      ),//
        .axi_arvalid                       (S_AXI_0_arvalid     [15]      ),//
        .axi_araddr                        (S_AXI_0_araddr      [15]      ),//
        .axi_arlen                         (S_AXI_0_arlen       [15]      ),//
        .axi_arsize                        (S_AXI_0_arsize      [15]      ),//
        .axi_arburst                       (S_AXI_0_arburst     [15]      ),//
        .axi_arcache                       (S_AXI_0_arcache     [15]      ),//
        .axi_arprot                        (S_AXI_0_arprot      [15]      ),//
        .axi_arlock                        (S_AXI_0_arlock      [15]      ),//
        .axi_rid                           (S_AXI_0_rid         [15]      ),//
        .axi_rready                        (S_AXI_0_rready      [15]      ),//
        .axi_rvalid                        (S_AXI_0_rvalid      [15]      ),//
        .axi_rdata                         (S_AXI_0_rdata       [15]      ),//
        .axi_rresp                         (S_AXI_0_rresp       [15]      ),//
        .axi_rlast                         (S_AXI_0_rlast       [15]      ) //
    ) ;
endmodule
