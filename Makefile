# Makefile for C++ project
# Define compiler and flags
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
DEBUG_FLAGS = -g -O0
RELEASE_FLAGS = -O3

# Define source and object directories
SRCDIR = src
OBJDIR = obj
BINDIR = bin
TESTDIR = test

# Find all source files
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/program
TEST_TARGET = $(BINDIR)/test_program

# Default target
all: build

# Build target
build: $(TARGET)

# Create necessary directories
$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

# Compile source files
$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) $(DEBUG_FLAGS) -c $< -o $@

# Link executable
$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $(DEBUG_FLAGS) $^ -o $@ 

# Test target (assumes test files exist in test directory)
test: $(TEST_TARGET)
	@echo "Running tests..."
	./$(TEST_TARGET)

$(TEST_TARGET): $(OBJECTS) $(wildcard $(TESTDIR)/*.cpp) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $(DEBUG_FLAGS) $(OBJECTS) $(TESTDIR)/*.cpp -o $@

# Clean target
clean:
	rm -rf $(OBJDIR) $(BINDIR)

# Debug build
debug: CXXFLAGS += -DDEBUG
debug: $(TARGET)

# Release build
release: CXXFLAGS += $(RELEASE_FLAGS)
release: $(TARGET)

# Help target
help:
	@echo "Available targets:"
	@echo "  all     - Build the program (default)"
	@echo "  build   - Build the program"
	@echo "  test    - Build and run tests"
	@echo "  clean   - Remove generated files"
	@echo "  debug   - Build with debug flags"
	@echo "  release - Build with release optimization"
	@echo "  help    - Show this help message"

.PHONY: all build test clean debug release help