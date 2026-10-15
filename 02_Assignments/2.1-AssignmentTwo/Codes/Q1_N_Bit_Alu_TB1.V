module N_Bit_Alu_tb1_Randomized();
parameter N_tb = 4,OPCODE_tb = 0; // I put N_tb for me to change the size

//Signal Declaration
reg  [N_tb-1:0] In0_tb,In1_tb,Out_Expected;
wire [N_tb-1:0] Out_dut;

//DUT instantiation
N_Bit_ALU #(N_tb,OPCODE_tb) DUT1(.In0(In0_tb),.In1(In1_tb),.Out(Out_dut));

//Test Stimulus Generator
initial begin
    repeat(10) begin
        In0_tb = $random;
        In1_tb = $random;
        Out_Expected = In0_tb + In1_tb;
        #10;
        if(Out_dut != Out_Expected) begin
          $display("Error - Summation output is incorrect");
          $stop;
        end
    end
    $stop;
end

//Test monitor and results
initial begin
    $monitor("Input1 = %d,Input2 = %d,Expected_Sum_Output = %d",In0_tb,In1_tb,Out_Expected);
end
    
endmodule