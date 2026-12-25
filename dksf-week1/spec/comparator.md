# Block: Comparator

Purpose: Compares two W-bit operands and indicates whether a is less than, equal to or greater than b.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| a | input | W | First argument |
| b | input | W | Second argument |
| is_signed | input | 1 | Selects signed or unsigned comparison |
| lt | output | 1 | Indicates a is less than b |
| eq | output | 1 | Indicates a is equal to b |
| gt | output | 1 | Indicates a is greater than b |

## Behaviour
R1. When is_signed = 0, operands shall be compared as unsigned values.
R2. When is_signed = 1, operands shall be compared as two's complement signed values.
R3. The eq output shall be 1 when a equals b.
R4. The lt output shall be 1 when a is less than b.
R5. The gt output shall be 1 when a is greater than b.
R6. Exactly one of lt, eq and gt shall be 1 for every valid input combination.

## Corner cases
- Both operands equal to zero.
- Both operands equal.
- Maximum unsigned value.
- Minimum signed value.
- Negative and positive operand comparisons.
- Signed and unsigned comparison producing different results.

## Assumptions
- W is an integer greater than or equal to 1.
- Signed operands use two's complement representation.
- is_signed = 0 selects unsigned comparison.
- is_signed = 1 selects signed comparison.

## How it is tested
- Tested using the DKSF checker.
- Tested with signed($signed) and unsigned($unsigned) comparisons.
- Tested with equal, less-than and greater-than cases.
