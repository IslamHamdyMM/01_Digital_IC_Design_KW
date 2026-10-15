module N_bit_ALU(In0,In1,OpCode,Out);
parameter W1 = 4;
input [W1-1:0] In0,In1;
input [1:0] OpCode;
output reg [W1-1:0] Out;

always @(*)
begin

case (OpCode)
2'b00 : Out = In0 + In1; // Add
2'b01 : Out = In0 - In1; // Sub
2'b10 : Out = In0 & In1; // And
2'b11 : Out = In0 | In1; // Or
    default: Out = In0 | In1; // Or
endcase

end

endmodule