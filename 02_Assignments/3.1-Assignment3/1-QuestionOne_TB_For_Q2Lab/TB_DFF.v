module TB_DFF();

reg PRE_tb,D_tb,E_tb,CLK_tb,Qn_Expected;
wire Qn_dut;

D_FF DUT(.PRE(PRE_tb),.D(D_tb),.E(E_tb),.CLK(CLK_tb),.Qn(Qn_dut));

//clock generation
initial begin
    CLK_tb = 0;
    forever begin
        #1 CLK_tb = ~CLK_tb;
    end
end

initial begin
    PRE_tb = 0;
    D_tb = 0;

    @(negedge CLK_tb);
    repeat(10) begin
        E_tb = $random;D_tb = $random;Qn_Expected = 1;

        @(negedge CLK_tb);
        if(Qn_dut != Qn_Expected) begin
          $display("Error - DFF output is incorrect");
          $stop;
        end
    end


    PRE_tb = 1;E_tb = 1;D_tb = 1;
    @(negedge CLK_tb);
    repeat(10) begin
        D_tb = $random;Qn_Expected = D_tb;
        @(negedge CLK_tb);
        if(Qn_dut != Qn_Expected) begin
            $display("Error - DFF output is incorrect");
            $stop;
        end
    end 

    $stop;
end



endmodule