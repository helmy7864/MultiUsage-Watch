//Error1 Set Error
// a mux that producese the shape [] 59 on 7 segments in Error1 case
// 2 bits enable to draw the correct shape in the correct 7 segment
module muxE1 (Enable, Efinal);
  input logic [1:0] Enable;
  output logic [6:0] Efinal; 
    always_comb
    begin
      case(Enable) // switching 7 segments
        0:    Efinal = 7'b1001110; //[ 
        1:    Efinal = 7'b1111000; //]
        2:    Efinal = 7'b1011011; //5
        3:    Efinal = 7'b1110011; //9
      endcase
	  end
endmodule
