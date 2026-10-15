module sequential_logic_element_TB();

reg D,CLK,EN,ALn,ADn,SLn,SD,LAT;
wire Q_dut;

sequential_logic_element DUT(.D(D),.CLK(CLK),.EN(EN),.ALn(ALn),.ADn(ADn),.SLn(SLn),.SD(SD),.LAT(LAT),.Q(Q_dut));

//clock generation
initial begin
    CLK = 0;
    forever begin
        #1 CLK = ~CLK;
    end
end

initial begin
  ALn = 0;
  LAT = 0;
  repeat(10) begin
    D   = $random;
    EN  = $random;
    ADn = $random;
    SLn = $random;
    SD  = $random;
    @(negedge CLK); 
  end

  ALn = 1;
  LAT = 0;
  repeat(10) begin
    D   = $random;
    EN  = $random;
    ADn = $random;
    SLn = $random;
    SD  = $random;
    @(negedge CLK); 
  end

  ALn = 1;
  LAT = 1;
  repeat(10) begin
    D   = $random;
    EN  = $random;
    ADn = $random;
    SLn = $random;
    SD  = $random;
    @(negedge CLK); 
  end
  $stop;
end

endmodule