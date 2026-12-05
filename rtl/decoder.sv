module decoder (input logic [3:0] SN_BCD3,SN_BCD4 , output logic [4:0] out);

assign out = SN_BCD3 + (SN_BCD4 * 10);

endmodule
