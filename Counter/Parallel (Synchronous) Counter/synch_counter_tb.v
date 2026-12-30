// TESTBENCH

`timescale 1ns/1ps

module sync_counter_tb;
  parameter N = 4;

  reg CLK, RST;
  wire [N-1:0] COUNT;

  initial begin
    
    CLK = 1'b0;
    
  end

  initial begin
    
    $monitor("simtime = %0t, CLK = %b, RST = %b, COUNT = %0d", $time, CLK, RST, COUNT);
    //$dumpfile("sync_counter_tb.vcd");
    //$dumpvars(0, sync_counter_tb);
    
  end

  // clock generation
  
  always #5 CLK = ~CLK;

  sync_counter #(.N(N)) dut (.clk(CLK), .rst(RST), .count(COUNT));

  initial begin
    
    // Test Case 1: Apply reset (held across one falling edge)
    
    RST = 1'b1;
    
    repeat (2) @(posedge CLK); // EXPECTED OUTPUT: COUNT = 0

    // Test Case 2: Release reset, one clock cycle
    
    RST = 1'b0;
    
    repeat (1) @(posedge CLK); // EXPECTED OUTPUT: COUNT = 1

    
    // Test Case 3: Count for 4 more clock cycles
    
    repeat (4) @(posedge CLK); // EXPECTED OUTPUT: COUNT = 5

    // Test Case 4: Count up to the maximum value
    
    repeat (10) @(posedge CLK); // EXPECTED OUTPUT: COUNT = 15

    // Test Case 5: One more clock cycle (overflow)
    
    repeat (1) @(posedge CLK); // EXPECTED OUTPUT: COUNT = 0

    // Test Case 6: Continue counting
    
    repeat (3) @(posedge CLK); // EXPECTED OUTPUT: COUNT = 3

    // Test Case 7: Apply reset between clock edges
    
    #2;
    
    RST = 1'b1;
    
    #1;
    
    // EXPECTED OUTPUT: COUNT = 0 (asynchronous reset)
    
    repeat (1) @(posedge CLK); // EXPECTED OUTPUT: COUNT = 0

    // Test Case 8: Release reset and count again
    
    RST = 1'b0;
    
    repeat (2) @(posedge CLK); // EXPECTED OUTPUT: COUNT = 2

    // End simulation
    
    #2;
    
    $finish;
    
  end
endmodule
