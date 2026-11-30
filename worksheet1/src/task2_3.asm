%include "asm_io.inc"

segment .data
    start_prompt db "Enter start: ", 0
    end_prompt db "Enter end: ", 0
    message db "The sum of the range is: ", 0
    error_msg db "Error: Invalid range.", 0

segment .bss
    array resd 100
    sum resd 1
    start_num resd 1
    end_num resd 1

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

    mov eax, start_prompt
    call print_string
    call read_int
    mov [start_num], eax

    mov eax, end_prompt
    call print_string
    call read_int
    mov [end_num], eax

    cmp dword [start_num], 1
    jl invalid

    cmp dword [end_num], 100
    jg invalid

    mov eax, [start_num]
    cmp eax, [end_num]
    jg invalid

    mov ecx, [start_num]
    dec ecx
    mov eax, 0

sum_array:
    add eax, [array + ecx * 4]
    inc ecx
    cmp ecx, [end_num]
    jl sum_array

    mov [sum], eax

    mov eax, message
    call print_string

    mov eax, [sum]
    call print_int
    call print_nl
    jmp finish

invalid:
    mov eax, error_msg
    call print_string
    call print_nl

finish:
    popa
    mov eax, 0
    ret
       