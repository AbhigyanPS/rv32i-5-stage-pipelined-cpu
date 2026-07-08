# 5-Stage Pipelined RV32I Processor

A modular **5-stage pipelined RISC-V (RV32I)** processor implemented in **Verilog HDL** with data forwarding, hazard detection, branch handling, jump support, and comprehensive functional verification.

Developed using **Xilinx Vivado 2025.2**, this project demonstrates the design and verification of a classic pipelined processor following industry-oriented RTL design practices. The processor implements a representative subset of the RV32I base integer instruction set and emphasizes modularity, readability, and systematic verification.

## Project Overview

This project presents the design and verification of a pipelined RISC-V processor implemented in Verilog HDL. The design follows the classic five-stage pipeline organization and emphasizes modular RTL development, clean separation of datapath and control logic, and systematic functional verification.

The processor follows the classic RISC pipeline consisting of the following stages:

- Instruction Fetch (IF)
- Instruction Decode (ID)
- Execute (EX)
- Memory Access (MEM)
- Write Back (WB)

To maintain correct execution in a pipelined environment, the processor incorporates dedicated forwarding and hazard detection units for resolving data hazards, along with branch and jump handling logic for control-flow instructions.

The processor was developed incrementally, with each module verified independently before full pipeline integration. After integration, individual feature-specific test programs and a comprehensive regression program were used to validate arithmetic operations, memory accesses, forwarding, hazard detection, branching, and jump execution.

## Key Features

- Five-stage instruction pipeline
- Verilog-2001 synthesizable RTL
- Dedicated pipeline registers between all pipeline stages
- Separate datapath and control logic
- Data forwarding for RAW hazard resolution
- Load-use hazard detection with pipeline stalling
- Branch handling with pipeline flushing
- JAL and JALR support
- Behavioral instruction and data memory modules
- Functional verification using dedicated and regression test programs
- Developed and simulated using Xilinx Vivado 2025.2

## Processor Architecture

The design divides instruction execution into five sequential stages, allowing multiple instructions to be processed concurrently while preserving correct data and control flow. Dedicated pipeline registers (IF/ID, ID/EX, EX/MEM, and MEM/WB) separate adjacent pipeline stages, preserving both data and control signals as instructions progress through the pipeline.

The datapath is organized into independent functional modules, while control logic is generated separately through dedicated control, forwarding, and hazard detection units. This modular organization improves readability, simplifies verification, and reflects common RTL design practices.

The overall pipeline organization is shown below.

<p align="center">
  <img src="images/architecture.drawio.png" alt="Processor Architecture" width="950">
</p>

<p align="center">
<b>Figure 1.</b> High-level architecture of the implemented 5-stage pipelined RV32I processor.
</p>

## Pipeline Stages

### Instruction Fetch (IF)

The Instruction Fetch stage maintains the Program Counter (PC), calculates the sequential address (`PC + 4`), and fetches instructions from instruction memory. Control-flow instructions may redirect the PC to a branch or jump target. The fetched instruction and associated PC information are stored in the **IF/ID pipeline register** for the next stage.

### Instruction Decode (ID)

The Instruction Decode stage extracts the instruction fields, reads source operands from the register file, generates immediates, and invokes the Control Unit to decode the instruction. The generated control signals, along with the decoded operands and immediate values, are passed to the Execute stage through the **ID/EX pipeline register**.

### Execute (EX)

The Execute stage performs arithmetic and logical operations using the ALU. It also computes branch and jump target addresses, evaluates branch conditions, and applies operand forwarding when required to resolve data hazards. The execution results and control signals are stored in the **EX/MEM pipeline register**.

### Memory Access (MEM)

The Memory stage performs load and store operations through the data memory module. Arithmetic instructions simply forward their ALU result without accessing memory. The memory read data or ALU result is then stored in the **MEM/WB pipeline register**.

### Write Back (WB)

The Write Back stage selects the appropriate result (ALU result, memory data, or return address) and writes it back to the destination register in the register file, completing the instruction's execution.

## Instruction Flow Through the Pipeline

The processor follows a classic five-stage pipelined architecture in which one instruction enters the pipeline every clock cycle. After the pipeline is filled, multiple instructions execute concurrently, with each instruction occupying a different pipeline stage.

The following table illustrates the ideal pipeline execution of consecutive instructions.

| **Instruction** | **Cycle 1** | **Cycle 2** | **Cycle 3** | **Cycle 4** | **Cycle 5** | **Cycle 6** | **Cycle 7** |
|:---------------:|:-----------:|:-----------:|:-----------:|:-----------:|:-----------:|:-----------:|:-----------:|
| **Inst 1** | IF | ID | EX | MEM | WB |  |  |
| **Inst 2** |  | IF | ID | EX | MEM | WB |  |
| **Inst 3** |  |  | IF | ID | EX | MEM | WB |
| **Inst 4** |  |  |  | IF | ID | EX | MEM |
| **Inst 5** |  |  |  |  | IF | ID | EX |

*Table 1. Ideal instruction progression through the five-stage pipeline. Actual execution may include stalls or pipeline flushes when resolving data and control hazards.*

## Module Hierarchy

The processor is organized as a collection of independent RTL modules with clearly defined responsibilities.

### Top-Level Modules

- `pipeline_cpu_top`
- `if_stage`
- `id_stage`
- `ex_stage`
- `mem_stage`
- `wb_stage`

### Pipeline Registers

- `if_id`
- `id_ex`
- `ex_mem`
- `mem_wb`

### Core Components

- Program Counter (PC)
- Register File
- ALU
- ALU Control
- Control Unit
- Immediate Decoder
- Immediate Generator
- Forwarding Unit
- Hazard Detection Unit

### Memory Modules

- Instruction Memory
- Data Memory

## Supported Instructions

The processor implements a representative subset of the **RV32I Base Integer Instruction Set (RV32I)**. The currently supported instructions are listed below.

| Instruction Format | Instructions |
|--------------------|--------------|
| R-Type | `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLL`, `SRL`, `SRA`, `SLT` |
| I-Type | `ADDI`, `ANDI`, `ORI`, `XORI`, `SLTI`, `SLLI`, `SRLI`, `SRAI`, `LW`, `JALR` |
| S-Type | `SW` |
| B-Type | `BEQ` |
| J-Type | `JAL` |

*Table 2. Supported RV32I instruction subset implemented and verified in the processor.*

Additional RV32I instructions can be incorporated by extending the instruction decoder, control unit, and ALU control logic while preserving the existing pipeline architecture.

## Hazard Handling

To maintain correct execution in the pipelined datapath, the processor implements dedicated hardware for resolving both **data hazards** and **control hazards**.

### Data Hazards

Read-after-write (RAW) data hazards are resolved using a dedicated **Forwarding Unit**, which forwards results from later pipeline stages to the Execute stage whenever possible.

The following forwarding paths are implemented:

- EX/MEM → EX
- MEM/WB → EX

For load-use hazards, where forwarding alone is insufficient, a dedicated **Hazard Detection Unit** stalls the pipeline by:

- Freezing the Program Counter (PC)
- Stalling the IF/ID pipeline register
- Inserting a bubble into the ID/EX pipeline register

This ensures that dependent instructions execute only after the required data becomes available.

### Control Hazards

Control hazards caused by branch and jump instructions are handled using pipeline flushing.

When a branch is taken or a jump instruction is executed:

- The Program Counter is redirected to the correct target address.
- Incorrectly fetched instructions are flushed from the pipeline.
- Instruction execution resumes from the updated Program Counter.

This mechanism is implemented for:

- BEQ
- JAL
- JALR

## Verification Methodology

The processor was verified incrementally throughout development rather than only after complete integration. Each major architectural feature was first validated independently before performing full-system regression testing.

### Feature-Specific Verification

Dedicated test programs were developed to verify individual processor components and pipeline behavior, including:

- Arithmetic and logical instruction execution
- Register file operation
- Load and store instructions
- Data forwarding
- Load-use hazard detection
- Branch handling
- Jump handling

This modular verification approach simplified debugging and ensured that each architectural feature functioned correctly before integration.

### Regression Testing

After completing the processor, a comprehensive regression program was executed to verify the complete datapath and control logic.

Final register values and memory contents are compared against expected results to confirm correct processor operation.

## Project Structure

```text
rv32i-5-stage-pipelined-cpu/
│
├── rtl/                # Verilog RTL source files
├── tb/                 # Simulation testbench
├── tests/              # Machine code programs (.mem)
├── images/             # Architecture diagrams and screenshots
├── README.md
├── LICENSE
└── .gitignore
```

### Directory Description

| Directory | Description |
|-----------|-------------|
| `rtl/` | Verilog implementation of the processor, including pipeline stages, control logic, pipeline registers, memories, and supporting modules. |
| `tb/` | Top-level simulation testbench used for functional verification. |
| `tests/` | Machine-code test programs used to verify processor functionality. |
| `images/` | Figures used throughout the README, including architecture diagrams, RTL schematics, and simulation screenshots. |

## Running the Simulation

The project was developed and verified using **Xilinx Vivado 2025.2**.

### Simulation Steps

1. Open the Vivado project.
2. Select the desired machine-code program by replacing `program.mem` with one of the provided test programs in the `tests/` directory.
3. Run **Behavioral Simulation**.
4. Allow the simulation to execute until completion.
5. Observe the final register file contents and memory values printed by the testbench.

The supplied test programs exercise individual processor features as well as complete pipeline operation through a comprehensive regression test.

Available verification programs include:

- `arithmetic.mem`
- `memory.mem`
- `forwarding.mem`
- `hazard.mem`
- `branch.mem`
- `jump.mem`
- `regression.mem`

Before simulation, copy the desired program to `program.mem` so that it is loaded by the instruction memory using `$readmemh()`.

## Results

The processor was verified using dedicated test programs covering arithmetic, memory, forwarding, hazard detection, branch handling, jump instructions, and a comprehensive regression test. The regression program exercises all implemented processor features and validates the final architectural state of the processor.

### Regression Test Output

<p align="center">
  <img src="images/TCL_output1.png" alt="Regression Test Output - Register File" width="800">
</p>

<p align="center">
<b>Figure 2.</b> Register file contents after execution of the regression test.
</p>

<p align="center">
  <img src="images/TCL_output2.png" alt="Regression Test Output - Data Memory" width="800">
</p>

<p align="center">
<b>Figure 3.</b> Final data memory contents and successful completion of the regression test.
</p>

The final register file and data memory contents match the expected results, confirming the correct execution of:

- Arithmetic instructions (`ADD`, `ADDI`)
- Logical instructions
- Load and store operations (`LW`, `SW`)
- Data forwarding
- Load-use hazard detection
- Branch instructions (`BEQ`)
- Jump instructions (`JAL`, `JALR`)
- Program counter redirection
- Pipeline flushing
- Register write-back

## Future Work

The modular organization of the processor allows additional RV32I features and architectural enhancements to be incorporated with minimal changes to the existing datapath.

Potential future extensions include:

- Support for the remaining RV32I instructions
- Byte and halfword load/store instructions (`LB`, `LH`, `SB`, `SH`)
- Additional branch instructions (`BNE`, `BLT`, `BGE`, `BLTU`, `BGEU`)
- Upper immediate instructions (`LUI`, `AUIPC`)
- Exception and interrupt handling
- CSR (Control and Status Register) support
- Branch prediction
- Instruction and data caches
- RV32M multiplication and division extension

## License

This project is released under the MIT License.

See the [LICENSE](LICENSE) file for details.

## Author

**Abhigyan Prakash Srivastava**

B.E. Electronics and Communication Engineering  
BITS Pilani, Hyderabad Campus