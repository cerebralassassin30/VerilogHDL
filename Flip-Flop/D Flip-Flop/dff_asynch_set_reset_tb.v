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
    $dumpfile("dff_asynch_bh.vcd");
    $dumpvars(0,dff_asynch_bh_tb);
  end
  // clock generation
  
  always #5 CLK = ~CLK;
  
  dff_asynch_bh dut(.q(Q), .d(D), .clk(CLK), .rst(RST), .set(SET));
