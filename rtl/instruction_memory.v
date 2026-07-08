`timescale 1ns / 1ps

//=====================================================
// Module      : instruction_memory
// Description : Provides instruction memory initialized from program memory.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module instruction_memory(
    input      [31:0] address,

    output reg [31:0] instruction
);

parameter MEM_DEPTH = 256;

reg [31:0] memory [0:MEM_DEPTH-1];

initial begin
    $readmemh("program.mem", memory);
end

always @(*) begin
    if ((address >> 2) < MEM_DEPTH)
        instruction = memory[address >> 2];
    else
        instruction = 32'h00000013;    // Keep fetch benign outside loaded program space.
end

endmodule
