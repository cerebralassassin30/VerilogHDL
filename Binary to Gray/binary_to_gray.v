`timescale 1ns/1ps
module bin_to_gray #(parameter N = 4)(b,g);
  input [N-1:0] bin;
  output [N-1:0] gray;
  genvar i;
  generate 
    for( i = 0; i < N-1; i++) begin
      assign gray[i] = bin[i + 1] ^ bin[i];
    end
  endgenerate
  assign gray [N-1] = bin [N-1];
endmodule
