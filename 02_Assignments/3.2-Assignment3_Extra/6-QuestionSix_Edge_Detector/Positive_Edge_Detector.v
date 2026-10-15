module Positive_Edge_Detector(
    input sig,
    input clk,
    output pe
);
    
reg   sig_dly;

always @ (posedge clk) begin
	sig_dly <= sig;
end

assign pe = sig & ~sig_dly;

endmodule