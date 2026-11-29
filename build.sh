#!/bin/bash
g++ -std=c++20 -Wall -Wextra -Wpedantic -O2 -Iinclude src/main.cpp -o chip8.exe && ./chip8.exe
