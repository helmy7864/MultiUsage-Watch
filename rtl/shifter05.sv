// this module shifts the one in the enable 1 bit to the left in a cyclic order
module shifter05(input logic clk,reset, output logic[6:0] out);
	logic[6:0] enable;
	always_ff @(posedge clk, posedge reset)
		if(reset)	enable <= 7'b1000000;   //if reset is one reset the enable and output to 1000000
		else		enable <= {enable[5:0],enable[6]}; // else shift the second, third and forth bit to the left and put the first(most significant) bit in the last position
	assign out = enable;
endmodule 

