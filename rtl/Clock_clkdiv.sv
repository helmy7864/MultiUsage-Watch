//this module converting the 50 megaHertz clk into 1 min clk ()
module Clock_clkdiv (input logic clk, output logic clk2=0);
    integer counter = 0;
    always_ff @(posedge clk)
	if(counter >= 4) //when the count reached 1500000000 the counting starting from the beginning and reverse the bit of the clk2 (4 is just for simulation)
		begin 
		     counter <= 1; //this line equivalent to counter=0; counter++;
		     clk2 <= !clk2; 
		end
	else   counter++;
endmodule 
