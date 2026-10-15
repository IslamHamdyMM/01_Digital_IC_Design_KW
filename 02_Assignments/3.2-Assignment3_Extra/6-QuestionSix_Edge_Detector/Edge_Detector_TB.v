module Edge_Detector_TB();

reg sig,clk;
wire pe_both,pe_positive,pe_negative;

Edge_Detector Both_Edges(.sig(sig),.clk(clk),.pe(pe_both));
Positive_Edge_Detector Positive_Edges(.sig(sig),.clk(clk),.pe(pe_positive));
Negative_Edge_Detector Negative_Edges(.sig(sig),.clk(clk),.pe(pe_negative));

initial begin
    clk = 0;
    forever begin
        #1 clk = ~clk;
    end
end

initial begin
    repeat(30) begin
      sig = $random;
      @(negedge clk);
    end
    $stop;
end

endmodule