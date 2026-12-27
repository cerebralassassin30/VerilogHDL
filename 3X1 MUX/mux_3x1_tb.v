// TESTBENCH

`timescale 1ns/1ps
module mux_3x1_tb;
  reg S0,S1,I2,I1,I0;
  wire Y;
  initial begin
    $monitor("simtime = %0t, S0 = %b, S1 = %b, I2 = %b, I1 = %b, I0 = %b, Y = %b", $time, S0,S1,I2,I1,I0,Y);
  end
  
  mux_3x1 dut(.s0(S0), .s1(S1), .i2(I2), .i1(I1), .i0(I0), .y(Y));
  
  initial begin
    
    I2 = 1'b0; I1 = 1'b0; I0 = 1'b0; S1 = 1'b0; S0 = 1'b0;
    
    // TESTCASES
    
    // TESTCASE 1
    
    #10 I2 = 1'b1; I1 = 1'b1; I0 = 1'b0; S1 = 1'b0; S0 = 1'b0; // EXPECTED O/P, Y = I0 = 0
    
    // TESTCASE 2
    
    #10 
    I2 = 1'b0; I1 = 1'b1; I0 = 1'b0; S1 = 1'b0; S0 = 1'b1;// EXPECTED O/P, Y = I1 = 1
    
    // TESTCASE 3
    
    #10 
    I2 = 1'b1; I1 = 1'b0; I0 = 1'b0; S1 = 1'b1; S0 = 1'b0;// EXPECTED O/P, Y = I2 = 1
    
    // TESTCASE 4 
    
    
    #10
    I2 = 1'b0; I1 = 1'b1; I0 = 1'b1; S1 = 1'b1; S0 = 1'b1; // EXPECTED O/P, Y = I2 = 0
    
    $finish;
  end
endmodule
