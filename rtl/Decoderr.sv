module Decoderr(x,y); //7 segments decoder 
input logic [3:0] x; // 4 bits input for numbers
output logic [6:0] y; // 7 bits output
always_comb 
  begin
  case(x)
    0: y = 7'b1111110; 
    1: y = 7'b0110000;
    2: y = 7'b1101101;
    3: y = 7'b1111001;
    4: y = 7'b0110011;
    5: y = 7'b1011011;
    6: y = 7'b1011111;
    7: y = 7'b1110000;
    8: y = 7'b1111111;
    9: y = 7'b1110011;
  endcase
  end
endmodule
