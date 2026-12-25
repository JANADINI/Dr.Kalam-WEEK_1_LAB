
# Block: tank_level
Purpose: Monitor water-tank level and control the LED indicator, pump and sensor fault output.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| level | input | 4 | Water level value from 0 to 15 |
| sensor_ok | input | 1 | Indicates whether the sensor is working |
| state | output | enum | Current tank state |
| led | output | 4 | LED water-level indication |
| pump_on | output | 1 | Pump control signal |
| fault | output | 1 | Sensor fault indication |

## Behaviour
R1. When sensor_ok = 0, fault must be 1.
R2. When sensor_ok = 0, pump_on must be 0.
R3. When sensor_ok = 0, led must be 4'b1010.
R4. When sensor_ok = 0, state must be EMPTY.
R5. When sensor_ok = 1 and level is between 0 and 2, state must be EMPTY.
R6. When sensor_ok = 1 and level is between 3 and 6, state must be LOW.
R7. When sensor_ok = 1 and level is between 7 and 11, state must be HALF.
R8. When sensor_ok = 1 and level is between 12 and 15, state must be FULL.
R9. EMPTY state must produce led = 4'b0001.
R10. LOW state must produce led = 4'b0011.
R11. HALF state must produce led = 4'b0111.
R12. FULL state must produce led = 4'b1111.
R13. pump_on must be 1 only when sensor_ok = 1 and state = EMPTY.
R14. When sensor_ok = 1, fault must be 0.

## Corner cases
- Minimum level: 0.
- Maximum level: 15.
- Boundary levels: 2, 3, 6, 7, 11 and 12.
- Sensor failure at different tank levels.

## Assumptions
- Level input is an unsigned 4-bit value.
- Valid level range is 0 to 15.
- Sensor failure condition has priority over normal level classification.

## How it is tested
- Test all 16 possible level values with sensor_ok = 1.
- Test sensor_ok = 0 at different level values.
- Verify state, LED, pump_on and fault outputs.
