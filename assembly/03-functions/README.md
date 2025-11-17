# 03 - 함수와 제어 흐름 (Functions)

함수 호출, 스택 관리, 알고리즘 구현을 학습합니다.

## 📚 이 단계에서 배우는 내용

- 함수 정의와 호출
- 스택 프레임 관리
- 재귀 함수
- 반복 알고리즘
- 효율적인 레지스터 사용

## 📝 예제

### factorial.asm - 팩토리얼 (재귀)

재귀 함수를 사용하여 팩토리얼을 계산합니다.

**학습 내용:**
- `call`과 `ret` 명령어
- 스택에 값 저장 (`push`/`pop`)
- 재귀 호출 구조
- 베이스 케이스 처리

**실행 방법:**
```bash
../run.sh 03-functions/factorial
```

**예상 출력:**
```
Factorial of 5 = 120
```

**재귀 구조:**
```
factorial(5)
  → 5 * factorial(4)
       → 4 * factorial(3)
            → 3 * factorial(2)
                 → 2 * factorial(1)
                      → 1
```

**코드 흐름:**
```nasm
factorial:
    cmp rdi, 1
    jle .base_case      ; n <= 1이면 1 반환

    push rdi            ; n 저장
    dec rdi             ; n-1
    call factorial      ; factorial(n-1) 호출
    pop rdi             ; n 복원
    imul rax, rdi       ; rax = rax * n
    ret

.base_case:
    mov rax, 1
    ret
```

### fibonacci.asm - 피보나치 (반복)

반복문을 사용하여 효율적으로 피보나치 수열을 계산합니다.

**학습 내용:**
- 반복문 구현
- 레지스터 효율적 활용
- 재귀 vs 반복 성능 비교

**실행 방법:**
```bash
../run.sh 03-functions/fibonacci
```

**예상 출력:**
```
Fibonacci sequence (first 10 numbers):
0 1 1 2 3 5 8 13 21 34
```

**성능 비교:**
```
재귀 버전:  O(2^n) 시간 복잡도 - 매우 느림!
반복 버전:  O(n) 시간 복잡도 - 빠름!

fibonacci(30) 계산 시:
- 재귀: 약 1,000,000번 함수 호출
- 반복: 30번 루프
```

## 🔍 주요 개념

### 함수 호출 규약 (Calling Convention)

Linux x86-64 System V ABI:

| 순서 | 레지스터 | 용도 |
|-----|---------|------|
| 1 | RDI | 첫 번째 인자 |
| 2 | RSI | 두 번째 인자 |
| 3 | RDX | 세 번째 인자 |
| 4 | RCX | 네 번째 인자 |
| 5 | R8 | 다섯 번째 인자 |
| 6 | R9 | 여섯 번째 인자 |
| - | RAX | 반환 값 |

**예제:**
```nasm
; add(a, b) 함수 호출
mov rdi, 10         ; 첫 번째 인자
mov rsi, 20         ; 두 번째 인자
call add            ; 호출
; rax에 결과 (30)

add:
    mov rax, rdi
    add rax, rsi
    ret
```

### 스택 관리

스택은 LIFO (Last In, First Out) 구조입니다.

```nasm
push rax            ; 스택에 rax 저장 (rsp -= 8)
push rbx            ; 스택에 rbx 저장 (rsp -= 8)

; ... 작업 수행 ...

pop rbx             ; rbx 복원 (rsp += 8)
pop rax             ; rax 복원 (rsp += 8)
```

**주의:** push와 pop 순서를 반대로!

### 레지스터 보존

함수는 특정 레지스터를 보존해야 합니다:

| 분류 | 레지스터 | 설명 |
|-----|---------|------|
| Callee-saved | RBX, RBP, R12-R15 | 함수가 보존해야 함 |
| Caller-saved | RAX, RCX, RDX, RSI, RDI, R8-R11 | 호출자가 보존 |

```nasm
my_function:
    ; RBX를 사용하려면 보존해야 함
    push rbx

    ; ... rbx 사용 ...

    pop rbx         ; 복원
    ret
```

## 💡 성능 팁

### 1. 재귀보다 반복

```nasm
; ❌ 느림: 재귀 (스택 오버헤드)
factorial_recursive:
    cmp rdi, 1
    jle .base
    push rdi
    dec rdi
    call factorial_recursive
    pop rdi
    imul rax, rdi
    ret

; ✅ 빠름: 반복
factorial_iterative:
    mov rax, 1
    mov rcx, rdi
.loop:
    cmp rcx, 1
    jle .done
    imul rax, rcx
    dec rcx
    jmp .loop
.done:
    ret
```

### 2. 레지스터 최대한 활용

```nasm
; ❌ 메모리 사용
mov [temp], rax
; ...
mov rax, [temp]

; ✅ 레지스터 사용
push rax
; ...
pop rax
```

### 3. 조건 분기 예측

```nasm
; 자주 실행되는 경로를 위로
cmp rax, 0
jne .common_case    ; 예측하기 쉬움
    ; 드문 경우
    jmp .done
.common_case:
    ; 일반적인 경우
.done:
```

## 🎯 연습 문제

1. **반복 팩토리얼**: factorial.asm을 반복문으로 변환
2. **재귀 피보나치**: fibonacci.asm을 재귀로 변환 (성능 비교)
3. **GCD 함수**: 최대공약수를 구하는 함수 (유클리드 호제법)
4. **거듭제곱**: pow(base, exp) 함수 구현
5. **소수 판별**: is_prime(n) 함수 구현

## 🔬 디버깅 팁

### GDB로 스택 확인

```bash
gdb ./factorial

(gdb) break factorial
(gdb) run
(gdb) info registers rdi    # 인자 확인
(gdb) info frame            # 스택 프레임
(gdb) bt                    # 백트레이스 (호출 스택)
(gdb) step                  # 단계별 실행
```

### 스택 추적

```nasm
; 디버깅용 마커
debug_marker:
    nop                     ; 브레이크포인트 설정용
    ret
```

## 🚀 다음 단계

함수를 마쳤다면 [04-advanced](../04-advanced/README.md)로 진행하세요!
