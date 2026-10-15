module Encoding(A,B);
parameter USE_GRAY = 1;

input      [2:0] A;
output     [6:0] B;

genvar i;

generate
    if(USE_GRAY) begin  //Gray encoding
        assign B[6:3] = 4'b0000;
        assign B[2:0] = A ^ (A >> 1); 
        end
    else begin //one-hot encoding
        assign B = (A == 3'b000) ? 7'b0000000 : 7'b0000001 << (A-1);    
    end
endgenerate


endmodule