# CMSC 313 Project 3: Hexdump and Optimization Analysis

## Program Description

This project contains a C program that reads a binary file and prints its contents in a hexdump format. Each line starts with the byte offset in hexadecimal. The middle section prints 16 consecutive bytes as two-digit hexadecimal values. The right side prints the ASCII representation of those bytes. If a byte is not a printable ASCII character, the program prints a period instead.

## Files Included

- `hexdump.c` - C source code for the hexdump program
- `hexdump_O0.s` - Assembly file generated using `-O0`
- `hexdump_O1.s` - Assembly file generated using `-O1`
- `hexdump_O3.s` - Assembly file generated using `-O3`
- `binary.out` - Binary input file used to test the program

## Compilation and Running

To compile the program:

```bash
gcc -Wall -Wextra -O0 hexdump.c -o hexdump_O0

To run the program:

./hexdump_O0 binary.out

To generate assembly files:

gcc -S -O0 hexdump.c -o hexdump_O0.s
gcc -S -O1 hexdump.c -o hexdump_O1.s
gcc -S -O3 hexdump.c -o hexdump_O3.s


Optimization Analysis

The program was compiled using three optimization levels: -O0, -O1, and -O3. The output of the program stayed the same for each optimization level because the logic of the program did not change. However, the generated assembly files were different because the compiler changed how it translated the C code into assembly.

The -O0 version is the least optimized version. It keeps the assembly code closer to the original C code, which makes it easier to understand and debug. In this version, the compiler uses more instructions and stores more variables in memory instead of keeping them in registers. The loops and conditions are easier to match with the original source code, but the assembly is less efficient.

The -O1 version applies basic optimizations. Compared to -O0, the assembly code is more efficient because the compiler removes some unnecessary instructions and may keep more values in registers. The program still does the same thing, but the generated assembly is shorter and has less overhead. This makes the program more efficient while still keeping the code somewhat understandable.

The -O3 version applies more aggressive optimizations. The compiler tries harder to improve performance by reducing repeated work, using registers more effectively, and rearranging instructions where possible. This can make the assembly faster, but it also makes it harder to directly connect the assembly code back to the original C program. The -O3 assembly is usually the hardest to read because the compiler focuses more on speed than on keeping the structure close to the source code.

Overall, the main difference between the optimization levels is not the output of the program, but the structure and efficiency of the assembly code. The -O0 version is best for debugging and understanding how the C code maps to assembly. The -O1 version gives a balance between readability and optimization. The -O3 version focuses on maximum performance, but the assembly becomes more difficult to understand. This shows how compiler optimization can change the generated machine-level code while keeping the behavior of the program the same.