module MUX_Display4(shifter, enable, clock_enable, saver , button, out);

input logic saver;
input logic button;
input logic [3:0] shifter;
input logic [3:0] enable;
input logic[3:0] clock_enable;
output logic [3:0] out;
always_comb 
begin
  if(button)
    begin //clock mode is on
      out = clock_enable;
    end
  else //clock mode is off
    begin
	   if(saver)
	   begin // if no change in the system
		    out = shifter ;
	   end //end of if saver
	
	   else // if there's a change the savermode = 0
	   begin 
		      out = enable;
	   end
	end //end else
end  // end of the always statment 

endmodule
