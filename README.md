Syndrome_Calculator

I’ve been working on a Syndrome Calculator (used in error detection and correction, such as Hamming codes), and I decided to build the entire system completely from discrete transistors — no ICs, no logic chips, just raw Boolean logic on breadboards.

The circuit computes the syndrome bits based on 4 data bits and 3 parity bits and can be used to detect and locate single-bit errors. Every logic gate used in this project (XOR, NAND, XNOR, NOT) is built from individual BJTs and resistors.

It’s messy.
It’s huge.
But it actually works.

Currently, the syndrome bits are displayed using an LED bar on the top board, and a green LED indicates power status.

Logic Architecture

=>The attached logic schematics consist of:
 9 XOR gates to generate the 3-bit syndrome, which identifies the erroneous bit in binary
 A 7-NAND-gate decoder that converts the syndrome into a one-hot signal pointing to the exact faulty bit
 XNOR gates that act as:

  an inverter for the incorrect bit, and
  a buffer for all correct bits

 Overall, the system takes 7 bits as input (4 data bits + 3 parity bits) and performs single-bit error detection and correction.

=>Verilog / RTL Implementation

In addition to the discrete-transistor hardware, the same syndrome calculator is also implemented in Verilog RTL using a modular and synthesizable design.
The RTL follows the same logical structure as the physical build
Includes XOR-based syndrome generation, NAND-based decoding, and XOR/XNOR correction
Verified using Icarus Verilog and Surfer
Waveforms show fluctuating input data and the corrected output, validating single-bit error correction

The Verilog source code, testbench, and simulation waveforms are available in the
verilog-implementation/ directory.

=>Project Highlights

Complete discrete-transistor ECC hardware
No logic ICs or prebuilt gates
Verilog RTL version validated through simulation
Physical and RTL implementations cross-verify each other
Deep dive into ECC at both hardware and abstraction levels

Images
Physical Implementation
<img width="640" height="1065" alt="Physical build" src="https://github.com/user-attachments/assets/f337636f-e301-48db-b702-8d6625ccad4b" />
Logic Schematic / Verification
<img width="1080" height="607" alt="Logic schematic" src="https://github.com/user-attachments/assets/2e6c718b-2e74-40cc-b8a3-c34777b31b25" />
Waveform
<img width="953" height="1154" alt="syndrome wave 2" src="https://github.com/user-attachments/assets/f90d9465-d94c-48dc-b546-a592f84dc150" />

Why This Project

Building the same ECC logic at both the transistor level and the RTL level helped me bridge the gap between theory, real hardware complexity, and HDL abstraction, and gain a much deeper understanding of how error-correcting codes actually work.
