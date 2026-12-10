module mux2_GlM(in0,in1,sel,out);

	input  in0,in1,sel;
	output out;

	wire t1,t2,sel_bar;

	and(t1,in1,sel);
	not(sel_bar,sel);
	and(t2,in0,sel_bar);
	or (out,t1,t2);

endmodule : mux2_GlM