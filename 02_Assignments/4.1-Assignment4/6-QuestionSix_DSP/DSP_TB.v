`timescale 1ns/1ps
module DSP_TB();

reg [17:0] A,B,D;
reg [47:0] C;
reg clk,rst_n;
wire [47:0] P;

DSP DUT(.A(A),.B(B),.C(C),.D(D),.clk(clk),.rst_n(rst_n),.P(P));

//Clk Generation
initial begin
    clk = 0;
    forever begin
        #1 clk = ~clk;
    end
end

initial begin
    rst_n = 0;
    @(negedge clk);
    rst_n = 1;

    A = 5;B = 10;D = 15;C = 25;  //out_expected = 150;
    repeat(6) @(negedge clk);

    A = 300;B = 255;D =132 ;C = 500; //out_expected = 116600;
    repeat(6) @(negedge clk);

    A = 532;B = 714;D = 745;C = 7512; //out_expected = 783700;
    repeat(10) @(negedge clk);

    $stop;

end
endmodule