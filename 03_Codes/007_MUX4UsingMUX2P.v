module MUX4P #(parameter W4 = 1)
(
    input [W4-1:0] in0,in1,in2,in3;
    input [1:0] sel;
    output[W4-1:0] out;
)

    wire [W4-1:0] w1,w2;

    MUX2P #(.W2(W4)) (.in0(in0),.in1(in1),.sel(sel[0]),.out(w1));
    MUX2P #(.W2(W4)) (.in0(in2),.in1(in3),.sel(sel[0],.out(w2)));
    MUX2P #(.W2(W4)) (.in0(w1),.in1(w2),.sel(sel[1]),.out(out));

endmodule