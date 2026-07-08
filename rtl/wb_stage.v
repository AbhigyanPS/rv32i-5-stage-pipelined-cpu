`timescale 1ns / 1ps

//=====================================================
// Module      : wb_stage
// Description : Selects writeback data and register write controls.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module wb_stage(
    input      [31:0] read_data,
    input      [31:0] alu_result,
    input      [4:0]  rd,
    input             mem_to_reg,
    input             reg_write,
    input      [31:0] pc_plus4,
    input             jump,

    output     [31:0] write_data,
    output     [4:0]  write_rd,
    output            write_enable
);

assign write_data = jump       ? pc_plus4 :
                    mem_to_reg ? read_data :
                                 alu_result;

assign write_rd     = rd;
assign write_enable = reg_write;

endmodule
