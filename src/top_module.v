module top_module(
    input clk,
    input [7:0] char_in,
    output led_out,
    output [7:0] decoded_out
);
    wire done;

    morse_encoder enc(
        .clk(clk),
        .data_in(char_in),
        .led_out(led_out),
        .done(done)
    );

    morse_decoder dec(
        .clk(clk),
        .signal_in(led_out),
        .decoded_char(decoded_out)
    );
endmodule
