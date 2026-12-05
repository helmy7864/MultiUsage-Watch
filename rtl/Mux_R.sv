//To choose the proper value for reset for the timer and the stop watch
module Mux_R (reset, Mode, setNum,in, out);

input logic reset,Mode;
input logic [3:0] setNum;
input logic [3:0] in;
output logic [3:0] out;
always_comb
begin
	if((reset == 0 && Mode == 0) || (reset == 0 && Mode == 1))
	begin // if 00 || 01 reset & Mode  
		out = in ;
	end //end of if reset & Mode
	
	else if (reset == 1 && Mode == 0) // 10 reset & Mode  in stopwatch mode
	begin
		out = setNum;
	end // end of stopwatch mode reseet
	
	else // timer mode reset
	begin 
		out = 0;
	end // end of timer mode
end  // end of the always statment 

endmodule

