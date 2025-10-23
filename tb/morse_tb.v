`timescale 1ns / 1ps
module morse_tb();
    reg clk;
    reg [7:0] char_in;
    wire led_out;
    wire [7:0] decoded_out;

    top_module uut (
        .clk(clk),
        .char_in(char_in),
        .led_out(led_out),
        .decoded_out(decoded_out)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        char_in = "A";
        #1000;
        char_in = "B";
        #1000;
        $stop;
    end
endmodule
