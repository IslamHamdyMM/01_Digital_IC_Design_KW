module spr_asynch(
    input [15:0] din,
    input [9:0] addr,
    input wr_en,rd_en,blk_select,
    output reg [15:0] dout
);

//Memory
reg [15:0] mem[1023:0];

always @(*) begin
    if(blk_select) begin
      if(wr_en) begin
        mem[addr] <= din;
      end
      else if (rd_en) begin
        dout <= mem[addr];
      end
    end 
end
    
endmodule