// TESTBENCH

`timescale 1ns/1ps

module down_counter_tb;
  parameter N = 4;

  reg CLK, RST;
  wire [N-1:0] COUNT;

  initial begin
    CLK = 1'b0;
  end

  initial begin
    $monitor("simtime = %0t, CLK = %b, RST = %b, COUNT = %0d", $time, CLK, RST, COUNT);
    //$dumpfile("down_counter_tb.vcd");
    //$dumpvars(0, down_counter_tb);
  end

  // clock generation
  
  always #5 CLK = ~CLK;

  down_counter #(.N(N)) dut (.clk(CLK), .rst(RST), .count(COUNT));

  initial begin
    
    // Test Case 1: Apply reset
    
    RST = 1'b1;
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 15

    // Test Case 2: Release reset, one clock cycle
    
    RST = 1'b0;
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 14

    // Test Case 3: Count for 4 more clock cycles
    
    repeat (4) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 10

    // Test Case 4: Count down to the minimum value
    
    repeat (10) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 0

    // Test Case 5: One more clock cycle (underflow)
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 15 (wraps around)

    // Test Case 6: Continue counting
    
    repeat (3) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 12

    // Test Case 7: Apply reset while clock is low
    
    #2;
    RST = 1'b1;
    #1;
    
    // EXPECTED OUTPUT: COUNT = 12 (synchronous reset waits for rising edge)
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 15

    // Test Case 8: Release reset and count again
    
    RST = 1'b0;
    
    repeat (2) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 13

    // End simulation
    
    #2;
    
    $finish;
    
  end
  
endmodule
