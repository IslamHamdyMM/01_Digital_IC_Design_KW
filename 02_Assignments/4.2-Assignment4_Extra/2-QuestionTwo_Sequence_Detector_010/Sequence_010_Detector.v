module Sequence_010_Detector(x,clk,rst,y,count);
parameter IDLE  = 2'b00;
parameter ZERO  = 2'b01;
parameter ONE   = 2'b10;
parameter STORE = 2'b11;

input x,clk,rst;
output  y;
output reg [9:0] count;

reg [1:0] ns,cs;

//Next State Logic
always @(cs or x) begin
    case (cs)
        IDLE:
        if(x) ns = IDLE;
        else  ns = ZERO;
        ZERO:
        if(x) ns = ONE;
        else  ns = ZERO;
        ONE:
        if(x) ns = IDLE;
        else  ns = STORE;
        STORE:
        if(x) ns = IDLE;
        else  ns = ZERO;
        default: ns = IDLE;
    endcase
end

//State Memory
always @(posedge clk or posedge rst) begin
    if(rst) begin
        cs    <= IDLE;
        count <= 10'b0;
    end
    else begin
        cs <= ns;
        if(cs == STORE) count <= count + 1;
    end
end

//Output Logic
assign y = (cs == STORE) ? 1'b1 : 1'b0;

endmodule