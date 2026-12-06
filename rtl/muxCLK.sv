//mux to get 4 bits from clock
module muxCLK (clk1, clk2, clk3, clk4, Enable, Efinal);
  input logic[3:0] clk1; input logic[3:0] clk2; input logic[3:0] clk3; input logic[3:0] clk4;
  input logic [1:0] Enable;
  output logic [3:0] Efinal; 
    always_comb
    begin
      case(Enable)
	       0: assign Efinal = clk1;
	       1: assign Efinal = clk2;
	       2: assign Efinal = clk3;
	       3: assign Efinal = clk4;
	    endcase
	  end
endmodule
