// Traffic Light Controller using Finite State Machine
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South lights: [2] Red, [1] Yellow, [0] Green
    output reg [2:0] ew_light   // East-West lights: [2] Red, [1] Yellow, [0] Green
);

// Define states for the traffic light FSM
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,    // North-South Green, East-West Red
          NS_YELLOW = 3'b010,   // North-South Yellow, East-West Red
          EW_GREEN = 3'b011,    // North-South Red, East-West Green
          EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow

reg [2:0] current_state, next_state;

// Counter for timing control
reg [21:0] counter;  // 22-bit counter for longer timing periods
parameter NS_GREEN_TIME = 22'h100000,  // Time for North-South Green
          NS_YELLOW_TIME = 22'h010000, // Time for North-South Yellow
          EW_GREEN_TIME = 22'h100000,  // Time for East-West Green
          EW_YELLOW_TIME = 22'h010000; // Time for East-West Yellow

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 22'b0;
    end
    else begin
        current_state <= next_state;
        if (next_state != current_state) begin
            counter <= 22'b0;  // Reset counter when changing states
        end
        else begin
            counter <= counter + 1;  // Increment counter in same state
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: next_state = NS_GREEN;
        NS_GREEN: 
            if (counter >= NS_GREEN_TIME - 1)
                next_state = NS_YELLOW;
            else
                next_state = NS_GREEN;
        NS_YELLOW:
            if (counter >= NS_YELLOW_TIME - 1)
                next_state = EW_GREEN;
            else
                next_state = NS_YELLOW;
        EW_GREEN:
            if (counter >= EW_GREEN_TIME - 1)
                next_state = EW_YELLOW;
            else
                next_state = EW_GREEN;
        EW_YELLOW:
            if (counter >= EW_YELLOW_TIME - 1)
                next_state = NS_GREEN;
            else
                next_state = EW_YELLOW;
        default: next_state = IDLE;
    endcase
end

// Output logic - light control
always @(*) begin
    case (current_state)
        NS_GREEN: begin
            ns_light = 3'b001;  // Green ON
            ew_light = 3'b100;  // Red ON
        end
        NS_YELLOW: begin
            ns_light = 3'b010;  // Yellow ON
            ew_light = 3'b100;  // Red ON
        end
        EW_GREEN: begin
            ns_light = 3'b100;  // Red ON
            ew_light = 3'b001;  // Green ON
        end
        EW_YELLOW: begin
            ns_light = 3'b100;  // Red ON
            ew_light = 3'b010;  // Yellow ON
        end
        default: begin  // IDLE state
            ns_light = 3'b100;  // Red ON
            ew_light = 3'b100;  // Red ON
        end
    endcase
end

endmodule

// Testbench for traffic light controller
module traffic_light_tb;
    reg clk, reset;
    wire [2:0] ns_light, ew_light;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    initial begin
        // Initialize signals
        clk = 0;
        reset = 1;
        #100;
        reset = 0;
    end
    
    // Clock generation
    always #5 clk = ~clk;  // 10 time units period
    
endmodule