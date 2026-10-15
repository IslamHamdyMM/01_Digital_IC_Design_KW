module Seven_Segment_Display(A,B,OpCode,Result,Out,Enable);
parameter N = 4;

input [3:0]A,B;
input [1:0] OpCode;
input Enable;
output [3:0] Result;
output reg [6:0] Out;

N_bit_ALU #(.W1(N)) Four_Bit_Alu(.In0(A),.In1(B),.OpCode(OpCode),.Out(Result));

always @(*) begin
    if (Enable == 1) begin
        case (Result)
        4'b0000:Out = 7'b111_1110;
        4'b0001:Out = 7'b011_0000;
        4'b0010:Out = 7'b110_1101;
        4'b0011:Out = 7'b111_1001;
        4'b0100:Out = 7'b011_0011;
        4'b0101:Out = 7'b101_1011;
        4'b0110:Out = 7'b101_1111;
        4'b0111:Out = 7'b111_0000;
        4'b1000:Out = 7'b111_1111;
        4'b1001:Out = 7'b111_1011;
        4'b1010:Out = 7'b111_0111;
        4'b1011:Out = 7'b001_1111;
        4'b1100:Out = 7'b100_1110;
        4'b1101:Out = 7'b011_1101;
        4'b1110:Out = 7'b100_1111;
        4'b1111:Out = 7'b100_0111;
        default:Out = 7'b000_0000;    
        endcase   
    end
    else begin
        Out = 7'b000_0000;
    end
end

endmodule
