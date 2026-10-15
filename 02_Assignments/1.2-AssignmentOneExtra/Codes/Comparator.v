module comparator(In,Out);

input [2:0] In;
output Out;

assign Out = ~(|In);

endmodule