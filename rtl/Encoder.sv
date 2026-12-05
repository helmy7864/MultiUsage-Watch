module Encoder(in, out3, out4);
  input logic[4:0] in;
  output logic[3:0] out3;
  output logic[3:0] out4;
  always_comb 
  begin
  case(in)
    0: begin out3 =0; out4 = 0; end
    1: begin out3 =1; out4 = 0; end
    2: begin out3 =2; out4 = 0; end
    3: begin out3 =3; out4 = 0; end
    4: begin out3 =4; out4 = 0; end
    5: begin out3 =5; out4 = 0; end
    6: begin out3 =6; out4 = 0; end
    7: begin out3 =7; out4 = 0; end
    8: begin out3 =8; out4 = 0; end
    9: begin out3 =9; out4 = 0; end
    10: begin out3 =1; out4 = 0; end
    11: begin out3 =1; out4 = 1; end
    12: begin out3 =2; out4 = 1; end
    13: begin out3 =3; out4 = 1; end
    14: begin out3 =4; out4 = 1; end
    15: begin out3 =5; out4 = 1; end
    16: begin out3 =6; out4 = 1; end
    17: begin out3 =7; out4 = 1; end
    18: begin out3 =8; out4 = 1; end
    19: begin out3 =9; out4 = 1; end
    20: begin out3 =0; out4 = 2; end
    21: begin out3 =1; out4 = 2; end
    22: begin out3 =2; out4 = 2; end
    23: begin out3 =3; out4 = 2; end
    24: begin out3 =4; out4 = 2; end
  endcase
  end
endmodule 
