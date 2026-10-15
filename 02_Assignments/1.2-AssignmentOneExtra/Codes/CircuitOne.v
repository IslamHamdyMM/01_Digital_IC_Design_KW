module CircuitOne(A,B,C,F);

input A,B,C;
output F;
wire t1,t2;

assign t1 = A ^ B;
assign t2 = ~(B ^ C);

assign F = t1 & t2 & C;

endmodule