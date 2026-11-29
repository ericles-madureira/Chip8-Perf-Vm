#pragma once
#include <array>
#include <cstdint>
struct Chip8 {
    std::uint16_t programCounter = 0x200;
    std::uint16_t indexRegister{};
    std::array<std::uint16_t, 16> stack{};
    std::array<std::uint8_t, 16> registers{};
    std::uint8_t stackPointer{};
    std::array<std::uint8_t, 4096> memory{};
};
