# Jump Test

## Objective

Verify JAL and JALR instructions.

## Assembly Program

```assembly
ADDI x1, x0, 24
JAL  x5, LABEL
ADDI x2, x0, 111
LABEL:
ADDI x3, x0, 60
JALR x6, x1, 0
ADDI x4, x0, 222
ADDI x7, x0, 77
```

## Expected Register Values

| Register | Value |
|----------|------:|
| x1 | 24 |
| x2 | 0 *(Skipped)* |
| x3 | 60 |
| x4 | 0 *(Skipped)* |
| x5 | 8 *(Return Address)* |
| x6 | 20 *(Return Address)* |
| x7 | 77 |

## Machine Code

```text
01800093
008002EF
06F00113
03C00193
00008367
0DE00213
04D00393
```