module TwoToOneMUX_A(I0,I1,S0,S0_Bar,Y);

input I0,I1,S0,S0_Bar;
output Y;
wire T1,T2;

not(S0_Bar,S0);
and(T1,I0,S0_Bar);
and(T2,I1,S0);
or (Y,T1,T2);
    
endmodule