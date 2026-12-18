VLSI Design Internship – Task 01

Specify Logic

1. Project Overview

This project implements and verifies the logic of a simulated digital controller using Verilog HDL.

2. Input and Output Signals

Signal| Description
reset| Active-high reset
enable| Enables the operation
input_a| First input
input_b| Second input
output_y| Output signal

3. Logic Specification

Boolean expression:

"output_y = ~reset & enable & input_a & input_b"

The output becomes HIGH only when reset is LOW and enable, input_a, and input_b are HIGH.

4. Clock and Reset Assumptions

- Reset is assumed to be active HIGH.
- When reset = 1, output_y = 0.
- The supplied dataset does not contain a clock signal.
- Therefore, the specified logic is treated as combinational logic.
- No sequential or clock-dependent behavior is assumed.

5. Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code
- Ubuntu

6. Project Files

- "logic_spec.v" – RTL design.
- "tb_logic_spec.v" – Testbench.
- "tb_logic_spec.vcd" – Simulation waveform.
- "truth_table.csv" – Truth table.
- "validation-template.csv" – Validation results.

7. Validation and Testing

The design is tested using the following cases:

1. Normal input – all 16 binary input combinations are tested.
2. Missing input – unknown (X) input behavior is checked.
3. Constraint violation – additional invalid-state testing is documented separately.

Expected and observed results are recorded in the validation template, along with simulation evidence.

8. Limitations

- The design is based on the supplied synthetic practice dataset.
- The RTL uses 1-bit binary inputs.
- X and Z tests check simulation behavior; they do not replace CSV missing-value or numeric constraint validation.
- No clock-dependent functionality is implemented.

9. Conclusion

The combinational logic was specified using a Boolean expression and implemented in Verilog HDL. Functional simulation and validation cases are used to verify the design.
