module MUX_Display7(shifter, BCD, clock, saver, button, out);
input logic button;
input logic saver;
input logic [6:0] shifter;
input logic [6:0] BCD;
input logic [6:0] clock;
output logic [6:0] out;
always_comb 
begin
  if(button)
    begin //if clock mode is on
      out = clock;
    end //end button
	else 
	begin //clcok mode is off
	if(saver)
	begin // if no change in the system
		 out = shifter ;
	end //end of if saver
	
	else // if there's a change the savermode = 0
	begin 
		  out = BCD;
	end
	end
end  // end of the always statment 

endmodule
