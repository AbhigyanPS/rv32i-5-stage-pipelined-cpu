`timescale 1ns / 1ps

//=====================================================
// Module      : hazard_detection_unit
// Description : Detects load-use hazards and controls pipeline stalls.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module hazard_detection_unit(
    input      [4:0] id_ex_rd,
    input      [4:0] if_id_rs1,
    input      [4:0] if_id_rs2,
    input            id_ex_mem_read,

    output reg       pc_write,
    output reg       if_id_write,
    output reg       id_ex_flush
);

always @(*) begin
    pc_write    = 1'b1;
    if_id_write = 1'b1;
    id_ex_flush = 1'b0;

    if (id_ex_mem_read &&
        (id_ex_rd != 5'd0) &&
        ((id_ex_rd == if_id_rs1) || (id_ex_rd == if_id_rs2))) begin
        pc_write    = 1'b0;
        if_id_write = 1'b0;
        id_ex_flush = 1'b1;
    end
end

endmodule
