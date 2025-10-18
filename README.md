# Traffic Light Controller

This Verilog module implements a traffic light controller using a finite state machine (FSM).

## Features
- Controls red, yellow, and green lights in a standard traffic light sequence
- Uses a clock divider to control timing between state transitions
- Includes a testbench for simulation

## States
- **RED**: Red light is on (binary 100)
- **GREEN**: Green light is on (binary 001) 
- **YELLOW**: Yellow light is on (binary 010)

## State Transitions
The FSM follows this sequence: RED → GREEN → YELLOW → RED (repeats)

## Timing
- Each state lasts approximately 50 clock cycles (in simulation)
- In the actual implementation, COUNT_MAX can be adjusted for real-world timing
- For a 25MHz clock, COUNT_MAX of 25,000,000 provides approximately 1 second per state

## File Structure
- `traffic_light_fsm.v`: Main module and testbench

## Simulation
To simulate the design:
```bash
iverilog -o traffic_light_sim traffic_light_fsm.v
vvp traffic_light_sim
```

## Hardware Implementation
The design can be synthesized for FPGA or ASIC implementation by adjusting the COUNT_MAX parameter to match the target clock frequency and desired timing.