module GrayEncoding_TB();

//Signal Decleration
reg  [2:0] A_dut;
wire [6:0] B_dut;

//DUT instantiation
Encoding DUT(.A(A_dut),.B(B_dut)); //USE_GRAY by default equal to one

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