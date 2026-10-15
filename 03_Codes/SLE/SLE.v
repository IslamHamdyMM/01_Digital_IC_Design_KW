module SLE(D,CLK,EN,ALn,ADn,SLn,SD,LAT,Q);

input D,CLK,EN,ALn,ADn,SLn,SD,LAT;
output Q;

always @(posedge CLK,negedge ALn) begin
    if(~ALn)
    Q <= !ADn;
    else if (EN) begin
        if(~SLn)
        Q <= SD;
        else
        Q <= D;
    end    
end
    
endmodule