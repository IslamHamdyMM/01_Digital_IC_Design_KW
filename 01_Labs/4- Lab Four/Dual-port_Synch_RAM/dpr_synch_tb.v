module dpr_synch_tb();

reg [15:0] din;
reg [9:0] addr_wr,addr_rd;
reg wr_en,rd_en,blk_select,clk,rst;
wire [15:0] dout;

dpr_synch DUT_m1(.din(din),.addr_wr(addr_wr),.addr_rd(addr_rd),.wr_en(wr_en),.rd_en(rd_en),.blk_select(blk_select),.dout(dout),.clk(clk),.rst(rst));

//clk generation
initial begin
    clk = 0;
    forever begin
        #1 clk = ~clk;
    end
end

initial begin
  $readmemh("mem.dat",DUT_m1.mem);
    rst = 1;
    @(negedge clk);
    rst = 0;
    rd_en = 0;
    addr_rd = 0;
    //test write operation only
    repeat(1000) begin
      din = $random;
      addr_wr = $random;
      wr_en = $random;
      blk_select = $random;
      @(negedge clk);
    end

    wr_en = 0;
    addr_wr = 0;
    //test read operation only
    repeat(1000) begin
      din = $random;
      addr_rd = $random;
      rd_en = $random;
      blk_select = $random;
      @(negedge clk);
    end

    //Test both read and write
    rd_en = 1;
    wr_en = 1;
    repeat(1000) begin
      din = $random;
      addr_rd = $random;
      addr_wr = ~addr_rd;
      rd_en = $random;
      wr_en = $random;
      blk_select = $random;
      @(negedge clk);
    end

    $stop;
end

//test monitor and result

initial begin
    $monitor("din = %b, dout = %b, wr_en = %b, rd_en = %b, blk_select = %b, addr_wr = %b, addr_rd = %b",din,dout,wr_en,rd_en,blk_select,addr_wr,addr_rd);
end

endmodule //dpr_synch_tb