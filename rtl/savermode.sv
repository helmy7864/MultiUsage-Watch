//CM for current state, NM for next state and SM for saver mode bit that represent if the conditions for saver mode satisfied or not
module savermode (input logic[3:0] setnumber_NM,logic clk,switch,mode_NM,reset_NM,set_NM,P_NM, output SM);
	// defining the current state for every input
	logic[3:0] setnumber_CM;   
	logic mode_CM,reset_CM,set_CM,P_CM;
	//the reset of the SM_counter
	logic counter_R;

	// new XORing every next state and current state of every input to see if they changed or there is no change (next state = current state)
	// after that ORing every output of the XOR and the switch. this will be the reset of the counter that produces the signal
	assign counter_R = (switch) || (mode_NM ^ mode_CM) || (reset_NM ^ reset_CM) || (set_NM ^ set_CM) || (P_NM ^ P_CM) 
			  || (setnumber_NM[3] ^ setnumber_CM[3]) || (setnumber_NM[2] ^ setnumber_CM[2]) || (setnumber_NM[1] ^ setnumber_CM[1]) 
			  || (setnumber_NM[0] ^ setnumber_CM[0]);

	// this counter produces the SM bit that is if no thing is changed for 30 sec (the counter counts for 30 times as the clk period is 1 sec) 
	//makes the SM 1 otherwise makes the SM 0
	SM_counter c(clk,counter_R,SM);

	Register M(mode_NM,mode_CM,clk);	//register for the mode to change the current state of the mode with the next state
	Register R(reset_NM,reset_CM,clk);	//register for the reset to change the current state of the reset with the next state
	Register S(set_NM,set_CM,clk);		//register for the set to change the current state of the set with the next state
	Register P(P_NM,P_CM,clk);		//register for the button P to change the current state of the P with the next state

	// the next  4 lines are the registers for the 4 bits of the setnumber to change its current state with the next state
	Register SN3(setnumber_NM[3],setnumber_CM[3],clk);  //the first bit (most significant)
	Register SN2(setnumber_NM[2],setnumber_CM[2],clk);  //second bit
	Register SN1(setnumber_NM[1],setnumber_CM[1],clk);  //third bit
	Register SN0(setnumber_NM[0],setnumber_CM[0],clk);  //forth bit


endmodule
