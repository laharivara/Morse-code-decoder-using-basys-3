# Morse-code-decoder-using-basys-3
 Built during a VLSI Design &amp; FPGA internship, a small project meant to understand the different stages of the FPGA workflow.

Morse Code Decoder — FPGA (Basys 3)

Verilog-based Morse code decoder implemented on the Basys 3 (Artix-7) FPGA, built during a VLSI Design & FPGA internship. A small project meant to understand the different stages of the FPGA workflow — design, simulation, constraints, synthesis, and implementation.

A switch sets dot/dash, buttons enter/decode/clear the sequence, and the decoded letter (A–Z) shows on the 7-segment display. Buttons are debounced in hardware.

Files


morse_decoder.v — main design,
tb_morse_decoder.v — testbench,
morse_decoder.xdc — pin constraints.


Tools

Vivado, Verilog, Basys 3 (Artix-7)

To Run

Create a Vivado project → add the .v and .xdc files → synthesize → implement → generate bitstream → program the board.
