module N_Bit_ALU(In0,In1,Out);
parameter N = 4,OPCODE = 0;

input  [N-1:0] In0,In1;
output [N-1:0] Out;
reg    [N-1:0] Out;

always @(*) begin
    case (OPCODE)
        1 : Out = In0 | In1; // OR
        2 : Out = In0 - In1; // Subtraction
        3 : Out = In0 ^ In1; // XOR
        default: Out = In0 + In1;// Addition
    endcase   
end
 
endmodule