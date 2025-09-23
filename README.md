# Behavioral Modeling of a Parameterized FIFO in Verilog

## Overview
Design and test a parameterized FIFO (First In, First Out) queue in Verilog.  
The FIFO must support configurable word length and depth, provide basic push and pop functionality, and expose correct **FULL** and **EMPTY** status signals. Include a self-checking testbench and show output waveforms.

## Parameters
1. `WL` Word length in bits of each entry  
2. `N`  Depth of the FIFO in number of words

## Interface
* `CLK`  Clock input  
* `PUSH` Control signal to write data into the FIFO  
* `POP`  Control signal to read data from the FIFO  
* `din [WL-1:0]` Data input to be written on `PUSH`  
* `dout [WL-1:0]` Data output read on `POP`  
* `FULL` Asserted when the FIFO cannot accept more data  
* `EMPTY` Asserted when the FIFO contains no data

## Required Behavior
1. On `PUSH`, if the FIFO is not full, write `din` to the **tail** of the FIFO  
2. On `POP`, if the FIFO is not empty, present the **head** data on `dout`  
3. Support **simultaneous** `PUSH` and `POP` when the FIFO is neither full nor empty  
4. `FULL` and `EMPTY` must always reflect the true state of the queue

## Deliverables
* Verilog source code for a **parameterized** FIFO module  
* Verilog **testbench** that exercises the FIFO and prints checks  
* Output waveforms demonstrating correct operation

## Test Configuration
* `WL = 4`  
* `N  = 4`

## Operation Sequence to Apply with WL =4 , N =4 
1. PUSH 3  
2. PUSH 4  
3. POP  
4. PUSH 7  
5. PUSH 6  
6. PUSH 2  
7. PUSH 1  
8. POP  
9. POP  
10. POP  
11. POP  
12. POP


#### Submission must include the output waveforms 
