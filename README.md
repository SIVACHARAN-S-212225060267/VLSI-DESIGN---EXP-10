# VLSI-DESIGN-EXP-10

# Ex No: 10 - Design and Simulation of a Scan D Flip-Flop Using Verilog

**Name:** Sivacharan S &nbsp;|&nbsp; **Reg. No:** 212225060267 &nbsp;|&nbsp; **Course:** VLSI Design Laboratory (B.E. ECE, Saveetha Engineering College)

## Aim
To design and simulate a **MUX-based Scan D Flip-Flop** using Verilog HDL and verify its functionality using Synopsys VCS.

## Tools Required
### Synopsys EDA Tools
- **Synopsys VCS** – Verilog HDL compilation and simulation.
### Hardware Requirements
- Minimum **4 GB RAM** and a multi-core processor.
### Cross-check used for the results in this repository
- Icarus Verilog 12 (`iverilog -g2012`, `vvp`) – the same code compiles with VCS without changes.

## Design
A 2:1 multiplexer is placed in front of a positive-edge D flip-flop. The scan-enable input SE selects the data path: SE = 0 → functional data D, SE = 1 → scan input SI.

## Truth table
| SE | D | SI | Q (after rising CLK) |
|---|---|---|---|
| 0 | 0 | X | 0 |
| 0 | 1 | X | 1 |
| 1 | X | 0 | 0 |
| 1 | X | 1 | 1 |

## Simulation Procedure (Synopsys VCS)
1. Open a Linux terminal and go to the project directory.
2. Create the design file and the testbench file.
3. Compile: `vcs -full64 -sverilog scan_dff.v tb_scan_dff.v -o simv`
4. Run: `./simv` and observe the results printed by `$display` / `$monitor`.
5. Waveforms are written to `wave.vcd` (`$dumpfile` / `$dumpvars`); open them with DVE / Verdi (or GTKWave).
6. Cross-check command used here: `iverilog -g2012 -o sim scan_dff.v tb_scan_dff.v && vvp sim`

## Verilog Code
### `scan_dff.v`
```verilog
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
```

### `tb_scan_dff.v`
```verilog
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
```

## Debugging notes (changes compared with the lab-manual code)
- Testbench now contains a reference model and compares Q with it on every clock, so the result is checked automatically.
- Scan-mode vectors also drive D with the opposite value of SI to prove that D is ignored when SE = 1.
- Corrected the Results section (it described a 3-bit LFSR / addition in the original).

## Circuit Diagram and Truth Table

### Circuit Diagram of MUX-based Scan DFF
<img width="565" height="228" alt="Scan DFF Circuit" src="https://github.com/user-attachments/assets/39eeb711-569a-433a-8eb7-1c726660de3e" />

### Truth Table
<img width="497" height="178" alt="Truth Table" src="https://github.com/user-attachments/assets/17249ec2-ec6b-46f5-8c66-c79f58327f4e" />

## Simulation Output
```
VCD info: dumpfile wave.vcd opened for output.
Time=  0 ns CLK=0 SE=0 D=0 SI=1 Q=x
Time=  5 ns CLK=1 SE=0 D=0 SI=1 Q=0
Time= 10 ns CLK=0 SE=0 D=1 SI=1 Q=0
Time= 15 ns CLK=1 SE=0 D=1 SI=1 Q=1
Time= 20 ns CLK=0 SE=1 D=1 SI=0 Q=1
Time= 25 ns CLK=1 SE=1 D=1 SI=0 Q=0
Time= 30 ns CLK=0 SE=1 D=0 SI=1 Q=0
Time= 35 ns CLK=1 SE=1 D=0 SI=1 Q=1
Time= 40 ns CLK=0 SE=1 D=1 SI=0 Q=1
Time= 45 ns CLK=1 SE=1 D=1 SI=0 Q=0
Time= 50 ns CLK=0 SE=0 D=0 SI=0 Q=0
Time= 55 ns CLK=1 SE=0 D=0 SI=0 Q=0
Time= 60 ns CLK=0 SE=0 D=1 SI=0 Q=0
Time= 65 ns CLK=1 SE=0 D=1 SI=0 Q=1
Time= 70 ns CLK=0 SE=0 D=1 SI=0 Q=1
Time= 75 ns CLK=1 SE=0 D=1 SI=0 Q=1

Scan DFF check (functional mode follows D, scan mode follows SI) : PASS
tb_scan_dff.v:44: $finish called at 80000 (1ps)
Time= 80 ns CLK=0 SE=0 D=1 SI=0 Q=1
```

## Simulation Waveform

### Simulated waveform
![Simulated waveform](images/waveform.png)

*Generated from the simulation data in this repository (`wave.vcd`, Icarus Verilog).*

`wave.vcd` is included in this repository (open with DVE / Verdi / GTKWave).

## Results
1. Designed a MUX-based scan D flip-flop in Verilog HDL.
2. Q follows D in functional mode (SE = 0) and SI in scan mode (SE = 1); the self-check reports PASS.
