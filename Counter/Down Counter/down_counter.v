`timescale 1ns/1ps
module down_counter #(
    parameter N = 4                 // counter width
)(
    input              clk,
    input              rst,         // synchronous reset, active high
    output reg [N-1:0] count
);
    always @(posedge clk) begin
        if (rst)
            count <= {N{1'b1}};     // load maximum value
        else
            count <= count - 1'b1;  // wraps from 0 to 2^N - 1
    end
endmodule
