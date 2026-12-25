
# Block: mux4
Purpose: Select one of four W-bit input data buses based on a 2-bit select signal.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| d0 | input | W | First data input |
| d1 | input | W | Second data input |
| d2 | input | W | Third data input |
| d3 | input | W | Fourth data input |
| sel | input | 2 | Select signal |
| y | output | W | Selected output data |

## Behaviour
R1. When sel = 2'b00, y must equal d0.
R2. When sel = 2'b01, y must equal d1.
R3. When sel = 2'b10, y must equal d2.
R4. When sel = 2'b11, y must equal d3.
R5. The output width must be W bits.

## Corner cases
- All data inputs are zero.
- All data inputs are one.
- Different data values on all four inputs.
- Test every possible select combination.

## Assumptions
- W must be greater than or equal to 1.
- Select signal is 2 bits wide.
- All data inputs have the same width.

## How it is tested
- Test all four select combinations.
- Verify that the output matches the selected input.
- Test with different data patterns and parameter widths.

