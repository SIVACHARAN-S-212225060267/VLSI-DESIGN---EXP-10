# Ex No: 10 - Design and Simulation of a Scan D Flip-Flop Using Verilog

**Name:** Sivacharan S  |  **Register No.:** 212225060267  |  **Course:** 19EC410 - VLSI Design

## Aim
To design and simulate a **Scan D Flip-Flop** using **Verilog HDL** and verify its functionality using **Synopsys VCS**.

## Tools Required
### Synopsys EDA Tools
- **Synopsys VCS** (for Verilog HDL compilation and simulation)

### Computer System
- Minimum **4GB RAM** and a **multi-core processor**

## Circuit Diagram of MUX-based Scan DFF
<img width="565" height="228" alt="MUX-based scan DFF" src="https://github.com/user-attachments/assets/39eeb711-569a-433a-8eb7-1c726660de3e" />

## Procedure
### 1. Writing Verilog Code
- Create a new Verilog module for a MUX-based Scan D Flip-Flop (Scan DFF).
- Implement a 2:1 multiplexer at the input of a D flip-flop.
- Define input ports (clk, D, SI, SE) and output port (Q).
- Use the scan enable (SE) signal to select between functional data (D) and scan input (SI).
- When SE = 0, select the functional input (D) for normal flip-flop operation.
- When SE = 1, select the scan input (SI) for scan testing.
- Implement the flip-flop operation on every active (positive) clock edge.
- Connect the multiplexer output to the D input of the flip-flop to complete the MUX-based Scan DFF design.

### Simulation Procedure Using Synopsys VCS
1. Launch the Linux terminal and navigate to the working project directory.
2. Create a Verilog HDL design file and write the required module code.
3. Create a Verilog testbench to provide input stimuli and verify the functionality of the design.
4. Compile the Verilog design and testbench using the Synopsys VCS simulator:
   `vcs -full64 -debug_access+all <design>.v <testbench>.v`
5. Check for compilation errors and rectify them, if any.
6. Execute the generated simulation executable: `./simv`
7. Observe the simulation results in the terminal using system tasks such as `$display` and `$monitor`.
8. Generate waveform data using `$dumpfile` and `$dumpvars`, and view `wave.vcd` in a waveform viewer.
9. Verify the simulated outputs against the expected results.

## Verilog Code for MUX-based Scan DFF  ([`src/scan_dff.v`](src/scan_dff.v))
```verilog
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
```

## Verilog Testbench Code for MUX-based Scan DFF  ([`tb/tb_scan_dff.v`](tb/tb_scan_dff.v))
```verilog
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
```

## Truth Table for MUX-based Scan DFF
<img width="497" height="178" alt="Scan DFF truth table" src="https://github.com/user-attachments/assets/17249ec2-ec6b-46f5-8c66-c79f58327f4e" />

| CLK | SE | D | SI | Q (next) | Mode |
|:---:|:---:|:---:|:---:|:---:|:---|
| ↑ | 0 | 0 | X | 0 | Functional |
| ↑ | 0 | 1 | X | 1 | Functional |
| ↑ | 1 | X | 0 | 0 | Scan |
| ↑ | 1 | X | 1 | 1 | Scan |
| 0 / 1 | X | X | X | Q | Hold |

## Simulation Results
### Terminal Output ([`sim/simulation_output.txt`](sim/simulation_output.txt))
```
Time=0 CLK=0 SE=0 D=0 SI=1 Q=x
Time=5000 CLK=1 SE=0 D=0 SI=1 Q=0
Time=10000 CLK=0 SE=0 D=1 SI=1 Q=0
Time=15000 CLK=1 SE=0 D=1 SI=1 Q=1
Time=20000 CLK=0 SE=1 D=1 SI=0 Q=1
Time=25000 CLK=1 SE=1 D=1 SI=0 Q=0
Time=30000 CLK=0 SE=1 D=1 SI=1 Q=0
Time=35000 CLK=1 SE=1 D=1 SI=1 Q=1
Time=40000 CLK=0 SE=1 D=1 SI=0 Q=1
Time=45000 CLK=1 SE=1 D=1 SI=0 Q=0
Time=50000 CLK=0 SE=0 D=0 SI=0 Q=0
Time=55000 CLK=1 SE=0 D=0 SI=0 Q=0
$finish called from file "tb_scan_dff.v" at time 60 ns
```
### Simulation Waveform
![Scan DFF waveform](waveform.svg)

## Repository Structure
```
.
├── README.md
├── src/            Verilog design
├── tb/             Verilog testbench
├── sim/            simulation terminal output
├── waveform.svg    simulated waveform
```

## Results
1. Successfully designed the MUX-based Scan D Flip-Flop using Verilog HDL.
2. Simulated the design using Synopsys VCS and verified the output.
3. With SE = 0 the flip-flop captured the functional input D, and with SE = 1 it captured the scan input SI on every rising clock edge, as expected.
