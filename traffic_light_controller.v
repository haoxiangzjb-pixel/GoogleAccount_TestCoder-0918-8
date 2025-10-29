// Traffic Light Controller using Finite State Machine
// Controls a simple traffic light system with Red, Yellow, Green lights
// States: RED (long), GREEN (medium), YELLOW (short)

module traffic_light_controller (
    input wire clk,           // System clock
    input wire reset,         // Reset signal
    output reg [2:0] lights   // 3-bit output: [2] Red, [1] Yellow, [0] Green
);

// Define states for the traffic light FSM
parameter RED_STATE    = 3'b001;
parameter GREEN_STATE  = 3'b010;
parameter YELLOW_STATE = 3'b100;

// Internal state register
reg [2:0] current_state, next_state;

// Counter to control timing of each state
reg [23:0] counter;  // 24-bit counter for longer timing periods
parameter RED_COUNT    = 24'd50000000;  // Time for red light (about 1 second with 50MHz clock)
parameter GREEN_COUNT  = 24'd30000000;  // Time for green light (about 0.6 seconds)
parameter YELLOW_COUNT = 24'd5000000;   // Time for yellow light (about 0.1 seconds)

// State register - updates state on clock edge
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= RED_STATE;
        counter <= 24'd0;
    end else begin
        current_state <= next_state;
        if (current_state == next_state) begin
            counter <= counter + 1;
        end else begin
            counter <= 24'd0;
        end
    end
end

// Next state logic - determines next state based on current state and timer
always @(*) begin
    case (current_state)
        RED_STATE: begin
            if (counter >= RED_COUNT)
                next_state = GREEN_STATE;
            else
                next_state = RED_STATE;
        end
        
        GREEN_STATE: begin
            if (counter >= GREEN_COUNT)
                next_state = YELLOW_STATE;
            else
                next_state = GREEN_STATE;
        end
        
        YELLOW_STATE: begin
            if (counter >= YELLOW_COUNT)
                next_state = RED_STATE;
            else
                next_state = YELLOW_STATE;
        end
        
        default: next_state = RED_STATE;
    endcase
end

// Output logic - sets the light outputs based on current state
always @(*) begin
    case (current_state)
        RED_STATE:    lights = 3'b100;  // Red light on
        GREEN_STATE:  lights = 3'b001;  // Green light on
        YELLOW_STATE: lights = 3'b010;  // Yellow light on
        default:      lights = 3'b100;  // Default to red
    endcase
end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk, reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Clock generation - 50MHz clock (20ns period)
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #50;
        reset = 0;
        
        // Run for some time to observe the traffic light sequence
        #100000000;  // Run for about 2 seconds
        
        $finish;
    end
    
    // Monitor the outputs
    initial begin
        $monitor("Time: %0t ns, State: %b, Lights (R Y G): %b", $time, uut.current_state, lights);
    end
    
    // Write VCD file for waveform viewing
    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, traffic_light_tb);
    end
endmodule