%include "asm_io.inc"

segment .data
    name_prompt db "Enter your name: ", 0
    number_prompt db "Enter a number between 51 and 99: ", 0
    welcome db "Welcome, ", 0
    error_msg db "Error: Number must be between 51 and 99.", 0

segment .bss
    username resb 64
    count resd 1

segment .text
    global asm_main

asm_main:
    pusha

        mov eax, name_prompt
    call print_string

    mov edi, username
    mov ecx, 63

read_name:
    call read_char
    cmp al, 10
    je name_done

    mov [edi], al
    inc edi
    dec ecx
    jnz read_name

discard_extra:
    call read_char
    cmp al, 10
    jne discard_extra

name_done:
    mov byte [edi], 0

        mov eax, number_prompt
    call print_string
    call read_int

    cmp eax, 50
    jle invalid

    cmp eax, 100
    jge invalid

    mov [count], eax
    welcome_loop:
    mov eax, welcome
    call print_string

    mov eax, username
    call print_string
    call print_nl

    dec dword [count]
    jnz welcome_loop

    jmp finish

invalid:
    mov eax, error_msg
    call print_string
    call print_nl

finish:
    popa
    mov eax, 0
    ret