//mux to get 4 bits from BCDs or CLK
module muxSelector (clock, BCD, button, Efinal);
  input logic[3:0] BCD; input logic[3:0] clock;
  input logic button;
  output logic [3:0] Efinal; 
    always_comb
    begin
      case(button)
	       0: assign Efinal = BCD;
	       1: assign Efinal = clock;
	    endcase
	  end
endmodule
