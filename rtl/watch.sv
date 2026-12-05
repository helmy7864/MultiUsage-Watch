
module watch (watch,set,clk,SN_BCD1,SN_BCD2,SN_BCD3,SN_BCD4,enable,outwatch,clk4);
input logic watch,set,clk;
input logic [1:0] enable;
input logic [3:0] SN_BCD1;
input logic [3:0] SN_BCD2;
input logic [3:0] SN_BCD3;
input logic [3:0] SN_BCD4;

output logic [3:0] outwatch;

logic clk1;
logic clk2;
logic clk3;

output logic clk4;
 
//watch clk divider
Clock_clkdiv ccd(clk, clk1);

//decoder
logic [4:0] outdecoder;
decoder D(SN_BCD3,SN_BCD4,outdecoder);

//watch counter
logic[3:0] out1,out2;
logic[4:0] out3;
watch_9 w9(watch,set,clk1,SN_BCD1,out1,clk2);
watch_5 w5(watch,set,clk2,SN_BCD2,out2,clk3);
watch_2 w12(watch,set,clk3,outdecoder,out3,clk4);
  
//Encoder
logic[3:0] Encoder_out3; logic[3:0] Encoder_out4;
Encoder EN(out3, Encoder_out3, Encoder_out4);
//MuxClock
muxCLK mu(out1, out2, Encoder_out3, Encoder_out4,enable, outwatch); 

endmodule
