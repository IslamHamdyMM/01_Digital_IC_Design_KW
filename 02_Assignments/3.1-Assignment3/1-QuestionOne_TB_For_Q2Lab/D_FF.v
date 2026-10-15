module D_FF(PRE,E,CLK,D,Qn);

input PRE,D,E,CLK;
output reg Qn;

always @(posedge CLK or negedge PRE) begin
    if(~PRE)
      Qn <= 1;
    else if(E)
      Qn <= D;    
end


endmodule