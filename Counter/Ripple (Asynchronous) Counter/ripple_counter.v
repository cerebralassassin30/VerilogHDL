`timescale 1ns/1ps

// Negative edge triggered JK flip-flop
module jk_ff (
    input      j,
    input      k,
    input      clk,
    input      rst,     // asynchronous reset, active high
    output reg q
);
    always @(negedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else begin
            case ({j, k})
                2'b00: q <= q;      // hold
                2'b01: q <= 1'b0;   // reset
                2'b10: q <= 1'b1;   // set
                2'b11: q <= ~q;     // toggle
            endcase
        end
    end
endmodule

// N-bit asynchronous (ripple) up counter
module async_counter #(parameter N = 4)
  (
    input          clk,
    input          rst,
    output [N-1:0] count
);
    genvar i;

    // First stage uses the external clock
    jk_ff ff0 (.j(1'b1), .k(1'b1), .clk(clk), .rst(rst), .q(count[0]));

    // Each later stage is clocked by the previous output
    generate
        for (i = 1; i < N; i = i + 1) begin : stage
            jk_ff ff (.j(1'b1), .k(1'b1), .clk(count[i-1]), .rst(rst), .q(count[i]));
        end
    endgenerate
endmodule
