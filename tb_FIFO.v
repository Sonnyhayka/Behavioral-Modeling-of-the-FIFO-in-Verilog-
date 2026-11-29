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

reg [WL-1:0] ref_q [0:N-1];
integer ref_head = 0;
integer ref_count = 0;
integer errors = 0;
integer i;

task check_flags();
begin
if (FULL !== (ref_count == N) || EMPTY !== (ref_count == 0)) begin
    $display("FAIL: count=%0d FULL=%b EMPTY=%b", ref_count, FULL, EMPTY);
    errors = errors + 1;
end
end
endtask

// Push task
task push(input [WL-1:0] data); 
begin
@(posedge CLK);
check_flags();
if (!FULL) begin
    din = data;
    PUSH = 1;
    @(posedge CLK);
    PUSH = 0;
    ref_q[(ref_head + ref_count) % N] = data;
    ref_count = ref_count + 1;
end
end
endtask

//Pop task
task pop();
begin
@(posedge CLK);
check_flags();
if (!EMPTY) begin
    POP = 1;
    @(posedge CLK);
    POP = 0;
    #1;
    if (dout !== ref_q[ref_head]) begin
        $display("FAIL: popped %0d, expected %0d", dout, ref_q[ref_head]);
        errors = errors + 1;
    end
    ref_head = (ref_head + 1) % N;
    ref_count = ref_count - 1;
end
end
endtask

task push_pop(input [WL-1:0] data);
begin
@(posedge CLK);
check_flags();
if (!FULL && !EMPTY) begin
    din = data;
    PUSH = 1;
    POP = 1;
    @(posedge CLK);
    PUSH = 0;
    POP = 0;
    #1;
    if (dout !== ref_q[ref_head]) begin
        $display("FAIL: popped %0d, expected %0d", dout, ref_q[ref_head]);
        errors = errors + 1;
    end
    ref_q[(ref_head + ref_count) % N] = data;
    ref_head = (ref_head + 1) % N;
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
for (i = 0; i < 3 * N + 2; i = i + 1) begin
    push (i);
    if (i % 3 == 2) pop ();
end
for (i = 0; i < 2 * N; i = i + 1) push_pop (i + 5);
for (i = 0; i < N + 1; i = i + 1) pop ();
@(posedge CLK);
check_flags();
if (errors != 0) $fatal(1, "tb_FIFO: %0d errors", errors);
$display("tb_FIFO: PASS");
$finish;
end
endmodule
