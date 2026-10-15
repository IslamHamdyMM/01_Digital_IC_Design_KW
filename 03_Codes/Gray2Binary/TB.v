module Gray2Binary_TB();

  // Signal declaration
  reg  [3:0] Gray_TB;
  wire [3:0] Bin_TB;

  // DUT Instantiation
  Gray2Binary #(4) DUT (.Bin(Bin_TB), .Gray(Gray_TB));

  // Test Stimulus Generator
  initial begin
    repeat (10) begin
      Gray_TB = $random ; 
      #10;
    end
    $stop;
  end

endmodule