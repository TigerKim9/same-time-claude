# 02 - 산술 연산 (Arithmetic)

기본 산술 연산과 성능 최적화 기법을 학습합니다.

## 📚 이 단계에서 배우는 내용

- 기본 산술 연산 (덧셈, 곱셈)
- 숫자를 문자열로 변환
- 비트 시프트를 이용한 최적화
- 레지스터 효율적 사용

## 📝 예제

### addition.asm - 덧셈과 출력

두 숫자를 더하고 결과를 출력합니다.

**학습 내용:**
- `add` 명령어
- 숫자를 문자열로 변환하는 알고리즘
- 나눗셈 연산 (`div`)
- 문자열 뒤집기

**실행 방법:**
```bash
../run.sh 02-arithmetic/addition
```

**예상 출력:**
```
Result: 100
```

**핵심 알고리즘:**
```nasm
; 숫자를 문자열로 변환
; 1. 10으로 나누어 나머지를 구함 (가장 낮은 자릿수)
; 2. 나머지를 ASCII로 변환 ('0' + digit)
; 3. 몫이 0이 될 때까지 반복
; 4. 결과가 역순이므로 뒤집기
```

### multiplication.asm - 고속 곱셈

다양한 곱셈 방법과 최적화 기법을 보여줍니다.

**학습 내용:**
- `imul` 명령어 (부호 있는 곱셈)
- 비트 시프트 (`shl`) 를 이용한 곱셈
- 2의 거듭제곱 최적화

**실행 방법:**
```bash
../run.sh 02-arithmetic/multiplication
```

**예상 출력:**
```
Basic Multiplication: 12 * 5 = 60
Shift Multiplication: 7 * 8 = 56
Power of 2: 13 * 16 = 208
```

**최적화 비교:**
```nasm
; 일반 곱셈 (느림)
mov rax, 7
mov rbx, 8
imul rax, rbx       ; 약 3-10 사이클

; 시프트 곱셈 (빠름)
mov rax, 7
shl rax, 3          ; 1 사이클 (8배 빠름!)
```

## 🔍 주요 개념

### 산술 명령어

| 명령어 | 설명 | 예제 |
|-------|------|------|
| add | 덧셈 | `add rax, rbx` → rax = rax + rbx |
| sub | 뺄셈 | `sub rax, rbx` → rax = rax - rbx |
| imul | 곱셈 (부호) | `imul rax, rbx` → rax = rax * rbx |
| mul | 곱셈 (무부호) | `mul rbx` → rdx:rax = rax * rbx |
| div | 나눗셈 | `div rbx` → rax = rdx:rax / rbx, rdx = 나머지 |
| inc | 증가 | `inc rax` → rax = rax + 1 |
| dec | 감소 | `dec rax` → rax = rax - 1 |

### 비트 시프트

| 명령어 | 설명 | 용도 |
|-------|------|------|
| shl | 왼쪽 시프트 | 2의 거듭제곱 곱셈 |
| shr | 오른쪽 시프트 | 2의 거듭제곱 나눗셈 |
| sal | 산술 왼쪽 시프트 | shl과 동일 |
| sar | 산술 오른쪽 시프트 | 부호 유지 나눗셈 |

**예제:**
```nasm
; 곱셈 최적화
mov rax, 10
shl rax, 1          ; rax *= 2
shl rax, 2          ; rax *= 4
shl rax, 3          ; rax *= 8

; 나눗셈 최적화
mov rax, 100
shr rax, 1          ; rax /= 2
shr rax, 2          ; rax /= 4
```

### 나눗셈 주의사항

```nasm
; div 명령어는 rdx:rax를 나눔
; 반드시 rdx를 0으로 초기화!

mov rax, 100
xor rdx, rdx        ; rdx = 0 (중요!)
mov rbx, 10
div rbx             ; rax = 10, rdx = 0
```

## 💡 성능 팁

### 1. 비트 시프트 사용

```nasm
; ❌ 느림
imul rax, 16        ; 3-10 사이클

; ✅ 빠름
shl rax, 4          ; 1 사이클
```

### 2. 증가/감소는 전용 명령어

```nasm
; ❌ 느림
add rax, 1          ; 1 사이클

; ✅ 빠름
inc rax             ; 0.5 사이클
```

### 3. 레지스터 재사용

```nasm
; ❌ 메모리 접근 많음
mov rax, [var1]
add rax, [var2]
mov [var3], rax

; ✅ 레지스터 사용
mov rax, [var1]
mov rbx, [var2]
add rax, rbx
mov [var3], rax
```

## 🎯 연습 문제

1. **뺄셈 프로그램**: 두 숫자를 빼는 프로그램 작성
2. **나눗셈 프로그램**: 나눗셈과 나머지를 출력
3. **복합 연산**: (a * b) + (c / d) 계산
4. **최적화**: 다음 연산을 시프트로 변환
   - 13 * 32
   - 100 / 8
   - 7 * 64

## 🚀 다음 단계

산술 연산을 마쳤다면 [03-functions](../03-functions/README.md)로 진행하세요!
