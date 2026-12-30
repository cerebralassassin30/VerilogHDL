// TESTBENCH for n_bit_squarer

`timescale 1ns/1ps
module n_bit_squarer_tb;
  parameter N = 8;
  reg [N-1:0] A;
  wire [2*N-1:0] SQ;
  
  initial begin
    $monitor("simtime = %0t, A = %d, SQ = %d", $time, A, SQ);
    $dumpfile("n_bit_squarer.vcd");
    $dumpvars(0, n_bit_squarer_tb);
  end
  
  n_bit_squarer #(.N(N)) dut(.a(A), .sq(SQ));
  
 initial begin
   
   // Testcases

   // Testcase 0
   
    A = 0; // Expected SQ = 0
    #10;

    // Testcase 1
   
    A = 1; // Expected SQ = 1
    #10;

    // Testcase 2
   
    A = 2; // Expected SQ = 4
    #10;

    // Testcase 3
   
    A = 3; // Expected SQ = 9
    #10;

    // Testcase 4
   
    A = 4; // Expected SQ = 16
    #10;

    // Testcase 5
   
    A = 5; // Expected SQ = 25
    #10;

    // Testcase 6
   
    A = 6; // Expected SQ = 36
    #10;

    // Testcase 7
   
    A = 7; // Expected SQ = 49
    #10;

    // Testcase 8
   
    A = 8; // Expected SQ = 64
    #10;

    // Testcase 9
   
    A = 9; // Expected SQ = 81
    #10;

    // Testcase 10
   
    A = 21; // Expected SQ = 441
    #10;

    // Testcase 11
   
    A = 255; // Expected SQ = 65025
    #10;

    $finish;

  end
endmodule
