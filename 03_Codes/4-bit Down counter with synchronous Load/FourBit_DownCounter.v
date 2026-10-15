module FourBit_DownCounter(clk,clr,load,enable,count);

input clk,clr,load,enable;
output reg [3:0] count;

wire cnt_done;
assign cnt_done = ~|count; 

always @(posedge clk) begin
    if(clr)
    count <= 4'b0;
    else if (enable) begin
        if (load || cnt_done)
        count <= 4'b1011;
        else
        count <= count - 4'b0001;   
    end 
end
endmodule