module Gray_Counter_FSM_TB();

reg clk,rst; 
wire [1:0] y_gr,y_dut;

Gray_Counter_FSM DUT(clk,rst,y_dut);
Gray_Counter GR(clk,rst,y_gr);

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
    repeat(50) begin
        @(negedge clk);
        if(y_dut != y_gr) begin
            $display("Error - Gray counter output is incorrect");
            $stop;
        end
    end
    $stop;
end



endmodule //GC_FSM_TB