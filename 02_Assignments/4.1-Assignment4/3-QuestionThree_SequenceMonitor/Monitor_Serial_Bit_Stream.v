module Monitor_Serial_Bit_Stream(Din,clk,rst,ERR);

parameter Start    = 3'b000;
parameter D0_is_1  = 3'b001;
parameter D1_is_1  = 3'b010;
parameter D0_not_1 = 3'b011;
parameter D1_not_1 = 3'b100;

input clk,rst,Din; 
output ERR;

reg [2:0] cs,ns;
    
//Next state logic
always @(cs or Din) begin
    case (cs)
        Start:
        if(Din) 
            ns = D0_is_1;
        else
            ns = D0_not_1;
        D0_is_1:
        if(Din)
            ns = D1_is_1;
        else
            ns = D1_not_1;
        D0_not_1:
            ns = D1_not_1;
        D1_is_1:
            ns = Start;
        D1_not_1:
            ns = Start;
        default: ns = Start; 
    endcase 
end

//state memory
always @(posedge clk or posedge rst) begin
    if(rst) begin
        cs <= Start;
    end
    else begin
        cs <= ns;
    end
end

//output logic
assign ERR = (cs == D1_is_1 && Din == 1) ? 1'b1 : 1'b0;
endmodule