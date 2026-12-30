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

// N-bit synchronous up counter
module sync_counter #(parameter N = 4)
  
  (
    input          clk,
    input          rst,
    output [N-1:0] count
);
    wire [N-1:0] t;     // toggle control for each stage
    genvar i;

    assign t[0] = 1'b1; // bit 0 toggles on every clock

    generate
        for (i = 1; i < N; i = i + 1) begin : toggle_logic
            assign t[i] = t[i-1] & count[i-1];
        end

        for (i = 0; i < N; i = i + 1) begin : stage
            jk_ff ff (.j(t[i]), .k(t[i]), .clk(clk), .rst(rst), .q(count[i]));
        end
    endgenerate
endmodule
