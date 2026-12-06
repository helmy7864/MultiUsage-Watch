// this module shifts the one in the enable 1 bit to the left in a cyclic order
module cyclic_shifter(input logic clk,reset, output logic[3:0] enable);
	always_ff @(posedge clk, posedge reset)
		if(reset)	enable <= 4'b0001;
		else		enable <= {enable[2:0],enable[3]};
	
endmodule 



