module Register(next_state, current_state, clk);
  input logic next_state, clk;
  output logic current_state;
  
    always_ff@(posedge clk)
      current_state <= next_state; // change the current state with the next state at every rising edge of the clk
	endmodule 
