`timescale 1ns / 1ps

//=====================================================
// Module      : forwarding_unit
// Description : Selects forwarded operands to resolve data hazards.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module forwarding_unit(
    input      [4:0] id_ex_rs1,
    input      [4:0] id_ex_rs2,
    input      [4:0] ex_mem_rd,
    input            ex_mem_reg_write,
    input      [4:0] mem_wb_rd,
    input            mem_wb_reg_write,

    output reg [1:0] forward_a,
    output reg [1:0] forward_b
);

always @(*) begin
    // Prefer the register-file value unless a newer in-flight result exists.
    forward_a = 2'b00;
    forward_b = 2'b00;

    // EX/MEM has priority because it is the youngest matching producer.
    if (ex_mem_reg_write &&
        (ex_mem_rd != 5'd0) &&
        (ex_mem_rd == id_ex_rs1))
        forward_a = 2'b10;

    if (ex_mem_reg_write &&
        (ex_mem_rd != 5'd0) &&
        (ex_mem_rd == id_ex_rs2))
        forward_b = 2'b10;

    // MEM/WB is used only when EX/MEM does not already satisfy the operand.
    if (mem_wb_reg_write &&
        (mem_wb_rd != 5'd0) &&
        !(ex_mem_reg_write &&
          (ex_mem_rd != 5'd0) &&
          (ex_mem_rd == id_ex_rs1)) &&
        (mem_wb_rd == id_ex_rs1))
        forward_a = 2'b01;

    if (mem_wb_reg_write &&
        (mem_wb_rd != 5'd0) &&
        !(ex_mem_reg_write &&
          (ex_mem_rd != 5'd0) &&
          (ex_mem_rd == id_ex_rs2)) &&
        (mem_wb_rd == id_ex_rs2))
        forward_b = 2'b01;
end

endmodule
