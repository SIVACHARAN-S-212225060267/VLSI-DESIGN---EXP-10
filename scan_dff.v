`timescale 1ns/1ps
// Ex 10 - MUX-based Scan D Flip-Flop
//   SE = 0 : functional mode, Q <= D
//   SE = 1 : scan (test) mode, Q <= SI
module scan_dff (
    input      clk,
    input      D,     // functional data input
    input      SI,    // scan data input
    input      SE,    // scan enable
    output reg Q
);
    wire mux_out = SE ? SI : D;      // 2:1 multiplexer in front of the flip-flop

    always @(posedge clk)
        Q <= mux_out;
endmodule
