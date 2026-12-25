
# Block: decoder
Purpose: Convert a 3-bit binary input into an 8-bit one-hot output when enabled.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| en | input | 1 | Enable signal |
| a | input | 3 | Binary address input |
| y | output | 8 | One-hot decoded output |

## Behaviour
R1. When en = 1, exactly one bit of y must be HIGH.
R2. The bit position of y must correspond to the binary value of a.
R3. When en = 0, y must be 8'b00000000.
R4. For a = 0 to 7, y[a] must be 1 when enabled.

## Corner cases
- en = 0 for every possible address.
- a = 000 and a = 111 when en = 1.
- Every possible 3-bit address.

## Assumptions
- Address input is 3 bits wide.
- Output is 8 bits wide.
- Only one output bit is HIGH when enabled.

## How it is tested
- Check all 8 address combinations with en = 1.
- Check all 8 address combinations with en = 0.
- Verify that exactly one output bit is HIGH when enabled.

