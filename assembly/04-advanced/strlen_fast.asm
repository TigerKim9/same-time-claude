; ============================================
; 초고속 문자열 길이 계산
; ============================================
; 다양한 방법으로 문자열 길이를 계산하고 성능을 비교

section .data
    test_string db 'Hello, Assembly World! This is a test string.', 0

    msg1 db 'String length (normal): ', 0
    msg1_len equ $ - msg1

    msg2 db 'String length (optimized): ', 0
    msg2_len equ $ - msg2

    newline db 0x0A

section .bss
    digit_buffer resb 20

section .text
    global _start

_start:
    ; =========================================
    ; 1. 일반적인 방법
    ; =========================================
    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, msg1_len
    syscall

    mov rdi, test_string
    call strlen_normal
    call print_number

    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall

    ; =========================================
    ; 2. 최적화된 방법 (8바이트씩 처리)
    ; =========================================
    mov rax, 1
    mov rdi, 1
    mov rsi, msg2
    mov rdx, msg2_len
    syscall

    mov rdi, test_string
    call strlen_fast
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
; strlen_normal: 일반적인 방법 (1바이트씩)
; 입력: rdi = 문자열 주소
; 출력: rax = 문자열 길이
; ============================================
strlen_normal:
    xor rax, rax        ; 길이 = 0

.loop:
    cmp byte [rdi + rax], 0
    je .done

    inc rax
    jmp .loop

.done:
    ret

; ============================================
; strlen_fast: 최적화된 방법 (8바이트씩)
; 입력: rdi = 문자열 주소
; 출력: rax = 문자열 길이
; ============================================
strlen_fast:
    push rdi
    xor rax, rax        ; 길이 = 0

    ; 먼저 정렬된 위치까지 1바이트씩 처리
.align_loop:
    test rdi, 7         ; 8바이트 정렬 확인
    jz .aligned

    cmp byte [rdi], 0
    je .done

    inc rdi
    inc rax
    jmp .align_loop

.aligned:
    ; 이제 8바이트씩 처리
    mov r10, 0x0101010101010101  ; 각 바이트에 1
    mov r11, 0x8080808080808080  ; 각 바이트에 0x80

.fast_loop:
    mov rcx, [rdi]      ; 8바이트 로드

    ; NULL 바이트 검출 트릭:
    ; 어떤 바이트가 0이면 (x - 1) & ~x & 0x80 이 0이 아님
    mov rdx, rcx
    sub rdx, r10        ; x - 0x0101...
    not rcx
    and rdx, rcx
    and rdx, r11        ; (x-1) & ~x & 0x8080...

    test rdx, rdx
    jnz .found_null

    add rdi, 8
    add rax, 8
    jmp .fast_loop

.found_null:
    ; 8바이트 중 어디에 NULL이 있는지 찾기
    xor rcx, rcx

.find_exact:
    cmp byte [rdi + rcx], 0
    je .done

    inc rcx
    inc rax
    jmp .find_exact

.done:
    pop rdi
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
