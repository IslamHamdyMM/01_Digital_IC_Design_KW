module Parameterized_Clock_Divider_TB();

reg  clk,rst;
wire Clk_DUT_Div2,Clk_DUT_Div4,Clk_DUT_Div6,Clk_DUT_Div8;

//Instantiation
Parameterized_Clock_Divider #(2) DUT_Div2(.clk(clk),.rst(rst),.Clk_div_out(Clk_DUT_Div2));
Parameterized_Clock_Divider #(4) DUT_Div4(.clk(clk),.rst(rst),.Clk_div_out(Clk_DUT_Div4));
Parameterized_Clock_Divider #(6) DUT_Div6(.clk(clk),.rst(rst),.Clk_div_out(Clk_DUT_Div6));
Parameterized_Clock_Divider #(8) DUT_Div8(.clk(clk),.rst(rst),.Clk_div_out(Clk_DUT_Div8));

//Clock Generation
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
        @(negedge clk);
    end
    $stop;
end



endmodule