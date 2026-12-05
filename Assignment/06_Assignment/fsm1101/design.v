module fsm1101(
  input clk,rst,in,
  output reg out
);
  reg [1:0]state,next_state;
  parameter [1:0]s0=2'b00;
  parameter [1:0]s1=2'b01;
  parameter [1:0]s2=2'b10;
  parameter [1:0]s3=2'b11;
  
  always @(posedge clk or posedge rst)
  begin
    if(rst)
      begin
        state <= s0;
        out <= 1'b0;
      end
    else begin
      state <= next_state;
      out <= (state==s3) && in;
    end
  end
  
  always @(*)begin
    case(state)
      s0: next_state = in? s1 : s0;
      s1: next_state = in? s1 : s2;
      s2: next_state = in? s3 : s0;
      s3: next_state = in? s1 : s2;
      default: next_state = s0;
    endcase
  end
endmodule
