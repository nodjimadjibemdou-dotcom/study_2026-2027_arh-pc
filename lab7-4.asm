%include 'in_out.asm'

SECTION .data
    msg_x db 'Введите значение x: ',0h
    msg_a db 'Введите значение a: ',0h
    msg_res db 'Результат f(x) = ',0h

SECTION .bss
    x resb 10
    a resb 10

SECTION .text
    GLOBAL _start
_start:
    mov eax, msg_x
    call sprint
    mov ecx, x
    mov edx, 10
    call sread
    mov eax, x
    call atoi
    push eax

    mov eax, msg_a
    call sprint
    mov ecx, a
    mov edx, 10
    call sread
    mov eax, a
    call atoi

    pop ebx

    cmp ebx, eax
    jle less_or_equal

    sub ebx, eax
    mov eax, ebx
    mov ecx, 2
    mul ecx
    jmp print_res

less_or_equal:
    mov eax, 15

print_res:
    mov edi, eax
    mov eax, msg_res
    call sprint
    mov eax, edi
    call iprintLF
    call quit
