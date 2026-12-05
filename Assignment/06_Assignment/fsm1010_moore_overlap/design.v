module fsm1010(
  input clk,rst,din,
  output reg out
);
  
  reg[2:0] state,next_state;
  parameter [2:0]s0=3'b000;
  parameter [2:0]s1=3'b001;
  parameter [2:0]s2=3'b010;
  parameter [2:0]s3=3'b011;
  parameter [2:0]s4=3'b100;
  
  always @(posedge clk)begin
    if(rst)
      state<=s0;
    else 
      state<=next_state;
  end
  
  always @(*)begin
    case(state)
      s0:next_state=din?s1:s0;
      s1:next_state=din?s1:s2;
      s2:next_state=din?s3:s0;
      s3:next_state=din?s1:s4;
      s4:next_state=din?s3:s0;
      default:next_state=s0;
    endcase
  end
  
  always @(*)
  begin
    out=(state==s4);
  end
endmodule
