module counter (input logic clk, rst, output logic [3:0] q);
  always_ff @(posedge clk) q <= rst ? '0 : q + 1;
endmodule