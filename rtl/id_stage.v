`timescale 1ns / 1ps

//=====================================================
// Module      : id_stage
// Description : Decodes instructions and reads register operands.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module id_stage(
    input             clk,
    input      [31:0] instruction,
    input      [4:0]  wb_rd,
    input      [31:0] wb_write_data,
    input             wb_reg_write,

    output     [31:0] rs1_data,
    output     [31:0] rs2_data,
    output     [31:0] immediate,
    output     [6:0]  opcode,
    output     [4:0]  rd,
    output     [2:0]  funct3,
    output     [4:0]  rs1,
    output     [4:0]  rs2,
    output     [6:0]  funct7
);

wire [2:0] imm_sel;

// Decode fields are exposed early so hazard and control logic can run in ID.
assign opcode = instruction[6:0];
assign rd     = instruction[11:7];
assign funct3 = instruction[14:12];
assign rs1    = instruction[19:15];
assign rs2    = instruction[24:20];
assign funct7 = instruction[31:25];

imm_decoder imm_decoder_inst(
    .opcode  (opcode),
    .imm_sel (imm_sel)
);

immediate_generator imm_gen_inst(
    .instruction (instruction),
    .imm_sel     (imm_sel),
    .immediate   (immediate)
);

regfile regfile_inst(
    .clk          (clk),
    .rs1          (rs1),
    .rs2          (rs2),
    .rd           (wb_rd),
    .write_data   (wb_write_data),
    .write_enable (wb_reg_write),
    .read_data1   (rs1_data),
    .read_data2   (rs2_data)
);

endmodule
