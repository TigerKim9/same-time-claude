; ============================================
; 비트 연산 최적화 기법
; ============================================
; 비트 연산을 사용한 초고속 계산 기법들

section .data
    msg1 db 'Is 16 a power of 2? ', 0
    msg1_len equ $ - msg1

    msg2 db 'Is 15 a power of 2? ', 0
    msg2_len equ $ - msg2

    msg3 db 'Count bits in 255: ', 0
    msg3_len equ $ - msg3

    msg4 db 'Swap 5 and 10: ', 0
    msg4_len equ $ - msg4

    yes_msg db 'Yes', 0x0A, 0
    yes_len equ $ - yes_msg

    no_msg db 'No', 0x0A, 0
    no_len equ $ - no_msg

    space db ' ', 0
    newline db 0x0A

section .bss
    digit_buffer resb 20

section .text
    global _start

_start:
    ; =========================================
    ; 1. 2의 거듭제곱 확인 (초고속 방법)
    ; n이 2의 거듭제곱 <=> (n & (n-1)) == 0
    ; =========================================

    ; 16은 2의 거듭제곱?
    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, msg1_len
    syscall

    mov rax, 16
    call is_power_of_two
    call print_yes_no

    ; 15는 2의 거듭제곱?
    mov rax, 1
    mov rdi, 1
    mov rsi, msg2
    mov rdx, msg2_len
    syscall

    mov rax, 15
    call is_power_of_two
    call print_yes_no

    ; =========================================
    ; 2. 비트 카운팅 (Hamming Weight)
    ; 숫자에서 1인 비트의 개수 세기
    ; =========================================
    mov rax, 1
    mov rdi, 1
    mov rsi, msg3
    mov rdx, msg3_len
    syscall

    mov rax, 255        ; 11111111 (2진수)
    call count_bits
    call print_number

    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall

    ; =========================================
    ; 3. XOR을 이용한 변수 교환 (추가 메모리 없이)
    ; =========================================
    mov rax, 1
    mov rdi, 1
    mov rsi, msg4
    mov rdx, msg4_len
    syscall

    mov rax, 5
    mov rbx, 10
    call swap_with_xor

    ; a 출력
    push rbx
    call print_number
    pop rbx

    ; 공백
    push rax
    push rbx
    mov rax, 1
    mov rdi, 1
    mov rsi, space
    mov rdx, 1
    syscall
    pop rbx
    pop rax

    ; b 출력
    mov rax, rbx
    call print_number

    ; 개행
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
; is_power_of_two: 2의 거듭제곱 확인
; 입력: rax = 확인할 숫자
; 출력: rax = 1 (참) 또는 0 (거짓)
; ============================================
is_power_of_two:
    cmp rax, 0
    je .false

    mov rbx, rax
    dec rbx             ; rbx = n - 1
    and rax, rbx        ; rax = n & (n-1)

    cmp rax, 0
    je .true

.false:
    mov rax, 0
    ret

.true:
    mov rax, 1
    ret

; ============================================
; count_bits: 1인 비트 개수 세기
; 입력: rax = 숫자
; 출력: rax = 비트 개수
; ============================================
count_bits:
    mov rcx, 0          ; 비트 카운터

.loop:
    cmp rax, 0
    je .done

    mov rbx, rax
    dec rbx
    and rax, rbx        ; n = n & (n-1) : 가장 오른쪽 1 제거

    inc rcx
    jmp .loop

.done:
    mov rax, rcx
    ret

; ============================================
; swap_with_xor: XOR로 두 값 교환
; 입력: rax, rbx
; 출력: rax, rbx (교환됨)
; ============================================
swap_with_xor:
    xor rax, rbx        ; a = a ^ b
    xor rbx, rax        ; b = b ^ (a ^ b) = a
    xor rax, rbx        ; a = (a ^ b) ^ a = b
    ret

; ============================================
; print_yes_no: rax가 1이면 Yes, 0이면 No
; ============================================
print_yes_no:
    push rax
    mov rax, 1
    mov rdi, 1

    pop rbx
    cmp rbx, 1
    je .yes

    mov rsi, no_msg
    mov rdx, no_len
    jmp .print

.yes:
    mov rsi, yes_msg
    mov rdx, yes_len

.print:
    syscall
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
