# FIFO in Verilog

A first-in, first-out queue written in Verilog, with a testbench that checks it.
You can set the word size and the depth.

## Files

- `FIFO.v` is the FIFO itself.
- `tb_FIFO.v` is the testbench. It runs the push/pop sequence from the assignment, then some extra pushes and pops, and compares every value that comes out against what should come out.

## Settings

- `WL` is the number of bits in each word (default 4).
- `N` is how many words the FIFO holds (default 4). Any depth works, not just powers of two.

## Signals

- `PUSH` writes `din` into the FIFO, unless it is `FULL`.
- `POP` puts the oldest word on `dout`, unless it is `EMPTY`.
- `PUSH` and `POP` together do both in the same clock cycle.

## Run it

You need [Icarus Verilog](https://steveicarus.github.io/iverilog/).

```
iverilog -o fifo_sim FIFO.v tb_FIFO.v
vvp fifo_sim
```

It prints `tb_FIFO: PASS` when everything matches, and stops with an error if anything doesn't.

To try another depth, for example 5:

```
iverilog -Ptb_FIFO.N=5 -o fifo_sim FIFO.v tb_FIFO.v
vvp fifo_sim
```

## Test sequence (WL = 4, N = 4)

PUSH 3, PUSH 4, POP, PUSH 7, PUSH 6, PUSH 2, PUSH 1, then POP five times.
