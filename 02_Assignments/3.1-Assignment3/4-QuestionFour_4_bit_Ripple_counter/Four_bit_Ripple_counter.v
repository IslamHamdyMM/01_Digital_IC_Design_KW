module Four_bit_Ripple_counter(clk,rstn,out);

input clk,rstn;
output [3:0] out;

wire clk_q1,clk_q2,clk_q3,clk_q4;

D_FF ff1(.clk(clk),.rstn(rstn),.d(out[0]),.q_bar(out[0]),.q(clk_q1));
D_FF ff2(.clk(clk_q1),.rstn(rstn),.d(out[1]),.q_bar(out[1]),.q(clk_q2));
D_FF ff3(.clk(clk_q2),.rstn(rstn),.d(out[2]),.q_bar(out[2]),.q(clk_q3));
D_FF ff4(.clk(clk_q3),.rstn(rstn),.d(out[3]),.q_bar(out[3]),.q(clk_q4));

endmodule