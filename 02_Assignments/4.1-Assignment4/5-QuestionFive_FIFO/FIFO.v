module FIFO(din_a,wen_a,ren_b,clk_a,clk_b,rst,dout_b,full,empty);

parameter FIFO_WIDTH = 16;
parameter FIFO_DEPTH = 512;
parameter PTR = 9; // log2(DEPTH)

input  [FIFO_WIDTH-1:0] din_a;
input wen_a,ren_b,clk_a,clk_b,rst;
output reg [FIFO_WIDTH-1:0] dout_b;
output full,empty;

reg [PTR:0] wr_counter,rd_counter; // Extra MSB

//Memory
reg [FIFO_WIDTH-1:0] mem[FIFO_DEPTH-1:0];

assign full  = (wr_counter[PTR] != rd_counter[PTR]) &&   // MSBs differ (one wrapped)
               (wr_counter[PTR-1:0] == rd_counter[PTR-1:0]); // Lower bits equal

assign empty = (wr_counter == rd_counter);  // Pointers identical = nothing written

always @(posedge clk_a) begin
    if (rst) begin
        wr_counter <= 0;
    end
    else if(~full) begin
        if(wen_a) begin
        mem[wr_counter[PTR-1:0]] <= din_a;
        wr_counter <= wr_counter + 1;
        end
    end
end
    
always @(posedge clk_b) begin
    if (rst) begin
        dout_b <= 0;
        rd_counter <= 0;
    end
    else if (~empty) begin
        if(ren_b) begin
        dout_b <= mem[rd_counter[PTR-1:0]];
        rd_counter <= rd_counter + 1;
        end        
    end
end
endmodule