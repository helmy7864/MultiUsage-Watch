 //last mux that goes to the seven segments
 // It takes 3 inputs of 7bits with 2 Error bits selectors with output 7 bits for the 7 segments
module muxTo7Segment (E0, E1, E2, Error, Efinal);
  input logic[6:0] E0; input logic[6:0] E1; input logic[6:0] E2;
  input logic [1:0] Error;
  output logic [6:0] Efinal; 
    always_comb
    begin
	if (Error == 0)               assign Efinal = E0; // No Error
	else if (Error == 2'b01)          assign Efinal = E1; // Error 1
	else if (Error == 2'b10)          assign Efinal = E2; // Error 2
	else	 			  assign Efinal = E1;
	  end
endmodule


