// VERILOG CODE FOR D FLIP-FLOP WITH SYNCHRONOUS ACTIVE LOW RESET AND ACTIVE HIGH SET
`timescale 1ns/1ps
module d_ff_sync_rst(q,d,clk,rst,set);

  input d,clk,rst,set;
  output reg q;

  always @(posedge clk)
  begin
    if(!rst) // when reset = 0 ( active low reset )
      q <= 1'b0; // Reset the flip-flop to 0
    else if(set) // when set = 1 ( active high set )
      q <= 1'b1; // Set the flip-flop to 1
    else
      q <= d; // Capture the input data on the rising edge of the clock
  end
  endmodule
