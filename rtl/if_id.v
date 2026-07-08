`timescale 1ns / 1ps

//=====================================================
// Module      : if_id
// Description : Pipeline register between fetch and decode stages.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module if_id(
    input             clk,
    input             reset,
    input             enable,
    input             flush,
    input      [31:0] instruction_in,
    input      [31:0] pc_in,
    input      [31:0] pc_plus4_in,

    output reg [31:0] instruction_out,
    output reg [31:0] pc_out,
    output reg [31:0] pc_plus4_out
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        instruction_out <= 32'h00000013;    // Inject a harmless bubble after reset.
        pc_out          <= 32'd0;
        pc_plus4_out    <= 32'd0;
    end
    else if (flush) begin
        instruction_out <= 32'h00000013;    // Squash the wrong-path fetch.
        pc_out          <= 32'd0;
        pc_plus4_out    <= 32'd0;
    end
    else if (enable) begin
        instruction_out <= instruction_in;
        pc_out          <= pc_in;
        pc_plus4_out    <= pc_plus4_in;
    end
end

endmodule
