// TESTBENCH

`timescale 1ns/1ps
module t_ff_bh_tb;
  reg T,CLK,RST;
  wire Q;
  initial begin
    
    CLK = 1'b0;
    
  end
  
  initial begin
    $monitor("simtime = %0t, T = %b, CLK = %b, RST = %b, Q = %b", $time,T,CLK,RST,Q);
    // $dumpfile("t_ff_bh.vcd");
    // $dumpvars(0,t_ff_bh_tb);
  end
  
  // CLOCK GENERATION
  
  always #5 CLK = ~CLK;
  
  // DUT INSTANTIATION
  
  t_ff_bh dut(.t(T), .clk(CLK), .rst(RST), .q(Q));
   
  
  // TESTCASES
  
  initial begin
  
  // TESTCASE 1 (APPLYING RESET)
    
    @(negedge CLK);

  T = 1'b1; RST = 1'b1;  // EXPECTED O/P , Q = 0
  #10
  
  // TESTCASE 2 (RELEASING RESET)
    
    @(negedge CLK);
  
  T = 1'b1; RST = 1'b0; // EXPECTED O/P , Q = 1
  #10
  
    // TESTCASE 3 (APPLYING T = 0)
    
    @(negedge CLK);
  
  T = 1'b0; RST = 1'b0;  // EXPECTED O/P , Q = 1
  #10
  
    // TESTCASE 4 (APPLYING T = 1)
    
    @(negedge CLK);
  
  T = 1'b1; RST = 1'b0;  // EXPECTED O/P , Q = 0
  #10
 
    // TESTCASE 5 (ASYNCHRONOUS RESET)

  #2;
  RST = 1'b1;  // Q should immediately become 0
  
  #10  
    
  $finish;
  
  end
  
endmodule
