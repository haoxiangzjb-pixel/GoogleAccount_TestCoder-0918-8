// D Flip-Flop module
`timescale 1ns/1ps

module dff(
  input clk,
  input reset,
  input d,
  output reg q,
  output q_bar
);

  // Q_bar is just the inverse of Q
  assign q_bar = ~q;

  // D Flip-Flop operation
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Reset Q to 0
    else
      q <= d;  // On positive clock edge, Q takes the value of D
  end

endmodule