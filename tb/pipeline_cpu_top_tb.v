`timescale 1ns / 1ps

//=====================================================
// Module      : pipeline_cpu_top_tb
// Description : Testbench for the pipelined RV32I CPU top module.
// Author      : Abhigyan Prakash Srivastava
// Project     : 5-Stage Pipelined RV32I Processor
//=====================================================

module pipeline_cpu_top_tb;

reg clk;
reg reset;
integer i;

pipeline_cpu_top dut(
    .clk(clk),
    .reset(reset)
);

// A free-running clock keeps stimulus independent of instruction timing.
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Reset is asserted long enough to clear all pipeline registers before fetch.
initial begin
    reset = 1;
    #20;
    reset = 0;
end

// The simulation window covers the full pipelined execution latency.
initial begin

    repeat (45) @(posedge clk);

    $display("");
    $display("=================================================");
    $display("         RV32I PIPELINED CPU TEST");
    $display("=================================================");

    $display("");
    $display("Register File Contents");
    $display("----------------------");

    for(i = 0; i < 32; i = i + 1)
        $display("x%-2d = %0d", i,
            dut.id_stage_inst.regfile_inst.reg_memory[i]);

    $display("");

    $display("Data Memory");
    $display("-----------");

    $display("MEM[0] = %0d",
    dut.mem_stage_inst.data_mem.memory[0]);

$display("MEM[1] = %0d",
    dut.mem_stage_inst.data_mem.memory[1]);

$display("MEM[2] = %0d",
    dut.mem_stage_inst.data_mem.memory[2]);

    $display("");

    $display("=================================================");
    $display("Simulation Complete");
    $display("=================================================");

    $finish;

end

endmodule
