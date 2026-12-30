// N-bit Squarer

`timescale 1ns/1ps
module n_bit_squarer #( parameter N = 8)
  ( 
    
    input [N-1:0]a,
    output reg [2*N-1:0] sq
  );
  
  always @(*) begin
    
    sq = a * a;
  end
endmodule
    
