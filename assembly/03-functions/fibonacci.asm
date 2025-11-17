; ============================================
; 피보나치 수열 (반복 버전 - 빠른 성능)
; ============================================
; 재귀 대신 반복문을 사용하여 효율적으로 계산합니다.
; F(n) = F(n-1) + F(n-2), F(0) = 0, F(1) = 1

section .data
    msg db 'Fibonacci sequence (first 10 numbers):', 0x0A, 0
    msg_len equ $ - msg

    space db ' ', 0
    newline db 0x0A

section .bss
    digit_buffer resb 20

section .text
    global _start

_start:
    ; 메시지 출력
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, msg_len
    syscall

    ; 처음 10개의 피보나치 수 출력
    mov r12, 0          ; 카운터

.loop:
    cmp r12, 10
    jge .done

    ; fibonacci(r12) 계산
    mov rdi, r12
    call fibonacci

    ; 결과 출력
    call print_number

    ; 공백 출력
    push rax
    mov rax, 1
    mov rdi, 1
    mov rsi, space
    mov rdx, 1
    syscall
    pop rax

    inc r12
    jmp .loop

.done:
    ; 개행 출력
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
; fibonacci: n번째 피보나치 수 계산 (반복)
; 입력: rdi = n
; 출력: rax = F(n)
; ============================================
fibonacci:
    cmp rdi, 0
    je .zero
    cmp rdi, 1
    je .one

    ; F(n)을 반복으로 계산
    mov rax, 0          ; F(0)
    mov rbx, 1          ; F(1)
    mov rcx, 2          ; 카운터

.fib_loop:
    cmp rcx, rdi
    jg .fib_done

    ; F(n) = F(n-1) + F(n-2)
    mov rdx, rax        ; rdx = F(n-2)
    mov rax, rbx        ; rax = F(n-1)
    add rbx, rdx        ; rbx = F(n)

    inc rcx
    jmp .fib_loop

.fib_done:
    mov rax, rbx
    ret

.zero:
    mov rax, 0
    ret

.one:
    mov rax, 1
    ret

; ============================================
; print_number: rax에 있는 숫자를 출력
; ============================================
print_number:
    push rbx
    push rcx
    push rdx
    push rsi
    push rdi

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
    push rax
    mov rax, 1
    mov rdi, 1
    mov rsi, digit_buffer
    mov rdx, rcx
    syscall
    pop rax

    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rbx
    ret
