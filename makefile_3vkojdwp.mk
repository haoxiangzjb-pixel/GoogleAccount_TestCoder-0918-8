# Makefile для компиляции программы на C

CC = gcc
CFLAGS = -Wall -Wextra -g
TARGET = program
SRC = main.c

all: $(TARGET)

$(TARGET): $(SRC)
$(CC) $(CFLAGS) -o $(TARGET) $(SRC)

clean:
rm -f $(TARGET)

.PHONY: all clean
