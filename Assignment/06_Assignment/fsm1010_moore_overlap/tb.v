module fsm1010_tb;
  reg clk, rst, din;
  wire out;

  fsm1010 dut(
    .clk(clk),
    .rst(rst),
    .din(din),
    .out(out)
  );

  initial begin
    $dumpfile("fsm1010.vcd");
    $dumpvars(0,fsm1010_tb);
  end

  initial clk=0;
  always #5 clk=~clk;

  initial begin
    $monitor("time=%0t clk=%b rst=%b din=%b out=%b", $time, clk, rst, din, out);
  end

  initial begin
    rst=1;din=0;#10;
    rst=0;din=1;#10;
    rst=0;din=0;#10;
    rst=0;din=1;#10;
    rst=0;din=0;#10;   
    rst=0;din=1;#10;
    rst=0;din=0;#10;   
    rst=0;din=0;#10;
    rst=0;din=1;#10;
    rst=0;din=0;#10;
    rst=0;din=1;#10;
    rst=0;din=0;#10;   
    $finish;
  end
endmodule
