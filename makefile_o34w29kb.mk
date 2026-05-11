CC = gcc
CFLAGS = -Wall -Wextra -O2

all: program

program: main.c
$(CC) $(CFLAGS) -o program main.c

clean:
rm -f program

.PHONY: all clean
