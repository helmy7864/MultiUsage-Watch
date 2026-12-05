//this module converting the 50 megaHertz clk into 1/3.5 Hertz clk  -- 3.5sec
module clkdiv35 (input logic clk, output logic clk2=1);
    integer counter = 0;
    always_ff @(posedge clk)
	if(counter==14) //when the count reached 87.5 mega the counting starting from the beginning and reverse the bit of the clk2 (14 is just for simulation)
		begin 
		     counter <= 1; //this line equivalent to counter=0; counter++;
		     clk2 <= !clk2; 
		end
	else   counter++;
endmodule 


