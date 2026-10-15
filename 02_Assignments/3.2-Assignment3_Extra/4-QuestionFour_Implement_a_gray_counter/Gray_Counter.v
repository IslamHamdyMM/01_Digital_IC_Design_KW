module Gray_Counter(
    input clk,
    input rst,
    output reg [1:0] gray_out
);

reg [1:0] binary_out;

always @(posedge clk) begin
    if(rst) begin
      gray_out <= 0;
      binary_out <= 0;
    end
    else begin
        binary_out <= binary_out + 1;
        gray_out <= {binary_out[1],^binary_out};
    end
end

endmodule