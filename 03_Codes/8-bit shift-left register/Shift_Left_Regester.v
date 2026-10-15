module Shift_Left_Regester(C,SI,ALOAD,rst,D,SO);

input C,SI,ALOAD,rst;
input [7:0] D;
output reg SO;
reg [7:0] regester;

always @(posedge C or posedge rst or posedge ALOAD) begin
    if (rst)
        regester <= 0;
    else if(ALOAD)
        regester <= D;
    else
        regester <= {regester[6:0,SI]};   
    end

    assign SO = regester[7];

endmodule