module Latch(aset,gate,data,aclr,q);
parameter LAT_WIDTH = 4;

input aset; //Asynchronous set input. Sets q[] output to 1.
input gate; //Latch enable input
input aclr; //Asynchronous clear input. Sets q[] output to 0. 
input [LAT_WIDTH-1:0] data; //Data Input to the D-type latch with width LAT_WIDTH 

output reg [LAT_WIDTH-1:0] q; //Data output from the latch with with LAT_WIDTH 

always @(*) begin
    if(aclr)
    q <= {LAT_WIDTH{1'b0}};
    else if(aset)
    q <= {LAT_WIDTH{1'b1}};
    else if(gate)
    q <= data;   
end
   
endmodule