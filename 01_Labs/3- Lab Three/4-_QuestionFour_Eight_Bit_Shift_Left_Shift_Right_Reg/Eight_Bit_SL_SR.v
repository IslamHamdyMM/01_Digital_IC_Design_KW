module SL_SR(C,SI,LEFT_RIGHT,rst,PO);

input C,SI,LEFT_RIGHT,rst;
output [7:0] PO;

always @(posedge C or posedge rst) begin
    if(rst)
    PO <= 8'h00;
    else if(LEFT_RIGHT)
    PO <= {SI,PO[7:1]};
    else
    PO <= {PO[6:0],SI};    
end

endmodule