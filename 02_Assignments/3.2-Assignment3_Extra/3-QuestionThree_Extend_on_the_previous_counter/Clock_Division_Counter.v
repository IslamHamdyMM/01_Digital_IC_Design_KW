module Clock_Division_Counter(CLK,Rst,Clk_div10_out,Clk_div4_out,Clk_div2_out);

input CLK,Rst;
output reg Clk_div10_out,Clk_div4_out,Clk_div2_out;


reg [3:0] toggle_counter_div10;
reg [1:0] toggle_counter_div4;
reg       toggle_counter_div2;



always @(posedge CLK or posedge Rst) begin
    if(Rst) begin
        toggle_counter_div10 <= 4'b0000;
        toggle_counter_div4  <= 2'b00;
        toggle_counter_div2  <= 1'b0;

        Clk_div10_out <= 0;
        Clk_div4_out  <= 0;
        Clk_div2_out  <= 0;
    end
    else begin
        if(toggle_counter_div10 == 4'b0100) begin //after 5 cycles toggle
            Clk_div10_out <= ~Clk_div10_out;
            toggle_counter_div10 <= 4'b0000;
        end 
        else begin
            toggle_counter_div10 <= toggle_counter_div10 + 1; 
        end  

        if(toggle_counter_div4 == 2'b01) begin //after 2 cycles toggle
            Clk_div4_out <= ~Clk_div4_out;
            toggle_counter_div4 <= 2'b00;
        end 
        else begin
            toggle_counter_div4 <= toggle_counter_div4 + 1; 
        end

        if(toggle_counter_div2 == 1'b0) begin //after 1 cycles toggle
            Clk_div2_out <= ~Clk_div2_out;
            toggle_counter_div2 <= 1'b0;
        end 
        else begin
            toggle_counter_div2 <= toggle_counter_div2 + 1; 
        end    
    end

end
    
endmodule