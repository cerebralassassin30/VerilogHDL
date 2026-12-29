// parameterized N-bit up counter with a synchronous, active-high reset.

`timescale 1ns/1ps
module up_counter #(parameter N = 4)                       
  (
    input              clk,
    input              rst,         // synchronous reset, active high
    output reg [N-1:0] count
);
    always @(posedge clk) begin
        if (rst)
            count <= {N{1'b0}};
        else
            count <= count + 1'b1;  // wraps to 0 after 2^N - 1
    end
endmodule
