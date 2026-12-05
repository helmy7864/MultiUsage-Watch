//SN is the set number and IE is the input enable
module Error1 (input logic [3:0] SN,IE,output logic e1);
logic e_9;
logic e_5;
    always_comb
	begin
    	    e_5 =(SN[1] && SN[2]) || SN[3];  // check if the value of SN is greater than 5 or not if greater assign 1 to e_5
    	    e_9 =(SN[3] && SN[2]) || (SN[3] && SN[1]);   //check if the value of SN is greater than 9 or not if greater assign 1 to e_9


    	    // if e_5 is 1 and the second or forth bit of the IE is 1 than there is an error which means that the user tries to set a
	    // number greater than 5 in the second and forth digit of the timer or stopwatch
    	    // if e_9 is 1 and the first or third bit of the IE is 1 than there is an error which means that the user tries to set a 
	    //number greater than 9 in the first and third digit of the timer or stopwatch
    	    // if there is any error or the two mentioned above the output of this module is 1 which means that there is an error
    	    e1 =( (e_5 && IE[1]) || (e_5 && IE[3]) ) || ( (e_9 && IE[0]) || (e_9 && IE[2]) );
	end

endmodule 
