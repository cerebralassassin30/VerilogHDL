// BEHAVIOURAL CODE FOR POSITVE EDGE TRIGGERED D- FLIP FLOP USING ASYNCHRONOUS ACTIVE LOW RESET AND ACTIVE HIGH SET
`timescale 1ns / 1ps
module dff_asynch_bh(q,d,clk,rst,set);
  input d,clk,rst,set;
  output reg q;
  always @ (negedge rst or posedge clk or posedge set) begin
  if (!rst)
    q <= 1'b0;
  else if (set)
    q <= 1'b1;
  else 
    q <= d;
  end
endmodule
