# Lab 5 - Poker
# CSCI 212

CC = gcc
TARGET = play_poker

OBJS = main.o mod.o shuffle_cards.o print_cards.o \
       print_poker.o user_input.o replace_card.o

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) -no-pie -o $(TARGET) $(OBJS)

%.o: %.s
	$(CC) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET) deck.dat

.PHONY: all clean
