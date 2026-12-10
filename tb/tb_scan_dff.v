// Ex 10 - Testbench for the MUX-based Scan D Flip-Flop
`timescale 1ns/1ps
module tb_scan_dff;

reg  clk;
reg  D;
reg  SI;
reg  SE;
wire Q;

scan_dff uut (
    .clk(clk),
    .D(D),
    .SI(SI),
    .SE(SE),
    .Q(Q)
);

// Clock generation (10 ns period)
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $monitor("Time=%0t CLK=%b SE=%b D=%b SI=%b Q=%b",
             $time, clk, SE, D, SI, Q);

    // Functional mode
    SE = 0; D = 0; SI = 1;
    #10;
    D = 1;
    #10;

    // Scan mode
    SE = 1; SI = 0;
    #10;
    SI = 1;
    #10;
    SI = 0;
    #10;

    // Return to functional mode
    SE = 0; D = 0;
    #10;

    $finish;
end

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_scan_dff);
end

endmodule
