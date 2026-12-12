section .data
    byte_value db 0x2A
    word_value dw 0x1234
    dword_value dd 0x12345678
    qword_value dq 0x1122334455667788
    first_number dq 125
    second_number dq 8
    signed_number dq -37

    MULTIPLIER equ 3

section .bss
    byte_copy resq 1
    word_copy resq 1
    dword_copy resq 1
    qword_copy resq 1
    first_copy resq 1
    second_copy resq 1

    sum_result resq 1
    sub_result resq 1
    mul_result resq 1
    quotient resq 1
    remainder resq 1
    signed_result resq 1

section .text
    global main

main:
    push rbp
    mov rbp, rsp

    ; Load values into registers
    movzx rax, byte [byte_value]
    movzx rcx, word [word_value]
    mov edx, [dword_value]
    mov r8, [qword_value]
    mov r9, [first_number]
    mov r10, [second_number]

    ; Store values in memory
    mov [byte_copy], rax
    mov [word_copy], rcx
    mov [dword_copy], rdx
    mov [qword_copy], r8
    mov [first_copy], r9
    mov [second_copy], r10

    ; Addition
    mov rax, [first_number]
    add rax, [second_number]
    mov [sum_result], rax

    ; Subtraction
    mov rax, [first_number]
    sub rax, [second_number]
    mov [sub_result], rax

    ; Multiplication
    mov rax, [first_number]
    imul rax, [second_number]
    mov [mul_result], rax

    ; Unsigned division
    mov rax, [first_number]
    xor rdx, rdx
    mov rcx, [second_number]
    div rcx
    mov [quotient], rax
    mov [remainder], rdx

    ; Signed addition
    mov rax, [signed_number]
    add rax, [second_number]
    mov [signed_result], rax

    ; End program
    xor eax, eax
    pop rbp
    ret