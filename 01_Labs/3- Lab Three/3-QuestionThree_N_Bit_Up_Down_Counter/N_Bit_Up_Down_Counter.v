module N_Bit_Up_Down_Counter(clk,reset,en_load,load,up_ndown,cnt);
parameter width = 4;

input clk,reset,en_load,up_ndown;
input  [width-1:0] load;
output reg [width-1:0] cnt;

wire cnt_done;
assign cnt_done = ~|cnt;

always @(posedge clk) begin
    if(~reset)
    cnt <= 0;
    else if(up_ndown) begin
      if(en_load) //up counter
        cnt <= load;
      else 
        cnt <= cnt + 1; //hint
    end
    else if(~up_ndown) begin
        if(en_load || cnt_done)
        cnt <= load;
        else 
        cnt <= cnt - 1; 
    end
end


endmodule