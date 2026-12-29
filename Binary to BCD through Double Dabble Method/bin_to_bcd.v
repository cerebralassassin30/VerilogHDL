//Binary to BCD Conversion using Double Dabble Method

`timescale 1ns/1ps
module binary_to_bcd (
    input      [7:0]  binary,
    output reg [11:0] bcd
);
    integer i;

    always @(*) begin
        bcd = 12'b0;
        for (i = 7; i >= 0; i = i - 1) begin
          
            // 1. Add 3 to any digit >= 5
          
            if (bcd[3:0]  >= 5) bcd[3:0]  = bcd[3:0]  + 4'd3;
            if (bcd[7:4]  >= 5) bcd[7:4]  = bcd[7:4]  + 4'd3;
            if (bcd[11:8] >= 5) bcd[11:8] = bcd[11:8] + 4'd3;

            // 2. Shift left once and bring in the next bit
            bcd = {bcd[10:0], binary[i]};
        end
    end
endmodule
