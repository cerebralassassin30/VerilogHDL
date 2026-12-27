// Self-checking testbench for universal_shift_reg
`timescale 1ns/1ps
module universal_shift_reg_tb;
  parameter N = 8;

  reg          CLK, RST_N;
  reg  [1:0]   SEL;
  reg  [N-1:0] P_DIN;
  reg          S_LEFT_DIN, S_RIGHT_DIN;
  wire [N-1:0] P_DOUT;
  wire         S_LEFT_DOUT, S_RIGHT_DOUT;

  reg  [N-1:0] EXPECTED;   // reference model
  integer      ERRORS, CHECKS, I;

  initial begin
    $monitor("simtime = %0t, CLK = %b, RST_N = %b, SEL = %b, P_DIN = %b, S_LEFT_DIN = %b, S_RIGHT_DIN = %b, P_DOUT = %b, S_LEFT_DOUT = %b, S_RIGHT_DOUT = %b",$time, CLK, RST_N, SEL, P_DIN, S_LEFT_DIN, S_RIGHT_DIN,P_DOUT, S_LEFT_DOUT, S_RIGHT_DOUT);
    
    $dumpfile("universal_shift_reg.vcd");
    
    $dumpvars(0, universal_shift_reg_tb);
  end

  universal_shift_reg #(.N(N)) DUT (
    .clk(CLK), .rst_n(RST_N), .sel(SEL), .p_din(P_DIN),
    .s_left_din(S_LEFT_DIN), .s_right_din(S_RIGHT_DIN),
    .p_dout(P_DOUT),
    .s_left_dout(S_LEFT_DOUT), .s_right_dout(S_RIGHT_DOUT)
  );

  
  initial CLK = 1'b0;
  always #5 CLK = ~CLK;    // 10 ns period
  
 task check;
    input [8*16-1:0] NAME;
    begin
      CHECKS = CHECKS + 1;
      if (P_DOUT !== EXPECTED || S_LEFT_DOUT !== EXPECTED[N-1] ||
          S_RIGHT_DOUT !== EXPECTED[0]) begin
        ERRORS = ERRORS + 1;
        $display("FAIL %0s t=%0t P_DOUT=%b EXP=%b SL=%b SR=%b",
                 NAME, $time, P_DOUT, EXPECTED, S_LEFT_DOUT, S_RIGHT_DOUT);
      end
    end
  endtask
  
   // Drive on the falling edge, check just after the rising edge
  task step;
    input [1:0]      MODE;
    input [N-1:0]    DATA;
    input            SL, SR;
    input [8*16-1:0] NAME;
    begin
      @(negedge CLK);
      SEL = MODE; P_DIN = DATA; S_LEFT_DIN = SL; S_RIGHT_DIN = SR;
      case (MODE)
        2'b01: EXPECTED = (EXPECTED >> 1) | ({{(N-1){1'b0}}, SR} << (N-1));
        2'b10: EXPECTED = (EXPECTED << 1) | {{(N-1){1'b0}}, SL};
        2'b11: EXPECTED = DATA;
        default: ;           // hold
      endcase
      @(posedge CLK); #1;
      check(NAME);
    end
  endtask
  initial begin
    
    ERRORS = 0; CHECKS = 0;
    SEL = 2'b00; P_DIN = {N{1'b0}};
    S_LEFT_DIN = 0; S_RIGHT_DIN = 0;

    // Power-on reset
    RST_N = 0; EXPECTED = {N{1'b0}};
    #2 check("power-on reset");
    @(negedge CLK) RST_N = 1;

    // Parallel load and hold
    step(2'b11, 8'hA5, 0, 0, "load");
    step(2'b00, 8'hFF, 1, 1, "hold");

    // Shift left until the loaded word is gone
    for (I = 0; I < N; I = I + 1)
      step(2'b10, 8'h00, I[0], ~I[0], "shift left");

    // Shift right
    step(2'b11, 8'h3C, 0, 0, "load");
    for (I = 0; I < N; I = I + 1)
      step(2'b01, 8'h00, ~I[1], I[1], "shift right");

    // Asynchronous reset between clock edges
    step(2'b11, 8'hFF, 0, 0, "load");
    @(negedge CLK); #2;
    RST_N = 0; EXPECTED = {N{1'b0}};
    #1 check("async reset");

    // Reset overrides a load at the clock edge
    SEL = 2'b11; P_DIN = {N{1'b1}};
    @(posedge CLK); #1 check("reset priority");
    @(negedge CLK); SEL = 2'b00; RST_N = 1;

    // Random stimulus
    for (I = 0; I < 200; I = I + 1)
      step($random, $random, $random, $random, "random");

    $display("%0d checks, %0d errors", CHECKS, ERRORS);
    if (ERRORS == 0) $display("TEST PASSED");
    else             $display("TEST FAILED");
    $finish;
  end
endmodule
