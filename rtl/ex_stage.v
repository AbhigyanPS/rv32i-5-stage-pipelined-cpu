`timescale 1ns / 1ps

//=====================================================
// Module      : ex_stage
// Description : Executes ALU operations, forwarding, branch, and jump logic.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module ex_stage(
    input      [31:0] rs1_data,
    input      [31:0] rs2_data,
    input      [4:0]  rd,
    input      [31:0] immediate,
    input      [6:0]  opcode,
    input      [2:0]  funct3,
    input      [6:0]  funct7,
    input             alu_src,
    input      [1:0]  alu_op,
    input      [1:0]  forward_a,
    input      [1:0]  forward_b,
    input      [31:0] ex_mem_result,
    input      [31:0] wb_data,
    input      [31:0] pc,
    input             branch,
    input             jump,

    output     [31:0] alu_result,
    output            zero,
    output     [31:0] rs2_forward,
    output     [4:0]  rd_out,
    output            branch_taken,
    output     [31:0] branch_target,
    output            jump_taken,
    output     [31:0] jump_target
);

wire [3:0]  alu_control_signal;
wire [31:0] operand_a;
wire [31:0] operand_b_forwarded;
wire [31:0] operand_b;

assign rs2_forward = operand_b_forwarded;
assign rd_out      = rd;

assign operand_a = (forward_a == 2'b00) ? rs1_data :
                   (forward_a == 2'b10) ? ex_mem_result :
                                           wb_data;

assign operand_b_forwarded = (forward_b == 2'b00) ? rs2_data :
                             (forward_b == 2'b10) ? ex_mem_result :
                                                     wb_data;

assign operand_b = alu_src ? immediate : operand_b_forwarded;

assign branch_target = pc + immediate;
assign branch_taken  = branch && zero;

assign jump_target = (opcode == 7'b1100111) ? ((operand_a + immediate) & 32'hffff_fffe) :
                                              (pc + immediate);
assign jump_taken  = jump;

alu_control alu_ctrl(
    .alu_op      (alu_op),
    .opcode      (opcode),
    .funct3      (funct3),
    .funct7      (funct7),
    .alu_control (alu_control_signal)
);

alu alu_inst(
    .A           (operand_a),
    .B           (operand_b),
    .alu_control (alu_control_signal),
    .result      (alu_result),
    .zero        (zero)
);

endmodule
