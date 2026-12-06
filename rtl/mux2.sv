//Blinking in errors or working normally without errors
//mux for getting the 4 bits enable to the 7 segments
module mux2 (E0, E1, E2, Error, Efinal);
  input logic[3:0] E0; input logic[3:0] E1; input logic[3:0] E2;
  input logic[1:0] Error; output logic[3:0] Efinal;
    always_comb
    begin
	if(Error == 0)	                assign Efinal = E0;
	else if (Error == 2'b01)       assign Efinal = E1;
	else if (Error == 2'b10)       assign Efinal = E2;
	  end
endmodule 
