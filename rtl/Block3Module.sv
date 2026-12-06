//This is Block2 Module that produces 7 bits for the seven segment, and 4 bits for the Enable
module Block3Module(clk, BCD1, BCD2, BCD3, BCD4, SN_BCD1, SN_BCD2, SN_BCD3, SN_BCD4, reset, Error ,SM , watch,set, digit_out, enable_out);
  input logic clk; input logic[3:0] BCD1; input logic[3:0] BCD2; input logic[3:0] BCD3;
  input logic[3:0] BCD4; input logic[3:0] SN_BCD1; input logic[3:0] SN_BCD2; input logic[3:0] SN_BCD3;
  input logic[3:0] SN_BCD4;
  input logic reset; input logic [1:0] Error; 
  input logic SM; //(saver mode) 
  input logic watch; //(watch Mode)
  input logic set;
  output logic [6:0] digit_out; output logic[3:0] enable_out;
  
  logic [6:0] out; logic[3:0] mux2_out;
  
  logic clk2; logic[1:0] Enable2; logic[3:0] Enable4; logic[3:0] BCDs; logic signal3; logic signal1;
  logic[3:0] OUT3; logic[3:0] OUT1;  logic[6:0] Decoder_out;
  
  //muxE1:
  logic[6:0] E1_out; 
  //muxE2:
  logic[6:0] E2_out; 
  
  //Enable counter block 
  Enable_count x(clk, reset, Enable2);
  //module mux4 to get 4 bits from BCDs according to the Enable2
  mux4 m (BCD1, BCD2, BCD3, BCD4, Enable2, BCDs);
  
  //cyclic shifter module
  cyclic_shifter y(clk, reset, Enable4); 
  
  //watch block
  logic[3:0] outwatch;
  logic clk4; // unused clock output of the watch block
  watch wa(watch,set && watch,clk,SN_BCD1,SN_BCD2,SN_BCD3,SN_BCD4,Enable2,outwatch,clk4);

  //MuxSelector
  logic[3:0] Selector_out;
  muxSelector Select(outwatch, BCDs, watch, Selector_out);
  
  //module signal3 for blinking three times
  signal3 s3(clk2, Error[0], signal3);
  //module signal1 for blinking one time
  signal1 s1(clk2, Error[1], signal1);
  //module clkdiv to have a clock in seconds
  clkdiv05 cl(clk, clk2);
  //G is Error1
  //Block x where error1 blinking mode is handeled
  assign OUT3[0] = Enable4[0] & signal3;
  assign OUT3[1] = Enable4[1] & signal3;
  assign OUT3[2] = Enable4[2] & signal3;
  assign OUT3[3] = Enable4[3] & signal3;
  //Block y where error2 blinking mode is handeled
  assign OUT1[0] = Enable4[0] & signal1;
  assign OUT1[1] = Enable4[1] & signal1;
  assign OUT1[2] = Enable4[2] & signal1;
  assign OUT1[3] = Enable4[3] & signal1;
  
  //module mux2 is after the cyclic shifter to control the enable bits
  //either no error, or error1 blink 3 times, or error2 blink one time
  mux2 m2 (Enable4, OUT3, OUT1, Error, mux2_out);
  
  //converting decoder from 4 bits from the BCDs into 7 bits
  Decoderr D(Selector_out, Decoder_out);
  //module muxE1 for the shape [] 59
  muxE1 me(Enable2, E1_out);
  //module muxE2 for the shape -E 01
  muxE2 mm (Enable2, E2_out);
  //module muxTo7Segment is to choose the seven bits entering the 7 segments
  // according to the error state
  muxTo7Segment s(Decoder_out, E1_out, E2_out, Error, out);
  
  //the saver mode display block
  logic clk05,clk35;      //the clk for the 0.5 sec and 3.5 sec cyclic shifters
  logic[6:0] cshifter05;  //the output from the 0.5 sec cyclic shifter
  logic[3:0] cshifter35;  //the output from the 3.5 sec cyclic shifter
  clkdiv05 c05(clk && SM,clk05);  // generate the clk for the 0.5 sec cyclic shifter
  clkdiv35 c35(clk && SM,clk35);  // generate the clk for the 3.5 sec cyclic shifter
  shifter05 s05(clk05,reset || ~SM,cshifter05);  // create the digit bits for the saver mode
  shifter35 s35(clk35,reset || ~SM,cshifter35);  // create the enable bits for the saver mode

  MUX_Display7 m7(cshifter05,out,Decoder_out,SM,watch,digit_out);  // chosing between saver mode or the normal flow for the digit bits
  MUX_Display4 m4(cshifter35,mux2_out,Enable4,SM,watch,enable_out);	   // chosing between saver mode or the normal flow for the enable bits
  
endmodule
