module vending_machine_tb;

    reg clk,rst,i,j;
    wire x,y;

  vending_machine dut (.clk(clk), .rst(rst), .i(i), .j(j), .x(x), .y(y));

   
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
      $dumpfile("vending_machine.vcd");
      $dumpvars(0,vending_machine_tb);
    end
      
  initial begin
    $monitor("time=%0t rst=%b ij=%b%b x=%b y=%b",$time,rst,i,j,x,y);

     
        rst=1;i=0;j=0;
         rst=0;#10;

       
         i=0;j=1;#10;   
         i=0;j=0;#10;   
         i=0;j=1;#10;   
         i=0;j=0;#10;
         i=0;j=1;#10;   
         i=0;j=0;#10;
         i=0;j=1;#10;
         i=0;j=0;#10;
         i=1;j=0;#10;
         i=0;j=0;#10;
         i=1;j=0;#10;
         i=0;j=0;#10;
         i=0;j=1;#10;   
         i=0;j=0;#10;
         i=1;j=0;#10;
         i=0;j=0;#10;
         i=1;j=0;#10;
         i=0;j=0;#10;
         i=1;j=1;#10;
         i=0;j=0;#10;

         $finish;
    end

endmodule
