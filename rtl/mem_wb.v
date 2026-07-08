`timescale 1ns / 1ps

//=====================================================
// Module      : mem_wb
// Description : Pipeline register between memory and writeback stages.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module mem_wb(
    input             clk,
    input             reset,
    input             enable,
    input             flush,
    input      [31:0] read_data_in,
    input      [31:0] alu_result_in,
    input      [31:0] pc_plus4_in,
    input      [4:0]  rd_in,
    input             reg_write_in,
    input             mem_to_reg_in,
    input             jump_in,

    output reg [31:0] read_data_out,
    output reg [31:0] alu_result_out,
    output reg [31:0] pc_plus4_out,
    output reg [4:0]  rd_out,
    output reg        reg_write_out,
    output reg        mem_to_reg_out,
    output reg        jump_out
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        read_data_out  <= 32'd0;
        alu_result_out <= 32'd0;
        pc_plus4_out   <= 32'd0;
        rd_out         <= 5'd0;
        reg_write_out  <= 1'b0;
        mem_to_reg_out <= 1'b0;
        jump_out       <= 1'b0;
    end
    else if (flush) begin
        read_data_out  <= 32'd0;
        alu_result_out <= 32'd0;
        pc_plus4_out   <= 32'd0;
        rd_out         <= 5'd0;
        reg_write_out  <= 1'b0;
        mem_to_reg_out <= 1'b0;
        jump_out       <= 1'b0;
    end
    else if (enable) begin
        read_data_out  <= read_data_in;
        alu_result_out <= alu_result_in;
        pc_plus4_out   <= pc_plus4_in;
        rd_out         <= rd_in;
        reg_write_out  <= reg_write_in;
        mem_to_reg_out <= mem_to_reg_in;
        jump_out       <= jump_in;
    end
end

endmodule
