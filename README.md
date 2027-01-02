VLSI Task 03 - Simulate Testbench

1. Project Description

This project simulates a digital controller using Verilog. The testbench checks the controller's output against expected values.

2. Tools Used

- Visual Studio Code
- Icarus Verilog
- GTKWave

3. Project Structure

- "input/" – Original CSV input files.
- "verilog/" – Digital controller Verilog source.
- "testbench/" – Verilog testbench.
- "output/" – Simulation executable and results.
- "evidence/" – Waveform evidence.

4. Input Files

- practice-data.csv
- data-dictionary.csv
- validation-template.csv

5. Simulation Process

The testbench applies 16 practice test cases and additional X/Z input cases. The simulation compares observed outputs with expected outputs.

Note: The testbench uses manually entered test values; it does not directly read the CSV file.

6. Evidence

- "evidence/waveform.vcd" – Simulation waveform.
- "evidence/waveform_screenshot.png" – Waveform screenshot, if saved.
- "output/simulation_results.txt" – Simulation log, if generated.

7. Limitations

Validation is limited to the test cases implemented in the testbench. CSV file reading and separate missing-input validation are not implemented.

8. Conclusion

The project demonstrates digital controller simulation, output checking, and waveform analysis using Verilog tools.
## 9. Simulation Results

- Total test cases: 18
- Passed: 18
- Failed: 0
- Simulation status: Successful