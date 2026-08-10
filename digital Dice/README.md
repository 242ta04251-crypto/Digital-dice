# Digital Dice using Verilog

## Description

This project implements a simple Digital Dice using Verilog HDL.

The dice produces values from **1 to 6**. When the `roll` input is activated, the dice advances to the next value. After 6, it returns to 1.

## Dice Sequence

```text
1 → 2 → 3 → 4 → 5 → 6 → 1 → ...
```

## Files

* `digital_dice.v` — Digital Dice design
* `digital_dice_tb.v` — Testbench
* `README.md` — Project documentation
* `.gitignore` — Files excluded from Git

## Inputs

| Signal  | Description              |
| ------- | ------------------------ |
| `clk`   | Clock signal             |
| `reset` | Active-high reset        |
| `roll`  | Rolls the dice when HIGH |

## Output

| Signal      | Description            |
| ----------- | ---------------------- |
| `dice[2:0]` | Dice value from 1 to 6 |

## Simulation

Compile:

```bash
iverilog -o digital_dice_sim digital_dice.v digital_dice_tb.v
```

Run:

```bash
vvp digital_dice_sim
```

The testbench also generates a `digital_dice.vcd` waveform file for viewing in GTKWave.

## Tools Used

* Verilog HDL
* Visual Studio Code
* Icarus Verilog
* GTKWave

## Author

Add your name here.

