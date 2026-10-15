module Demax_TB();

//Signal Decleration
reg D_dut;
reg  [3:0] Y_Expected;
reg  [1:0] S_dut;
wire [3:0] Y_dut;

// DUT instantiation
OneToFourDemultiplexer DUT(.D(D_dut),.S(S_dut),.Y(Y_dut));

//Test stimulus Generator
integer i,j;

initial begin
    for (i=0 ; i<2 ; i=i+1) begin
        D_dut = i;
        for (j=0 ; j<4 ; j=j+1) begin
            S_dut = j;
            if(S_dut == 0)
            Y_Expected ={1'b0,1'b0,1'b0,D_dut};
            else if(S_dut == 1)
            Y_Expected ={1'b0,1'b0,D_dut,1'b0};
            else if(S_dut == 2)
            Y_Expected ={1'b0,D_dut,1'b0,1'b0};
            else if(S_dut == 3)
            Y_Expected ={D_dut,1'b0,1'b0,1'b0};
            #10; 
            if (Y_dut != Y_Expected) begin
            $display("Error - Demax output is incorrect");
            $stop;
            end
        end
    end
    $stop;
end

//Test monitor and results
initial begin
    $monitor("D = %b, Selection = %b, Expected_Output = %b",D_dut,S_dut,Y_Expected);
end
endmodule

         
       
        
        