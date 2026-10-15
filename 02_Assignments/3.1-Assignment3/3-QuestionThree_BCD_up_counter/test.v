module test(clk,rst,counter);

input clk,rst;
output reg [1:0] counter;


always @(posedge clk) begin
    if(rst) 
    counter <= 2'b00;
    else begin
      case (counter)
        0: counter <= 2'b01;
        1: counter <= 2'b10;
        2: counter <= 2'b11;
        default: counter <= 2'b00;
      endcase
    end
end

endmodule