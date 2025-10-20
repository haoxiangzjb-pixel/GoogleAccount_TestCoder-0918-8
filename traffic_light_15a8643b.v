// Traffic Light Controller using Finite State Machine
// Designed for a simple intersection with two directions: North-South and East-West

module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,    // North-South light: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] ew_light     // East-West light: [2]=Red, [1]=Yellow, [0]=Green
);

    // Define states for the traffic light
    typedef enum logic [2:0] {
        NS_GREEN  = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN  = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW = 3'b011,  // North-South Red, East-West Yellow
        ALL_RED   = 3'b100   // All Red (safety state)
    } state_t;
    
    state_t current_state, next_state;
    
    // Timer for controlling duration of each state
    reg [23:0] counter;  // 24-bit counter for timing
    parameter NS_GREEN_TIME = 24'd5000000;  // 5 seconds at 10MHz clock
    parameter NS_YELLOW_TIME = 24'd2000000; // 2 seconds at 10MHz clock
    parameter EW_GREEN_TIME = 24'd5000000;  // 5 seconds at 10MHz clock
    parameter EW_YELLOW_TIME = 24'd2000000; // 2 seconds at 10MHz clock
    parameter ALL_RED_TIME = 24'd500000;    // 0.5 seconds at 10MHz clock
    
    // State register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end else begin
            if (counter >= NS_GREEN_TIME && current_state == NS_GREEN) begin
                current_state <= NS_YELLOW;
                counter <= 24'd0;
            end
            else if (counter >= NS_YELLOW_TIME && current_state == NS_YELLOW) begin
                current_state <= EW_GREEN;
                counter <= 24'd0;
            end
            else if (counter >= EW_GREEN_TIME && current_state == EW_GREEN) begin
                current_state <= EW_YELLOW;
                counter <= 24'd0;
            end
            else if (counter >= EW_YELLOW_TIME && current_state == EW_YELLOW) begin
                current_state <= NS_GREEN;
                counter <= 24'd0;
            end
            else begin
                counter <= counter + 1;
            end
        end
    end
    
    // Output logic - determine next state based on current state
    always_comb begin
        case (current_state)
            NS_GREEN:  next_state = NS_YELLOW;
            NS_YELLOW: next_state = EW_GREEN;
            EW_GREEN:  next_state = EW_YELLOW;
            EW_YELLOW: next_state = NS_GREEN;
            default:   next_state = NS_GREEN;
        endcase
    end
    
    // Light outputs based on current state
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            ns_light <= 3'b100;  // North-South: Red
            ew_light <= 3'b100;  // East-West: Red
        end else begin
            case (current_state)
                NS_GREEN: begin
                    ns_light <= 3'b001;  // North-South: Green
                    ew_light <= 3'b100;  // East-West: Red
                end
                NS_YELLOW: begin
                    ns_light <= 3'b010;  // North-South: Yellow
                    ew_light <= 3'b100;  // East-West: Red
                end
                EW_GREEN: begin
                    ns_light <= 3'b100;  // North-South: Red
                    ew_light <= 3'b001;  // East-West: Green
                end
                EW_YELLOW: begin
                    ns_light <= 3'b100;  // North-South: Red
                    ew_light <= 3'b010;  // East-West: Yellow
                end
                default: begin
                    ns_light <= 3'b100;  // North-South: Red
                    ew_light <= 3'b100;  // East-West: Red
                end
            endcase
        end
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period = 100MHz, but will slow down for simulation
    end
    
    // Initialize and run simulation
    initial begin
        $display("Time, NS_Light, EW_Light");
        $monitor("%0t, NS=%b, EW=%b", $time, ns_light, ew_light);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a few cycles
        #100000000;  // Run for a long time to see multiple cycles
        $finish;
    end

endmodule