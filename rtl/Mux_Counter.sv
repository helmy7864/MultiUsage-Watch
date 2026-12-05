//this module is to make the set only when the switch is off
module Mux_Counter (set, switch, setNum, in , out);

input logic set,switch;
input logic [3:0] setNum;
input logic [3:0] in;
output logic [3:0] out;
always_comb
begin
	if((switch == 1 && set == 1)||(switch == 1 && set == 0)||(switch == 0 && set == 0))
	begin // if 00 || 10 || 11 switch & set  
		  out = in ;
	end //end of if switch & set
	
	else // 01 switch & set
	begin 
		   out = setNum;
	end
end  // end of the always statment 

endmodule

