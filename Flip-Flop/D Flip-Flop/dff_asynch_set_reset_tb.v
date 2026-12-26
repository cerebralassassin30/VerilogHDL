// TESTBENCH

`timescale 1ns/1ps

module dff_asynch_bh_tb;
  reg D,CLK,RST,SET;
  wire Q;
  
  initial begin 
    CLK = 1'b0;
  end
  initial begin
    $monitor("simtime = %0t, D = %b, CLK = %b, RST = %b, SET = %b, Q = %b", $time,D,CLK,RST,SET,Q);
    //$dumpfile("dff_asynch_bh.vcd");
    //$dumpvars(0,dff_asynch_bh_tb);
  end
  // clock generation
  
  always #5 CLK = ~CLK;
  
  dff_asynch_bh dut(.q(Q), .d(D), .clk(CLK), .rst(RST), .set(SET));
initial begin
// Test Case 1: Apply asynchronous reset
D = 1'b0; RST = 1'b0; SET = 1'b0;
#10;
// EXPECTED OUTPUT: Q = 0

// Test Case 2: Release reset and apply D = 0
D = 1'b0; RST = 1'b1; SET = 1'b0;
#10;
// EXPECTED OUTPUT: Q = 0

// Test Case 3: Apply D = 1
D = 1'b1;
#10;
// EXPECTED OUTPUT: Q = 1

// Test Case 4: Apply D = 0
D = 1'b0;
#10;
// EXPECTED OUTPUT: Q = 0

// Test Case 5: Apply asynchronous set
D = 1'b0; RST = 1'b1; SET = 1'b1;
#10;
// EXPECTED OUTPUT: Q = 1

// Test Case 6: Release set
SET = 1'b0;
#10;
// EXPECTED OUTPUT: Q = 1 (holds previous value until next rising edge)

// Test Case 7: Apply asynchronous reset while clock is low
#2;
RST = 1'b0;
#3;
// EXPECTED OUTPUT: Q = 0 (reset acts independently of clock)

// Test Case 8: Release reset and apply D = 1
RST = 1'b1; D = 1'b1;
#10;
// EXPECTED OUTPUT: Q = 1

// End simulation
#5;
$finish;
  end
endmodule

