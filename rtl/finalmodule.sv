module finalmodule(input logic switch,set,inmode,reset,clk,button,watch,logic [3:0] SN,output logic[3:0] enable_out,logic[6:0] digit_out, logic LED1,LED2);
//mode module
logic mode,error2;
Mode_Module m(inmode, switch, mode, error2, clk);

//clk divider module that generate 1 sec clk
logic clk1sec;
clkdiv c(clk,clk1sec);

//saver mode module 
logic SM;
savermode s(SN,clk1sec,switch,mode,reset,set,button,SM);

//block 1 module
logic error1;
logic[3:0] SN_BCD1,SN_BCD2,SN_BCD3,SN_BCD4;
block1 b(SN, clk, reset, button, switch, set, SN_BCD1, SN_BCD2, SN_BCD3, SN_BCD4, error1);

//BCD module
logic [3:0] BCD1,BCD2,BCD3,BCD4;
logic clk2; // unused clock output of the BCD block
Block_BCD bcd(switch,set && ~error1 && ~error2 && ~watch,reset,mode,clk1sec && ~error1 && ~error2,SN_BCD1,SN_BCD2,SN_BCD3,SN_BCD4,BCD1,BCD2,BCD3,BCD4,clk2);

//block 2 module
Block3Module b2(clk, BCD1, BCD2, BCD3, BCD4,  SN_BCD1, SN_BCD2, SN_BCD3, SN_BCD4, reset, {error2,error1} , SM, watch, set, digit_out, enable_out);

assign LED1=clk1sec;
assign LED2=clk1sec;
endmodule
