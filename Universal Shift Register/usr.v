// Verilog Code for N- Bit Universal Shift Register

`timescale 1ns/1ps
module universal_shift_reg #(parameter N = 8)(
  input clk,rst_n,                // asynch active low reset
  input [1:0] sel,               // mode select
  input [N-1:0]p_din,           // parallel data in
  input s_left_din,            // serial left data in
  input s_right_din,          // serial right data in
  output reg [N-1:0]p_dout,  // parallel data out
  output wire s_left_dout,  // serial left data out
  output wire s_right_dout // serial right data out
);
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) 
      p_dout <= {N{1'b0}};
    else begin
      case (sel)
        2'b00 : p_dout <= p_dout;
        2'b01 : p_dout <= {s_right_din, p_dout[N-1:1]}; // Right Shift
        2'b10 : p_dout <= {p_dout[N-2:0],s_left_din}; // Left Shift
        2'b11 : p_dout <= p_din ; // Parallel in- Parallel out
        default : p_dout <= p_dout; // Do Nothing
      endcase
    end
  end
  assign s_left_dout = p_dout[N-1] ;
  assign s_right_dout = p_dout[0];
    endmodule
