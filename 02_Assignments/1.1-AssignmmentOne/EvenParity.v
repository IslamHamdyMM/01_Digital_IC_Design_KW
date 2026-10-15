module EvenParity(A,Out_With_Parity);

input  [7:0] A;
output [8:0] Out_With_Parity;

assign Out_With_Parity = {A,^A};
  
endmodule