DIGITAL CONTROLLER - VERILOG HDL

1. DESIGN FUNCTION
The supplied practice data indicates that the output is 1 only when:
  reset = 0
  enable = 1
  input_a = 1
  input_b = 1

Boolean expression:
  y = NOT reset AND enable AND input_a AND input_b

2. FILES
- digital_controller.v: synthesizable Verilog design module.
- tb_digital_controller.v: testbench for behavioral simulation.
- truth_table.csv: expected result for all 16 binary combinations.
- vivado_instructions.txt: steps to run the project in Vivado.

3. CLOCK AND RESET ASSUMPTIONS
The supplied CSV does not define clock or reset timing. This implementation assumes:
- y is a registered output updated on the rising edge of clk.
- reset is active-high and synchronous.
- At a rising edge with reset=1, y becomes 0.
- Otherwise, y becomes enable AND input_a AND input_b.
- The testbench clock period is 10 ns for simulation convenience only.

4. VALIDATION
The testbench checks:
- Synchronous reset.
- All 16 combinations of the four binary inputs.
- That the registered output holds between rising edges.

Expected simulator message: ALL TESTS PASSED.

5. LIMITATIONS
The Verilog hardware module accepts digital 0/1 signals. It does not perform CSV-style checks for blank text fields or the numeric value 2. Those input-data checks belong in a software/data-validation layer. This is a simulation-based educational implementation, not physical board testing or timing closure.
