
module block1 (input logic[3:0] SN,logic clk, Reset, Button, Switch,Set, output logic [3:0] BCD1=0,BCD2=0,BCD3=0,BCD4=0,logic error1);
logic[3:0] IE; //input enable 
logic e1;
// moves to the next digit for setting every time the button is pressed
cyclic_shifter s(Button,Reset,IE);

//error checking
Error1 e(SN,IE,e1);

always_ff@(posedge clk) //50 mega hertz clk
    begin
	if(IE[3] && ~Switch && ~e1 && Set)  BCD4 <= SN;  //represent the mux that control the changing of the fourth digit (5 min digit)
	if(IE[2] && ~Switch && ~e1 && Set)  BCD3 <= SN;  //represent the mux that control the changing of the third digit (9 min digit)
	if(IE[1] && ~Switch && ~e1 && Set)  BCD2 <= SN;  //represent the mux that control the changing of the second digit (5 sec digit)
	if(IE[0] && ~Switch && ~e1 && Set)  BCD1 <= SN;  //represent the mux that control the changing of the first digit (9 sec digit)
    end
assign error1= e1 && Set && ~Switch;

endmodule 
