module mux2_BM(in0,in1,sel,out);

	input  in0,in1,sel;
	output reg out;

	always @(*) begin
		
		if(sel == 1) begin
			out = in1;
		end
		else if(sel == 0) begin
			out = in0;
		end

	end

endmodule : mux2_BM