# Chip8-Perf-Vm

<p align="center">
  <a href="#english">🇺🇸 English</a> &nbsp;|&nbsp; <a href="#português-br">🇧🇷 Português (BR)</a>
</p>

<p align="center">
  <strong>Native C++20 CHIP-8 Virtual Machine / "Emulator"</strong><br>
  <em>Work in Progress — Built manually from scratch for instruction-level study and high performance.</em>
</p>

---

<a id="english"></a>

## 🇺🇸 English

### About the Project

**Chip8-Perf-Vm** is a native **C++20** implementation of a **CHIP-8 virtual machine** (commonly referred to as an "emulator"), written **manually from scratch** as **one of three personal projects** focused on:

- **Instruction-level understanding:** implementing the fetch–decode–execute cycle, opcodes, registers, stack, timers, and memory layout directly.
- **Hands-on low-level learning:** building every component by hand without hiding behind high-level abstractions or copy-pasted boilerplate.
- **High performance:** leveraging modern native C++20 (`-O2`, strict compiler warnings, fixed-size stack-allocated `std::array` structures, and cache-friendly memory layout) to keep execution fast and predictable.

> **Why "emulator" in quotes?**  
> Technically, CHIP-8 is not a physical CPU — it is an **interpreted bytecode virtual machine** originally created in the 1970s so games could run more easily across different microcomputers. Because implementing it follows the exact same fundamentals as CPU emulation (memory bus, registers, program counter, call stack, opcode decoding, display & input), it is widely treated as the classic gateway to emulator development.

### Architecture & Design Principles

- **Language & Standard:** Native C++20 (`g++ -std=c++20`)
- **Strict Compilation:** `-Wall -Wextra -Wpedantic -O2`
- **Predictable Memory Layout:**
  - `4 KB` (`4096` bytes) of addressable RAM (`0x200` program entry point)
  - `16` general-purpose 8-bit registers (`V0`–`VF`)
  - `16`-level call stack + Stack Pointer (`SP`)
  - 16-bit Program Counter (`PC`) and Index Register (`I`)
- **Manual Craftsmanship:** Every line of code is written and tested manually to solidify computer architecture and systems programming concepts.

### Project Structure

```text
Chip8-Perf-Vm/
├── include/
│   └── chip8.hpp       # Core VM state (registers, stack, memory, PC, I)
├── src/
│   └── main.cpp        # Entry point and execution loop
├── makefile            # Build & run targets (g++ C++20, -O2)
├── build.sh            # Quick build-and-run helper script
└── .clang-format       # Code formatting rules
```

### Build & Run

**Prerequisites:** `g++` with C++20 support and `make` (or Bash for `build.sh`).

Using `make`:
```bash
make        # Compile chip8.exe
make run    # Compile and execute
```

Or using the shell script:
```bash
./build.sh
```

### Status

🚧 **In active development** — being built step by step by hand.

---

<a id="português-br"></a>

## 🇧🇷 Português (BR)

### Sobre o Projeto

**Chip8-Perf-Vm** é uma implementação nativa em **C++20** de uma **máquina virtual CHIP-8** (popularmente chamada de "emulador"), desenvolvida **manualmente do zero** como **um de três projetos pessoais** voltados para:

- **Nível de instrução:** implementar diretamente o ciclo *fetch–decode–execute* (busca, decodificação e execução), opcodes, registradores, pilha (*stack*), temporizadores e mapa de memória.
- **Aprendizado prático de baixo nível:** construir cada parte na mão, entendendo o funcionamento interno de uma arquitetura computacional sem depender de código pronto.
- **Alto desempenho:** usar C++20 nativo (`-O2`, warnings estritos do compilador, estruturas de tamanho fixo com `std::array` e layout de memória amigável ao cache) para manter a execução rápida, enxuta e previsível.

> **Por que "emulador" entre aspas?**  
> Tecnicamente, o CHIP-8 não é um processador físico — ele é uma **máquina virtual interpretada** criada nos anos 1970 para facilitar a portabilidade de jogos entre microcomputadores. Como sua implementação segue exatamente os mesmos fundamentos de um emulador de CPU (memória, registradores, *program counter*, pilha de chamadas, decodificação de instruções, vídeo e entrada), ele é a porta de entrada clássica para desenvolvimento de emuladores.

### Arquitetura e Princípios

- **Linguagem e Padrão:** C++20 nativo (`g++ -std=c++20`)
- **Compilação Estrita:** `-Wall -Wextra -Wpedantic -O2`
- **Layout de Memória Previsível:**
  - `4 KB` (`4096` bytes) de memória RAM endereçável (início dos programas em `0x200`)
  - `16` registradores de propósito geral de 8 bits (`V0`–`VF`)
  - Pilha (*stack*) de `16` níveis + *Stack Pointer* (`SP`)
  - *Program Counter* (`PC`) e Registrador de Índice (`I`) de 16 bits
- **Construção Manual:** Todo o código está sendo escrito e estudado manualmente para consolidar fundamentos de arquitetura de computadores e programação de sistemas.

### Estrutura do Projeto

```text
Chip8-Perf-Vm/
├── include/
│   └── chip8.hpp       # Estado central da VM (registradores, stack, memória, PC, I)
├── src/
│   └── main.cpp        # Ponto de entrada e loop de execução
├── makefile            # Regras de compilação e execução (g++ C++20, -O2)
├── build.sh            # Script rápido de build e execução
└── .clang-format       # Padrão de formatação do código
```

### Compilação e Execução

**Pré-requisitos:** `g++` com suporte a C++20 e `make` (ou Bash para o `build.sh`).

Usando `make`:
```bash
make        # Compila o chip8.exe
make run    # Compila e executa
```

Ou usando o script:
```bash
./build.sh
```

### Status

🚧 **Em desenvolvimento ativo** — sendo construído passo a passo manualmente.
