
// this module shifts the one in the enable 1 bit to the left in a cyclic order
module shifter35(input logic clk,reset, output logic[3:0] out);
	logic[3:0] enable;
	always_ff @(posedge clk, posedge reset)
		if(reset)	enable <= 4'b0001;   //if reset is one reset the enable and output to 0001
		else		enable <= {enable[2:0],enable[3]}; // else shift the second, third and forth bit to the left and put the first(most significant) bit in the last position
	assign out = enable;
endmodule 
