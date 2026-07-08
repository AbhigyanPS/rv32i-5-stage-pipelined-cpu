`timescale 1ns / 1ps

//=====================================================
// Module      : id_ex
// Description : Pipeline register between decode and execute stages.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module id_ex(
    input             clk,
    input             reset,
    input             enable,
    input             flush,
    input      [31:0] pc_in,
    input      [31:0] pc_plus4_in,
    input      [31:0] rs1_data_in,
    input      [31:0] rs2_data_in,
    input      [31:0] immediate_in,
    input      [6:0]  opcode_in,
    input      [4:0]  rd_in,
    input      [4:0]  rs1_in,
    input      [4:0]  rs2_in,
    input      [2:0]  funct3_in,
    input      [6:0]  funct7_in,
    input             reg_write_in,
    input             mem_read_in,
    input             mem_write_in,
    input             mem_to_reg_in,
    input             alu_src_in,
    input             branch_in,
    input             jump_in,
    input      [1:0]  alu_op_in,

    output reg [31:0] pc_out,
    output reg [31:0] pc_plus4_out,
    output reg [31:0] rs1_data_out,
    output reg [31:0] rs2_data_out,
    output reg [31:0] immediate_out,
    output reg [6:0]  opcode_out,
    output reg [4:0]  rd_out,
    output reg [4:0]  rs1_out,
    output reg [4:0]  rs2_out,
    output reg [2:0]  funct3_out,
    output reg [6:0]  funct7_out,
    output reg        reg_write_out,
    output reg        mem_read_out,
    output reg        mem_write_out,
    output reg        mem_to_reg_out,
    output reg        alu_src_out,
    output reg        branch_out,
    output reg        jump_out,
    output reg [1:0]  alu_op_out
);

always @(posedge clk or posedge reset) begin
    if (reset || flush) begin
        // A flushed decode entry becomes a bubble with no downstream effects.
        pc_out         <= 32'd0;
        pc_plus4_out   <= 32'd0;
        rs1_data_out   <= 32'd0;
        rs2_data_out   <= 32'd0;
        immediate_out  <= 32'd0;
        opcode_out     <= 7'd0;
        rd_out         <= 5'd0;
        rs1_out        <= 5'd0;
        rs2_out        <= 5'd0;
        funct3_out     <= 3'd0;
        funct7_out     <= 7'd0;

        reg_write_out  <= 1'b0;
        mem_read_out   <= 1'b0;
        mem_write_out  <= 1'b0;
        mem_to_reg_out <= 1'b0;
        alu_src_out    <= 1'b0;
        branch_out     <= 1'b0;
        jump_out       <= 1'b0;
        alu_op_out     <= 2'b00;
    end
    else if (enable) begin
        pc_out         <= pc_in;
        pc_plus4_out   <= pc_plus4_in;
        rs1_data_out   <= rs1_data_in;
        rs2_data_out   <= rs2_data_in;
        immediate_out  <= immediate_in;
        opcode_out     <= opcode_in;
        rd_out         <= rd_in;
        rs1_out        <= rs1_in;
        rs2_out        <= rs2_in;
        funct3_out     <= funct3_in;
        funct7_out     <= funct7_in;

        reg_write_out  <= reg_write_in;
        mem_read_out   <= mem_read_in;
        mem_write_out  <= mem_write_in;
        mem_to_reg_out <= mem_to_reg_in;
        alu_src_out    <= alu_src_in;
        branch_out     <= branch_in;
        jump_out       <= jump_in;
        alu_op_out     <= alu_op_in;
    end
end

endmodule
