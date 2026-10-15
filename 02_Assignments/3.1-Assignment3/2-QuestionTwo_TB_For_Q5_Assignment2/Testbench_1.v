module Testbench_1();

reg  d_tb,rstn_tb,clk_tb;  
wire q_dut,q_gr,q_bar_dut,q_bar_gr;

FlipFlop #("DFF") DUT(.d(d_tb),.rstn(rstn_tb),.clk(clk_tb),.q(q_dut),.q_bar(q_bar_dut));
D_FF              GR (.d(d_tb),.rstn(rstn_tb),.clk(clk_tb),.q(q_gr),.q_bar(q_bar_gr));


initial begin
    clk_tb = 0;
    forever begin
        #1 clk_tb = ~clk_tb;
    end
end

initial begin
    rstn_tb = 0;
    d_tb = 1;

    @(negedge clk_tb);
    repeat(10) begin
        d_tb = $random;
        @(negedge clk_tb);
        if(q_dut != q_gr) begin
            $display("Error - General FF output is incorrect");
            $stop;
        end
    end

    rstn_tb = 1;
    d_tb = 0;
    @(negedge clk_tb);
        repeat(10) begin
        d_tb = $random;
        @(negedge clk_tb);
        if(q_dut != q_gr) begin
            $display("Error - General FF output is incorrect");
            $stop;
        end
    end
    $stop;
end
endmodule