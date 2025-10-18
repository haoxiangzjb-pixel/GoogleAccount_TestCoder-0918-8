// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with Red, Yellow, and Green lights

module traffic_light_fsm (
    input clk,           // System clock
    input reset,         // System reset
    output reg [2:0] lights  // 3-bit output: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light FSM
    parameter RED    = 3'b001;
    parameter YELLOW = 3'b010;
    parameter GREEN  = 3'b100;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Clock divider to slow down the state transitions
    reg [24:0] counter;  // 25-bit counter for longer delays
    parameter COUNT_MAX = 25'd50;  // Reduced for simulation (50 clock cycles)
    
    // Counter to control state transitions
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 24'b0;
        end else begin
            if (counter < COUNT_MAX) begin
                counter <= counter + 1'b1;
            end else begin
                counter <= 24'b0;
            end
        end
    end
    
    // State register - updates state on clock edge when counter reaches max
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED;
        end else if (counter == COUNT_MAX) begin  // Transition when counter reaches max
            current_state <= next_state;
        end
    end
    
    // Next state logic - determines the next state based on current state
    always @(*) begin
        case (current_state)
            RED:     next_state = GREEN;
            GREEN:   next_state = YELLOW;
            YELLOW:  next_state = RED;
            default: next_state = RED;
        endcase
    end
    
    // Output logic - determines which light is on based on current state
    always @(*) begin
        case (current_state)
            RED:     lights = 3'b100;  // Red light on (bit 2)
            YELLOW:  lights = 3'b010;  // Yellow light on (bit 1)
            GREEN:   lights = 3'b001;  // Green light on (bit 0)
            default: lights = 3'b100;  // Default to red
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 20 time units period
    end
    
    // Initialize and run test
    initial begin
        $display("Time, Lights (R Y G)");
        $monitor("%0t, %b", $time, lights);
        
        reset = 1;
        #50;
        reset = 0;
        
        // Run for several cycles to observe state transitions
        #2000;
        $finish;
    end
endmodule