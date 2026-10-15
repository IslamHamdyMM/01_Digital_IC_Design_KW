module rom_8x4_sync_tb();

reg [2:0] Address;
reg clk,rst;
wire [3:0] data_out;
reg  [3:0] data_out_expected;

rom_8x4_sync DUT(.Address(Address),.clk(clk),.rst(rst),.data_out(data_out));

//clk generation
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
    
    repeat(20) begin
        Address = $random;
        if (Address == 0 || Address == 4) begin
            data_out_expected = 4'b0001;
        end
        else if(Address < 4) begin
            data_out_expected = 4'b0001 << Address;
        end
        else begin
            data_out_expected = 4'b0001 << (Address - 4);
        end
        @(negedge clk);

        if(data_out != data_out_expected) begin
            $display("Error - ROM output is incorrect");
             $stop;
        end 
    end
    $stop;
end

endmodule //rom_8x4_sync_tb