module HA(A,B,S,C);

	input A,B;
	output C,S;

	xor(S,A,B);
	and(C,A,B);

endmodule : HA