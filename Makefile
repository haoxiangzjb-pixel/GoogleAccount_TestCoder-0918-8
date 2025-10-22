# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
TARGET = main
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)
TEST_TARGET = test
TEST_SOURCES = $(wildcard test_*.cpp)
TEST_OBJECTS = $(TEST_SOURCES:.cpp=.o)

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test: $(TEST_TARGET)
	@echo "Running tests..."
	./$(TEST_TARGET)

$(TEST_TARGET): $(TEST_OBJECTS)
	$(CXX) $(CXXFLAGS) -o $@ $^

# Clean target
.PHONY: clean
clean:
	rm -f *.o $(TARGET) $(TEST_TARGET)
	@echo "Clean completed!"

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build - Compile the project"
	@echo "  test  - Run tests"
	@echo "  clean - Remove generated files"
	@echo "  help  - Show this help message"