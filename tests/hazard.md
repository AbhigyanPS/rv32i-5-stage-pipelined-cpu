# Load-Use Hazard Test

## Objective

Verify load-use hazard detection and pipeline stall insertion.

## Assembly Program

```assembly
ADDI x1, x0, 15
SW   x1, 0(x0)
LW   x2, 0(x0)
ADD  x3, x2, x1
```

## Expected Register Values

| Register | Value |
|----------|------:|
| x1 | 15 |
| x2 | 15 |
| x3 | 30 |

## Expected Memory

| Address | Value |
|---------|------:|
| MEM[0] | 15 |

## Machine Code

```text
00F00093
00102023
00002103
001101B3
```