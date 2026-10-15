module CircuitTwo(A,B,C,D,Sel,Out,Out_Bar);

input [2:0] D;
input A,B,C,Sel;
output Out,Out_Bar;
reg Out;
wire t1,t2,t3;

assign t1 = D[0] & D[1];
assign t2 = t1 | D[2];
assign t3 = ~(A ^ B ^ C);

always @(*) begin
if(Sel)
Out = t3;
else
Out = t2;    
end

assign Out_Bar = ~Out;
    
endmodule