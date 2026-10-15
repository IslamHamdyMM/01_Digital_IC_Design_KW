module sequential_logic_element(D,CLK,EN,ALn,ADn,SLn,SD,LAT,Q);

input D,CLK,EN,ALn,ADn,SLn,SD,LAT;
output reg Q;

always @(posedge CLK,negedge ALn) begin
    if(~ALn) begin
        Q <= !ADn;
    end
    else if (EN) begin
        if (~LAT) begin
            if(~SLn) begin
            Q <= SD;
            end
            else begin
            Q <= D;   
            end            
        end
    end    
end

always @(*) begin

    if (EN && CLK && LAT) begin
        if(~SLn) begin
            Q <= SD;
        end
        else begin
            Q <= D;   
        end 
    end
    
end
    
endmodule