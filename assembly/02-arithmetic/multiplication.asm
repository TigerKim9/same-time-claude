; ============================================
; 고속 곱셈 연산 (x86-64 Linux)
; ============================================
; 다양한 곱셈 기법을 보여주는 프로그램

section .data
    msg1 db 'Basic Multiplication: 12 * 5 = ', 0
    msg1_len equ $ - msg1

    msg2 db 'Shift Multiplication: 7 * 8 = ', 0
    msg2_len equ $ - msg2

    msg3 db 'Power of 2: 13 * 16 = ', 0
    msg3_len equ $ - msg3

    newline db 0x0A

section .bss
    digit_buffer resb 20

section .text
    global _start

_start:
    ; =========================================
    ; 1. 기본 곱셈: 12 * 5
    ; =========================================
    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, msg1_len
    syscall

    mov rax, 12
    mov rbx, 5
    imul rax, rbx       ; rax = rax * rbx
    call print_number

    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall

    ; =========================================
    ; 2. 시프트를 이용한 곱셈: 7 * 8
    ; 8 = 2^3이므로 7을 왼쪽으로 3비트 시프트
    ; 이는 일반 곱셈보다 훨씬 빠름!
    ; =========================================
    mov rax, 1
    mov rdi, 1
    mov rsi, msg2
    mov rdx, msg2_len
    syscall

    mov rax, 7
    shl rax, 3          ; rax = rax * 8 (2^3)
    call print_number

    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall

    ; =========================================
    ; 3. 2의 거듭제곱 곱셈: 13 * 16
    ; 16 = 2^4이므로 왼쪽으로 4비트 시프트
    ; =========================================
    mov rax, 1
    mov rdi, 1
    mov rsi, msg3
    mov rdx, msg3_len
    syscall

    mov rax, 13
    shl rax, 4          ; rax = rax * 16 (2^4)
    call print_number

    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall

    ; 프로그램 종료
    mov rax, 60
    mov rdi, 0
    syscall

; ============================================
; print_number: rax에 있는 숫자를 출력
; ============================================
print_number:
    push rbx
    push rcx
    push rdx
    push rsi

    mov rcx, 0
    mov rbx, 10

    cmp rax, 0
    jne .convert_loop
    mov byte [digit_buffer], '0'
    mov rcx, 1
    jmp .print

.convert_loop:
    cmp rax, 0
    je .reverse_and_print

    xor rdx, rdx
    div rbx
    add dl, '0'
    mov [digit_buffer + rcx], dl
    inc rcx
    jmp .convert_loop

.reverse_and_print:
    mov rsi, 0
    mov rdi, rcx
    dec rdi

.reverse_loop:
    cmp rsi, rdi
    jge .print

    mov al, [digit_buffer + rsi]
    mov bl, [digit_buffer + rdi]
    mov [digit_buffer + rdi], al
    mov [digit_buffer + rsi], bl

    inc rsi
    dec rdi
    jmp .reverse_loop

.print:
    mov rax, 1
    mov rdi, 1
    mov rsi, digit_buffer
    mov rdx, rcx
    syscall

    pop rsi
    pop rdx
    pop rcx
    pop rbx
    ret
