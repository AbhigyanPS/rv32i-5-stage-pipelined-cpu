`timescale 1ns / 1ps

//=====================================================
// Module      : immediate_generator
// Description : Generates sign-extended immediates for RV32I instruction types.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module immediate_generator(
    input      [31:0] instruction,
    input      [2:0]  imm_sel,

    output reg [31:0] immediate
);

always @(*) begin
    case (imm_sel)
        // Formats follow the RISC-V bit placement so branch/jump offsets stay aligned.
        3'b000:
            immediate = {{20{instruction[31]}},
                         instruction[31:20]};

        3'b001:
            immediate = {{20{instruction[31]}},
                         instruction[31:25],
                         instruction[11:7]};

        3'b010:
            immediate = {{19{instruction[31]}},
                         instruction[31],
                         instruction[7],
                         instruction[30:25],
                         instruction[11:8],
                         1'b0};

        3'b011:
            immediate = {instruction[31:12],
                         12'b0};

        3'b100:
            immediate = {{11{instruction[31]}},
                         instruction[31],
                         instruction[19:12],
                         instruction[20],
                         instruction[30:21],
                         1'b0};

        default:
            immediate = 32'd0;
    endcase
end

endmodule
