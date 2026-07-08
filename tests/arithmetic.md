# Arithmetic Instruction Test

## Objective

Verify correct execution of basic arithmetic instructions.

## Assembly Program

```assembly
ADDI x1, x0, 5
ADDI x2, x0, 10
ADD  x3, x1, x2
```

## Expected Register Values

| Register | Value |
|----------|------:|
| x1 | 5 |
| x2 | 10 |
| x3 | 15 |

## Machine Code

```text
00500093
00A00113
002081B3
```