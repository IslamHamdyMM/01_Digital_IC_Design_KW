module Gray2Binary(Bin,Gray);
parameter SIZE = 4; // this module is parameterizable

input  [SIZE-1 : 0] Gray;
output [SIZE-1 : 0] Bin;

genvar i; // Generate Variable

generate
    for (i = 0;i < SIZE ;i = i + 1) begin
      assign Bin[i] = ^Gray[SIZE - 1 : i];       
    end   
endgenerate
 
endmodule