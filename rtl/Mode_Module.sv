module Mode_Module(Mode, switch, current_state, error, clk);
  input logic clk, Mode, switch;
  output logic current_state; output logic error;
  logic next_state;
      //Enable module produces one bit indicatiog error
      Enable E(current_state, Mode, switch, error);
      // mux gets the error as a selecting bit
      mux2Mode m(Mode, error, next_state);
      //the register gets the current state with the rising edge of the clk
      Mode_Register R(next_state, current_state, clk);
  
	endmodule 
