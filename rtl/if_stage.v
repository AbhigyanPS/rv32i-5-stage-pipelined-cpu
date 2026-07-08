`timescale 1ns / 1ps

//=====================================================
// Module      : if_stage
// Description : Fetches instructions and computes the next sequential PC.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module if_stage(
    input             clk,
    input             reset,
    input             pc_write,
    input      [31:0] next_pc,

    output     [31:0] instruction,
    output     [31:0] pc_out,
    output     [31:0] pc_plus4
);

assign pc_plus4 = pc_out + 32'd4;

pc pc_inst(
    .clk      (clk),
    .reset    (reset),
    .pc_write (pc_write),
    .next_pc  (next_pc),
    .pc       (pc_out)
);

instruction_memory imem_inst(
    .address     (pc_out),
    .instruction (instruction)
);

endmodule
