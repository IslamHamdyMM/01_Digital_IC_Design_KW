module DSP(A,B,C,D,clk,rst_n,P);

parameter OPERATION = "ADD"; //or SUBTRACT

input [17:0] A,B,D;
input [47:0] C;
input clk,rst_n;
output reg [47:0] P;

reg [17:0] A_reg1_out,A_reg2_out,B_reg1_out,D_reg1_out;
reg [47:0] C_reg1_out,ADD_SUB_Out2,multiplier_out,multiplier_out_reg3;
reg [17:0] ADD_SUB_Out1,ADD_SUB_Out1_reg2;

always @(posedge clk) begin
    if(~rst_n) begin
        A_reg1_out <= 0;
        B_reg1_out <= 0;
        D_reg1_out <= 0;
        C_reg1_out <= 0;
    end
    else begin
    A_reg1_out <= A;
    B_reg1_out <= B;
    D_reg1_out <= D;
    C_reg1_out <= C;
    end
end

always @(posedge clk) begin
    if(~rst_n) begin
        A_reg2_out        <= 0;
        ADD_SUB_Out1_reg2 <= 0;
    end
    else begin
        if(OPERATION == "SUBTRACT") begin
            ADD_SUB_Out1 <= D_reg1_out - B_reg1_out;
        end
        else begin
            ADD_SUB_Out1 <= D_reg1_out + B_reg1_out;        
        end

        ADD_SUB_Out1_reg2 <= ADD_SUB_Out1;
        A_reg2_out <= A_reg1_out;
    end
end

always @(posedge clk) begin
    if(~rst_n) begin
        multiplier_out_reg3 <= 0;
    end
    else begin
        multiplier_out <= ADD_SUB_Out1_reg2 * A_reg2_out;
        multiplier_out_reg3 <= multiplier_out;
    end
end

always @(posedge clk) begin
    if(~rst_n) begin
        P <= 0;
    end
    else begin

    if(OPERATION == "SUBTRACT") begin
        ADD_SUB_Out2 <= multiplier_out_reg3 - C_reg1_out;
    end
    else begin
        ADD_SUB_Out2 <= multiplier_out_reg3 + C_reg1_out;        
    end

    P <= ADD_SUB_Out2;
    end
    
end

 
endmodule