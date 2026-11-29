CXX = g++
CXXFLAGS = -std=c++20 -Wall -Wextra -Wpedantic -O2 -Iinclude

all:
	$(CXX) $(CXXFLAGS) src/main.cpp -o chip8.exe

run: all
	./chip8.exe
