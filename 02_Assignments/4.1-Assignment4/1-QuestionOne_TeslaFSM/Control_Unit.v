module Control_Unit(speed_limit,car_Speed,leading_distance,clk,rst,unlock_doors,accelerate_car);

parameter MIN_DISTANCE = 7'd40;
parameter STOP = 2'b00;
parameter ACCELERATE = 2'b01;
parameter DECELERATE = 2'b10;


input clk,rst; 
input [7:0] speed_limit,car_Speed;
input [6:0] leading_distance;
output unlock_doors,accelerate_car;

reg [1:0] cs,ns;
    
//Next state logic
always @(cs, leading_distance, car_Speed, speed_limit) begin
    case (cs)
        STOP:
        if(leading_distance < MIN_DISTANCE)
            ns = STOP;
        else
            ns = ACCELERATE;
        ACCELERATE:
        if(leading_distance >= MIN_DISTANCE && car_Speed < speed_limit)
            ns = ACCELERATE;
        else if(leading_distance < MIN_DISTANCE || car_Speed > speed_limit)
            ns = DECELERATE;
        DECELERATE:
        if(car_Speed == 0)
            ns = STOP;
        else if(leading_distance < MIN_DISTANCE || car_Speed > speed_limit)
            ns = DECELERATE;
        else if(leading_distance >= MIN_DISTANCE && car_Speed < speed_limit)
            ns = ACCELERATE;
        default: ns = STOP;
    endcase 
end

//state memory
always @(posedge clk or posedge rst) begin
    if(rst) begin
        cs <= STOP;
    end
    else begin
        cs <= ns;
    end
end

//output logic
assign unlock_doors   = (cs == STOP) ? 1'b1 : 1'b0;
assign accelerate_car = (cs == ACCELERATE) ? 1'b1 : 1'b0;

endmodule