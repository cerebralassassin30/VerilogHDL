// VERILOG CODE FOR T FLIP-FLOP USING BEHAVIOURAL MODELLING TECHNIQUE WITH ASYNCHRONOUS ACTIVE-HIGH RESET
module t_ff_bh (t, clk, rst, q);
input t, clk, rst;
output reg q;
always @(posedge clk or posedge rst) begin
  if (rst)
    q <= 1'b0;
  else
    q <= (t ? ~q : q);  // T flip-flop logic: toggle q if t is high, else retain q
end
endmodule
