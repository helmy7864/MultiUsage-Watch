// SM for saver mode bit that represent if the conditions for saver mode satisfied or not
module SM_counter (input logic clk, reset, output logic SM);
integer count = 0;
	always_ff @(posedge clk, posedge reset)
	if(reset)  //if reset is 1 then reset the counter to 0 and make the output SM 0 which means that the saver mode will be off
	    begin
		SM <= 0;
		count <= 1;
	    end
	else if(count == 3) SM <= 1;   // if reset is 0 and the count reaches 30 then the count will remain the same and SM will be 1 (saver mode is on)
	else 
	    begin       // else the count will be incremented and SM will be (saver mode is off)
		SM <= 0;
		count++;
	    end
endmodule
