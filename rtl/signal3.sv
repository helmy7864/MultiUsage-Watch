//this module is for the blinking mode 3 times in Error1 case
//in case we get 0 signal, we are still in the 3 seconds mode, else, signal is 1
module signal3 (input logic clk, input logic E1, output logic signal = 0);
    integer counter = 0;
    always_ff @(posedge clk)
	if(E1)
  	    begin
    		if (counter == 6)
	  	    begin
	       		signal <= 1;
		    end
    		else
    		    begin
         		counter++; 
         		signal <= !signal; 
  		    end
 	    end
  
  	else
    	    begin
      		counter<=1;
      		signal<=0;
       	    end
endmodule
