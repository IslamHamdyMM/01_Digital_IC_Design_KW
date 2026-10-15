module CircuitOne(A,B,C,D,E,F,Sel,Out,Out_Bar);

input A,B,C,D,E,F,Sel;
output Out,Out_Bar;
wire t1,t2;

assign t1 = A & B & C;
assign t2 = ~(D ^ E ^ F);

assign Out = (Sel == 1) ? t2 : t1;
assign Out_Bar = ~Out;

endmodule