`timescale 1ns / 1ps

//=====================================================
// Module      : mem_stage
// Description : Connects the pipeline memory stage to data memory.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module mem_stage(
    input             clk,
    input      [31:0] address,
    input      [31:0] write_data,
    input             mem_read,
    input             mem_write,

    output     [31:0] read_data
);

data_memory data_mem(
    .clk       (clk),
    .memread   (mem_read),
    .memwrite  (mem_write),
    .address   (address),
    .writedata (write_data),
    .readdata  (read_data)
);

endmodule
