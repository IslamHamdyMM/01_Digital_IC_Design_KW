module N_Bit_Alu_tb3_Randomized();
parameter OPCODE_tb = 2;

//Signal Declaration
reg   [3:0] In0_tb,In1_tb,Out_Expected;
wire  [3:0] Out_dut;

//DUT instantiation
N_Bit_ALU #(4,OPCODE_tb) DUT1(.In0(In0_tb),.In1(In1_tb),.Out(Out_dut));

//Test Stimulus Generator
initial begin
    repeat(10) begin
        In0_tb = $random;
        In1_tb = $random;
        Out_Expected = In0_tb - In1_tb;
        #10;
        if(Out_dut != Out_Expected) begin
          $display("Error - Subtraction output is incorrect");
          $stop;
        end
    end
    $stop;
end

//Test monitor and results
initial begin
    $monitor("Input1 = %d,Input2 = %d,Expected_SUB_Output = %d",In0_tb,In1_tb,Out_Expected);
end
    
endmodule