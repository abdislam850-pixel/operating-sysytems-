# Operating Systems - Worksheet 1

## Introduction

In this worksheet, I worked with x86 assembly using NASM and GCC on the UWE CSCT Cloud server. The main purpose of this worksheet was to get more familiar with assembly programming, registers, loops, conditions and arrays.

I also used a Makefile towards the end of the worksheet to make compiling the programs easier.

## Task 1.1 - Adding two integers

For the first task, I created a program that adds two numbers stored in memory and displays the result.

```asm
mov eax, [integer1]
add eax, [integer2]
mov [result], eax
call print_int
```

The first number is loaded into the EAX register using the MOV instruction. I then used ADD to add the second number to it. The result is stored in memory and displayed using print_int.

I tested the program with the numbers 15 and 6. The output was 21, which was the expected result.

![Task 1.1 result](screenshots/task1_1.png)

## Task 1.2 - Adding two numbers from user input

This task was similar to the previous one, but instead of having two fixed numbers, the program asks the user to enter them.

I used read_int to read the numbers entered by the user and stored them in memory before adding them together. I also used print_string to display messages and print_int to display the final result.

I tested the program by entering 20 and 30. The program returned 50, showing that the addition worked correctly.

![Task 1.2 result](screenshots/task1_2.png)

## Task 2.1 - Welcome message

For this task, the program asks the user to enter their name and how many times they want the welcome message to be displayed.

The number must be greater than 50 and less than 100. If the user enters a number outside this range, the program displays an error message.

```asm
cmp eax, 50
jle invalid
cmp eax, 100
jge invalid
```

I used CMP to compare the number entered by the user with the two limits. JLE jumps to the error message if the number is 50 or below, while JGE does the same if the number is 100 or above.

To repeat the welcome message, I used a loop that decreases the counter after each message until it reaches zero.

### Testing

I entered the name Nada and the number 51 to test a valid input.

![Valid input](screenshots/task2_1_valid.png)

I also entered 50 to check if the program correctly rejects an invalid number.

![Invalid input](screenshots/task2_1_invalid.png)

## Task 2.2 - Adding the elements of an array

In this task, I worked with an array containing 100 integers. The program fills the array with numbers from 1 to 100 and then calculates their total.

```asm
fill_array:
    mov [array + ecx * 4], eax
    inc eax
    inc ecx
    cmp ecx, 100
    jl fill_array
```

EAX holds the number being stored, while ECX is used as the array index. Each integer takes up 4 bytes, which is why the index is multiplied by 4.

After filling the array, another loop goes through all the elements and adds them together.

### Testing

The program returned 5050, which is the correct sum of the numbers from 1 to 100.

![Array sum](screenshots/task2_2.png)

## Task 2.3 - Adding numbers within a range

For the final assembly program, I extended the previous task so that the user can choose which range of numbers they want to add.

The program asks for a starting and ending number. It checks that the range is within 1 to 100 and that the starting number is not greater than the ending number.

```asm
mov ecx, [start_num]
dec ecx
mov eax, 0
```

Since array indexes start at zero, I used DEC to subtract one from the starting number. For example, the number 5 is stored at index 4.

```asm
sum_array:
    add eax, [array + ecx * 4]
    inc ecx
    cmp ecx, [end_num]
    jl sum_array
```

The loop adds each element within the selected range and stops once the ending number has been included.

### Testing

I tested the program with a starting number of 5 and an ending number of 10. The result was 45, which was correct.

![Valid range](screenshots/task2_3_valid.png)

I also tested an invalid range by entering 20 as the starting number and 10 as the ending number. The program displayed an error message instead of calculating the sum.

![Invalid range](screenshots/task2_3_invalid.png)
## Task 3 - Makefile

For this task, I used a Makefile to simplify the process of compiling the programs. Before this, I had to run the NASM and GCC commands manually for each program.

```makefile
SRC = worksheet1/src
PROGRAMS = task1 task1_2 task2_1 task2_2 task2_3

all: $(addprefix $(SRC)/,$(PROGRAMS))
```

The all target allows all five programs to be built using a single command.

NASM is used to turn the assembly files into object files, while GCC is used to compile the C driver and link the object files together to create executable programs.

I also added a clean target to remove the compiled files without removing the original source code.

### Testing

I used the following commands to remove the existing compiled files and rebuild all five programs.

```bash
make clean
make
```

All five programs compiled successfully. I then ran the array program again to check that it still returned the correct result of 5050.

![Makefile testing](screenshots/task3_makefile.png)

## Conclusion

This worksheet covered the basics of assembly programming, including registers, memory, conditional jumps, loops and arrays.

It also showed how assembly and C can work together and how a Makefile can make the compilation process easier.

## Acknowledgement

I used ChatGPT to assist with understanding assembly instructions, developing and debugging the programs, creating the Makefile and preparing the documentation. I compiled and tested the programs on the UWE CSCT Cloud server.
