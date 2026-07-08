# Forwarding Test

## Objective

Verify EX/MEM forwarding.

## Assembly Program

```assembly
ADDI x1, x0, 5
ADDI x2, x0, 10
ADD  x3, x1, x2
ADD  x4, x3, x1
```

## Expected Register Values

| Register | Value |
|----------|------:|
| x1 | 5 |
| x2 | 10 |
| x3 | 15 |
| x4 | 20 |

## Machine Code

```text
00500093
00A00113
002081B3
00118233
```