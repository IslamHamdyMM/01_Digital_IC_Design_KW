module Control_Unit_tb();

reg clk,rst; 
reg [7:0] speed_limit,car_Speed;
reg [6:0] leading_distance;
wire unlock_doors,accelerate_car;

Control_Unit DUT(speed_limit,car_Speed,leading_distance,clk,rst,unlock_doors,accelerate_car);

//Clk Generation
initial begin
    clk = 0;
    forever begin
        #1 clk = ~clk;
    end
end

initial begin
    rst = 1;
    @(negedge clk);

    rst = 0;
    //leading_distance < MIN_DISTANC {stay in STOP state}
    leading_distance = 7'd35;
    car_Speed   = $random;
    speed_limit = $random;
    @(negedge clk);

    //leading_distance >= MIN_DISTANC {transition to ACCELERATE state}
    leading_distance = 7'd45;
    car_Speed   = $random;
    speed_limit = $random;
    @(negedge clk);
     
    //leading_distance >= MIN_DISTANC && car_Speed < speed_limit {stay in ACCELERATE state}
    leading_distance = 7'd45;
    car_Speed   = 8'd50;
    speed_limit = 8'd60;
    @(negedge clk);

    //leading_distance < MIN_DISTANC || car_Speed > speed_limit {transition to DECELERATE state}
    leading_distance = 7'd25; // leading_distance < MIN_DISTANC ==> True
    car_Speed   = 8'd40; //car_Speed < speed_limit ==> False
    speed_limit = 8'd50;
    @(negedge clk);

    //leading_distance < MIN_DISTANC || car_Speed > speed_limit {Stay in DECELERATE state}
    leading_distance = 7'd55; //leading_distance > MIN_DISTANC ==> False
    car_Speed   = 8'd60; //car_Speed > speed_limit ==> True
    speed_limit = 8'd40;
    @(negedge clk);

    //leading_distance < MIN_DISTANC || car_Speed > speed_limit {Stay in DECELERATE state}
    leading_distance = 7'd30; //leading_distance < MIN_DISTANC ==> True
    car_Speed   = 8'd60; //car_Speed > speed_limit ==> True
    speed_limit = 8'd40;
    @(negedge clk);

    //leading_distance >= MIN_DISTANC && car_Speed < speed_limit {transition to ACCELERATE state}
    leading_distance = 7'd60;
    car_Speed   = 8'd50;
    speed_limit = 8'd70;
    @(negedge clk);

    //leading_distance < MIN_DISTANC || car_Speed > speed_limit {transition to DECELERATE state}
    leading_distance = 7'd25; // leading_distance < MIN_DISTANC ==> True
    car_Speed   = 8'd40; //car_Speed < speed_limit ==> False
    speed_limit = 8'd50;
    @(negedge clk);

    //car_Speed == 0 {transition to STOP state}
    car_Speed   = 8'd0;
    leading_distance = $random;
    speed_limit      = $random;
    @(negedge clk);
    $stop;
end

endmodule //Control_Unit_tb