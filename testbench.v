`timescale 1ns/1ps

module traffic_light_tb;

reg clk;
reg reset;

wire [2:0] road_a;
wire [2:0] road_b;

traffic_light uut (
    .clk(clk),
    .reset(reset),
    .road_a(road_a),
    .road_b(road_b)
);

// Clock generation
always #5 clk = ~clk;

// Test procedure
initial begin
    $dumpfile("traffic_light.vcd");
    $dumpvars(0, traffic_light_tb);

    clk = 0;
    reset = 1;

    #10 reset = 0;
    #80;
    $finish;
end

// Display output
initial begin
    $monitor("Time=%0t Reset=%b State=%b Road_A=%b Road_B=%b",
             $time, reset, uut.state, road_a, road_b);
end

endmodule
