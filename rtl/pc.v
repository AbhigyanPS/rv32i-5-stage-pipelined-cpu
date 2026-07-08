`timescale 1ns / 1ps

//=====================================================
// Module      : pc
// Description : Holds and updates the program counter.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module pc(
    input             clk,
    input             reset,
    input             pc_write,
    input      [31:0] next_pc,

    output reg [31:0] pc
);

always @(posedge clk or posedge reset) begin
    if (reset)
        pc <= 32'd0;
    else if (pc_write)
        pc <= next_pc;
end

endmodule
