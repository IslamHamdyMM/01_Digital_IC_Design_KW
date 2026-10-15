module Sequence_DIV3_Detector(in,clk,rst,y);
parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;

input in,clk,rst;
output  y;

reg [1:0] ns,cs;

//Next State Logic
always @(cs or in) begin
    case (cs)
        S0:
        if(in) ns = S1;
        else   ns = S0;
        S1:
        if(in) ns = S2;
        else   ns = S1;
        S2:
        if(in) ns = S3;
        else   ns = S2;
        S3:
        if(in) ns = S1;
        else   ns = S0;
        default: ns = S0;
    endcase
end

//State Memory
always @(posedge clk or posedge rst) begin
    if(rst) begin
        cs <= S0;
    end
    else begin
        cs <= ns;
    end
end

//Output Logic
assign y = (cs == S2 && in == 1) ? 1'b1 : 1'b0;

endmodule