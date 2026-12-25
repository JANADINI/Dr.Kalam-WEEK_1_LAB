# Debug log - Week 1

## Bug 1: Full adder output logic missing

Date: 2026-12-25
Block: fa_n
Found by: Verilator checker and lint
Symptom: FAIL fa_n a=0 b=0 cin=1: cout=0 sum=0
Hypothesis: I suspected NAND gate connections were incomplete or incorrect.
Root cause: The required NAND2 gate network was not implemented, leaving both outputs undriven.
Fix: The full adder requires a properly connected NAND2 gate network to generate sum and carry outputs.
Proof: The checker currently reports zero NAND2 gates and functional failures. Verification remains pending until implementation.
Lesson: Every output must have a valid driver through correctly connected hardware logic.

## Bug 2: Two-input multiplexer logic missing

Date: 2026-12-25
Block: mux2_n
Found by: Verilator checker and lint
Symptom: FAIL mux2_n d0=0 d1=1 s=1: y=0
Hypothesis: I suspected the selection signal was not connected properly to the data inputs.
Root cause: The NAND2-based multiplexer implementation was missing, so the output was not driven correctly.
Fix: The multiplexer requires four correctly connected NAND2 gates to implement the selection logic.
Proof: The checker currently reports zero NAND2 gates and an incorrect output. Verification remains pending until implementation.
Lesson: A multiplexer must select the correct input according to its selection signal.
