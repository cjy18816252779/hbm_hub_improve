// =============================================================================
// Copyright(C) 2023 - Phine Design (WuXi) Co., Ltd. All rights reserved.
// =============================================================================
//
// =============================================================================
// File Name      : pd_sfifo.v
// Module         : pd_sfifo
// Function       : Synchronous FIFO
// Type           : RTL
// -----------------------------------------------------------------------------
// Update History :
// -----------------------------------------------------------------------------
// Rev.Level  Date         Coded by         Contents
// 0.0.1      2024/05/13   zhang.h          Create new
//
// =============================================================================
// End Revision
// =============================================================================
//
// =============================================================================
// RTL Header
// =============================================================================
`timescale 1ps / 1ps

module pd_sfifo #(
    parameter                           p_mem_type                              = "auto"                , // xilinx("auto", "distributed", "block" or "ultra")
    parameter                           p_output_reg_en                         = 0                     , // if set 0, don't use rcnt
    parameter                           p_pipe_type                             = 1                     , // if set 1, data add reg

    parameter                           p_width                                 = 32                    ,
    parameter                           p_depth                                 = 1024                  ,
    parameter                           p_cnt_w                                 = $clog2(p_depth) + 1   ,
    parameter                           p_pfull_thr                             = p_depth - 8           ,
    parameter                           p_rd_latency                            = 1
    ) (
    input                               clk                                     , // (i) clock
    input                               rst                                     , // (i) async. reset (high active)
    input                               wren                                    , // (i)
    input   [p_width-1:0]               wdat                                    , // (i)
    input                               rden                                    , // (i)
    output  [p_width-1:0]               rdat                                    , // (o)
    output  [p_cnt_w-1:0]               dcnt                                    , // (o)
    output                              pfull                                   , // (o) latency is 2 clock
    output                              full                                    , // (o)
    output                              pempty                                  , // (o)
    output                              empt                                      // (o) not empty latency is 2 clock
) ;

    // -------------------------------------------------------------
    // Parameter definition
    // -------------------------------------------------------------
    localparam                          p_adr_w                                 = $clog2(p_depth)       ;

    // -------------------------------------------------------------
    // Internal signal definition
    // -------------------------------------------------------------

// =============================================================================
// RTL Body
// =============================================================================
    assign pempty                       = 1'b0                                  ;
    wire                                s_rden                          ;
    wire    [p_width-1:0]               s_rdat                          ;
    wire                                s_empt                          ;
/*

    // -------------------------------------------------------------
    //
    // -------------------------------------------------------------
    reg     [p_adr_w-1:0]               r_wadr                                  = {p_adr_w{1'b0}}   ;
    reg     [p_adr_w-1:0]               r_radr                                  = {p_adr_w{1'b0}}   ;
    wire    [p_adr_w-1:0]               s_radr                                  ;
    reg     [p_cnt_w-1:0]               r_dcnt                                  = {p_cnt_w{1'b0}}   ;
    reg                                 r_pfull                                 = 1'b0 ;
    wire                                s_empt                                  ;
    reg                                 r_empt                                  = 1'b1 ;

    // -------------------------------------------------------------
    //
    // -------------------------------------------------------------
    always @( posedge clk or posedge rst ) begin
        if ( rst == 1'b1 ) begin
            r_wadr  <= {p_adr_w{1'b0}} ;
        end else begin
            if ( wren == 1'b1 ) begin
                if ( r_wadr == p_depth - 1 ) begin
                    r_wadr  <= {p_adr_w{1'b0}} ;
                end else begin
                    r_wadr  <= r_wadr + wren ;
                end
            end
        end
    end

    always @( posedge clk or posedge rst ) begin
        if ( rst == 1'b1 ) begin
            r_radr  <= {p_adr_w{1'b0}} ;
        end else begin
            if ( rden == 1'b1 ) begin
                if ( r_radr == p_depth - 1 ) begin
                    r_radr  <= {p_adr_w{1'b0}} ;
                end else begin
                    r_radr  <= r_radr + rden ;
                end
            end
        end
    end

    always @( posedge clk or posedge rst ) begin
        if ( rst == 1'b1 ) begin
            r_dcnt  <= {p_cnt_w{1'b0}} ;
        end else begin
            r_dcnt  <= r_dcnt + wren - rden ;
        end
    end

    always @( posedge clk ) begin
        if ( r_dcnt >= p_pfull_thr ) begin
            r_pfull <= 1'b1 ;
        end else begin
            r_pfull <= 1'b0 ;
        end
    end

    assign s_empt   = ( r_dcnt == {p_cnt_w{1'b0}}   ) ? 1'b1 : 1'b0 ;

    always @( posedge clk ) begin
        r_empt      <= s_empt ;
    end

    assign dcnt     =   r_dcnt  ;
    assign pfull    =   r_pfull ;
    assign full     =   ( r_dcnt == p_depth                       ) ? 1'b1 : 1'b0 ;
    assign empt     =   s_empt | r_empt ;

    assign s_radr   =   ( p_rd_latency == 1                                             ) ? r_radr          :
                        ( p_rd_latency == 0 && rden == 1'b1 && r_radr == p_depth - 1    ) ? {p_adr_w{1'b0}} :
                        ( p_rd_latency == 0 && rden == 1'b1                             ) ? r_radr + 1      : r_radr ;

    // -------------------------------------------------------------
    //
    // -------------------------------------------------------------
    // `ifdef
    // `elsif
    // `else
        xpm_memory_sdpram # (
            // Common module parameters
            .MEMORY_SIZE                ( p_width*p_depth                   ) , //positive integer
            .MEMORY_PRIMITIVE           ( p_mem_type                        ) , //string; "auto", "distributed", "block" or "ultra";
            .CLOCKING_MODE              ( "independent_clock"               ) , //string; "common_clock", "independent_clock"
            .MEMORY_INIT_FILE           ( "none"                            ) , //string; "none" or "<filename>.mem"
            .MEMORY_INIT_PARAM          ( ""                                ) , //string;
            .USE_MEM_INIT               ( 1                                 ) , //integer; 0,1
            .WAKEUP_TIME                ( "disable_sleep"                   ) , //string; "disable_sleep" or "use_sleep_pin"
            .MESSAGE_CONTROL            ( 0                                 ) , //integer; 0,1

            // Port A module parameters
            .WRITE_DATA_WIDTH_A         ( p_width                           ) , //positive integer
            .BYTE_WRITE_WIDTH_A         ( p_width                           ) , //integer; 8, 9, or WRITE_DATA_WIDTH_A value
            .ADDR_WIDTH_A               ( p_adr_w                           ) , //positive integer

            // Port B module parameters
            .READ_DATA_WIDTH_B          ( p_width                           ) , //positive integer
            .ADDR_WIDTH_B               ( p_adr_w                           ) , //positive integer
            .READ_RESET_VALUE_B         ( "0"                               ) , //string
            .READ_LATENCY_B             ( 1                                 ) , //non-negative integer
            .WRITE_MODE_B               ( "no_change"                       )   //string; "write_first", "read_first", "no_change"
            )
        u_xpm_memory_sdpram (
            // Common module ports
            .sleep                      ( 1'b0                              ) ,

            // Port A module ports
            .clka                       ( clk                               ) ,
            .ena                        ( wren                              ) ,
            .wea                        ( 1'b1                              ) ,
            .addra                      ( r_wadr                            ) ,
            .dina                       ( wdat                              ) ,
            .injectsbiterra             ( 1'b0                              ),  //do not change
            .injectdbiterra             ( 1'b0                              ),  //do not change

            // Port B module ports
            .clkb                       ( clk                               ) ,
            .rstb                       ( rst                               ) ,
            .enb                        ( 1'b1                              ) ,
            .regceb                     ( 1'b1                              ) ,
            .addrb                      ( s_radr                            ) ,
            .doutb                      ( rdat                              ) ,
            .sbiterrb                   (                                   ) , //do not change
            .dbiterrb                   (                                   )   //do not change
        ) ;
    // `endif
*/


    localparam                          p_xilinx_read_mode          = ( p_rd_latency == 0 ) ? "fwft" : "std" ;

    xpm_fifo_sync #(
        .CASCADE_HEIGHT                 ( 0                         ) , // DECIMAL
        .DOUT_RESET_VALUE               ( "0"                       ) , // String
        .ECC_MODE                       ( "no_ecc"                  ) , // String
        .FIFO_MEMORY_TYPE               ( p_mem_type                ) , // String
        .FIFO_READ_LATENCY              ( p_rd_latency              ) , // DECIMAL
        .FIFO_WRITE_DEPTH               ( p_depth                   ) , // DECIMAL
        .FULL_RESET_VALUE               ( 0                         ) , // DECIMAL
        .PROG_EMPTY_THRESH              ( 10                        ) , // DECIMAL
        .PROG_FULL_THRESH               ( p_pfull_thr               ) , // DECIMAL
        .RD_DATA_COUNT_WIDTH            ( p_cnt_w                   ) , // DECIMAL
        .READ_DATA_WIDTH                ( p_width                   ) , // DECIMAL
        .READ_MODE                      ( p_xilinx_read_mode        ) , // String
        .SIM_ASSERT_CHK                 ( 0                         ) , // DECIMAL; 0=disable simulation messages, 1=enable simulation messages
        .USE_ADV_FEATURES               ( "0707"                    ) , // String
        .WAKEUP_TIME                    ( 0                         ) , // DECIMAL
        .WRITE_DATA_WIDTH               ( p_width                   ) , // DECIMAL
        .WR_DATA_COUNT_WIDTH            ( p_cnt_w                   )   // DECIMAL
        )
    u_sfifo (
        .almost_empty                     (                           ) , // 1-bit output: Almost Empty : When asserted, this signal indicates that // only one more read can be performed before the FIFO goes to empty.
        .almost_full                      (                           ) , // 1-bit output: Almost Full: When asserted, this signal indicates that // only one more write can be performed before the FIFO is full.
        .data_valid                       (                           ) , // 1-bit output: Read Data Valid: When asserted, this signal indicates // that valid data is available on the output bus (dout).
        .dbiterr                          (                           ) , // 1-bit output: Double Bit Error: Indicates that the ECC decoder detected // a double-bit error and data in the FIFO core is corrupted.
        .dout                             ( s_rdat                    ) , // READ_DATA_WIDTH-bit output: Read Data: The output data bus is driven // when reading the FIFO.
        .empty                            ( s_empt                    ) , // 1-bit output: Empty Flag: When asserted, this signal indicates that the // FIFO is empty. Read requests are ignored when the FIFO is empty, // initiating a read while empty is not destructive to the FIFO.
        .full                             ( full                      ) , // 1-bit output: Full Flag: When asserted, this signal indicates that the // FIFO is full. Write requests are ignored when the FIFO is full, // initiating a write when the FIFO is full is not destructive to the // contents of the FIFO.
        .overflow                         (                           ) , // 1-bit output: Overflow: This signal indicates that a write request // (wren) during the prior clock cycle was rejected, because the FIFO is // full. Overflowing the FIFO is not destructive to the contents of the // FIFO.
        .prog_empty                       (                           ) , // 1-bit output: Programmable Empty: This signal is asserted when the // number of words in the FIFO is less than or equal to the programmable // empty threshold value. It is de-asserted when the number of words in // the FIFO exceeds the programmable empty threshold value.
        .prog_full                        ( pfull                     ) , // 1-bit output: Programmable Full: This signal is asserted when the // number of words in the FIFO is greater than or equal to the // programmable full threshold value. It is de-asserted when the number of // words in the FIFO is less than the programmable full threshold value.
        .rd_data_count                    (                           ) , // RD_DATA_COUNT_WIDTH-bit output: Read Data Count: This bus indicates the // number of words read from the FIFO.
        .rd_rst_busy                      (                           ) , // 1-bit output: Read Reset Busy: Active-High indicator that the FIFO read // domain is currently in a reset state.
        .sbiterr                          (                           ) , // 1-bit output: Single Bit Error: Indicates that the ECC decoder detected // and fixed a single-bit error.
        .underflow                        (                           ) , // 1-bit output: Underflow: Indicates that the read request (rd_en) during // the previous clock cycle was rejected because the FIFO is empty. Under // flowing the FIFO is not destructive to the FIFO.
        .wr_ack                           (                           ) , // 1-bit output: Write Acknowledge: This signal indicates that a write // request (wr_en) during the prior clock cycle is succeeded.
        .wr_data_count                    ( dcnt                      ) , // WR_DATA_COUNT_WIDTH-bit output: Write Data Count: This bus indicates // the number of words written into the FIFO.
        .wr_rst_busy                      (                           ) , // 1-bit output: Write Reset Busy: Active-High indicator that the FIFO // write domain is currently in a reset state.
        .din                              ( wdat                      ) , // WRITE_DATA_WIDTH-bit input: Write Data: The input data bus used when // writing the FIFO.
        .injectdbiterr                    ( 1'b0                      ) , // 1-bit input: Double Bit Error Injection: Injects a double bit error if // the ECC feature is used on block RAMs or UltraRAM macros.
        .injectsbiterr                    ( 1'b0                      ) , // 1-bit input: Single Bit Error Injection: Injects a single bit error if // the ECC feature is used on block RAMs or UltraRAM macros.
        .rd_en                            ( s_rden                      ) , // 1-bit input: Read Enable: If the FIFO is not empty, asserting this // signal causes data (on dout) to be read from the FIFO. Must be held // active-low when rd_rst_busy is active high.
        .rst                              ( rst                       ) , // 1-bit input: Reset: Must be synchronous to wr_clk. The clock(s) can be // unstable at the time of applying reset, but reset must be released only // after the clock(s) is/are stable.
        .sleep                            ( 1'b0                      ) , // 1-bit input: Dynamic power saving- If sleep is High, the memory/fifo // block is in power saving mode.
        .wr_clk                           ( clk                       ) , // 1-bit input: Write clock: Used for write operation. wr_clk must be a // free running clock.
        .wr_en                            ( wren                      )   // 1-bit input: Write Enable: If the FIFO is not full, asserting this // signal causes data (on din) to be written to the FIFO Must be held // active-low when rst or wr_rst_busy or rd_rst_busy is active high
    ) ;

    generate
        if ( p_output_reg_en == 1'b1 ) begin
            wire                        s_s_ready                       ;

            assign s_rden               = ~s_empt & s_s_ready           ;

            reg_pipe #(
                .p_data_width           ( p_width                       ) ,
                .p_pipe_type            ( p_pipe_type                   )
                )
            u_u_afifo_pipe (
                .clk                    ( clk                           ) ,
                .rst                    ( rst                           ) ,
                .s_valid                ( ~s_empt                       ) ,
                .s_ready                ( s_s_ready                     ) ,
                .s_data                 ( s_rdat                        ),
                .m_valid                ( s_m_valid                     ) ,
                .m_ready                ( rden                          ) ,
                .m_data                 ( rdat                          )
            ) ;

            assign empt                 = ~s_m_valid                    ;

        end else begin

            assign empt                 = s_empt                        ;
            assign s_rden               = rden                          ;
            assign rdat                 = s_rdat                        ;
        end
    endgenerate

endmodule