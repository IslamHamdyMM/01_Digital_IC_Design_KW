module mux2(in0,in1,sel,out);
    input  in0,in1,sel;
    output out;

    wire w1,w2,sel_bar;

    // <logic_gate> (<output>, <input1>, <input2>)
    
    and(w1,in1,sel);
    not(sel_bar,sel);
    and(w2,in0,sel_bar);
    or(out,w1,w2);

endmodule