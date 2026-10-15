module Four_bit_Ripple_counter_TB();

reg clk_tb,rstn_tb;
wire [3:0] out_dut;

//instantiation
Four_bit_Ripple_counter DUT(.clk(clk_tb),.rstn(rstn_tb),.out(out_dut));

//clock generation
initial begin
    clk_tb = 0;
    forever begin
        #1 clk_tb = ~clk_tb;
    end
end

initial begin
    rstn_tb = 0;
    @(negedge clk_tb);

    rstn_tb = 1;
    repeat(100) @(negedge clk_tb);
    $stop;
end

endmodule