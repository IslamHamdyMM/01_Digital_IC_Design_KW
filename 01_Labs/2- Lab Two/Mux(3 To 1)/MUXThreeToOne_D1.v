module DesignOne(D0,D1,D2,S0,S1,Y);

input D0,D1,D2,S0,S1;
output Y;

wire S0_bar,S1_bar,Term1,Term2,Term3;

assign S0_bar = ~S0;
assign S1_bar = ~S1;

assign Term1 = S0_bar & S1_bar & D0;
assign Term2 = S0     & S1_bar & D1;
assign Term3 =          S1     & D2;

assign Y     = Term1 | Term2 | Term3; 

endmodule