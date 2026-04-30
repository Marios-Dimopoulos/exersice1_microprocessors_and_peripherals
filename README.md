# STM32 Assembly & C Algorithms

A low-level project for the **STM32F411RE** (Cortex-M4) microcontroller, combining **C** and **ARM Assembly**.

## Description
This project implements three fundamental algorithms using Mixed Language Programming. Application flow and control are handled in C, while the core computational logic is executed in Assembly code.

### Features:
1. **Hash Calculation:** Computes a hash value for a statically defined string in `main.c`. The algorithm performs transformations based on ASCII codes (distinguishing between uppercase/lowercase Latin characters and integers 0-9, while ignoring other characters).
2. **Hamming Weight:** Calculates the number of set bits (population count) in a 32-bit integer.
3. **Lucas Sequence:** Generates terms of the Lucas sequence (similar to Fibonacci) using recursive logic.

## Technical Specifications
* **Hardware:** STM32F411RE (Cortex-M4).
* **Instruction Set:** ARM Thumb-2
* **IDE:** Keil uVision 5.
* **Source Code:** 
  * `main.c`: Initialization, static data definition, and function calls.
  * `functions.s`: Implementation of algorithms in Assembly, adhering to the AAPCS (ARM Architecture Procedure Call Standard).

## How to Run
1. Install [Keil uVision 5](https://www.keil.com/demo/eval/arm.htm).
2. Open the project file `exercise1.uvprojx`.
3. **Build:** Compile the project (F7).
4. **Load:** Flash the code to the board's memory (if using the Nucleo board). Note: In simulation mode, only a Build is required.
5. **Debug:** Use the uVision Debugger to view `printf` output in the Serial Window, monitor Register values, and inspect memory contents.