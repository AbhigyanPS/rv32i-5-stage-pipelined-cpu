`timescale 1ns / 1ps

//=====================================================
// Module      : ex_mem
// Description : Pipeline register between execute and memory stages.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module ex_mem(
    input             clk,
    input             reset,
    input             enable,
    input             flush,
    input      [31:0] alu_result_in,
    input      [31:0] rs2_forward_in,
    input      [4:0]  rd_in,
    input             zero_in,
    input             reg_write_in,
    input             mem_read_in,
    input             mem_write_in,
    input             mem_to_reg_in,
    input             branch_in,
    input             jump_in,
    input      [31:0] pc_plus4_in,

    output reg [31:0] alu_result_out,
    output reg [31:0] rs2_forward_out,
    output reg [4:0]  rd_out,
    output reg        zero_out,
    output reg        reg_write_out,
    output reg        mem_read_out,
    output reg        mem_write_out,
    output reg        mem_to_reg_out,
    output reg        branch_out,
    output reg        jump_out,
    output reg [31:0] pc_plus4_out
);

always @(posedge clk or posedge reset) begin
    if (reset || flush) begin
        // Flushed bubbles must not carry side effects into memory/writeback.
        alu_result_out  <= 32'd0;
        rs2_forward_out <= 32'd0;
        rd_out          <= 5'd0;
        zero_out        <= 1'b0;
        pc_plus4_out    <= 32'd0;

        reg_write_out   <= 1'b0;
        mem_read_out    <= 1'b0;
        mem_write_out   <= 1'b0;
        mem_to_reg_out  <= 1'b0;
        branch_out      <= 1'b0;
        jump_out        <= 1'b0;
    end
    else if (enable) begin
        alu_result_out  <= alu_result_in;
        rs2_forward_out <= rs2_forward_in;
        rd_out          <= rd_in;
        zero_out        <= zero_in;
        pc_plus4_out    <= pc_plus4_in;

        reg_write_out   <= reg_write_in;
        mem_read_out    <= mem_read_in;
        mem_write_out   <= mem_write_in;
        mem_to_reg_out  <= mem_to_reg_in;
        branch_out      <= branch_in;
        jump_out        <= jump_in;
    end
end

endmodule
