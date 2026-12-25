# Week 1 Reflection

1. The hardest bug this week and how I found it: Understanding carry generation in the adder was challenging because sum and carry require different bit positions. I used checker results to identify the issue and understand intermediate signal width.

2. One system-thinking moment (how my block affects others): Integrating the adder and comparator into the Kalam SoC virtual platform helped me understand how individual hardware blocks work together. Errors in arithmetic or comparison logic can affect processor instruction execution.

3. One Forge Code value I practised, with an example: I practised "Test like lives depend on it" by checking different input combinations and boundary conditions in the tank-level controller. I verified that a faulty sensor disables the pump.

4. One thing I'd do differently: I would understand the specification completely before writing RTL. I would also verify each block immediately after implementation instead of waiting until multiple blocks were completed.

5. Hours spent: live 4 lab 3 reading 1
