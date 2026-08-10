//============================================================
// Testbench for Digital Dice
//============================================================

`timescale 1ns/1ps

module digital_dice_tb;

    reg clk;
    reg reset;
    reg roll;

    wire [2:0] dice;

    // Instantiate Digital Dice
    digital_dice uut (
        .clk(clk),
        .reset(reset),
        .roll(roll),
        .dice(dice)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Test sequence
    initial begin
        $dumpfile("digital_dice.vcd");
        $dumpvars(0, digital_dice_tb);

        clk = 0;
        reset = 1;
        roll = 0;

        // Release reset
        #10;
        reset = 0;

        // Roll the dice
        #10 roll = 1;
        #10 roll = 0;

        #10 roll = 1;
        #10 roll = 0;

        #10 roll = 1;
        #10 roll = 0;

        #10 roll = 1;
        #10 roll = 0;

        #10 roll = 1;
        #10 roll = 0;

        #10 roll = 1;
        #10 roll = 0;

        #10 roll = 1;
        #10 roll = 0;

        #20 $finish;
    end

    // Display simulation output
    initial begin
        $monitor("Time = %0t | Reset = %b | Roll = %b | Dice = %d",
                 $time, reset, roll, dice);
    end

endmodule
