module morse_decoder(
    input clk,
    input signal_in,      // dot or dash input
    output reg [7:0] decoded_char
);
    // Simplified decoder logic
    always @(posedge clk) begin
        if (signal_in)
            decoded_char <= "A"; // demo decoding
        else
            decoded_char <= "B";
    end
endmodule
