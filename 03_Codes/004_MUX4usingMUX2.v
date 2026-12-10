module mux4(in0,in1,in2,in3,sel,out);

    input [1:0] in0,in1,in2,in3;
    input [1:0] sel;
    output out;

    wire w1,w2;

    MUX2 m1(.sel(sel[0],.in0(in0),.in1(in1),.out(w1)));
    MUX2 m2(.sel(sel[0],.in0(in2),.in1(in3),.out(w2)));
    MUX2 m3(.sel(sel[1],.in0(w1),.in1(w2),.out(out)));

endmodule