module Four_bit_synchronous_counter_TB();

reg  clk_tb,setn_tb;
wire [3:0] out_dut,out_gr;

Four_bit_synchronous_counter DUT(.clk(clk_tb),.setn(setn_tb),.out(out_dut));
Four_bit_Ripple_counter GR(.clk(clk_tb),.rstn(setn_tb),.out(out_gr));

//Clock generator
initial begin
    clk_tb = 0;
    forever begin
        #1 clk_tb = ~clk_tb;
    end
end

initial begin
    setn_tb = 0;
    @(negedge clk_tb);

    setn_tb = 1;
    repeat(40) begin
        @(negedge clk_tb);
        if(out_dut != out_gr) begin
          $display("Error - output of the counter is incorrect");
          $stop;
        end
    end
    $stop;
end



endmodule