# VLSI-DESIGN---EXP-10

# Ex No: 10 - Design and Simulation of a Scan D Flip-Flop Using  Using Verilog

## Aim
The aim is to design and simulate a **Scan D Flip-Flop** using **Verilog HDL** and verify its functionality using **Synopsys VCS** for simulation.

---

## Tools Required
### Synopsys EDA Tools
- **Synopsys VCS (for Verilog HDL compilation and simulation)** 
### Hardware Requirements
- Minimum **4GB RAM** and a **multi-core processor**

---
## Circuit Diagram of MUX-based Scan DFF

<img width="565" height="228" alt="image" src="https://github.com/user-attachments/assets/39eeb711-569a-433a-8eb7-1c726660de3e" />



## Procedure

### 1. Writing Verilog Code:
- Create a new Verilog module for a MUX-based Scan D Flip-Flop (Scan DFF).
- Implement a 2:1 multiplexer at the input of a D flip-flop.
- Define input ports (clk, D, SI, SE) and output port (Q).
- Use the scan enable (SE) signal to select between functional data (D) and scan input (SI).
- When SE = 0, select the functional input (D) for normal flip-flop operation.
- When SE = 1, select the scan input (SI) for scan testing.
- Implement the flip-flop operation on every active (positive) clock edge.
- Connect the multiplexer output to the D input of the flip-flop to complete the MUX-based Scan DFF design.

### 2. Simulation Procedure Using Synopsys VCS:

1. Launch the Linux terminal and navigate to the working project directory.
2. Create a Verilog HDL design file and write the required module code.
3. Create a Verilog testbench to provide input stimuli and verify the functionality of the design.
4. Compile the Verilog design and testbench using the Synopsys VCS simulator.
5. Check for compilation errors and rectify them, if any.
6. Execute the generated simulation executable to perform the simulation.
7. Observe the simulation results in the terminal using appropriate system tasks such as $display and $monitor.
8. Generate waveform data using $dumpfile and $dumpvars, if required and supported by the simulation setup.
9. Verify the simulated outputs against the expected results.

---

## Verilog Code for MUX-based Scan DFF
```verilog

module scan_dff (
    input wire clk,
    input wire D,
    input wire SI,
    input wire SE,
    output reg Q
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
## Verilog Testbench Code for MUX-based Scan DFF
```verilog
module tb_scan_dff;

reg clk;
reg D;
reg SI;
reg SE;
wire Q;

scan_dff uut (
    .clk(clk),
    .D(D),
    .SI(SI),
    .SE(SE),
    .Q(Q)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin

    $monitor("Time=%0t CLK=%b SE=%b D=%b SI=%b Q=%b",
             $time, clk, SE, D, SI, Q);

    // Functional mode
    SE = 0;
    D = 0;
    SI = 1;
    #10;

    D = 1;
    #10;

    // Scan mode
    SE = 1;
    SI = 0;
    #10;

    SI = 1;
    #10;

    SI = 0;
    #10;

    // Return to functional mode
    SE = 0;
    D = 0;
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

<img width="497" height="178" alt="image" src="https://github.com/user-attachments/assets/17249ec2-ec6b-46f5-8c66-c79f58327f4e" />



## Simulation Results

### Simulation Waveforms

//Attach the simulatation waveform here


## Results
Successfully designed the 3 bit LFSR using Verilog HDL.
Simulated the design using Synopsys VCS and verified the output.
Observed correct addition functionality for all test cases.

