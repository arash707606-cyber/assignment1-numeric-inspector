# Assignment 1: Numeric Data Inspector

## A. Project Overview

This project demonstrates basic x86-64 assembly programming using NASM. The Numeric Data Inspector declares integer values of different sizes, transfers them between memory and CPU registers, performs arithmetic operations, and stores the results in memory. The results are inspected using the SASM debugger rather than console output.

## B. Environment and Program Structure

The project uses SASM IDE, NASM assembler, x86-64 architecture, and Intel syntax.

- `.data` contains initialized variables.
- `.bss` reserves memory for copies and arithmetic results using `resq`.
- `.text` contains executable instructions.
- `global main` makes the entry point available to the linker, and `main:` marks the beginning of the function.

Registers are small storage locations inside the CPU, while memory stores data at addresses. Instructions operate on registers and memory operands. The instruction pointer (RIP) identifies the next instruction to execute. General-purpose registers such as RAX, RCX, RDX, R8, R9 and R10 hold data used by instructions.

## C. Data Representation

Binary uses base 2 (digits 0 and 1), decimal uses base 10 (digits 0–9), and hexadecimal uses base 16 (digits 0–9 and A–F). For example, decimal 42 equals binary `00101010` and hexadecimal `0x2A`.

| Variable | Directive | Bytes | Bits | Initial value |
|---|---|---:|---:|---|
| byte_value | db | 1 | 8 | 0x2A |
| word_value | dw | 2 | 16 | 0x1234 |
| dword_value | dd | 4 | 32 | 0x12345678 |
| qword_value | dq | 8 | 64 | 0x1122334455667788 |
| first_number | dq | 8 | 64 | 125 |
| second_number | dq | 8 | 64 | 8 |
| signed_number | dq | 8 | 64 | -37 |

The directives `db`, `dw`, `dd` and `dq` define a byte, word, doubleword and quadword respectively. A variable occupies memory and can be modified when stored in writable memory. A constant defined using `equ`, such as `MULTIPLIER equ 3`, is an assembly-time value and does not itself reserve memory.

Unsigned integers represent non-negative values. Signed integers can represent negative and positive values. An unsigned 64-bit integer ranges from 0 to 2^64 - 1, whereas a signed 64-bit integer ranges from -2^63 to 2^63 - 1.

Negative integers use two's complement: invert the bits of the positive magnitude and add one. In 64-bit representation, -37 is `0xFFFFFFFFFFFFFFDB`, and -29 is `0xFFFFFFFFFFFFFFE3`.

The x86-64 architecture uses little-endian byte ordering as part of its architectural design and compatibility with earlier x86 processors. The least significant byte is stored at the lowest memory address. The bytes of `qword_value` appear as follows, from lowest to highest address:

```text
88 77 66 55 44 33 22 11
```

## D. Implementation and Results

### Data transfer

`MOV` copies data between compatible operands without changing the source. `MOVZX` copies a smaller unsigned value into a larger register and fills the remaining high bits with zeros. For example, loading `byte_value` into RAX produces `0x000000000000002A`. Loading a 32-bit value into EDX automatically clears the upper 32 bits of RDX in x86-64. Square brackets indicate a memory operand.

The loaded values were stored in separate 64-bit memory locations in `.bss`.

| Register | Memory variable | Expected (decimal) | Actual (decimal) |
|---|---|---:|---:|
| RAX | byte_copy | 42 | 42 |
| RCX | word_copy | 4660 | 4660 |
| RDX | dword_copy | 305419896 | 305419896 |
| R8 | qword_copy | 1234605616436508552 | 1234605616436508552 |
| R9 | first_copy | 125 | 125 |
| R10 | second_copy | 8 | 8 |

### Arithmetic operations

`ADD` adds values, `SUB` subtracts values, and `IMUL` performs signed multiplication. `DIV` performs unsigned division using RDX:RAX as the dividend. RDX is cleared before dividing 125 by 8. The quotient is returned in RAX and the remainder in RDX. Signed addition uses `ADD` with the two's complement representation of the negative operand.

| Operation | Result variable | Expected | Actual |
|---|---|---:|---:|
| 125 + 8 | sum_result | 133 | 133 |
| 125 - 8 | sub_result | 117 | 117 |
| 125 * 8 | mul_result | 1000 | 1000 |
| 125 / 8 (quotient) | quotient | 15 | 15 |
| 125 / 8 (remainder) | remainder | 5 | 5 |
| -37 + 8 | signed_result | -29 | -29 |

### Verification screenshots

The SASM debugger was used to inspect registers and memory. Register expressions such as `$rax` and memory expressions such as `*(long long*)&sum_result` were evaluated using the GDB command field with Print enabled. The recorded results matched the expected values.

**Register values**

![Register values](docs/screenshots/registers.png)

**Memory values**

![Memory values](docs/screenshots/memory_results.png)

**Arithmetic results**

![Arithmetic results](docs/screenshots/arithmetic_results.png)

## E. Instructions to Assemble and Run

1. Install and open SASM IDE.
2. In the build settings, select NASM and x64 mode.
3. Open `src/numeric_inspector.asm`.
4. Build and run the program using the Run button.
5. Start debugging using the Debug menu.
6. Step through the instructions and inspect the registers after the data-loading instructions.
7. Inspect the stored results after the signed addition has been saved, before the program returns.

The program requires no keyboard input and does not produce formatted console output.

## F. Reflection

In this assignment, I learned how registers and memory work together in assembly. I practiced loading values of different sizes, using MOV and MOVZX, and saving arithmetic results in memory. Unlike Java, assembly requires me to work directly with registers and pay attention to the size of each value. I also learned that DIV stores the quotient and remainder in different registers.

The most difficult part for me was debugging the program in SASM. At first, I had a problem with duplicate main labels, which prevented the program from building. After fixing the program structure, I used the debugger to execute instructions step by step. I also learned how to check register and memory values using the GDB command field. In the end, all the values I checked matched the expected results.
