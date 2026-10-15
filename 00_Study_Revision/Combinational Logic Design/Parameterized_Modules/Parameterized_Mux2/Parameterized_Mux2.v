module mux2_PM #(parameter W2 = 1) (in0,in1,sel,out);

	input  [W2-1:0] in0,in1;
	input  sel;
	output [W2-1:0] out;

	assign out = (sel == 1) ? in1 : in0;

endmodule : mux2_PM