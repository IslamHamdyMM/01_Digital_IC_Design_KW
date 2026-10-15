module MUX_TB();

//Signal Decleration
reg I0_dut,I1_dut,S0_dut,S0_Bar_dut;
wire   Y_Expected;
wire  Y_dut;

// DUT instantiation
TwoToOneMUX_NAND DUT(.I0(I0_dut),.I1(I1_dut),.S0(S0_dut),.S0_Bar(S0_Bar_dut),.Y(Y_dut));

//Test stimulus Generator
assign Y_Expected = (S0_dut)? I1_dut:I0_dut;

initial begin
    I0_dut = 0; I1_dut = 0; S0_dut = 0; S0_Bar_dut = ~S0_dut;
    #10;
    I0_dut = 0; I1_dut = 0; S0_dut = 1; S0_Bar_dut = ~S0_dut;
    #10;
    I0_dut = 0; I1_dut = 1; S0_dut = 0; S0_Bar_dut = ~S0_dut;
    #10;
    I0_dut = 0; I1_dut = 1; S0_dut = 1; S0_Bar_dut = ~S0_dut;
    #10;
    I0_dut = 1; I1_dut = 0; S0_dut = 0; S0_Bar_dut = ~S0_dut;
    #10;
    I0_dut = 1; I1_dut = 0; S0_dut = 1; S0_Bar_dut = ~S0_dut;
    #10;
    I0_dut = 1; I1_dut = 1; S0_dut = 0; S0_Bar_dut = ~S0_dut;
    #10;
    I0_dut = 1; I1_dut = 1; S0_dut = 1; S0_Bar_dut = ~S0_dut;
    #10;
    $stop;
end

//Test monitor and results
initial begin
    $monitor("I0 = %b, I1 = %b, S0 = %b, Y_Expected = %b",I0_dut,I1_dut,S0_dut,Y_Expected);
end
endmodule

         
       
        
        