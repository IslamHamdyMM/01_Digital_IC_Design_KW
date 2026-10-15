module alu_tb();

reg [3:0] A_tb,B_tb;
reg [1:0] opcode_tb;
reg rst_tb,clk_tb;
reg  [7:0] out_expected;
wire [7:0] out_dut;

alu DUT(.A(A_tb),.B(B_tb),.opcode(opcode_tb),.rst(rst_tb),.clk(clk_tb),.out(out_dut));

//clock generation
initial begin
    clk_tb = 0;
    forever
    #1 clk_tb = ~clk_tb;
end

initial begin
    rst_tb = 1;
    A_tb = 1;
    B_tb = 1;
    opcode_tb = 1;

    @(negedge clk_tb);
    rst_tb = 0;
    repeat(50) begin
      A_tb = $random;
      B_tb = $random;
      opcode_tb = $random;
      @(negedge clk_tb);
      @(negedge clk_tb);

      case (opcode_tb)
        2'b01: out_expected = A_tb * B_tb;
        2'b10: out_expected = A_tb | B_tb;
        2'b11: out_expected = A_tb & B_tb;
             default: out_expected = A_tb + B_tb;
      endcase
      @(negedge clk_tb);
      
      if (out_dut != out_expected) begin
         $display("Error - Alu output is incorrect");
         $stop; 
      end
    end
    $stop;
end
endmodule