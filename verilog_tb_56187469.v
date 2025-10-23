// Testbench for D Flip-Flop
module d_flipflop_testbench;
  reg clk;
  reg reset;
  reg d;
  wire q;

  // Instantiate the D Flip-Flop module
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q)
  );

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units
  end

  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    #10;
    reset = 0;  // Release reset
    
    // Apply test vectors
    #10 d = 1;
    #20 d = 0;
    #20 d = 1;
    #20 d = 0;
    
    // End simulation
    #20 $finish;
  end

  // Monitor output
  initial begin
    $monitor("Time = %0t, D = %b, Q = %b", $time, d, q);
  end
endmodule