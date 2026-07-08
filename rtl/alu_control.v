`timescale 1ns / 1ps

//=====================================================
// Module      : alu_control
// Description : Decodes ALU operation controls from instruction fields.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module alu_control(
    input      [1:0] alu_op,
    input      [6:0] opcode,
    input      [2:0] funct3,
    input      [6:0] funct7,

    output reg [3:0] alu_control
);

localparam OPCODE_ITYPE = 7'b0010011;

always @(*) begin
    alu_control = 4'b0000;

    case (alu_op)
        // Address-generation operations reuse the ALU adder.
        2'b00:
            alu_control = 4'b0000;

        // Branch comparison is implemented as subtraction in the ALU.
        2'b01:
            alu_control = 4'b0001;

        // Register/immediate ALU instructions are selected by funct fields.
        2'b10: begin
            case (funct3)
                3'b000: begin
                    if (opcode == OPCODE_ITYPE) begin
                        alu_control = 4'b0000;
                    end
                    else begin
                        if (funct7 == 7'b0100000)
                            alu_control = 4'b0001;
                        else
                            alu_control = 4'b0000;
                    end
                end

                3'b001:
                    alu_control = 4'b0101;

                3'b010:
                    alu_control = 4'b1000;

                3'b100:
                    alu_control = 4'b0100;

                // Bit 30 distinguishes arithmetic and logical right shifts.
                3'b101: begin
                    if (funct7 == 7'b0100000)
                        alu_control = 4'b0111;
                    else
                        alu_control = 4'b0110;
                end

                3'b110:
                    alu_control = 4'b0011;

                3'b111:
                    alu_control = 4'b0010;

                default:
                    alu_control = 4'b0000;
            endcase
        end

        default:
            alu_control = 4'b0000;
    endcase
end

endmodule
