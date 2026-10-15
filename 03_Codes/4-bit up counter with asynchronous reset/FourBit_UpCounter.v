module FourBit_UpCounter(clk,reset,counter_up);

input clk,reset;
output reg [3:0] counter_up;

always @(posedge clk,posedge reset) begin
    if(reset)
    counter_up <= 4'b0;
    else
    counter_up <= counter_up + 4'b0001; 
end

endmodule