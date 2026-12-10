module Decoder(A,B,Q);

	input A,B;
	output reg [3:0] Q;

	always @(*) begin
		case ({A,B})
			2'b00 : Q = 4'b1000;
			2'b01 : Q = 4'b0100;
			2'b10 : Q = 4'b0010;
			2'b11 : Q = 4'b0001;
		endcase
	end

endmodule : Decoder

