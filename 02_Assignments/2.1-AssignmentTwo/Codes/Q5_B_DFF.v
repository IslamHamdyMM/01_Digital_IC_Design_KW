module D_FF(d,rstn,clk,q,q_bar);

input  d,rstn,clk;  
output reg q;
output reg q_bar; 

always @(posedge clk or negedge rstn) begin
    if(~rstn) begin
      q <= 0;
      q_bar <= 1;
    end
    else begin
      q <= d;
      q_bar <= ~d;
    end
end
    
endmodule