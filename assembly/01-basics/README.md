# 01 - 기초 (Basics)

어셈블리 프로그래밍의 기본을 학습합니다.

## 📚 이 단계에서 배우는 내용

- 어셈블리 프로그램의 기본 구조
- 시스템 콜 사용 방법
- 데이터 섹션과 텍스트 섹션
- 입출력 처리

## 📝 예제

### hello.asm - Hello World

가장 기본적인 어셈블리 프로그램입니다.

**학습 내용:**
- `section .data`: 데이터 정의
- `section .text`: 코드 섹션
- `sys_write` (1): 화면 출력
- `sys_exit` (60): 프로그램 종료

**실행 방법:**
```bash
../run.sh 01-basics/hello
```

**예상 출력:**
```
Hello, Assembly World!
```

### input.asm - 사용자 입력

사용자로부터 입력을 받아 처리하는 프로그램입니다.

**학습 내용:**
- `section .bss`: 초기화되지 않은 데이터 (버퍼)
- `sys_read` (0): 키보드 입력
- 버퍼 관리
- 입력 길이 처리

**실행 방법:**
```bash
../run.sh 01-basics/input
```

**실행 예시:**
```
Enter your name: Claude
Hello, Claude
```

## 🔍 주요 개념

### 세그먼트 (Sections)

```nasm
section .data       ; 초기화된 데이터
    msg db 'Hello', 0

section .bss        ; 초기화되지 않은 데이터
    buffer resb 64

section .text       ; 코드
    global _start
_start:
    ; 코드 작성
```

### 시스템 콜

Linux x86-64에서 시스템 콜은 `syscall` 명령어로 실행합니다.

| 레지스터 | 용도 |
|---------|------|
| RAX | 시스템 콜 번호 |
| RDI | 첫 번째 인자 |
| RSI | 두 번째 인자 |
| RDX | 세 번째 인자 |

**예제:**
```nasm
; write(1, msg, len)
mov rax, 1          ; sys_write
mov rdi, 1          ; stdout
mov rsi, msg        ; 메시지 주소
mov rdx, msg_len    ; 메시지 길이
syscall
```

### 데이터 타입

| 지시어 | 크기 | 설명 |
|-------|------|------|
| db | 1 byte | Define Byte |
| dw | 2 bytes | Define Word |
| dd | 4 bytes | Define Double word |
| dq | 8 bytes | Define Quad word |
| resb | 1 byte | Reserve Byte |
| resw | 2 bytes | Reserve Word |
| resd | 4 bytes | Reserve Double word |
| resq | 8 bytes | Reserve Quad word |

## 💡 팁

1. **개행 문자**: `0x0A` 또는 `10`은 줄바꿈(newline)입니다
2. **NULL 종료**: C 스타일 문자열은 `0`으로 끝납니다
3. **주석**: `;`로 시작합니다
4. **레이블**: 콜론(`:`)으로 끝납니다

## 🚀 다음 단계

기초를 마쳤다면 [02-arithmetic](../02-arithmetic/README.md)으로 진행하세요!
