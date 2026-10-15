module N_Bit_ALU_Modified(In0,In1,Out,Clk,Rst);
parameter N = 4,OPCODE = 0;

input  [N-1:0] In0,In1;
input  Clk,Rst;
output [N-1:0] Out;
reg    [N-1:0] Out;
reg    [N-1:0] ALU_Out;

always @(*) begin
    case (OPCODE)
        0 : ALU_Out = In0 + In1; // Addition
        1 : ALU_Out = In0 | In1; // OR
        2 : ALU_Out = In0 - In1; // Subtraction
        3 : ALU_Out = In0 ^ In1; // XOR
        default: ALU_Out = In0 + In1;
    endcase   
end

always @(posedge Clk) begin
    if(Rst)
    Out <= {N{1'b0}};
    else
    Out <= ALU_Out;   
end
 
endmodule