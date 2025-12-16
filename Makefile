CC = gcc
BUILD_DIR = build
SRC_FILES = source/palindrome.c
TEST_FILES = test/is_pal.c

.PHONY: all test clean

all: test

test: $(BUILD_DIR)/test_runner

$(BUILD_DIR)/test_runner: $(SRC_FILES) $(TEST_FILES)
	@mkdir -p $(BUILD_DIR)
	$(CC) $(SRC_FILES) $(TEST_FILES) -o $(BUILD_DIR)/test_runner
	@echo "Running tests..."
	./$(BUILD_DIR)/test_runner
	@echo "All tests completed and successful."

clean:
	@rm -rf $(BUILD_DIR)
	@echo "Cleaned build directory."