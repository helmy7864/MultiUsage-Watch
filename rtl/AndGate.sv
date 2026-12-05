//It is used in blockx, and block y for blinking mode
module AndGate(input logic clk,input logic Enable,input logic signal,output logic out);
  always_comb
begin
  
  assign out = clk && Enable && ~signal;
  
end
endmodule
