; ============================================
; Hello World 프로그램 (x86-64 Linux)
; ============================================
; 이 프로그램은 가장 기본적인 어셈블리 프로그램입니다.
; "Hello, Assembly World!" 메시지를 출력합니다.

section .data
    ; 출력할 메시지 정의
    msg db 'Hello, Assembly World!', 0x0A  ; 0x0A는 개행 문자(\n)
    msg_len equ $ - msg                     ; 메시지 길이 계산

section .text
    global _start

_start:
    ; write 시스템 콜 (sys_write)
    ; rax = 1 (sys_write의 시스템 콜 번호)
    ; rdi = 1 (파일 디스크립터: 1은 stdout)
    ; rsi = 메시지의 주소
    ; rdx = 메시지의 길이
    mov rax, 1          ; sys_write 시스템 콜
    mov rdi, 1          ; stdout 파일 디스크립터
    mov rsi, msg        ; 메시지 주소
    mov rdx, msg_len    ; 메시지 길이
    syscall             ; 시스템 콜 실행

    ; exit 시스템 콜 (sys_exit)
    ; rax = 60 (sys_exit의 시스템 콜 번호)
    ; rdi = 0 (종료 코드: 0은 성공)
    mov rax, 60         ; sys_exit 시스템 콜
    mov rdi, 0          ; 종료 코드 0
    syscall             ; 시스템 콜 실행
