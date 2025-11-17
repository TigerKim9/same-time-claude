; ============================================
; 덧셈과 결과 출력 (x86-64 Linux)
; ============================================
; 두 숫자를 더하고 결과를 출력하는 프로그램

section .data
    num1 dq 42          ; 첫 번째 숫자 (64비트)
    num2 dq 58          ; 두 번째 숫자 (64비트)

    result_msg db 'Result: ', 0
    result_msg_len equ $ - result_msg

    newline db 0x0A

section .bss
    result resq 1       ; 결과 저장 공간 (64비트)
    digit_buffer resb 20 ; 숫자를 문자열로 변환할 버퍼

section .text
    global _start

_start:
    ; 덧셈 수행
    mov rax, [num1]     ; num1을 rax에 로드
    add rax, [num2]     ; num2를 rax에 더함
    mov [result], rax   ; 결과를 메모리에 저장

    ; "Result: " 출력
    mov rax, 1
    mov rdi, 1
    mov rsi, result_msg
    mov rdx, result_msg_len
    syscall

    ; 결과를 문자열로 변환하여 출력
    mov rax, [result]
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
; print_number: rax에 있는 숫자를 출력
; 입력: rax = 출력할 숫자
; ============================================
print_number:
    push rbx
    push rcx
    push rdx
    push rsi

    mov rcx, 0          ; 자릿수 카운터
    mov rbx, 10         ; 나눗셈에 사용할 10

    ; 숫자가 0이면 특별 처리
    cmp rax, 0
    jne .convert_loop
    mov byte [digit_buffer], '0'
    mov rcx, 1
    jmp .print

.convert_loop:
    ; 숫자가 0이 될 때까지 반복
    cmp rax, 0
    je .reverse_and_print

    xor rdx, rdx        ; rdx를 0으로 초기화 (나눗셈 준비)
    div rbx             ; rax를 10으로 나눔 (몫: rax, 나머지: rdx)

    add dl, '0'         ; 나머지를 ASCII 문자로 변환
    mov [digit_buffer + rcx], dl
    inc rcx             ; 자릿수 증가

    jmp .convert_loop

.reverse_and_print:
    ; 버퍼에 역순으로 저장된 숫자를 뒤집기
    mov rsi, 0          ; 시작 인덱스
    mov rdi, rcx
    dec rdi             ; 끝 인덱스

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
    ; 변환된 문자열 출력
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
