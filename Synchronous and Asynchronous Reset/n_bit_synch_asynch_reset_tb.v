// TESTBENCH for N- Bit SYNCHRONOUS and ASYNCHRONOUS RESET

`timescale 1ns/1ps

module synch_asynch_rst_tb;
  parameter N = 8;

  reg CLK, RST;
  reg  [N-1:0] D;
  wire [N-1:0] Q_SYNCH, Q_ASYNCH;

  initial begin
    CLK = 1'b0;
  end

  initial begin
    
    $monitor("simtime = %0t, CLK = %b, RST = %b, D = %h, Q_SYNCH = %h, Q_ASYNCH = %h",$time, CLK, RST, D, Q_SYNCH, Q_ASYNCH);
    //$dumpfile("synch_asynch_rst.vcd");
    //$dumpvars(0, synch_asynch_rst_tb);
    
  end

  // clock generation
  
  always #5 CLK = ~CLK;

  synch_asynch_rst #(.N(N)) dut (.clk(CLK), .rst(RST), .d(D), .q_synch(Q_SYNCH), .q_asynch(Q_ASYNCH));

  initial begin
    
    // Test Case 1: Apply reset
    
    RST = 1'b1; D = 8'hA5;
    
    repeat (2) @(negedge CLK); // EXPECTED OUTPUT: Q_SYNCH = 00, Q_ASYNCH = 00

    // Test Case 2: Release reset and load A5
    
    RST = 1'b0;
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: Q_SYNCH = a5, Q_ASYNCH = a5

    // Test Case 3: Load new data
    
    D = 8'h3C;
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: Q_SYNCH = 3c, Q_ASYNCH = 3c

    // Test Case 4: Apply reset while clock is low
    
    #2;
    
    RST = 1'b1;
    
    #1; // EXPECTED OUTPUT: Q_SYNCH = 3c, Q_ASYNCH = 00
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: Q_SYNCH = 00, Q_ASYNCH = 00

    // Test Case 5: Release reset and load F0
    
    RST = 1'b0; D = 8'hF0;
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: Q_SYNCH = f0, Q_ASYNCH = f0

    // Test Case 6: Short reset pulse between clock edges
    
    #1;
    
    RST = 1'b1;
    
    #2;
    
    RST = 1'b0;
    
    #1; // EXPECTED OUTPUT: Q_SYNCH = f0 (pulse missed), Q_ASYNCH = 00
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: Q_SYNCH = f0, Q_ASYNCH = f0

    // Test Case 7: Load FF
    
    D = 8'hFF;
    
    repeat (1) @(negedge CLK); // EXPECTED OUTPUT: Q_SYNCH = ff, Q_ASYNCH = ff

    // End simulation
    
    #2;
    
    $finish;
    
  end
endmodule
