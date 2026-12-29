`timescale 1ns/1ps
module up_down_counter #(parameter N = 4)  // counter width
(
    input              clk,
    input              rst,         // synchronous reset, active high
    input              up_down,     // 1 = up, 0 = down
    output reg [N-1:0] count
);
    always @(posedge clk) begin
        if (rst)
            count <= {N{1'b0}};
        else if (up_down)
            count <= count + 1'b1;  // count up
        else
            count <= count - 1'b1;  // count down
    end
endmodule
