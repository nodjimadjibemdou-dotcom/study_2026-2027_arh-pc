%include 'in_out.asm'

SECTION .data
    msg db 'Наименьшее число: ',0h
    a dd 54
    b dd 62
    c dd 87

SECTION .bss
    min resd 1

SECTION .text
    GLOBAL _start
_start:
    mov eax, [a]
    mov [min], eax

    cmp eax, [b]
    jl check_c
    mov eax, [b]
    mov [min], eax

check_c:
    mov eax, [min]
    cmp eax, [c]
    jl fin
    mov eax, [c]
    mov [min], eax

fin:
    mov eax, msg
    call sprint
    mov eax, [min]
    call iprintLF
    call quit
