// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D Flip-Flop module
  // Note: This assumes the DFF module is named 'dff' with inputs clk, reset, d and outputs q, q_bar
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles
    #20;
    
    // Release reset
    reset = 0;
    #10;
    
    // Test different input combinations
    d = 1; #20;
    d = 0; #20;
    d = 1; #20;
    d = 0; #20;
    
    // Test reset functionality
    reset = 1; #15;
    reset = 0; #10;
    
    // More tests
    d = 1; #20;
    d = 0; #20;
    
    // End simulation
    #50;
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b RESET: %b D: %b | Q: %b Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule