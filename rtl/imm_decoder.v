`timescale 1ns / 1ps

//=====================================================
// Module      : imm_decoder
// Description : Selects the immediate format based on opcode.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module imm_decoder(
    input      [6:0] opcode,

    output reg [2:0] imm_sel
);

always @(*) begin
    case (opcode)
        // Instructions are grouped by immediate layout to keep one generator shared.
        7'b0010011: imm_sel = 3'b000;
        7'b0000011: imm_sel = 3'b000;

        7'b0100011: imm_sel = 3'b001;

        7'b1100011: imm_sel = 3'b010;

        7'b0110111: imm_sel = 3'b011;
        7'b0010111: imm_sel = 3'b011;

        7'b1101111: imm_sel = 3'b100;

        default:    imm_sel = 3'b000;
    endcase
end

endmodule
