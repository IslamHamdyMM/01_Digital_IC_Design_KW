module reg_blocking1(clk, a, b, c, y);
    input a, b, c, clk;
    output reg y;

    reg x;
    reg y_comb;

    always @(*) begin
        x = a & b;
        y_comb = x | c;
    end

    always @(posedge clk) begin
        y <= y_comb;
    end
endmodule
