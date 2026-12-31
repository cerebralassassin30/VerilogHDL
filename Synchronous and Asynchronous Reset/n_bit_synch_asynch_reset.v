// N- Bit Synchronous and Asynchronous Reset

`timescale 1ns/1ps

module synch_asynch_rst #(parameter N = 8)
  ( 
    input clk,
    input rst,
    input [N-1:0]d,
    output reg [N-1:0] q_synch,
    output reg [N-1:0] q_asynch
  );
  
  // for SYNCHRONOUS RESET 
  
  always @(posedge clk) begin
    if (rst)
      q_synch <= {N{1'b0}};
    else 
      q_synch <= d;
  end
  
  // for ASYNCHRONOUS RESET
  
  always @( posedge clk or posedge rst) begin
    if (rst) 
      q_asynch <= {N{1'b0}};
    else 
      q_asynch <= d;
  end
  
endmodule
