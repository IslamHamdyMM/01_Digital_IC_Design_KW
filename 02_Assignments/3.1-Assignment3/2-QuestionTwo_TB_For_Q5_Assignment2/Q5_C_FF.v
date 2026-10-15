module FlipFlop(d,rstn,clk,q,q_bar);
parameter FF_TYPE = "DFF";

input  d,rstn,clk;  
output reg q;
output reg q_bar; 

always @(posedge clk or negedge rstn) begin
    if(~rstn) begin
      q <= 0;
      q_bar <= 1;
    end
    else begin
        if(FF_TYPE == "DFF") begin
            q <= d;
            q_bar <= ~d;    
        end
        else if(FF_TYPE == "TFF") begin
            if(d) begin
                q <= ~q;
                q_bar <= ~q_bar;    
            end
        end
    end
end
    
endmodule