//This the collection for the counter & muxes to include the reset and set
module BCD5 (switch,set,reset,mode,clk,setNum,out,clk2);
input logic switch,set,reset,mode,clk;
input logic  [3:0] setNum;
output logic [3:0] out;
output logic clk2;
logic [3:0]outCounter; //output of the counter 5
logic [3:0]OUTMUX_C;   // output of the mux after counter of set & switch
// this line is make the values equal each other instantly for the reset button
assign outCounter = out;
// counter module to incriment or decriment 
Counter_5       count(switch,mode,clk,out,outCounter,clk2);
//this module is to make the set only when the switch is off   
Mux_Counter     mux_count(set, switch, setNum, outCounter , OUTMUX_C);
//To choose the proper value for reset for the timer and the stop watch 
Mux_R           mux_reset(reset, mode, setNum,OUTMUX_C, out);


endmodule


