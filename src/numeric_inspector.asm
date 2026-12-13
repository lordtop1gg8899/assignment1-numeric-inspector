default rel

section .data
    byte_value    db 0x2A
    word_value    dw 0x1234
    dword_value   dd 0x12345678
    qword_value   dq 0x1122334455667788
    first_number  dq 125
    second_number dq 8
    signed_number dq -37
    MULTIPLIER    equ 3

section .bss
    stored_byte      resq 1
    stored_word      resq 1
    stored_dword     resq 1
    stored_qword     resq 1
    stored_first     resq 1
    stored_second    resq 1
    verify_flag      resq 1
    result_add       resq 1
    result_sub       resq 1
    result_mul       resq 1
    result_quotient  resq 1
    result_remainder resq 1
    result_signed    resq 1
    result_scaled    resq 1

section .text
global main
main:
    mov rbp, rsp
    movzx rax, byte [byte_value]
    mov [stored_byte], rax
    xor eax, eax
    ret