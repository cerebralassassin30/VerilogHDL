// TESTBENCH

`timescale 1ns/1ps

module up_down_counter_tb;
  parameter N = 4;

  reg CLK, RST, UP_DOWN;
  wire [N-1:0] COUNT;

  initial begin
    CLK = 1'b0;
  end

  initial begin
    $monitor("simtime = %0t, CLK = %b, RST = %b, UP_DOWN = %b, COUNT = %0d", $time, CLK, RST, UP_DOWN, COUNT);
    
    //$dumpfile("up_down_counter_tb.vcd");
    //$dumpvars(0, up_down_counter_tb);
    
  end

  // clock generation
  
  always #5 CLK = ~CLK;

  up_down_counter #(.N(N)) dut (.clk(CLK), .rst(RST), .up_down(UP_DOWN), .count(COUNT));

  initial begin
    
    // Test Case 1: Apply reset
    
    RST = 1'b1; UP_DOWN = 1'b1;
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 0
    

    // Test Case 2: Count up for 5 cycles
    
    RST = 1'b0;
    
    repeat (5) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 5

    // Test Case 3: Count down for 3 cycles
    
    UP_DOWN = 1'b0;
    
    repeat (3) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 2

    // Test Case 4: Count down past zero (underflow)
    
    repeat (3) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 15

    // Test Case 5: Count up past maximum (overflow)
    
    UP_DOWN = 1'b1;
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 0

    // Test Case 6: Continue counting up
    
    repeat (6) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 6

    // Test Case 7: Apply reset while clock is low
    
    #2;
    RST = 1'b1;
    
    #1; // EXPECTED OUTPUT: COUNT = 6 (synchronous reset waits for rising edge)
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: COUNT = 0

    // Test Case 8: Release reset and count down
    
    RST = 1'b0; UP_DOWN = 1'b0;
    
    repeat (2) @(negedge CLK);// EXPECTED OUTPUT: COUNT = 14

    // End simulation
    
    #2;
    
    $finish;
    
  end
endmodule
