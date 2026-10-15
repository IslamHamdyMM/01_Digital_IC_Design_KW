module TwoToOneMUX_NAND(I0,I1,S0,S0_Bar,Y);

input I0,I1,S0,S0_Bar;
output Y;
wire T1,T2;

nand(S0_Bar,S0,S0);
nand(T1,I0,S0_Bar);
nand(T2,I1,S0);
nand(Y,T1,T2);
    
endmodule