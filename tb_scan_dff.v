`timescale 1ns/1ps
module tb_scan_dff;
    reg  clk, D, SI, SE;
    wire Q;
    reg  q_model;
    integer errors;

    scan_dff uut (.clk(clk), .D(D), .SI(SI), .SE(SE), .Q(Q));

    initial clk = 0;
    always #5 clk = ~clk;                          // 10 ns clock, rising edges at 5, 15, 25 ...

    // reference model : captures the selected input on every rising edge
    always @(posedge clk) q_model <= SE ? SI : D;

    // compare just before the next rising edge
    always @(negedge clk) begin
        #4;
        if (Q !== q_model) begin
            errors = errors + 1;
            $display("ERROR at %0t : Q=%b expected %b", $time, Q, q_model);
        end
    end

    initial begin
        errors = 0;
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_scan_dff);
        $timeformat(-9, 0, " ns", 6);
        $monitor("Time=%t CLK=%b SE=%b D=%b SI=%b Q=%b", $time, clk, SE, D, SI, Q);

        // functional mode
        SE = 0; D = 0; SI = 1; #10;
        D = 1;  #10;
        // scan mode : Q must follow SI, D is ignored
        SE = 1; SI = 0; D = 1; #10;
        SI = 1; D = 0; #10;
        SI = 0; D = 1; #10;
        // back to functional mode
        SE = 0; D = 0; #10;
        D = 1; SI = 0; #10;
        #10;
        $display("\nScan DFF check (functional mode follows D, scan mode follows SI) : %s", (errors == 0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
