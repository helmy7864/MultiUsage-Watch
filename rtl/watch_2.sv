//This block is a counter to 24 with option set when the watch mode is activated only
//although the watch is working every time.

module watch_2 (watch,set,clk,in,out,clk2);
input logic watch,set,clk;
input logic [4:0] in;
output logic [4:0] out = 0;
output logic clk2;
 
always_ff @(posedge clk ,posedge (watch && set))
begin
//this is to set the watch
if (set == 1 && watch == 1)
begin
out <= in;
end
else
begin
		out <= out;
		if(out < 25)
		begin
		clk2 <= 0;
		out <= out + 1;
			if(out == 24)
			begin
				out  <= 0;
				clk2 <= 1;
			end
		end
		else
		begin
			if(out > 25)
			begin
			out <= 0;
			end
		end
end
end
endmodule


	
		


