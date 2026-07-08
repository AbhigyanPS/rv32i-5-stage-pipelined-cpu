`timescale 1ns / 1ps

//=====================================================
// Module      : alu
// Description : Performs arithmetic, logical, and shift operations.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module alu(
    input      [31:0] A,
    input      [31:0] B,
    input      [3:0]  alu_control,

    output reg [31:0] result,
    output            zero
);

assign zero = (result == 32'd0);

always @(*) begin
    case (alu_control)
        4'b0000: result = A + B;
        4'b0001: result = A - B;
        4'b0010: result = A & B;
        4'b0011: result = A | B;
        4'b0100: result = A ^ B;
        4'b0101: result = A << B[4:0];
        4'b0110: result = A >> B[4:0];
        4'b0111: result = $signed(A) >>> B[4:0];
        4'b1000: result = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;
        default: result = 32'd0;
    endcase
end

endmodule
