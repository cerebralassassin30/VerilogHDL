// TESTBENCH

`timescale 1ns/1ps
module d_ff_sync_rst_tb;
  reg D,CLK,RST,SET;
  wire Q;
  initial begin
    
    CLK = 1'b0;
    
  end
  
  initial begin
    $monitor("simtime = %0t, D = %b, CLK = %b, RST = %b, SET = %b, Q = %b", $time,D,CLK,RST,SET,Q);
   // $dumpfile("d_ff_sync_rst.vcd");
   // $dumpvars(0,d_ff_sync_rst_tb);
  end
  
  // CLOCK GENERATION
  
  always #5 CLK = ~CLK;
  
  // DUT INSTANTIATION
  
  d_ff_sync_rst dut(.d(D), .clk(CLK), .rst(RST), .set(SET), .q(Q));
   
  
  // TESTCASES
  
  initial begin
  
  // TESTCASE 1 (APPLYING RESET)

  D = 1'b1; RST = 1'b0; SET = 1'b0; // EXPECTED O/P , Q = 0
  #10
  
  // TESTCASE 2 (RELEASING RESET)
  
  D = 1'b1; RST = 1'b1; SET = 1'b0; // EXPECTED O/P , Q = 1
  #10
  
  // TESTCASE 3 (APPLYING D = 0)
  
  D = 1'b0; RST = 1'b1; SET = 1'b0; // EXPECTED O/P , Q = 0
  #10
  
  // TESTCASE 4 (APPLYING D = 1)
  
  D = 1'b1; RST = 1'b1; SET = 1'b0; // EXPECTED O/P , Q = 1
  #10
  
   // TESTCASE 5 (APPLYING SET)
  
  D = 1'b0; RST = 1'b1; SET = 1'b1; // EXPECTED O/P , Q = 1
  #10
  
  // TESTCASE 6 (APPLYING SET)
  
  D = 1'b1; RST = 1'b1; SET = 1'b1; // EXPECTED O/P , Q = 1
  #10
  
  // TESTCASE 7 (RESET AND SET BOTH ACTIVE)

  D = 1'b1; RST = 1'b0; SET = 1'b1; // EXPECTED OUTPUT, Q = 0
  #10
    
  $finish;
  
  end
  
endmodule
