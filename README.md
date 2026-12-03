Operating Systems - Worksheet 1

Introduction

In this worksheet, I worked with x86 assembly using NASM and GCC on the UWE CSCT Cloud server. The main purpose of this worksheet was to get more familiar with assembly programming, registers, loops, conditions and arrays.

Assembly programming provides more direct control over the processor and memory compared to higher-level languages such as C. Operations such as arithmetic, comparisons and accessing memory are performed using individual processor instructions.

Throughout this worksheet, the programs gradually increase in complexity, starting with basic addition before moving on to user input, conditional jumps and array manipulation.

I also used a Makefile towards the end of the worksheet to make compiling the programs easier.

Task 1.1 - Adding two integers

For the first task, I created a program that adds two numbers stored in memory and displays the result.

mov eax, [integer1]
add eax, [integer2]
mov [result], eax
call print_int

The first number is loaded into the EAX register using the MOV instruction. I then used ADD to add the second number to it. The result is stored in memory and displayed using print_int.

EAX is a 32-bit general-purpose register that can be used to store temporary values and perform arithmetic operations. Instead of adding two memory locations directly, the program loads one of the values into a register first.

The square brackets around the variable names indicate that the instruction accesses the value stored at that memory location rather than its address.

This task demonstrates the difference between registers and memory. Registers are located inside the processor and are used during operations, while memory can hold values that the program needs to access later.

Testing

I tested the program with the numbers 15 and 6. The output was 21, which was the expected result.

Task 1.2 - Adding two numbers from user input

This task was similar to the previous one, but instead of having two fixed numbers, the program asks the user to enter them.

I used read_int to read the numbers entered by the user and stored them in memory before adding them together. I also used print_string to display messages and print_int to display the final result.

Unlike the first program, this version does not require the source code to be changed whenever different numbers need to be added. The values are provided while the program is running, making it more flexible.

The read_int function returns the entered integer through EAX. Storing the first number in memory is important because reading the second number changes the contents of this register.

Once both values have been stored, the program can load the first value and add the second value to it.

The input and output functions provided by the assembly library make it possible to interact with the user without having to implement the complete input and output system manually.

Testing

I tested the program by entering 20 and 30. The program returned 50, showing that the addition worked correctly.

Task 2.1 - Welcome message

For this task, the program asks the user to enter their name and how many times they want the welcome message to be displayed.

The number must be greater than 50 and less than 100. If the user enters a number outside this range, the program displays an error message.

cmp eax, 50
jle invalid
cmp eax, 100
jge invalid

I used CMP to compare the number entered by the user with the two limits. JLE jumps to the error message if the number is 50 or below, while JGE does the same if the number is 100 or above.

Conditional jumps are important in assembly because there are no direct if statements like those found in C. Instead, the CMP instruction updates the processor flags, which are then checked by conditional jump instructions.

The validation takes place before the loop begins. This prevents the program from displaying the welcome message an incorrect number of times. The accepted range is 51 to 99 because both boundary values are excluded.

To repeat the welcome message, I used a loop that decreases the counter after each message until it reaches zero.

The counter is important because it determines how many repetitions are left. Without a suitable stopping condition, the program could continue displaying the message indefinitely.

Testing

I entered the name Nada and the number 51 to test a valid input.

I also entered 50 to check if the program correctly rejects an invalid number.

These tests demonstrate both a valid input and an invalid boundary value. Testing both situations is important because a program should handle incorrect input as well as perform its intended operation.

Task 2.2 - Adding the elements of an array

In this task, I worked with an array containing 100 integers. The program fills the array with numbers from 1 to 100 and then calculates their total.

fill_array:
    mov [array + ecx * 4], eax
    inc eax
    inc ecx
    cmp ecx, 100
    jl fill_array

EAX holds the number being stored, while ECX is used as the array index. Each integer takes up 4 bytes, which is why the index is multiplied by 4.

An array allows multiple values to be stored in consecutive memory locations. In this program, storing 100 integers requires 400 bytes of memory.

The first element is located at index zero, while the final element is located at index 99. Multiplying the index by four calculates the correct byte offset from the beginning of the array.

The INC instruction increases the value of a register by one. In the filling loop, both the number being stored and the array index are increased after each iteration.

After filling the array, another loop goes through all the elements and adds them together.

Using two separate loops makes the purpose of each operation clearer. The first loop prepares the data, while the second loop processes it.

Testing

The program returned 5050, which is the correct sum of the numbers from 1 to 100.

The expected result can also be calculated mathematically:

Sum = n * (n + 1) / 2
Sum = 100 * 101 / 2
Sum = 5050

This provides an independent way to check the result produced by the assembly program.

Task 2.3 - Adding numbers within a range

For the final assembly program, I extended the previous task so that the user can choose which range of numbers they want to add.

The program asks for a starting and ending number. It checks that the range is within 1 to 100 and that the starting number is not greater than the ending number.

mov ecx, [start_num]
dec ecx
mov eax, 0

Since array indexes start at zero, I used DEC to subtract one from the starting number. For example, the number 5 is stored at index 4.

EAX is initialised to zero before the calculation begins so that the total does not include an unrelated value from a previous operation.

sum_array:
    add eax, [array + ecx * 4]
    inc ecx
    cmp ecx, [end_num]
    jl sum_array

The loop adds each element within the selected range and stops once the ending number has been included.

Input validation is particularly important when accessing arrays in assembly. Assembly does not automatically prevent a program from accessing memory outside the allocated array.

Checking the starting and ending values therefore helps prevent invalid memory access. Checking the order of the two values also prevents the program from processing an incorrectly defined range.

This task combines several concepts from the previous exercises, including user input, conditional jumps, memory addressing and loops.

Testing

I tested the program with a starting number of 5 and an ending number of 10. The result was 45, which was correct.

5 + 6 + 7 + 8 + 9 + 10 = 45

I also tested an invalid range by entering 20 as the starting number and 10 as the ending number. The program displayed an error message instead of calculating the sum.

Task 3 - Makefile

For this task, I used a Makefile to simplify the process of compiling the programs. Before this, I had to run the NASM and GCC commands manually for each program.

SRC = worksheet1/src
PROGRAMS = task1 task1_2 task2_1 task2_2 task2_3
all: $(addprefix $(SRC)/,$(PROGRAMS))

The all target allows all five programs to be built using a single command.

NASM is used to turn the assembly files into object files, while GCC is used to compile the C driver and link the object files together to create executable programs.

The C driver provides an entry point that allows the assembly program to run within the normal operating system environment.

Another advantage of using a Makefile is dependency management. Make compares the modification times of source files and compiled files to determine which targets need to be rebuilt.

This means that unchanged programs do not need to be compiled again unnecessarily.

I also added a clean target to remove the compiled files without removing the original source code.

The clean target is useful when troubleshooting compilation problems because it allows the project to be rebuilt from its original source files rather than relying on previously generated object files.

Testing

I used the following commands to remove the existing compiled files and rebuild all five programs.

make clean
make

All five programs compiled successfully. I then ran the array program again to check that it still returned the correct result of 5050.

Running make again without changing the source files also confirmed that no unnecessary rebuilding was required.

Limitations and possible improvements

The programs perform the required operations, but additional improvements could be made in the future.

For example, the addition programs could include checks for arithmetic overflow when working with very large integers. The array programs could also be extended to support different array sizes instead of always using 100 elements.

Further testing could include additional boundary values, negative numbers and unexpected user input.

These improvements would make the programs more flexible and improve their ability to handle different situations.

Conclusion

This worksheet covered the basics of assembly programming, including registers, memory, conditional jumps, loops and arrays.

The exercises demonstrate how operations that are normally written using a small number of statements in a higher-level language can be implemented through individual assembly instructions.

The worksheet also showed how assembly and C can work together and how a Makefile can make the compilation process easier.

These concepts provide a foundation for the next worksheet, where assembly and C are used together to develop a small operating system.

Acknowledgement

I used lecture materials, Google and YouTube as additional learning resources throughout this worksheet. I also used ChatGPT for code generation, coding assistance, explanations and troubleshooting. The programs were compiled and tested on the UWE CSCT Cloud server.
## Screenshot Evidence

### Task 1.1 - Adding integers
![Task 1.1](screenshots/task1_1.png)

### Task 1.2 - User input
![Task 1.2](screenshots/task1_2.png)

### Task 2.1 - Welcome message
![Valid input](screenshots/task2_1_valid.png)
![Invalid input](screenshots/task2_1_invalid.png)

### Task 2.2 - Array sum
![Array sum](screenshots/task2_2.png)

### Task 2.3 - Range calculation
![Valid range](screenshots/task2_3_valid.png)
![Invalid range](screenshots/task2_3_invalid.png)

### Task 3 - Makefile
![Makefile](screenshots/task3_makefile.png)
