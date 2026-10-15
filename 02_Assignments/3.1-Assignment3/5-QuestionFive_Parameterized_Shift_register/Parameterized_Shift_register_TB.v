module Parameterized_Shift_register_TB ();
parameter LOAD_AVALUE_tb = 2; 
parameter LOAD_SVALUE_tb = 4;
parameter SHIFT_WIDTH_tb = 8;
parameter SHIFT_DIRECTION_tb = "LEFT";

reg sclr_tb,sset_tb,shiftin_tb,load_tb,clock_tb,enable_tb,aclr_tb,aset_tb;
reg [SHIFT_WIDTH_tb-1:0] data_tb;
wire shiftout_dut;
wire [SHIFT_WIDTH_tb-1:0] q_dut; 

Parameterized_Shift_register #(.LOAD_AVALUE(LOAD_AVALUE_tb),.LOAD_SVALUE(LOAD_SVALUE_tb),
                               .SHIFT_WIDTH(SHIFT_WIDTH_tb),.SHIFT_DIRECTION(SHIFT_DIRECTION_tb))
                           DUT(.sclr(sclr_tb),.sset(sset_tb),.shiftin(shiftin_tb),.load(load_tb),.clock(clock_tb),
                           .enable(enable_tb),.aclr(aclr_tb),.aset(aset_tb),.data(data_tb),.shiftout(shiftout_dut),.q(q_dut));

//Clock Generation
initial begin
    clock_tb = 0;
    forever begin
        #1 clock_tb = ~clock_tb;
    end
end

initial begin
    aclr_tb = 1;
    aset_tb = 1;

    repeat(10) begin
        sclr_tb    = $random;
        sset_tb    = $random;
        shiftin_tb = $random;
        load_tb    = $random;
        enable_tb  = $random;
        data_tb    = $random;

        @(negedge clock_tb);
        if(q_dut != 0) begin
        $display("Error - in the Parameterized_Shift_register");
        $stop; 
        end
    end

    aclr_tb = 0;
    aset_tb = 1;

    repeat(10) begin
        sclr_tb    = $random;
        sset_tb    = $random;
        shiftin_tb = $random;
        load_tb    = $random;
        enable_tb  = $random;
        data_tb    = $random;

        @(negedge clock_tb);
        if(q_dut != LOAD_AVALUE_tb) begin
        $display("Error - in the Parameterized_Shift_register");
        $stop; 
        end
    end

    aclr_tb = 0;
    aset_tb = 0;
    sclr_tb = 1;
    sset_tb = 1;

    repeat(10) begin
        shiftin_tb = $random;
        load_tb    = $random;
        enable_tb  = $random;
        data_tb    = $random;

        @(negedge clock_tb);
        if(enable_tb && q_dut != 0) begin
        $display("Error - in the Parameterized_Shift_register");
        $stop; 
        end
    end

    aclr_tb = 0;
    aset_tb = 0;
    sclr_tb = 0;
    sset_tb = 1;

    repeat(10) begin
        shiftin_tb = $random;
        load_tb    = $random;
        enable_tb  = $random;
        data_tb    = $random;

        @(negedge clock_tb);
        if(enable_tb && q_dut != LOAD_SVALUE_tb ) begin
        $display("Error - in the Parameterized_Shift_register");
        $stop; 
        end
    end

    aclr_tb = 0;
    aset_tb = 0;
    sclr_tb = 0;
    sset_tb = 0;
    load_tb = 1;

    repeat(10) begin
        shiftin_tb = $random;
        enable_tb  = $random;
        data_tb    = $random;

        @(negedge clock_tb);
        if(enable_tb && q_dut != data_tb) begin
        $display("Error - in the Parameterized_Shift_register");
        $stop; 
        end
    end

    aclr_tb = 0;
    aset_tb = 0;
    sclr_tb = 0;
    sset_tb = 0;
    load_tb = 0;

    shiftin_tb = 1; enable_tb = 1; data_tb = 5;
    @(negedge clock_tb);
    @(negedge clock_tb);


    shiftin_tb = 0; enable_tb = 1; data_tb = 5;
    @(negedge clock_tb);
    @(negedge clock_tb);

    $stop;

end


endmodule //Parameterized_Shift_register_TB