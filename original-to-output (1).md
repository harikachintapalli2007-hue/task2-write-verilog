# Original-to-output workflow

1. **Original input source:** The assignment message contained the full 16-row practice-data table, field dictionary, and validation-template headings. No separate CSV attachments were present in the conversation or Library when checked.
2. **Working copies:** Reconstructed the supplied rows without changing case IDs or binary values into `input/practice-data.csv` and documented the fields in `input/data-dictionary.csv`.
3. **Logic derivation:** Inspected all 16 combinations. Only T08 has expected_output=1; this corresponds to reset=0, enable=1, input_a=1, input_b=1. Therefore the Boolean function is `(~reset) & enable & input_a & input_b`.
4. **Implementation:** Wrote the combinational RTL in `rtl/digital_controller.v`.
5. **Verification:** Added a self-checking Verilog testbench. Filled the validation CSV using independent reference-model checks. The reference evidence is clearly distinguished from an actual HDL simulator run.
6. **Output:** README, RTL, testbench, working input copies, validation CSV, and reference evidence are included in this project folder.

## Change record
- Original input values and field names: preserved.
- New synthetic test stimuli: `enable=X` for missing/unknown input and `input_a=Z` for an invalid logic level; both are explicitly labeled in the testbench.
- No personal information, credentials, or production data are included.
