module MUX_TB();

reg D0_tb,D1_tb,D2_tb,S0_tb,S1_tb;
wire Y_dut,Y_ref;

//Dut instantiation

DesignTwo DUT(.D0(D0_tb),.D1(D1_tb),.D2(D2_tb),.S0(S0_tb),.S1(S1_tb),.Y(Y_ref));
DesignThree GR(.D0(D0_tb),.D1(D1_tb),.D2(D2_tb),.S0(S0_tb),.S1(S1_tb),.Y(Y_dut));

//Tesy stimulus Generator

initial begin
    repeat(10) begin
      D0_tb = $random;
      D1_tb = $random;
      D2_tb = $random;
      S0_tb = $random;
      S1_tb = $random;

      #10;
      if(Y_dut != Y_ref) begin
        $display("Error");
      end
      
    end
    $stop;
end

//Test Monitor
initial begin
    $monitor("D0 = %b,D1 = %b,D2 = %b,S0 = %b,S1 = %b,Y_dut = %b,Y_ref = %b",D0_tb,D1_tb,D1_tb,S0_tb,S1_tb,Y_dut,Y_ref);
end

    
endmodule