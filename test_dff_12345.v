// Testbench for D-Flipflop
`timescale 1ns/1ps

module test_dff_12345;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Output
    wire q;
    
    // Instantiate the D-Flipflop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        reset = 0;
        
        // Test different input values
        #15;
        d = 1;
        #10;
        d = 0;
        #10;
        d = 1;
        #10;
        reset = 1;
        #10;
        reset = 0;
        #10;
        d = 1;
        #10;
        d = 0;
        #10;
        
        // Finish simulation
        $finish;
    end
    
    // Monitor signals
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
    end

endmodule