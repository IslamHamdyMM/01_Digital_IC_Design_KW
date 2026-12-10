module CE(A,B,C1,C2,C3,F);

	input A,B,C1,C2,C3;
	output F;

	wire Z1,Z1_bar,C2andC3;

	assign C2andC3 = C2 & C3;

	mux2 m1(.sel(C1),.in0(A),.in1(B),.out(Z1));
	mux2 m2(.sel(C2andC3),.in0(Z1),.in1(Z1_bar),.out(F));

endmodule : CE