//It is used to switch the enable number in order to access the 4 t-segments
// counter for 2 bits enable for mux2 and muxE1, and muxE2
module Enable_count(input logic clk, reset, output logic [1:0] E);  
    always_ff @(posedge clk, posedge reset)
	if(reset)                   begin E <= 0;   end 
	else if (E==2'b11)            E=0;
	else			 E++;
	
endmodule
