module OneBitALU(A,B,A_Invert,B_Invert,Operation,CarryIn,CarryOut,Result);

input A,B,A_Invert,B_Invert,CarryIn;
input [1:0] Operation;
output CarryOut,Result;
wire A_Out,B_Out;

assign A_Out = (A_Invert == 1) ? (~A) : A;
assign B_Out = (B_Invert == 1) ? (~B) : B;

assign {CarryOut,Result} =
(Operation == 2'b00) ? {1'b0,(A_Out & B_Out)} : 
(Operation == 2'b01) ? {1'b0,(A_Out | B_Out)} :
(Operation == 2'b10) ? (A_Out + B_Out + CarryIn) :
2'b00;
    
endmodule