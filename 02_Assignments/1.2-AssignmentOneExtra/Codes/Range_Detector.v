module Range_Detector(A,Out);

input [3:0] A;
output reg Out;

always @(*) begin
    if(A > 4'b0010 & A < 4'b1000)
    Out = 1;
    else begin
        Out = 0;
    end
end

endmodule