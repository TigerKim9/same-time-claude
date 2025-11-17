; ============================================
; 사용자 입력 받기 (x86-64 Linux)
; ============================================
; 이 프로그램은 사용자로부터 입력을 받아 다시 출력합니다.

section .data
    prompt db 'Enter your name: ', 0
    prompt_len equ $ - prompt

    greeting db 'Hello, ', 0
    greeting_len equ $ - greeting

    newline db 0x0A

section .bss
    ; 버퍼: 사용자 입력을 저장할 공간
    name resb 64        ; 64바이트 버퍼

section .text
    global _start

_start:
    ; 프롬프트 출력
    mov rax, 1              ; sys_write
    mov rdi, 1              ; stdout
    mov rsi, prompt         ; 프롬프트 메시지
    mov rdx, prompt_len     ; 메시지 길이
    syscall

    ; 사용자 입력 받기
    mov rax, 0              ; sys_read
    mov rdi, 0              ; stdin
    mov rsi, name           ; 입력 버퍼
    mov rdx, 64             ; 최대 64바이트
    syscall

    ; 입력받은 길이를 r8에 저장
    mov r8, rax

    ; 인사말 출력
    mov rax, 1              ; sys_write
    mov rdi, 1              ; stdout
    mov rsi, greeting       ; "Hello, "
    mov rdx, greeting_len
    syscall

    ; 입력받은 이름 출력
    mov rax, 1              ; sys_write
    mov rdi, 1              ; stdout
    mov rsi, name           ; 사용자가 입력한 이름
    mov rdx, r8             ; 입력받은 길이
    syscall

    ; 프로그램 종료
    mov rax, 60             ; sys_exit
    mov rdi, 0
    syscall
