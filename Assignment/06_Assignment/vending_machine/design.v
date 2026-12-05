module vending_machine(
    input clk,rst,i,j,     
    output reg x,y                 
);
  parameter [1:0]s0=2'b00,  
               s1=2'b01,  
               s2=2'b10;  

    reg [1:0]state,next_state;

   
    always @(posedge clk)begin
        if (rst) 
          state <= s0;
        else     
          state <= next_state;
    end

    
    always @(*)begin
        next_state=state;
        x=1'b0;
        y=1'b0;
        case(state)
          s0:case({i,j})
                    2'b01:next_state=s1;
                    2'b10:next_state=s2;
                    default:next_state=s0;  
                endcase

          s1:case({i,j})
                    2'b01:next_state=s2;
                    2'b10:begin 
                      next_state=s0; 
                      x=1'b1; 
                    end
                    default:next_state=s1;
                endcase

          s2:case({i,j})
                    2'b01:begin 
                      next_state=s0;
                      x=1'b1; 
                    end
                    2'b10:begin 
                      next_state=s0; 
                      x=1'b1; 
                      y=1'b1; 
                    end
                    default:next_state=s2;
                endcase

            default:next_state=s0;
        endcase
    end
endmodule
