`timescale 1ns/1ps

module tb_FIFO;

// Set up parameters
parameter WL = 4; // Word Length
parameter N  = 4; // Depth

//Testbench Signals

//Inputs as type regs
reg CLK;
reg PUSH;
reg POP;
reg [WL-1:0] din;

//Outputs as type wires
wire [WL-1:0] dout;
wire FULL;
wire EMPTY;

// Instantiate the FIFO module
FIFO #(.WL(WL), .N(N)) fifo_inst (
    .CLK(CLK),
    .PUSH(PUSH),
    .POP(POP),
    .din(din),
    .dout(dout),
    .FULL(FULL),
    .EMPTY(EMPTY)
);

// Clock generation
initial CLK = 0;
always #5 CLK = ~CLK;

// Push task
task push(input [WL-1:0] data); 
begin
@(posedge CLK);
if (!FULL) begin
    din = data;
    PUSH = 1;
    @(posedge CLK);
    PUSH = 0;
end
end
endtask

//Pop task
task pop();
begin
@(posedge CLK);
if (!EMPTY) begin
    POP = 1;
    @(posedge CLK);
    POP = 0;
end
end
endtask

// Initialize inputs and apply test vectors
initial begin

// Initialize inputs
PUSH = 0;
POP  = 0;
din  = 0;
@(posedge CLK);

// Test sequence
push (3);
push (4);
pop ();
push (7);
push (6);
push (2); 
push (1); 
pop ();
pop (); 
pop ();
pop ();
pop ();
$finish;
end
endmodule
