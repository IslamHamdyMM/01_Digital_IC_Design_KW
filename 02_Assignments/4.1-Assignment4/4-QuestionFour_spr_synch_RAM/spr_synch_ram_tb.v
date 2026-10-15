module spr_synch_ram_tb();

reg [15:0] din;
reg [9:0] addr;
reg wr_en,rd_en,blk_select,clk,rst,addr_en,dout_en;
wire [15:0] dout;
wire parity_out;

spr_synch_ram DUT_m1(.din(din),.addr(addr),.wr_en(wr_en),.rd_en(rd_en),.blk_select(blk_select)
                ,.dout(dout),.clk(clk),.rst(rst),.addr_en(addr_en),.dout_en(dout_en),.parity_out(parity_out));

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
    dout_en = 0;
    addr_en = 0;
    //test write operation only
    repeat(1000) begin
      din = $random;
      addr = $random;
      wr_en = $random;
      blk_select = $random;      
      @(negedge clk);
    end

    wr_en = 0;
    din = 0;
    addr_en = 0;


    //test read operation only
    repeat(1000) begin
      addr = $random;
      rd_en = $random;
      blk_select = $random;
      dout_en = $random;
      @(negedge clk);
      @(negedge clk);
    end

    $stop;
end

//test monitor and result

initial begin
    $monitor("din = %b, dout = %b, wr_en = %b, rd_en = %b, blk_select = %b, addr = %b, addr_en = %b, dout_en = %b,parity_out = %b"
    ,din,dout,wr_en,rd_en,blk_select,addr,addr_en,dout_en,parity_out);
end


endmodule //spr_synch_ram_tb