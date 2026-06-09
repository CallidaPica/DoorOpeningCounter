# Makefile for building the dooropen binary

# MEMO
# 	# Outputs the target name
# 	echo $@

# 	# Outputs all prerequisites newer than the target
# 	echo $?

# 	# Outputs all prerequisites
# 	echo $^

# 	# Outputs the first prerequisite
# 	echo $<



CC := gcc
CFLAGS := -Wall -Wextra -std=c11 -O2
SRC_DIR := src
BUILD_DIR := build
BIN_DIR := bin
TARGET := $(BUILD_DIR)/dooropen
BIN := $(BIN_DIR)/$(notdir $(TARGET)).bin

SRCS := $(wildcard $(SRC_DIR)/*.c)

OBJS := $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRCS))

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

bin: $(TARGET)
	mkdir -p $(BIN_DIR) && objcopy -O binary $(TARGET) $(BIN)

clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)
