`timescale 1ns / 1ps

//=====================================================
// Module      : regfile
// Description : Implements the RV32I register file with write forwarding.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module regfile(
    input             clk,
    input      [4:0]  rs1,
    input      [4:0]  rs2,
    input      [4:0]  rd,
    input      [31:0] write_data,
    input             write_enable,

    output reg [31:0] read_data1,
    output reg [31:0] read_data2
);

parameter REG_NUM = 32;

reg [31:0] reg_memory [REG_NUM-1:0];

integer i;

initial begin
    for (i = 0; i < REG_NUM; i = i + 1)
        reg_memory[i] = 32'd0;
end

always @(*) begin
    if (rs1 == 5'd0)
        read_data1 = 32'd0;    // Preserve the architectural x0 constant.
    else if (write_enable && (rd == rs1))
        read_data1 = write_data;
    else
        read_data1 = reg_memory[rs1];

    if (rs2 == 5'd0)
        read_data2 = 32'd0;
    else if (write_enable && (rd == rs2))
        read_data2 = write_data;
    else
        read_data2 = reg_memory[rs2];
end

always @(posedge clk) begin
    if (write_enable && (rd != 5'd0))
        reg_memory[rd] <= write_data;
end

endmodule
