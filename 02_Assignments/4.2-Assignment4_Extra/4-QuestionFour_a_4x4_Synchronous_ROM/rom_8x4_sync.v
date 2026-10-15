module rom_8x4_sync(
    input [2:0] Address,
    input clk,rst,
    output reg [3:0] data_out
);

always @(posedge clk) begin
    if (rst) begin
        data_out <= 0;
    end
    else begin
        case (Address)
            0: data_out <= 4'b0001;
            1: data_out <= 4'b0010;
            2: data_out <= 4'b0100;
            3: data_out <= 4'b1000;
            4: data_out <= 4'b0001;
            5: data_out <= 4'b0010;
            6: data_out <= 4'b0100;
            7: data_out <= 4'b1000;
        endcase
    end
end

    
endmodule