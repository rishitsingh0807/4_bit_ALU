# 4-bit ALU in Verilog

An arithmetic logic unit that takes two 4-bit inputs and a 3-bit opcode. It has 8 operations and 3 status flags. I built it in AMD Vivado while learning Verilog.

The testbench tries every possible input (2,048 combinations) and all of them pass.

## Operations

| `op` | Operation | `result` |
|---|---|---|
| `000` | Add | `a + b` |
| `001` | Subtract | `a - b` |
| `010` | AND | `a & b` |
| `011` | OR | `a \| b` |
| `100` | XOR | `a ^ b` |
| `101` | NOT | `~a` |
| `110` | Shift left by 1 | `a << 1` |
| `111` | Shift right by 1 | `a >> 1` |

`b` is ignored for NOT and both shifts.

## Ports

| Port | Direction | Width | Description |
|---|---|---|---|
| `a`, `b` | input | 4 | operands |
| `op` | input | 3 | selects the operation |
| `result` | output | 4 | the answer |
| `carry` | output | 1 | carry out for add, borrow for subtract, otherwise 0 |
| `zero` | output | 1 | 1 when `result` is `0000` |
| `overflow` | output | 1 | 1 when a signed add or subtract doesn't fit in -8 to 7 |

For subtraction, `carry` is 1 when `a < b` (unsigned). Some processors use the opposite convention.

The ALU is purely combinational, so it has no clock.

## Files

- `alu_v3.v`: the ALU
- `tb_alu_v3_auto.v`: the self-checking testbench

## Running the test

1. Create an RTL project in Vivado.
2. Add `alu_v3.v` as a design source and `tb_alu_v3_auto.v` as a simulation source.
3. Set `tb_alu_v3_auto` as the simulation top.
4. Run the behavioral simulation, then click **Run All**. Vivado stops at 1000 ns by default and the test needs 2048 ns.

The Tcl console should print:

```
ALL 2048 TESTS PASSED
```

For signed overflow, the testbench works out the true answer as a 32-bit integer and checks whether it fits in 4 bits. The ALU itself only looks at sign bits, so the two use different methods.

## A bug I ran into

I first declared `result` as 5 bits wide instead of 4. That made `{carry, result}` 6 bits, so the carry from an addition ended up in `result[4]` and `carry` stayed at 0. Every `result` value still looked right in the waveform. A 9 + 8 test showed the problem, because `carry` should have been 1.
