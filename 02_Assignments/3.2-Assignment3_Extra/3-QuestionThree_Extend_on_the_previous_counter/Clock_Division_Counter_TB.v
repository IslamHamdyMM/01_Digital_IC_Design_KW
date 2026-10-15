module Clock_Division_Counter_TB();

reg  CLK_tb,Rst_tb;
wire Clk_div10_out_dut,Clk_div4_out_dut,Clk_div2_out_dut;

Clock_Division_Counter DUT(.CLK(CLK_tb),.Rst(Rst_tb),.Clk_div10_out(Clk_div10_out_dut),.Clk_div4_out(Clk_div4_out_dut),.Clk_div2_out(Clk_div2_out_dut));

//clock generator
initial begin
    CLK_tb = 0;
    forever begin
        #1 CLK_tb = ~CLK_tb;
    end
end

initial begin
    Rst_tb = 1;
    @(negedge CLK_tb);

    Rst_tb = 0;
    repeat(100) begin
        @(negedge CLK_tb);
    end
    $stop;
end


endmodule