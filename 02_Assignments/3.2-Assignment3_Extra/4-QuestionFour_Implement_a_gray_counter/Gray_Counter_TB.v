module Gray_Counter_TB();

reg clk,rst;
wire [1:0] gray_out_dut;

Gray_Counter DUT(.clk(clk),.rst(rst),.gray_out(gray_out_dut));

//Clk Generation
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
    repeat(10) begin
        @(negedge clk);
    end
    $stop;
end

endmodule