# Regression Test

## Objective

Perform end-to-end verification of the complete five-stage pipelined RV32I processor. This regression test validates arithmetic operations, memory accesses, forwarding, hazard detection, branch execution, jump instructions, and pipeline control using a single integrated test program.

## Assembly Program

```assembly
ADDI x1,  x0, 5
ADDI x2,  x0, 10
ADD  x3,  x1, x2

SW   x3, 0(x0)
LW   x4, 0(x0)
ADD  x5, x4, x1

LW   x6, 0(x0)
ADD  x7, x6, x1

BEQ  x1, x2, SKIP1
ADDI x8, x0, 100

BEQ  x1, x1, SKIP2
ADDI x9, x0, 111

JAL  x10, LABEL
ADDI x11, x0, 222

LABEL:
ADDI x12, x0, 60
ADDI x13, x0, 72

JALR x14, x13, 0

ADDI x15, x0, 123
ADDI x16, x0, 77

END:
BEQ  x0, x0, END
```

## Expected Register Values

| Register | Value | Description |
|---------:|------:|-------------|
| x1 | 5 | First operand |
| x2 | 10 | Second operand |
| x3 | 15 | ADD result |
| x4 | 15 | Loaded from memory |
| x5 | 20 | Forwarded ALU result |
| x6 | 15 | Loaded from memory |
| x7 | 20 | Result after load-use hazard |
| x8 | 100 | Executed (branch not taken) |
| x9 | 0 | Skipped by taken branch |
| x10 | 52 | Return address after `JAL` |
| x11 | 0 | Skipped by `JAL` |
| x12 | 60 | Jump target |
| x13 | 72 | Jump target |
| x14 | 68 | Return address after `JALR` |
| x15 | 0 | Skipped by `JALR` |
| x16 | 77 | Final instruction executed |

## Expected Memory Values

| Address | Value |
|---------|------:|
| MEM[0] | 15 |

## Features Verified

- ✅ Arithmetic execution (`ADD`, `ADDI`)
- ✅ Store and Load instructions (`SW`, `LW`)
- ✅ Register File operation
- ✅ Data Memory operation
- ✅ EX/MEM forwarding
- ✅ Load-use hazard detection and pipeline stall
- ✅ Branch not taken (`BEQ`)
- ✅ Branch taken (`BEQ`)
- ✅ Pipeline flushing
- ✅ `JAL`
- ✅ `JALR`
- ✅ Writeback of `PC + 4`
- ✅ Program Counter redirection
- ✅ End-to-end processor functionality

## Machine Code

```text
00500093
00A00113
002081B3
00302023
00002203
001202B3
00002303
001303B3
00208463
06400413
00108463
06F00493
0080056F
0DE00593
03C00613
04800693
00068767
07B00793
04D00813
00000063
```