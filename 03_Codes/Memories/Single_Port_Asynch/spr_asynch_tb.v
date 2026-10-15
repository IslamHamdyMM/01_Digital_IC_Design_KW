module spr_asynch_tb();

reg [15:0] din;
reg [9:0] addr;
reg wr_en,rd_en,blk_select;
wire [15:0] dout;

spr_asynch DUT_m1(.din(din),.addr(addr),.wr_en(wr_en),.rd_en(rd_en),.blk_select(blk_select),.dout(dout));

initial begin
    $readmemh("mem.dat",DUT_m1.mem);
    rd_en = 0;
    //test write operation only
    repeat(1000) begin
      din = $random;
      addr = $random;
      wr_en = $random;
      blk_select = $random;
      #1;
    end

    wr_en = 0;
    //test read operation only
    repeat(1000) begin
      din = $random;
      addr = $random;
      rd_en = $random;
      blk_select = $random;
      #1;
    end
    $stop;
end

//test monitor and result

initial begin
    $monitor("din = %b, dout = %b, wr_en = %b, rd_en = %b, blk_select = %b, addr = %b",din,dout,wr_en,rd_en,blk_select,addr);
end


endmodule