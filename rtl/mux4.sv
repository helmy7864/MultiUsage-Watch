//mux to get 4 bits from BCDs
module mux4 (BCD1, BCD2, BCD3, BCD4, Enable, Efinal);
  input logic[3:0] BCD1; input logic[3:0] BCD2; input logic[3:0] BCD3; input logic[3:0] BCD4;
  input logic [1:0] Enable;
  output logic [3:0] Efinal; 
    always_comb
    begin
      case(Enable)
	       0: assign Efinal = BCD1;
	       1: assign Efinal = BCD2;
	       2: assign Efinal = BCD3;
	       3: assign Efinal = BCD4;
	    endcase
	  end
endmodule
