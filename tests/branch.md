# Branch Test

## Objective

Verify taken and not-taken BEQ branches.

## Assembly Program

```assembly
ADDI x1, x0, 5
ADDI x2, x0, 10
BEQ  x1, x2, SKIP
ADDI x3, x0, 100
BEQ  x1, x1, LABEL
ADDI x4, x0, 111
LABEL:
ADDI x5, x0, 55
```

## Expected Register Values

| Register | Value |
|----------|------:|
| x1 | 5 |
| x2 | 10 |
| x3 | 100 |
| x4 | 0 *(Skipped)* |
| x5 | 55 |

## Machine Code

```text
00500093
00A00113
00208463
06400193
00108463
06F00213
03700293
```