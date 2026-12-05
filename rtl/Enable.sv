//a block to check whether there is error2 or not
module Enable (Old, Mode, Switch, E);
  input logic Old, Mode, Switch;
  logic different;
  output logic E;
    always_comb
    if (Old == 1'bz)   assign different = 0;
    else               assign different = (Old ^ Mode);
 
	assign E = different && Switch; //1 bit for error2
	
endmodule
