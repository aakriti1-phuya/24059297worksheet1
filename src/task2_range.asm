%include "asm_io.inc"

segment .data
msg1 db "Enter start value (1-100): ",0
msg2 db "Enter end value (1-100): ",0
errmsg db "Invalid range",0

segment .bss
array   resd 100
start   resd 1
finish  resd 1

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

    ; Read start
    mov eax, msg1
    call print_string
    call read_int
    mov [start], eax

    ; Read end
    mov eax, msg2
    call print_string
    call read_int
    mov [finish], eax

    ; Validate range
    mov eax, [start]
    cmp eax, 1
    jl invalid

    mov eax, [finish]
    cmp eax, 100
    jg invalid

    mov eax, [start]
    cmp eax, [finish]
    jg invalid

    ; Sum range
    mov eax, 0
    mov ebx, [start]

sum_loop:
    add eax, ebx
    inc ebx
    cmp ebx, [finish]
    jle sum_loop

    call print_int
    call print_nl
    jmp done

invalid:
    mov eax, errmsg
    call print_string
    call print_nl

done:
    popa
    mov eax, 0
    leave
    ret