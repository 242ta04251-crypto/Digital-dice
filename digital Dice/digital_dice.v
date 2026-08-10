//============================================================
// Digital Dice using Verilog HDL
// Description : 1 to 6 Digital Dice
//============================================================

`timescale 1ns/1ps

module digital_dice (
    input  wire       clk,
    input  wire       reset,
    input  wire       roll,
    output reg  [2:0] dice
);

    // Dice operation
    always @(posedge clk or posedge reset) begin
        if (reset)
            dice <= 3'd1;
        else if (roll) begin
            if (dice == 3'd6)
                dice <= 3'd1;
            else
                dice <= dice + 3'd1;
        end
    end

endmodule
