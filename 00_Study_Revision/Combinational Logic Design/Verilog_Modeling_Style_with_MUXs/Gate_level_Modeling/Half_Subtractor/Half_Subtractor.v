module HS(X,Y,D,Bout);

	input X,Y;
	output D,Bout;

	wire X_bar;

	xor(D,X,Y);
	not(X_bar,X);
	and(Bout,X_bar,Y);

endmodule : HS