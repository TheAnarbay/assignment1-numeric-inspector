section .data
    byte_value db 0x2A
    word_value dw 0x1234
    dword_value dd 0x12345678
    qword_value dq 0x1122334455667788
    first_number dq 125
    second_number dq 8
    signed_number dq -37
    
    MULTIPLIER      equ 3
    
section .bss
    r_byte resq 1
    r_word resq 1
    r_dword resq 1
    r_qword resq 1
    r_first resq 1
    r_second resq 1
    
    sum_res resq 1
    diff_res resq 1
    prod_res resq 1
    div_q resq 1
    div_r resq 1
    sign_res resq 1

section .text
global main
main:
    mov rbp, rsp ; debugger
    movzx rax, byte [byte_value]
    movzx rbx, word [word_value]
    mov ecx, [dword_value]
    mov rdx, [qword_value]
    mov rsi, [first_number]
    mov rdi, [second_number]
    
    mov [r_byte], rax
    mov [r_word], rbx
    mov [r_dword], rcx
    mov [r_qword], rdx
    mov [r_first], rsi
    mov [r_second], rdi
    
    
    ; add
    mov rax, [first_number]
    add rax, [second_number]
    mov [sum_res], rax
    
    ; sub
    mov rax, [first_number]
    sub rax, [second_number]
    mov [diff_res], rax
    
    ; mul
    mov rax, [first_number]
    imul rax, [second_number]
    mov [prod_res], rax
    
    ; div
    mov rax, [first_number]
    xor rdx, rdx ; rdx = 0
    mov rbx, [second_number]
    div rbx
    mov [div_q], rax
    mov [div_r], rdx
    
    ; add sign
    mov rax, [signed_number]
    add rax, [second_number]
    mov [sign_res], rax

    xor rax, rax
    ret
