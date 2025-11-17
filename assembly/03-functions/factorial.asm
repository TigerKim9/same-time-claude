; ============================================
; 팩토리얼 계산 (재귀 함수)
; ============================================
; 재귀 함수를 사용하여 팩토리얼을 계산합니다.
; 예: 5! = 5 * 4 * 3 * 2 * 1 = 120

section .data
    msg db 'Factorial of 5 = ', 0
    msg_len equ $ - msg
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

    ; factorial(5) 호출
    mov rdi, 5          ; 인자: n = 5
    call factorial      ; 호출 후 결과는 rax에

    ; 결과 출력
    call print_number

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
; factorial: n! 계산 (재귀)
; 입력: rdi = n
; 출력: rax = n!
; ============================================
factorial:
    ; 베이스 케이스: n <= 1이면 1 반환
    cmp rdi, 1
    jle .base_case

    ; 재귀 케이스: n * factorial(n-1)
    push rdi            ; n을 스택에 저장

    dec rdi             ; n-1
    call factorial      ; factorial(n-1) 호출

    pop rdi             ; n을 스택에서 복원
    imul rax, rdi       ; rax = rax * n

    ret

.base_case:
    mov rax, 1          ; factorial(1) = 1
    ret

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
