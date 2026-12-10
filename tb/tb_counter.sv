module tb_counter;
  logic clk = 0, rst = 1; logic [3:0] q;
  counter dut(.*);
  always #5 clk = ~clk;
  initial begin
    $dumpfile("sim/counter.vcd"); $dumpvars(0, tb_counter);
    #12 rst = 0; #100;
    $display("q = %0d (expect 10)", q); $finish;
  end
endmodule