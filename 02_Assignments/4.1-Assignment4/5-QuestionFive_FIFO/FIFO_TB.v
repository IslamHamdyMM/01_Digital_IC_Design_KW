module FIFO_TB();
    
reg  [15:0] din_a;
reg wen_a,ren_b,clk_a,clk_b,rst;
wire [15:0] dout_b;
wire full,empty;

FIFO DUT_m1(.din_a(din_a),.wen_a(wen_a),.ren_b(ren_b),.clk_a(clk_a),.clk_b(clk_b),.rst(rst),.dout_b(dout_b),.full(full),.empty(empty));

initial begin
    clk_a = 0;
    forever begin
        #1 clk_a = ~clk_a;
    end
end

initial begin
    clk_b = 0;
    forever begin
        #1 clk_b = ~clk_b;
    end
end

initial begin
    $readmemh("mem.dat",DUT_m1.mem);
    rst = 1;
    @(negedge clk_a);
    rst = 0;

    //Test write operation
    wen_a = 1;
    ren_b = 0;
    repeat(512) begin
        din_a = $random;
        @(negedge clk_a);
    end

    //Test read operation
    wen_a = 0;
    ren_b = 1;
    repeat(512) begin
        @(negedge clk_a);
    end

    //Test bith read and write operations
    repeat(1024) begin
        din_a = $random;
        wen_a = $random;
        ren_b = $random;        
        @(negedge clk_a);
    end

    $stop;

end
endmodule