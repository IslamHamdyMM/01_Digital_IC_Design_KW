// Using Conditional Operator
module MUX2(in0,in1,out,sel);
    input [1:0] in0,in1;
    input sel;
    output [1:0] out;

    assign out = (sel == 1)? in0 : in1; 

endmodule