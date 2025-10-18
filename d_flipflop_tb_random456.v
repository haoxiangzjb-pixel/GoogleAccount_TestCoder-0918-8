// Testbench for D Flip-Flop
module d_flipflop_tb;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit clock period
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        reset = 0;
        
        // Test different input values
        #10 d = 1;     // Set D to 1
        #10 d = 0;     // Set D to 0
        #10 d = 1;     // Set D to 1
        #10 d = 0;     // Set D to 0
        
        // Test reset
        #10 reset = 1; // Apply reset
        #10;
        reset = 0;     // Remove reset
        #10 d = 1;     // Set D to 1 after reset
        
        // Finish simulation
        #20 $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", 
                 $time, reset, d, q, q_bar);
    end

endmodule