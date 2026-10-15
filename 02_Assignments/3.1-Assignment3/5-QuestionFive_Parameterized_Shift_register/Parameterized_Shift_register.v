module Parameterized_Shift_register(sclr,sset,shiftin,load,data,clock,enable,aclr,aset,shiftout,q);

parameter LOAD_AVALUE = 1; //Value loaded when aset is high
parameter LOAD_SVALUE = 1;//Value loaded when sset is high with the rising clock edge
parameter SHIFT_WIDTH = 8;//Width of data[] and q[] ports
parameter SHIFT_DIRECTION = "LEFT"; //Direction of the shift register. Default = "LEFT"

input sclr,sset,shiftin,load,clock,enable,aclr,aset;
input [SHIFT_WIDTH-1:0] data;

output reg shiftout;
output reg [SHIFT_WIDTH-1:0] q;  

always @(posedge clock or posedge aclr or posedge aset) begin
    if (aclr) begin
        shiftout <= 0;
        q <= 0; 
    end
    else if (aset) begin
        q <= LOAD_AVALUE; 
    end
    else if (enable) begin
         if (sclr) begin
            shiftout <= 0;
            q <= 0;
         end
         else if (sset) begin
            q <= LOAD_SVALUE;  
         end
         else if (load) begin
            q <= data;
         end
         else begin
            if (SHIFT_DIRECTION == "LEFT") begin
                {shiftout,q} <= {q,shiftin};
            end
            else if (SHIFT_DIRECTION == "RIGHT") begin
                {q,shiftout} <= {shiftin,q};
            end    
         end
    end
end

endmodule