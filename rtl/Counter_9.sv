//This module is to work as 4 bit counter to incriment or decriment the 
//in value
//switch is the button to intialize the countin
//while the switch is of the value out should be the same as in 
//while mode is 1 the counter counting up and while 1 the count down
//This module is similar to the module ic 7490 in the real circuit models
module Counter_9 (switch,mode,clk,in,out,clk2);
input logic switch,mode,clk;
input logic [3:0] in;
output logic [3:0] out;
output logic clk2;
 
always_ff @(negedge switch, posedge clk )
begin
if(switch)
begin
if(mode) //timer
begin

	
		if(in  < 10)
		begin
		clk2 <= 0;
		out <= in + 1;
			if(in == 9)
			begin
				out  <= 0;
				clk2 <= 1;
			end
		end
	

end 
else //stopwatch
begin

		if(in + 1 > 0)
		begin
			clk2 <= 0;
			out <= in - 1;
				if(in == 0)
				begin
				out <= 9;
				clk2 <= 1;
				end
		end
		
	
end // endelse
end
end //end always
endmodule

