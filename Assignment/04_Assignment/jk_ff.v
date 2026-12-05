`define HOLD   2'b00
`define RESET  2'b01
`define SET    2'b10
`define TOGGLE 2'b11

module jk_ff (
  input clk,rst,j,k,    
  output reg out
);

  always @(posedge clk or posedge rst)
    begin
    if(rst)
      q<=0;
    else begin
      case({j,k})
        `HOLD:out<=out;
        `RESET:out<=0;
        `SET:out<=1;
        `TOGGLE:out<=~out;
        default :out<=out;
      endcase
    end
  end

endmodule
