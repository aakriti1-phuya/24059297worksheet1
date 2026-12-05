%include "asm_io.inc"

segment .data

segment .bss
array resd 100

segment .text
global asm_main

asm_main:

    enter 0,0
    pusha

    ; Fill array with 1..100
    mov esi, array
    mov ecx, 100
    mov eax, 1

fill_loop:
    mov [esi], eax
    add esi, 4
    inc eax
    loop fill_loop

    ; Sum array
    mov esi, array
    mov ecx, 100
    xor eax, eax

sum_loop:
    add eax, [esi]
    add esi, 4
    loop sum_loop

    ; Print result
    call print_int
    call print_nl

    popa
    mov eax,0
    leave
    ret