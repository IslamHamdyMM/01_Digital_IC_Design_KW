module Parameterized_Clock_Divider #(
    parameter N = 2
)(
    input  clk,
    input  rst,
    output reg Clk_div_out    
);

// Counter size
localparam HALF = N/2;
localparam CNT_WIDTH = (HALF > 1) ? $clog2(HALF) : 1;
reg [CNT_WIDTH-1:0] count;

always @(posedge clk or posedge rst) begin
    if(rst) begin
        count <= 0;
        Clk_div_out <= 0;
    end
    else begin
        if(count == (N/2 - 1)) begin
            Clk_div_out <= ~Clk_div_out;
            count <= 0;
        end 
        else begin
            count <= count + 1; 
        end    
    end

end
    
endmodule