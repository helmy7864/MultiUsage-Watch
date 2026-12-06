//This is the collection for all of the BCD BLocks
module Block_BCD (switch,set,reset,mode,clk,setNum1,setNum2,setNum3,setNum4,out1,out2,out3,out4,clk2);
input logic switch,set,reset,mode,clk;
input logic  [3:0] setNum1;
input logic  [3:0] setNum2;
input logic  [3:0] setNum3;
input logic  [3:0] setNum4;
output logic [3:0] out1;
output logic [3:0] out2;
output logic [3:0] out3;
output logic [3:0] out4;
output logic clk2;
logic CLKSignal1; //output of the BCD 9 sec
logic CLKSignal2; //output of the BCD 5 sec
logic CLKSignal3; //output of the BCD 9 min

BCD9 BCD_9sec(switch,set,reset,mode,clk && ((|out1 || |out2 || |out3 || |out4) || mode),setNum1,out1,CLKSignal1);
BCD5 BCD_5sec(switch,set,reset,mode,CLKSignal1,setNum2,out2,CLKSignal2);

BCD9 BCD_9min(switch,set,reset,mode,CLKSignal2,setNum3,out3,CLKSignal3);
BCD5 BCD_5min(switch,set,reset,mode,CLKSignal3,setNum4,out4,clk2);

endmodule

