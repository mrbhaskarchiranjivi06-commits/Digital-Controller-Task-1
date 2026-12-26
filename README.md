# Digital-Controller-Task-1
Verilog HDL based digital controller design, logic specification, RTL implementation and functional verification using supplied practice data.
# Digital-Controller-Task-1

## Project Overview
Verilog HDL based digital controller design, logic specification, RTL implementation and functional verification using supplied practice data.

## Objective
To derive and implement a combinational digital controller based on the supplied 16 binary test cases.

## Logic Specification

**Boolean Expression:**

`Y = (~reset) & enable & input_a & input_b`

The output becomes HIGH only when:
- Reset = 0
- Enable = 1
- Input A = 1
- Input B = 1

For all other supplied input combinations, the output remains LOW.

## Project Structure

```text
Digital-Controller-Task-1/
├── 01_Input_Data/
├── 02_Logic_Specification/
├── 03_RTL_Implementation/
├── 04_Testbench/
├── 05_Validation_Evidence/
└── 06_Final_Report/
```

## RTL Implementation
- Language: Verilog HDL
- Design Type: Combinational Logic
- Implementation: Boolean expression using AND and NOT operations.

## Functional Verification
- Total test cases: 16
- Passed: 16
- Failed: 0
- Simulation tool: EDA Playground
- Simulator: Icarus Verilog 12.0

## Limitations
- Only binary input combinations are considered.
- Missing and invalid input behavior is not specified.
- Physical hardware implementation is not included.

## Conclusion
The Verilog implementation successfully produced the expected output for all 16 supplied binary test combinations.

## Author
Bhaskar
