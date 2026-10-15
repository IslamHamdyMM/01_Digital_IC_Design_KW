module Sequence_010_Detector_tb();

reg x,clk,rst;
wire y;
wire [9:0] count;

Sequence_010_Detector DUT(x,clk,rst,y,count);

initial begin
    clk = 0;
    forever begin
        #1 clk = ~clk;
    end
end

initial begin
    rst = 1;
    @(negedge clk);

    rst = 0;
    repeat(100) begin
        x = $random;
        @(negedge clk); 
    end
    $stop;
end
   
endmodule