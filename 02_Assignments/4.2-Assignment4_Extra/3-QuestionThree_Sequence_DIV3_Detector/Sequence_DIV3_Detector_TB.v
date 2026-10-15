module Sequence_DIV3_Detector_TB();

reg in,clk,rst;
wire y;

Sequence_DIV3_Detector DUT(.in(in),.clk(clk),.rst(rst),.y(y));

initial begin
    clk = 0;
    forever begin
        #1 clk = ~clk;
    end
end

initial begin
    rst = 1; in = 0;
    #2 rst = 0; // Release reset
    
    // Drive exactly three 1s
    @(negedge clk) in = 1; // 1st one (S0 -> S1)
    @(negedge clk) in = 1; // 2nd one (S1 -> S2)
    @(negedge clk) in = 1; // 3rd one (S2 -> S3, y should pulse!)
    @(negedge clk) in = 0; // Back to S0
    
    #10 $stop;
end
   
endmodule