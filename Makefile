CC = gcc
CFLAGS = -std=c99 -Wall -I$(INCLUDE_DIR)
SRC_DIR = src
INCLUDE_DIR = include
BIN_DIR = bin

SRC = $(wildcard $(SRC_DIR)/*.c)
OBJ = $(SRC:$(SRC_DIR)/%.c=$(SRC_DIR)/%.o)
DEPS = $(wildcard $(INCLUDE_DIR)/*.h)
TARGET = $(BIN_DIR)/carBase

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJ)
	@mkdir -p $(BIN_DIR)
	$(CC) $(CFLAGS) -o $@ $^

$(SRC_DIR)/%.o: $(SRC_DIR)/%.c $(DEPS)
	$(CC) $(CFLAGS) -c -o $@ $<

clean:
	rm -f $(OBJ) $(TARGET)
	rm -rf $(BIN_DIR)
