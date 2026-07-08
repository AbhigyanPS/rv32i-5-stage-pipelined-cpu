`timescale 1ns / 1ps

//=====================================================
// Module      : control_unit
// Description : Generates pipeline control signals from the opcode.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module control_unit(
    input      [6:0] opcode,

    output reg       reg_write,
    output reg       mem_read,
    output reg       mem_write,
    output reg       mem_to_reg,
    output reg       alu_src,
    output reg       branch,
    output reg       jump,
    output reg [1:0] alu_op
);

always @(*) begin
    reg_write  = 1'b0;
    mem_read   = 1'b0;
    mem_write  = 1'b0;
    mem_to_reg = 1'b0;
    alu_src    = 1'b0;
    branch     = 1'b0;
    jump       = 1'b0;
    alu_op     = 2'b00;

    case (opcode)
        // R-type instructions write ALU results from register operands.
        7'b0110011: begin
            reg_write = 1'b1;
            alu_src   = 1'b0;
            alu_op    = 2'b10;
        end

        // Immediate ALU instructions share the R-type ALU decode path.
        7'b0010011: begin
            reg_write = 1'b1;
            alu_src   = 1'b1;
            alu_op    = 2'b10;
        end

        // Loads use the ALU for effective-address calculation.
        7'b0000011: begin
            reg_write  = 1'b1;
            mem_read   = 1'b1;
            mem_to_reg = 1'b1;
            alu_src    = 1'b1;
            alu_op     = 2'b00;
        end

        // Stores use the same address path without a writeback result.
        7'b0100011: begin
            mem_write = 1'b1;
            alu_src   = 1'b1;
            alu_op    = 2'b00;
        end

        // Branches use subtract/zero comparison in the execute stage.
        7'b1100011: begin
            branch  = 1'b1;
            alu_src = 1'b0;
            alu_op  = 2'b01;
        end

        // Jumps write the link address through the normal writeback path.
        7'b1101111: begin
            reg_write = 1'b1;
            jump      = 1'b1;
        end

        // JALR also needs the ALU adder for the register-relative target.
        7'b1100111: begin
            reg_write = 1'b1;
            jump      = 1'b1;
            alu_src   = 1'b1;
            alu_op    = 2'b00;
        end

        default: begin
            // Defaults hold all control signals inactive.
        end
    endcase
end

endmodule
