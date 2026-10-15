module simple_ALU #(parameter L = 4)(input [L-1:0] A, B, input [1:0] sel, output [L-1:0] out);

  always@(*) begin
    case(sel)
      2'b00: out = A + B;     // out = A + B
      2'b01: or(out, A, B);   // out = A | B
      2'b10: out = A * B;     // out = A * B
      default: out = A;       // out = A
    endcase
  end

endmodule

