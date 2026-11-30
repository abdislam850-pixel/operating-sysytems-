%include "asm_io.inc"

segment .data
    message db "The sum of the array is: ", 0

segment .bss
    array resd 100
    sum resd 1

segment .text
    global asm_main

asm_main:
    pusha
        mov ecx, 0
    mov eax, 1

fill_array:
    mov [array + ecx * 4], eax
    inc eax
    inc ecx
    cmp ecx, 100
    jl fill_array
        mov ecx, 0
    mov eax, 0

sum_array:
    add eax, [array + ecx * 4]
    inc ecx
    cmp ecx, 100
    jl sum_array

    mov [sum], eax
        mov eax, message
    call print_string

    mov eax, [sum]
    call print_int
    call print_nl

    popa
    mov eax, 0
    ret