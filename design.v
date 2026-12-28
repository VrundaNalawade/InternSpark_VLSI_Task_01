module traffic_light(
    input clk,
    input reset,
    output reg [2:0] road_a,
    output reg [2:0] road_b
);

parameter RED    = 3'b100;
parameter YELLOW = 3'b010;
parameter GREEN  = 3'b001;

reg [1:0] state;

always @(posedge clk or posedge reset)
begin
    if (reset)
        state <= 2'b00;
    else
        state <= state + 1;
end

always @(*)
begin
    case(state)
        2'b00: begin
            road_a = GREEN;
            road_b = RED;
        end
        2'b01: begin
            road_a = YELLOW;
            road_b = RED;
        end
        2'b10: begin
            road_a = RED;
            road_b = GREEN;
        end
        2'b11: begin
            road_a = RED;
            road_b = YELLOW;
        end
        default: begin
            road_a = RED;
            road_b = RED;
        end
    endcase
end

endmodule
