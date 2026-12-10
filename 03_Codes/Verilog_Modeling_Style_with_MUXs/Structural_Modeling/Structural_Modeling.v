module mux4(in0,in1,in2,in3,sel,out);

	input  in0,in1,in2,in3;
	input  [1:0] sel;
	output out;

	wire z1,z2;

	mux2_DfM m1(.sel(sel[0]),.in0(in0),.in1(in1),.out(z1));
	mux2_DfM m2(.sel(sel[0]),.in0(in2),.in1(in3),.out(z2));
	mux2_DfM m3(.sel(sel),.in0(z1),.in1(z2),.out(out));

endmodule : mux4

