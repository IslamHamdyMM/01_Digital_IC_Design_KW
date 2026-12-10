module gray2bin(bin,gray);

	parameter SIZE = 8;

	input  [SIZE-1:0] gray;
	output [SIZE-1:0] bin;

	genvar i;

	generate
		for (int i = 0; i < SIZE; i = i + 1) begin
			assign bin = ^gray[SIZE-1:i];
		end
	endgenerate

endmodule : gray2bin