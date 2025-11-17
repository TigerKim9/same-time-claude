; ============================================
; SIMD를 이용한 고속 배열 합계
; ============================================
; SSE/AVX 명령어를 사용하여 병렬 처리로 배열 합계를 빠르게 계산

section .data
    msg1 db 'Array sum (normal): ', 0
    msg1_len equ $ - msg1

    msg2 db 'Array sum (SIMD): ', 0
    msg2_len equ $ - msg2

    ; 16개 정수 배열 (각 4바이트)
    array dd 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16
    array_size equ 16

    newline db 0x0A

section .bss
    digit_buffer resb 20

section .text
    global _start

_start:
    ; =========================================
    ; 1. 일반적인 방법으로 합계 계산
    ; =========================================
    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, msg1_len
    syscall

    call sum_normal
    call print_number

    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall

    ; =========================================
    ; 2. SIMD 방법으로 합계 계산
    ; SSE를 사용하여 한 번에 4개씩 처리
    ; =========================================
    mov rax, 1
    mov rdi, 1
    mov rsi, msg2
    mov rdx, msg2_len
    syscall

    call sum_simd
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
; sum_normal: 일반적인 방법으로 배열 합계
; 출력: rax = 합계
; ============================================
sum_normal:
    xor rax, rax        ; 합계 = 0
    xor rcx, rcx        ; 인덱스 = 0

.loop:
    cmp rcx, array_size
    jge .done

    ; array[rcx]를 rax에 더하기
    mov ebx, [array + rcx*4]
    add rax, rbx

    inc rcx
    jmp .loop

.done:
    ret

; ============================================
; sum_simd: SIMD로 배열 합계 (SSE)
; 출력: rax = 합계
; ============================================
sum_simd:
    ; XMM0를 0으로 초기화 (합계 누적용)
    pxor xmm0, xmm0

    ; 배열을 4개씩 처리 (16개 = 4번 반복)
    ; XMM 레지스터는 128비트 = 4개의 32비트 정수

    ; 첫 번째 4개 (1, 2, 3, 4)
    movdqu xmm1, [array]
    paddd xmm0, xmm1

    ; 두 번째 4개 (5, 6, 7, 8)
    movdqu xmm1, [array + 16]
    paddd xmm0, xmm1

    ; 세 번째 4개 (9, 10, 11, 12)
    movdqu xmm1, [array + 32]
    paddd xmm0, xmm1

    ; 네 번째 4개 (13, 14, 15, 16)
    movdqu xmm1, [array + 48]
    paddd xmm0, xmm1

    ; XMM0의 4개 값을 모두 더하기
    ; XMM0 = [a, b, c, d]

    ; 수평 덧셈: 각 쌍을 더함
    movdqa xmm1, xmm0
    psrldq xmm1, 8          ; 8바이트 오른쪽 시프트
    paddd xmm0, xmm1        ; xmm0 = [a+c, b+d, c, d]

    movdqa xmm1, xmm0
    psrldq xmm1, 4          ; 4바이트 오른쪽 시프트
    paddd xmm0, xmm1        ; xmm0 = [a+b+c+d, ...]

    ; 결과를 정수 레지스터로 이동
    movd eax, xmm0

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
