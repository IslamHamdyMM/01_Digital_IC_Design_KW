module dpr_asynch(din,dout,wr_en,rd_en,blk_select,addr_rd,addr_wr);

parameter MEM_WIDTH = 16;
parameter MEM_DEPTH = 1024;
parameter ADDR_SIZE = 10;
input wr_en,rd_en,blk_select;
input [MEM_WIDTH-1:0] din;
input [ADDR_SIZE-1:0] addr_rd,addr_wr;
output reg [MEM_WIDTH-1:0] dout;

reg [MEM_WIDTH-1:0] mem[MEM_DEPTH-1:0];

//Read/Write Operation
always @(*) begin
    if(blk_select) begin
      if (wr_en) begin
        mem[addr_wr] <= din;
      end
      else if (rd_en) begin
        dout <= mem[addr_rd];
      end
    end
    
end


endmodule //dpr_asynch