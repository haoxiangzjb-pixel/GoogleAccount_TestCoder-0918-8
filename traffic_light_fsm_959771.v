// Traffic Light Controller using Finite State Machine
// States: Red, Red+Yellow, Green, Yellow
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light, // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light  // East-West lights: [2]Red, [1]Yellow, [0]Green
);

// Define states
parameter RED        = 3'b000;
parameter RED_YELLOW = 3'b001;
parameter GREEN      = 3'b010;
parameter YELLOW     = 3'b011;

// State register
reg [2:0] current_state, next_state;

// Timer for state duration
reg [23:0] timer;  // 24-bit timer for longer delays
parameter T_RED        = 24'd5000000;  // 5 seconds at 1MHz clock
parameter T_RED_YELLOW = 24'd1000000;  // 1 second 
parameter T_GREEN      = 24'd5000000;  // 5 seconds
parameter T_YELLOW     = 24'd2000000;  // 2 seconds

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= RED;
        timer <= 24'd0;
    end
    else begin
        if (timer == 24'hFFFFFF) begin  // Timer overflow, move to next state
            current_state <= next_state;
            timer <= 24'd0;
        end
        else begin
            timer <= timer + 24'd1;
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        RED:        next_state = GREEN;
        RED_YELLOW: next_state = RED;
        GREEN:      next_state = YELLOW;
        YELLOW:     next_state = RED_YELLOW;
        default:    next_state = RED;
    endcase
end

// Output logic - set traffic light states based on current state
always @(*) begin
    case (current_state)
        RED: begin
            // NS Red, EW Red
            ns_light = 3'b100;  // Red only
            ew_light = 3'b100;  // Red only
        end
        RED_YELLOW: begin
            // NS Red, EW Red+Yellow
            ns_light = 3'b100;   // Red only
            ew_light = 3'b110;   // Red and Yellow
        end
        GREEN: begin
            // NS Green, EW Red
            ns_light = 3'b001;   // Green only
            ew_light = 3'b100;   // Red only
        end
        YELLOW: begin
            // NS Yellow, EW Red
            ns_light = 3'b010;   // Yellow only
            ew_light = 3'b100;   // Red only
        end
        default: begin
            ns_light = 3'b100;   // Default to Red
            ew_light = 3'b100;   // Default to Red
        end
    endcase
end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_controller;
    reg clk, reset;
    wire [2:0] ns_light, ew_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 100MHz clock (5ns period)
    end
    
    // Stimulus
    initial begin
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for some time to observe state transitions
        #100000000;  // Run for 100ms
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS Lights: %b (R=%b, Y=%b, G=%b) | EW Lights: %b (R=%b, Y=%b, G=%b)", 
                 $time, 
                 ns_light, ns_light[2], ns_light[1], ns_light[0],
                 ew_light, ew_light[2], ew_light[1], ew_light[0]);
    end
    
endmodule