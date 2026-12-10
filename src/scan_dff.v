// Ex 10 - MUX-based Scan D Flip-Flop
// SE = 0 : normal mode (D captured)   SE = 1 : scan mode (SI captured)
module scan_dff (
    input  wire clk,
    input  wire D,
    input  wire SI,
    input  wire SE,
    output reg  Q
);

wire mux_out;

// 2:1 MUX
assign mux_out = SE ? SI : D;

// D Flip-Flop
always @(posedge clk)
begin
    Q <= mux_out;
end

endmodule
