// VERILOG CODE

`timescale 1ns/1ps

module mux_2x1(y0,s0,i1,i0);
  input i1, i0,s0;
  output y0;
  assign y0 = s0? i1:i0;
endmodule


module mux_3x1 (y,s0,s1,i2, i1,i0);
  input i2,i1, i0, s1,s0;
  output y;
  wire w1;
  mux_2x1 m1(w1,s0,i1,i0);
  mux_2x1 m2(y,s1,i2,w1);
endmodule
