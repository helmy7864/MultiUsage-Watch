//Error2 Mode Error
// a mux that producese the shape -E 01 on 7 segments in Error2 case
// 2 bits enable to draw the correct shape in the correct 7 segment
module muxE2 (Enable, Efinal);
  input logic [1:0] Enable;
  output logic [6:0] Efinal; 
    always_comb
    begin
      case(Enable) //switching 7 segments
        0:    Efinal = 7'b0000001; //-
        1:    Efinal = 7'b1001111; //E
        2:    Efinal = 7'b1111110; //0
        3:    Efinal = 7'b0110000; //1
      endcase
	  end
endmodule 

