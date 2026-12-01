COBC ?= cobc
BUILD_DIR := build
PROGRAM := $(BUILD_DIR)/euler_p1
SOURCE := euler_p1.cbl

.PHONY: all build test clean

all: build

build: $(PROGRAM)

$(PROGRAM): $(SOURCE)
	mkdir -p $(BUILD_DIR)
	$(COBC) -x -o $(PROGRAM) $(SOURCE)

test:
	./tests/test_euler_p1.sh

clean:
	rm -rf $(BUILD_DIR)
