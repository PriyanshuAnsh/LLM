# ---------- Settings ----------
CC   = clang

# Build mode: debug (default) or release. Override with: make MODE=release
MODE ?= release

SRC_DIR   = src
TEST_DIR  = tests
BUILD_DIR = build
BIN_DIR   = bin

COMMON_FLAGS = -std=c11 -Wall -Wextra -I$(SRC_DIR)

ifeq ($(strip $(MODE)), debug)
    CFLAGS  = $(COMMON_FLAGS) -g -O0 -fsanitize=address,undefined
    LDFLAGS = -fsanitize=address,undefined
else
     CFLAGS  = $(COMMON_FLAGS) -O2
     LDFLAGS =
endif

# Every .o depends on all headers, so editing any header rebuilds everything.
HEADERS = $(wildcard $(SRC_DIR)/*.h)

# ---------- Targets ----------
TESTS = $(BIN_DIR)/test_utils

.PHONY: all test clean

all: $(TESTS)

# Link step: combine object files into an executable.
$(BIN_DIR)/test_utils: $(BUILD_DIR)/test_utils.o $(BUILD_DIR)/utils.o | $(BIN_DIR)
	$(CC) $(LDFLAGS) $^ -o $@

# Compile step: one .o per .c file (-c means compile only, no linking).
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c $(HEADERS) | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/%.o: $(TEST_DIR)/%.c $(HEADERS) | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

# Create output folders if missing (order-only prerequisites, after the |).
$(BUILD_DIR) $(BIN_DIR):
	mkdir -p $@

# Build and run the utils test on a known file.
test: $(TESTS)
	./$(BIN_DIR)/test_utils $(TEST_DIR)/test_utils.c

clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)