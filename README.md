UFCFWK-15-2 Operating Systems - Worksheet 1
Overview
This worksheet introduced x86 assembly programming, calling assembly code from C, loops and conditionals in assembly, arrays, and the use of a Makefile to automate the build process.

Task 1 - Adding Two Integers
Objective
Implement an assembly program that adds two integers stored in memory and outputs the result.

Implementation
The program loads two integer values into registers, performs an addition using the add instruction, and displays the result using the print_int function provided by asm_io.

Code Snippet
mov eax, [num1]
add eax, [num2]
call print_int
Output

Result: 15

Screenshot
<img width="393" height="371" alt="Screenshot 2026-12-11 122806" src="https://github.com/user-attachments/assets/eb16049c-c3ca-4b13-ba4e-2f7c09f97c0d" />



Task 1.2 - User Input and Addition
Objective

Create a program that accepts two integers from the user and outputs their sum.

Implementation

The program uses read_int to receive two user inputs. The values are stored in memory, added together, and displayed using print_int.

Code Snippet
call read_int
mov [num1], eax
 
call read_int
mov [num2], eax
 
mov eax, [num1]
add eax, [num2]
Example Output
Enter a number: 10
Enter a number: 20
The sum is: 30

Implementation

The program uses read_int to receive two user inputs. The values are stored in memory, added together, and displayed using print_int.

Code Snippet call read_int mov [num1], eax

call read_int mov [num2], eax

mov eax, [num1] add eax, [num2] Example Output Enter a number: 10 Enter a number: 20 The sum is: 30
Screenshot

<img width="480" height="504" alt="Screenshot 2026-12-01 223606" src="https://github.com/user-attachments/assets/52a2afe5-f0b6-4be6-b2ee-42fddc966150" />

Create an array containing the numbers 1 to 100 and calculate the total sum.

Task 2 - Array Sum
Objective

Create an array containing the numbers 1 to 100 and calculate the total sum.

Implementation

A loop is used to initialise the array and another loop is used to add all elements together. The final result is displayed using print_int.

Code Snippet
add eax, [array + ecx*4]
inc ecx
Output
5050


The result is correct because the sum of numbers from 1 to 100 is 5050.

Screenshot

<img width="480" height="504" alt="Screenshot 2026-12-01 215840" src="https://github.com/user-attachments/assets/6d3d9146-3996-4c87-a98d-edb0064ab998" />


Task 2 - Range Sum
Objective

Allow the user to choose a start and end value and calculate the sum of that range.

Implementation

The program reads a start and end value and validates that they are within the allowed range. A loop adds the values within the chosen range.

Example
Start value: 10
End value: 20
Output: 165

Screenshot

<img width="480" height="504" alt="Screenshot 2026-12-01 224256" src="https://github.com/user-attachments/assets/20eb9629-95ef-4777-b694-7d631ac5dcc4" />


Task 2 - Welcome Program
Objective

Read a user's name and the number of times a welcome message should be displayed.

Implementation

Conditional statements check whether the entered value is between 50 and 100. If valid, a loop repeatedly prints the welcome message. Otherwise, an error message is displayed.

Code Snippet
cmp*eax, 50*jl invalid
 
cmp eax,*100
jg invalid
Screenshot

<img width="480" height="504" alt="Screenshot 2026-12-11 122756" src="https://github.com/user-attachments/assets/2d98c973-5161-4809-9553-3aa8bf47e41b" />


Task 3 - Makefile
Objective

Automate compilation and linking of all assembly programs.

Implementation

A Makefile was created with targets for all worksheet programs. Running make builds every executable, while make clean removes generated files.

Example Commands
make*make clean
Code Snippet
all: task1 task1_2 task*_array task2_range task2_name
``*
Screenshot

<img width="480" height="504" alt="Screenshot 2026-12-11 122756" src="https://github.com/user-attachments/assets/39603adf-5eca-4776-97cb-b9766fe57a71" />


Testing

All programs were assembled using NASM and linked with GCC on the csctcloud server.

The following tests were completed:

Task 1 produced the correct result.
Task 1.2 correctly added user-entered values.
Array sum returned 5050.
Range sum returned the expected value for multiple test ranges.
Welcome program correctly handled valid and invalid input values.
Makefile successfully built all programs.

