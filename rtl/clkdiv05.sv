//this module converting the 50 megaHertz clk into 2 Hertz clk -- 0.5 sec
module clkdiv05 (input logic clk, output logic clk2=1);
    integer counter = 0;
    always_ff @(posedge clk)
	if(counter==2) //when the count reached 12.5 mega the counting starting from the beginning and reverse the bit of the clk2 (2 is just for simulation)
		begin 
		     counter <= 1; //this line equivalent to counter=0; counter++;
		     clk2 <= !clk2; 
		end
	else   counter++;
endmodule 

