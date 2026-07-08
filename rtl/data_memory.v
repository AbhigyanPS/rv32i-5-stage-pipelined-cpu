`timescale 1ns / 1ps

//=====================================================
// Module      : data_memory
// Description : Provides word-addressed data memory for load/store operations.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module data_memory(
    input             clk,
    input             memread,
    input             memwrite,
    input      [31:0] address,
    input      [31:0] writedata,

    output reg [31:0] readdata
);

reg [31:0] memory [0:255];

integer i;

initial begin
    for (i = 0; i < 256; i = i + 1)
        memory[i] = 32'd0;
end

always @(*) begin
    if (memread)
        readdata = memory[address >> 2];    // RV32I word accesses discard byte-offset bits.
    else
        readdata = 32'd0;
end

always @(posedge clk) begin
    if (memwrite)
        memory[address >> 2] <= writedata;
end

endmodule
