//Register to produce the current state of the mode
module Mode_Register(next_state, current_state, clk);
  input logic next_state, clk;
  output logic current_state;
  
    always_ff@(posedge clk)
      assign current_state = next_state;
	endmodule 
