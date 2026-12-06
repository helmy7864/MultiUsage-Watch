//this module takes  1-bit input representing the the mode and its complement and according to the enable the output will be 1-bit representing 
//a next state M for the register 
//note: the enable is one bit representing switch && (Mode ^ Old Mode)
module mux2Mode (input logic M, enable, output logic O);
    always_comb
	if(enable)	    assign O = !M;
	else           assign O =  M;

endmodule 
