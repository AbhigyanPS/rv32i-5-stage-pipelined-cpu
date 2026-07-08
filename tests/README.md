# Verification Test Programs

The processor was verified using a collection of focused test programs. Each test targets a specific architectural feature before a comprehensive regression test validates the complete processor.

| Test | Purpose |
|------|---------|
| `arithmetic` | Verifies ADDI and ADD instructions |
| `memory` | Verifies LW and SW instructions |
| `forwarding` | Verifies EX/MEM forwarding |
| `hazard` | Verifies load-use hazard detection |
| `branch` | Verifies taken and not-taken BEQ branches |
| `jump` | Verifies JAL and JALR instructions |
| `regression` | Comprehensive end-to-end verification of all implemented functionality |

Each test consists of:

- A `.mem` file containing hexadecimal machine code for simulation.
- A `.md` file describing the assembly program, objective, and expected results.