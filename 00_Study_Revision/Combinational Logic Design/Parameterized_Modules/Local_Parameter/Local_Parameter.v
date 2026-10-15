module multiplier(operand1, operand2, result);

	parameter WIDTH_OPERAND1 = 2;
	parameter WIDTH_OPERAND2 = 2;
	localparam RESULT_WIDTH  = WIDTH_OPERAND1 + WIDTH_OPERAND2;

	input  [WIDTH_OPERAND1-1:0] operand1;
	input  [WIDTH_OPERAND2-1:0] operand2;
	output [RESULT_WIDTH-1:0]   result;

	// Multiply operands and store result 
	assign result = operand1 * operand2;

endmodule : multiplier