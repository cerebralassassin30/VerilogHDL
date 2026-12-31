// TESTBENCH for 1X2 DEMUX using if-else statement


module demux_1x2_bhmdl_tb;
  reg EN,D,S;
  wire [1:0]Y;
  
  initial begin
    
    $monitor ("simtime = %0t, EN = %b, D = %b, S = %b, Y = %b", $time,EN,D,S,Y);
   // $dumpfile("demux_1x2_bhmdl.vcd");
   // $dumpvars(0,demux_1x2_bhmdl_tb);
    
  end
  
  demux_1x2_bhmdl dut(.en(EN), .d(D), .s(S), .y(Y));
  
  // TESTCASES
  
  initial begin
     // TESTCASE 1 
    
     EN = 1'b0; D = 1'b0; S = 1'b0; // as the enable input is 0, the DEMUX is disabled; therefore, the input data (D) and select line (S) are ignored. Hence, EXPECTED OUTPUT Y = 2'b00
    
    // TESTCASE 2
    
    #10   EN = 1'b0; D = 1'b0; S = 1'b1; // as the enable input is 0, the DEMUX is disabled; therefore, the input data (D) and select line (S) are ignored. Hence, EXPECTED OUTPUT Y = 2'b00
    
    // TESTCASE 3
    
    #10   EN = 1'b0; D = 1'b1; S = 1'b0; // as the enable input is 0, the DEMUX is disabled; therefore, the input data (D) and select line (S) are ignored. Hence, EXPECTED OUTPUT Y = 2'b00
    
    // TESTCASE 4
    
    #10  EN = 1'b0; D = 1'b1; S = 1'b1; // as the enable input is 0, the DEMUX is disabled; therefore, the input data (D) and select line (S) are ignored. Hence, EXPECTED OUTPUT Y = 2'b00
    
    // TESTCASE 5
    
    #10  EN = 1'b1; D = 1'b0; S = 1'b0; // as the enable input is 1, it means that the DEMUX is enabled, but the input data is 0. Therefore, the selected output also receives 0. Hence, EXPECTED OUTPUT Y = 2'b00
    
    // TESTCASE 6
    
    #10   EN = 1'b1; D = 1'b0; S = 1'b1;// as the enable input is 1, it means that the DEMUX is enabled, but the input data is 0. Therefore, the selected output also receives 0. Hence, EXPECTED OUTPUT Y = 2'b00
    
    // TESTCASE 7
    
    #10   EN = 1'b1; D = 1'b1; S = 1'b0; // As the enable input is 1, the DEMUX is enabled, and the input data (D) is 1. Therefore, the routing of the input data depends on the select line. Since S = 0, the input data is routed to output Y[0]. Hence, EXPECTED OUTPUT Y = 2'b01.
    
    // TESTCASE 8
    
    #10  EN = 1'b1; D = 1'b1; S = 1'b1; // As the enable input is 1, the DEMUX is enabled, and the input data (D) is 1. Therefore, the routing of the input data depends on the select line. Since S = 1, the input data is routed to output Y[1]. Hence, EXPECTED OUTPUT Y = 2'b10.
    
    #10 $finish;
    
  end
endmodule
