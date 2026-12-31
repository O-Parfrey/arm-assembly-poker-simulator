# ARM Assembly Poker Simulator

A five-card, console-based poker simulator written in ARM Assembly for Raspberry Pi, developed as a CSCI 212 (Machine Organization and Assembly) academic project at Palomar College in December 2026.

## Features

- Initializes and shuffles a standard 52-card deck.
- Deals five cards and lets the player choose cards to replace.
- Displays the initial and final hands and classifies poker hands, including straights, flushes, full houses, and royal flushes.
- Packs five six-bit card values into a single 32-bit value.
- Uses bitmasks and shifts for card extraction, replacement, rank tracking, and duplicate-selection checks.
- Calls C standard library functions for console input/output, random number generation, and binary file operations.

## Technology

- ARMv7 (32-bit ARM / AArch32) assembly
- Raspberry Pi / 32-bit Raspberry Pi OS
- GNU toolchain: GCC and Make

## Build and run

Use a compatible 32-bit ARM Linux environment with GCC and Make installed. From the repository directory:

```sh
make
./play_poker
```

The program creates a temporary `deck.dat` file in the working directory. Select cards 1–5 to replace, or enter 0 to finish selecting cards. To remove generated files and the executable, run:

```sh
make clean
```

## Source files

| File | Purpose |
| --- | --- |
| `main.s` | Coordinates the deck, dealing, input, replacement, display, and evaluation. |
| `shuffle_cards.s` | Initializes and shuffles the deck. |
| `print_cards.s` | Displays the suits and ranks of the five cards. |
| `print_poker.s` | Determines the hand classification using rank counts and bitmasks. |
| `user_input.s` | Validates and packs player replacement selections. |
| `replace_card.s` | Replaces selected cards using packed indices and masks. |
| `mod.s` | Computes integer remainders. |
| `Makefile` | Compiles and links the assembly modules into `play_poker`. |

## Project status

Completed academic submission. The original submitted source files are preserved in this repository. This is an educational simulator rather than a full wagering game or production poker engine.
