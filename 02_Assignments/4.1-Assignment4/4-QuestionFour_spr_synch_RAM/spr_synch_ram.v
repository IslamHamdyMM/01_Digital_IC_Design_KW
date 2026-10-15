module spr_synch_ram(din,dout,addr,wr_en,rd_en,blk_select,addr_en,dout_en,parity_out,clk,rst);

parameter MEM_WIDTH = 16;
parameter MEM_DEPTH = 1024;
parameter ADDR_SIZE = 10;
parameter ADDR_PIPELINE = "FALSE";
parameter DOUT_PIPELINE = "TRUE";
parameter PARITY_ENABLE = 1;

input wr_en,rd_en,blk_select,clk,rst,addr_en,dout_en;
input [MEM_WIDTH-1:0] din;
input [ADDR_SIZE-1:0] addr;
output reg [MEM_WIDTH-1:0] dout;
output parity_out;

reg [MEM_WIDTH-1:0] mem[MEM_DEPTH-1:0];
reg [MEM_WIDTH-1:0] dout_port;
reg [ADDR_SIZE-1:0] addr_port;

always @(*) begin
    if(ADDR_PIPELINE == "TRUE") begin
        if(addr_en) addr_port <= addr;
    end
    else begin
        addr_port <= addr; 
    end 
end

always @(posedge clk) begin
    
    if (rst) begin
        dout_port  <= 0; 
    end
    else if (blk_select) begin
        if(wr_en) begin
          mem[addr_port] <= din;
        end
        else if(rd_en) begin
          dout_port <= mem[addr_port];
        end
    end

end

always @(*) begin

    if(DOUT_PIPELINE == "FALSE") begin
        dout <= dout_port;
    end
    else begin
        if(dout_en) dout <= dout_port;
    end
    
end

if(PARITY_ENABLE) begin
  assign parity_out = ^dout;
end
else begin
  assign parity_out = 0;
end

    
endmodule