module BCD_up_counter(CLK,Rst,Clk_div10_out);

input CLK,Rst;
output reg Clk_div10_out;

reg [3:0] toggle_counter;


always @(posedge CLK or posedge Rst) begin
    if(Rst) begin
        toggle_counter <= 4'b0000;
        Clk_div10_out <= 0;
    end
    else begin
        if(toggle_counter == 4'b0100) begin //after 5 cycles toggle
            Clk_div10_out <= ~Clk_div10_out;
            toggle_counter <= 4'b0000;
        end 
        else begin
            toggle_counter <= toggle_counter + 1; 
        end     
    end

end
    
endmodule