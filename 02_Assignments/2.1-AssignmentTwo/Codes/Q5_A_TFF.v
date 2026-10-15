module T_FF(t,rstn,clk,q,q_bar);

input  t,rstn,clk;  
output reg q;
output reg q_bar; 

always @(posedge clk or negedge rstn) begin
    if(~rstn) begin
      q <= 0;
      q_bar <= 1;
    end
    else if(t) begin
      q <= ~q;
      q_bar <= ~q_bar;
    end
end
    
endmodule