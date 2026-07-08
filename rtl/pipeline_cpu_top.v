`timescale 1ns / 1ps

//=====================================================
// Module      : pipeline_cpu_top
// Description : Top-level integration of the 5-stage pipelined CPU.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module pipeline_cpu_top(
    input clk,
    input reset
);

// Signals are grouped by stage to mirror the pipeline dataflow.
wire [31:0] instruction_if;
wire [31:0] pc_if;
wire [31:0] pc_plus4_if;

wire [31:0] rs1_data_id;
wire [31:0] rs2_data_id;
wire [31:0] immediate_id;
wire [6:0]  opcode_id;
wire [4:0]  rd_id;
wire [4:0]  rs1_id;
wire [4:0]  rs2_id;
wire [2:0]  funct3_id;
wire [6:0]  funct7_id;

wire        reg_write_id;
wire        mem_read_id;
wire        mem_write_id;
wire        mem_to_reg_id;
wire        alu_src_id;
wire        branch_id;
wire        jump_id;
wire [1:0]  alu_op_id;

wire [31:0] alu_result_ex;
wire        zero_ex;
wire [31:0] rs2_forward_ex;
wire [4:0]  rd_forward_ex;
wire [1:0]  forward_a_ex;
wire [1:0]  forward_b_ex;

wire [31:0] read_data_mem;

// Pipeline-register nets make inter-stage ownership explicit.
wire [31:0] instruction_id;
wire [31:0] pc_id;
wire [31:0] pc_plus4_id;

wire [31:0] pc_ex;
wire [31:0] pc_plus4_ex;
wire [31:0] rs1_data_ex;
wire [31:0] rs2_data_ex;
wire [31:0] immediate_ex;
wire [6:0]  opcode_ex;
wire [4:0]  rd_ex;
wire [4:0]  rs1_ex;
wire [4:0]  rs2_ex;
wire [2:0]  funct3_ex;
wire [6:0]  funct7_ex;

wire        reg_write_ex;
wire        mem_read_ex;
wire        mem_write_ex;
wire        mem_to_reg_ex;
wire        alu_src_ex;
wire        branch_ex;
wire        jump_ex;
wire [1:0]  alu_op_ex;

wire [31:0] alu_result_mem;
wire [31:0] rs2_forward_mem;
wire [4:0]  rd_mem;
wire        reg_write_mem;
wire        mem_read_mem;
wire        mem_write_mem;
wire        mem_to_reg_mem;
wire        jump_mem;
wire [31:0] pc_plus4_mem;

wire [31:0] read_data_wb;
wire [31:0] alu_result_wb;
wire [31:0] pc_plus4_wb;
wire [4:0]  rd_wb;
wire        reg_write_wb;
wire        mem_to_reg_wb;
wire        jump_wb;

// Writeback is routed back to decode for same-cycle register-file updates.
wire [4:0]  wb_rd;
wire [31:0] wb_write_data;
wire        wb_reg_write;

// Stalls and flushes are centralized so stage modules remain simple.
wire pc_write;
wire if_id_write;
wire id_ex_flush;

// Control-flow redirection selects the next fetch address.
wire [31:0] next_pc;
wire        branch_taken;
wire [31:0] branch_target;
wire        id_ex_flush_final;

wire        jump_taken;
wire [31:0] jump_target;

assign next_pc = jump_taken   ? jump_target :
                 branch_taken ? branch_target :
                                pc_plus4_if;

if_stage if_stage_inst(
    .clk         (clk),
    .reset       (reset),
    .pc_write    (pc_write),
    .next_pc     (next_pc),
    .instruction (instruction_if),
    .pc_out      (pc_if),
    .pc_plus4    (pc_plus4_if)
);

if_id if_id_inst(
    .clk             (clk),
    .reset           (reset),
    .enable          (if_id_write),
    .flush           (branch_taken | jump_taken),
    .instruction_in  (instruction_if),
    .pc_in           (pc_if),
    .pc_plus4_in     (pc_plus4_if),
    .instruction_out (instruction_id),
    .pc_out          (pc_id),
    .pc_plus4_out    (pc_plus4_id)
);

id_stage id_stage_inst(
    .clk           (clk),
    .instruction   (instruction_id),
    .wb_rd         (wb_rd),
    .wb_write_data (wb_write_data),
    .wb_reg_write  (wb_reg_write),
    .rs1_data      (rs1_data_id),
    .rs2_data      (rs2_data_id),
    .immediate     (immediate_id),
    .opcode        (opcode_id),
    .rd            (rd_id),
    .funct3        (funct3_id),
    .rs1           (rs1_id),
    .rs2           (rs2_id),
    .funct7        (funct7_id)
);

control_unit control_unit_inst(
    .opcode     (opcode_id),
    .reg_write  (reg_write_id),
    .mem_read   (mem_read_id),
    .mem_write  (mem_write_id),
    .mem_to_reg (mem_to_reg_id),
    .alu_src    (alu_src_id),
    .branch     (branch_id),
    .jump       (jump_id),
    .alu_op     (alu_op_id)
);

hazard_detection_unit hazard_detection_unit_inst(
    .id_ex_mem_read (mem_read_ex),
    .id_ex_rd       (rd_ex),
    .if_id_rs1      (rs1_id),
    .if_id_rs2      (rs2_id),
    .pc_write       (pc_write),
    .if_id_write    (if_id_write),
    .id_ex_flush    (id_ex_flush)
);

assign id_ex_flush_final = id_ex_flush | branch_taken | jump_taken;

id_ex id_ex_inst(
    .clk            (clk),
    .reset          (reset),
    .enable         (1'b1),
    .flush          (id_ex_flush_final),
    .pc_in          (pc_id),
    .pc_plus4_in    (pc_plus4_id),
    .rs1_data_in    (rs1_data_id),
    .rs2_data_in    (rs2_data_id),
    .immediate_in   (immediate_id),
    .opcode_in      (opcode_id),
    .rd_in          (rd_id),
    .rs1_in         (rs1_id),
    .rs2_in         (rs2_id),
    .funct3_in      (funct3_id),
    .funct7_in      (funct7_id),
    .reg_write_in   (reg_write_id),
    .mem_read_in    (mem_read_id),
    .mem_write_in   (mem_write_id),
    .mem_to_reg_in  (mem_to_reg_id),
    .alu_src_in     (alu_src_id),
    .branch_in      (branch_id),
    .jump_in        (jump_id),
    .alu_op_in      (alu_op_id),
    .pc_out         (pc_ex),
    .pc_plus4_out   (pc_plus4_ex),
    .rs1_data_out   (rs1_data_ex),
    .rs2_data_out   (rs2_data_ex),
    .immediate_out  (immediate_ex),
    .opcode_out     (opcode_ex),
    .rd_out         (rd_ex),
    .rs1_out        (rs1_ex),
    .rs2_out        (rs2_ex),
    .funct3_out     (funct3_ex),
    .funct7_out     (funct7_ex),
    .reg_write_out  (reg_write_ex),
    .mem_read_out   (mem_read_ex),
    .mem_write_out  (mem_write_ex),
    .mem_to_reg_out (mem_to_reg_ex),
    .alu_src_out    (alu_src_ex),
    .branch_out     (branch_ex),
    .jump_out       (jump_ex),
    .alu_op_out     (alu_op_ex)
);

forwarding_unit forwarding_unit_inst(
    .id_ex_rs1        (rs1_ex),
    .id_ex_rs2        (rs2_ex),
    .ex_mem_rd        (rd_mem),
    .ex_mem_reg_write (reg_write_mem),
    .mem_wb_rd        (rd_wb),
    .mem_wb_reg_write (reg_write_wb),
    .forward_a        (forward_a_ex),
    .forward_b        (forward_b_ex)
);

ex_stage ex_stage_inst(
    .rs1_data      (rs1_data_ex),
    .rs2_data      (rs2_data_ex),
    .rd            (rd_ex),
    .immediate     (immediate_ex),
    .opcode        (opcode_ex),
    .funct3        (funct3_ex),
    .funct7        (funct7_ex),
    .alu_src       (alu_src_ex),
    .alu_op        (alu_op_ex),
    .forward_a     (forward_a_ex),
    .forward_b     (forward_b_ex),
    .ex_mem_result (alu_result_mem),
    .wb_data       (wb_write_data),
    .pc            (pc_ex),
    .branch        (branch_ex),
    .jump          (jump_ex),
    .alu_result    (alu_result_ex),
    .zero          (zero_ex),
    .rs2_forward   (rs2_forward_ex),
    .rd_out        (rd_forward_ex),
    .branch_taken  (branch_taken),
    .branch_target (branch_target),
    .jump_taken    (jump_taken),
    .jump_target   (jump_target)
);

ex_mem ex_mem_inst(
    .clk             (clk),
    .reset           (reset),
    .enable          (1'b1),
    .flush           (1'b0),
    .alu_result_in   (alu_result_ex),
    .rs2_forward_in  (rs2_forward_ex),
    .rd_in           (rd_forward_ex),
    .zero_in         (zero_ex),
    .reg_write_in    (reg_write_ex),
    .mem_read_in     (mem_read_ex),
    .mem_write_in    (mem_write_ex),
    .mem_to_reg_in   (mem_to_reg_ex),
    .branch_in       (branch_ex),
    .jump_in         (jump_ex),
    .pc_plus4_in     (pc_plus4_ex),
    .alu_result_out  (alu_result_mem),
    .rs2_forward_out (rs2_forward_mem),
    .rd_out          (rd_mem),
    .reg_write_out   (reg_write_mem),
    .mem_read_out    (mem_read_mem),
    .mem_write_out   (mem_write_mem),
    .mem_to_reg_out  (mem_to_reg_mem),
    .jump_out        (jump_mem),
    .pc_plus4_out    (pc_plus4_mem)
);

mem_stage mem_stage_inst(
    .clk        (clk),
    .address    (alu_result_mem),
    .write_data (rs2_forward_mem),
    .mem_read   (mem_read_mem),
    .mem_write  (mem_write_mem),
    .read_data  (read_data_mem)
);

mem_wb mem_wb_inst(
    .clk            (clk),
    .reset          (reset),
    .enable         (1'b1),
    .flush          (1'b0),
    .read_data_in   (read_data_mem),
    .alu_result_in  (alu_result_mem),
    .pc_plus4_in    (pc_plus4_mem),
    .rd_in          (rd_mem),
    .reg_write_in   (reg_write_mem),
    .mem_to_reg_in  (mem_to_reg_mem),
    .jump_in        (jump_mem),
    .read_data_out  (read_data_wb),
    .alu_result_out (alu_result_wb),
    .pc_plus4_out   (pc_plus4_wb),
    .rd_out         (rd_wb),
    .reg_write_out  (reg_write_wb),
    .mem_to_reg_out (mem_to_reg_wb),
    .jump_out       (jump_wb)
);

wb_stage wb_stage_inst(
    .read_data    (read_data_wb),
    .alu_result   (alu_result_wb),
    .rd           (rd_wb),
    .mem_to_reg   (mem_to_reg_wb),
    .reg_write    (reg_write_wb),
    .pc_plus4     (pc_plus4_wb),
    .jump         (jump_wb),
    .write_data   (wb_write_data),
    .write_rd     (wb_rd),
    .write_enable (wb_reg_write)
);

endmodule
