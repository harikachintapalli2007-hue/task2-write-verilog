# Digital Controller - Verilog Project

## Aim
Implement a small synthesizable combinational logic controller using the supplied fictional practice table.

## Function
`output_y = (~reset) & enable & input_a & input_b`

The output is 1 only when reset is 0 and enable, input_a, and input_b are all 1. Reset is active-high and has priority by forcing the output low.

## Files
- `input/practice-data.csv` - working copy reconstructed from the 16 CSV records included in the assignment prompt.
- `input/data-dictionary.csv` - field names, examples, and meanings.
- `rtl/digital_controller.v` - synthesizable Verilog source.
- `tb/tb_digital_controller.v` - self-checking testbench; includes normal, unknown/missing, invalid-level, and reset checks.
- `validation/validation-template.csv` - completed validation record.
- `evidence/reference_validation.log` - independent reference-model results; not an HDL simulator transcript.
- `workflow/original-to-output.md` - input-to-output workflow and change record.

## Input fields and assumptions
- `case_id`: text identifier, not a hardware input.
- `reset`, `enable`, `input_a`, `input_b`: one-bit digital signals; valid operating values are 0 or 1.
- `expected_output`: one-bit expected result from the supplied table.
- Reset is active-high and combinationally forces `output_y` low. There is no clock or stored state in this task's truth-table implementation.
- Unknown (`X`) and high-impedance (`Z`) values are used only in the testbench to demonstrate missing/invalid inputs. They are not valid normal operating values.
- No units apply; all signals are Boolean logic levels.

## Tool setup and reproduction
1. Open the folder in Vivado, EDA Playground, or another Verilog simulator.
2. Add `rtl/digital_controller.v` as the design source.
3. Add `tb/tb_digital_controller.v` as the simulation source.
4. Set `tb_digital_controller` as the simulation top and run the simulation.
5. Check the console for `All testbench checks passed.` and inspect `digital_controller.vcd` in a waveform viewer.

Icarus Verilog example commands from the project root:

```sh
iverilog -g2012 -o simv rtl/digital_controller.v tb/tb_digital_controller.v
vvp simv
```

## Validation status
The included CSV records three required test categories and the reference log reports their expected and observed values. The reference log was generated from an independent four-state logic evaluator, not from an HDL simulator. The supplied testbench is ready for actual RTL simulation; run it and retain the simulator transcript/VCD as final HDL evidence.

## Limitations
This design is combinational and implements exactly the provided truth table. It is not a multi-state FSM and has no clock, datapath, timing constraints, or sequential operation. If the intended project is the earlier IDLE/RUN/DONE FSM, its separate clocked specification must be used instead of this CSV truth table.
