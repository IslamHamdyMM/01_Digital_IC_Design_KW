module OneHotEncoding_TB();

//Signal Decleration
reg  [2:0] A_dut;
wire [6:0] B_dut;

//DUT instantiation
Encoding #(0) DUT(.A(A_dut),.B(B_dut));

//Test stimulus Generator
integer i;

initial begin
    for (i=0 ; i<8 ; i=i+1) begin
        A_dut = i;
        #10;  
    end
    $stop;
end
   
endmodule