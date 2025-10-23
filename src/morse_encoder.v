module morse_encoder(
    input clk,
    input [7:0] data_in,     // ASCII input character
    output reg led_out,
    output reg done
);
    reg [15:0] morse_pattern;
    reg [4:0] index;
    reg [23:0] counter;
    parameter DOT = 24'd5_000_000;   // adjust for timing
    parameter DASH = 24'd15_000_000;
    parameter GAP = 24'd5_000_000;

    always @(posedge clk) begin
        case (data_in)
            "A": morse_pattern <= 16'b01_111;  // .-
            "B": morse_pattern <= 16'b111_01_01_01; // -...
            default: morse_pattern <= 16'b0;
        endcase
    end

    // Simple LED blink pattern generator
    always @(posedge clk) begin
        if (counter < DOT)
            led_out <= 1'b1;
        else if (counter < DOT + GAP)
            led_out <= 1'b0;
        else begin
            counter <= 0;
            done <= 1'b1;
        end
        counter <= counter + 1;
    end
endmodule
