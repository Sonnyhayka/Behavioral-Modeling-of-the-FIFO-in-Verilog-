`timescale 1ns / 1ps

module FIFO #(parameter WL = 4, parameter N = 4
) (         input CLK,
            input PUSH,
            input POP,
            input [WL-1:0] din,
            output reg [WL-1:0] dout,
            output FULL,
            output EMPTY
);

// Required bit width to address N locations
localparam POINTER_WIDTH = $clog2(N);
localparam COUNT_WIDTH = $clog2(N + 1);

// Storage and state registers
reg [WL-1:0] FIFO_mem [0:N-1]; // Memory Array
reg [POINTER_WIDTH-1:0] w_ptr, r_ptr; // Write and Read Pointers
reg [COUNT_WIDTH-1:0] count; // Number of elements in FIFO

// Status signals
assign FULL = (count == N);
assign EMPTY = (count == 0);

// Control signals
wire push_enable = PUSH && !FULL; // Push when not full
wire pop_enable = POP && !EMPTY; // Pop when not empty

// Main logic
always @(posedge CLK) begin
    if (push_enable) begin
        FIFO_mem[w_ptr] <= din; // Write data to memory
        w_ptr <= (w_ptr == N - 1) ? 0 : w_ptr + 1;     // Increment write pointer
    end
// Read data from memory
    if (pop_enable) begin
        dout <= FIFO_mem[r_ptr];
        r_ptr <= (r_ptr == N - 1) ? 0 : r_ptr + 1; // Increment read pointer
    end

// Update count
    if (push_enable && !pop_enable) begin
        count <= count + 1; // Increment count on push
    end else if (!push_enable && pop_enable) begin
        count <= count - 1; // Decrement count on pop
    end 
end

// Initialization of simulation
initial begin
    w_ptr = 0;
    r_ptr = 0;
    count = 0;
    dout  = 0; // Initialize output register
end
endmodule
