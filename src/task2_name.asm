%include "asm_io.inc"

segment .data
msg1 db "Enter repetitions (51-99): ",0
welcome db "Welcome",0
error db "Invalid number",0

segment .bss
count resd 1

segment .text
global asm_main

asm_main:

    enter 0,0
    pusha

    mov eax,msg1
    call print_string

    call read_int
    mov [count],eax

    cmp eax,50
    jle bad

    cmp eax,100
    jge bad

    mov ecx,eax

loop_start:
    mov eax,welcome
    call print_string
    call print_nl
    loop loop_start

    jmp done

bad:
    mov eax,error
    call print_string
    call print_nl

done:
    popa
    mov eax,0
    leave
    ret