VLSI Design Internship – Task 02

Digital Controller Using Verilog HDL

1. Project Overview

This project implements a basic digital controller using Verilog HDL. The design uses reset, enable, input A and input B signals to generate the output.

2. Tools Used

- Visual Studio Code
- Icarus Verilog
- GTKWave
- Windows operating system

3. Input Data

The project uses the supplied synthetic CSV files:

- practice-data.csv
- data-dictionary.csv
- validation-template.csv

The practice dataset contains 16 records.

4. Verilog Logic

The controller implements the following Boolean expression:

"output_y = (~reset) & enable & input_a & input_b"

The output is HIGH only when reset is LOW and all other input signals are HIGH.

5. Simulation

The Verilog source code was compiled and simulated using Icarus Verilog.

The testbench was used to check all 16 binary input records.

Simulation result: 16 passed and 0 failed.

6. Validation

Validation results are recorded in "output/validation_results.csv".

The normal input cases were checked using simulation. Unknown and high-impedance input cases are separately documented and must be verified with their corresponding simulation evidence before final submission.

7. Project Files

- "input/" – Original CSV files.
- "verilog/" – Verilog controller source.
- "testbench/" – Simulation testbench.
- "output/" – Validation results.
- "evidence/" – Simulation and waveform screenshots.
- "README.md" – Project documentation.

8. Conclusion

A basic digital controller was implemented and simulated using Verilog HDL. The project demonstrates combinational logic design, testbench development, simulation and waveform analysis.

Note: This project uses synthetic practice data for learning purposes.