# 4-Bit-ALU-Simulation
De4-Bit ALU Design and Verification using Verilog HDL

1. Project Overview

This project implements a 4-Bit Arithmetic Logic Unit (ALU) using Verilog HDL.

The ALU performs arithmetic and logical operations based on a 3-bit opcode. A self-checking testbench is developed to verify the functionality of the ALU.

2. Project Objectives

- Design a 4-Bit ALU using Verilog HDL.
- Perform arithmetic and logical operations.
- Develop a self-checking testbench.
- Verify the ALU using exhaustive testing.
- Generate simulation waveforms.
- Check the output using a reference model.

3. ALU Operations

Opcode| Operation
000| Addition
001| Subtraction
010| AND
011| OR
100| XOR
101| Shift Left
110| Shift Right
111| Default Output

4. Inputs and Outputs

Inputs:

- A: 4-bit input
- B: 4-bit input
- Opcode: 3-bit operation selector

Outputs:

- Result: 4-bit output
- Carry: Carry flag
- Zero: Zero flag
- Overflow: Overflow flag

5. Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog Simulator
- EPWave
- GitHub

6. Project Files

- "design.v" – ALU design source code.
- "testbench.sv" – Self-checking testbench.
- "README.md" – Project documentation.
- "Waveform.png.jpeg" – Simulation waveform screenshot.
- "dump.vcd" – Simulation waveform data file (if uploaded).

7. Verification Methodology

A reference model is implemented inside the testbench to calculate the expected outputs.

The testbench checks the ALU outputs against the reference model for every input and opcode combination.

A mismatch counter is used to identify errors.

The simulation displays PASS if all tested cases match the reference model; otherwise, it displays FAIL.

8. Simulation Results

Total Test Cases: 2048

Errors: 0

Final Simulation Status: PASS

All 2048 combinations supported by the current 4-bit inputs and 3-bit opcode were successfully verified.

9. Waveform Analysis

The simulation waveform was generated using EPWave.

The following signals were observed:

- A
- B
- Opcode
- Result
- Carry
- Zero
- Overflow

10. Conclusion

The 4-Bit ALU was successfully designed and simulated using Verilog HDL.

The self-checking testbench verified all 2048 possible input and opcode combinations supported by the current design, with zero mismatches.

This project helped improve my knowledge of digital design, Verilog programming, simulation, and functional verification.

11. Author

Name: Naveen Kumar

Department: Electronics and Communication Engineering (ECE)

Project: 4-Bit ALU Design and Verification using Verilog HDLsign and Verification of 4-Bit ALU using Verilog HDL with Self-Checking Testbench.
