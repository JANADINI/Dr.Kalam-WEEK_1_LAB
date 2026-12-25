# Block: Adder

Purpose: Performs W-bit addition of a and b inputs with carry_in and produces sum and carry_out.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| a | input | W | First argument |
| b | input | W | Second argument |
| cin | input | 1 | Carry input |
| sum | output | W | Lower W bits of addition |
| cout | output | 1 | Carry output of the MSB Wth bit|

## Behaviour
R1. The adder shall calculate the addition of a, b and cin.
R2. The sum output shall contain the lower W bits of the result.
R3. The cout output shall contain the carry beyond W bits.
R4. The adder shall support any parameter width " W "

## Corner cases
- All-zero inputs.
- All-one inputs.
- Addition resulting in carry-out.
- Minimum supported width W = 1.

## Assumptions
- W is an integer greater than or equal to 1.
- Inputs are unsigned binary values.

## How it is tested
- Tested using the DKSF checker.
- Tested with different operand combinations and carry-in values.
- Tested with parameterized widths.
