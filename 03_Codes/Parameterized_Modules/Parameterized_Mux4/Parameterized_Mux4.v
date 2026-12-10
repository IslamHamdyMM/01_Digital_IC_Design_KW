module mux4_PM #(parameter W4 = 1) (in0,in1,in2,in2,sel,out);

	input  [W2-1:0] in0,in1;
	input  [1:0] sel;
	output [W2-1:0] out;

	wire z1,z2;

	mux2_PM #(.W2(W4)) m1(.sel(sel[0]),.in0(in0),.in1(in1),.out(z1));
	mux2_PM #(.W2(W4)) m2(.sel(sel[0]),.in0(in2),.in1(in3),.out(z2));
	mux2_PM #(.W2(W4)) m3(.sel(sel[1]),.in0(z1),.in1(z2),.out(out));

endmodule : mux4_PM