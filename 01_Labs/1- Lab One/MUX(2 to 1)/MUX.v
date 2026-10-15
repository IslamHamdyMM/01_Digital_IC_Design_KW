module Mux2(In1,In2,Out,Sel);
input In1,In2,Sel;
output Out;
reg Out;

always @(*) // * = In1,In2,Out
begin
if(Sel)
Out = In1;
else
Out = In2;
end

endmodule