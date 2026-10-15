module Monitor_Serial_Bit_Stream_tb();

reg clk,rst,Din; 
wire ERR;

Monitor_Serial_Bit_Stream DUT(Din,clk,rst,ERR);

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
    repeat(50) begin
        Din = $random;
        @(negedge clk);
    end
    $stop;
end

endmodule 