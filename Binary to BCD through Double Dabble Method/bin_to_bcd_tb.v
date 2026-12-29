// Testbench for binary to BCD conversion
`timescale 1ns/1ps
module binary_to_bcd_tb;
    reg [7:0] BINARY;
    wire [11:0] BCD;

initial begin
  $monitor("time=%0t  Binary=%0d  BCD=%b%b%b", $time, BINARY, BCD[11:8], BCD[7:4], BCD[3:0]);
  
    $dumpfile("binary_to_bcd_tb.vcd");
  
    $dumpvars(0, binary_to_bcd_tb);
end
    // Instantiate the binary_to_bcd module

    binary_to_bcd dut (.binary(BINARY), .bcd(BCD));

    initial begin
        // Test cases

        // Test case 1: Binary = 0; Expected BCD = 0000 0000 0000

        BINARY = 8'd0; #10;

        // Test case 2: Binary = 1; Expected BCD = 0000 0000 0001

        BINARY = 8'd1; #10;

        // Test case 3: Binary = 9; Expected BCD = 0000 0000 1001

        BINARY = 8'd9; #10;

        // Test case 4: Binary = 10; Expected BCD = 0000 0001 0010

        BINARY = 8'd10; #10;

        // Test case 5: Binary = 15; Expected BCD = 0000 0001 0101

        BINARY = 8'd15; #10;

        // Test case 6: Binary = 99; Expected BCD = 0000 0100 1001

        BINARY = 8'd99; #10;

        // Test case 7: Binary = 100; Expected BCD = 0000 0101 0000

        BINARY = 8'd100; #10;

        // Test case 8: Binary = 255; Expected BCD = 0001 0101 1111

        BINARY = 8'd255; #10;
        
        $finish;
    end
endmodule
