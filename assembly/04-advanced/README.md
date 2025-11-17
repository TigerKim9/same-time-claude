# 04 - 고급 기법 (Advanced)

고성능 프로그래밍 기법과 최적화 전략을 학습합니다.

## 📚 이 단계에서 배우는 내용

- 비트 연산 최적화
- SIMD (Single Instruction, Multiple Data)
- 메모리 정렬과 최적화
- 알고리즘 최적화 기법

## 📝 예제

### bitwise.asm - 비트 연산 최적화

비트 연산을 활용한 초고속 계산 기법들입니다.

**학습 내용:**
- 2의 거듭제곱 확인 (O(1))
- 비트 카운팅 (Hamming Weight)
- XOR을 이용한 변수 교환
- 비트 마스킹과 조작

**실행 방법:**
```bash
../run.sh 04-advanced/bitwise
```

**예상 출력:**
```
Is 16 a power of 2? Yes
Is 15 a power of 2? No
Count bits in 255: 8
Swap 5 and 10: 10 5
```

**핵심 알고리즘:**

1. **2의 거듭제곱 확인**
```nasm
; n이 2의 거듭제곱 ⟺ (n & (n-1)) == 0
; 예: 16 = 10000, 15 = 01111, 16 & 15 = 0
mov rbx, rax
dec rbx
and rax, rbx
cmp rax, 0      ; 0이면 2의 거듭제곱
```

2. **비트 카운팅**
```nasm
; Brian Kernighan 알고리즘
; n & (n-1)은 가장 오른쪽 1을 제거
.loop:
    mov rbx, rax
    dec rbx
    and rax, rbx    ; 1 제거
    inc count
    cmp rax, 0
    jne .loop
```

3. **XOR 스왑 (추가 메모리 불필요)**
```nasm
xor rax, rbx    ; a ^= b
xor rbx, rax    ; b ^= a (이제 b = 원래 a)
xor rax, rbx    ; a ^= b (이제 a = 원래 b)
```

### simd_sum.asm - SIMD 병렬 처리

SSE 명령어를 사용하여 배열을 병렬로 처리합니다.

**학습 내용:**
- XMM 레지스터 (128비트)
- SSE 명령어
- 벡터 연산
- 수평 덧셈

**실행 방법:**
```bash
../run.sh 04-advanced/simd_sum
```

**예상 출력:**
```
Array sum (normal): 136
Array sum (SIMD): 136
```

**성능 비교:**
```
배열 크기: 16개 정수

일반 방법:     16번 덧셈 연산
SIMD 방법:     4번 벡터 덧셈 (4배 빠름!)

큰 배열에서:
- 1,000,000개: SIMD가 약 3-4배 빠름
- 캐시 효율도 향상
```

**SIMD 구조:**
```nasm
; XMM 레지스터는 128비트 = 4개의 32비트 정수
; [a, b, c, d]

movdqu xmm0, [array]        ; 4개 로드
movdqu xmm1, [array+16]     ; 다음 4개
paddd xmm0, xmm1            ; 4개 동시 덧셈!
```

### strlen_fast.asm - 초고속 문자열 처리

메모리를 8바이트씩 처리하여 문자열 길이를 빠르게 계산합니다.

**학습 내용:**
- 메모리 정렬 최적화
- 8바이트 단위 처리
- NULL 바이트 검출 트릭
- 캐시 친화적 코드

**실행 방법:**
```bash
../run.sh 04-advanced/strlen_fast
```

**예상 출력:**
```
String length (normal): 46
String length (optimized): 46
```

**성능 비교:**
```
문자열 길이: 1000자

일반 방법:      1000번 비교
최적화 방법:    ~125번 비교 (8배 빠름!)

긴 문자열일수록 차이가 더 커짐
```

**NULL 검출 트릭:**
```nasm
; 8바이트에서 NULL 바이트 찾기
; (x - 0x0101010101010101) & ~x & 0x8080808080808080

mov r10, 0x0101010101010101
mov r11, 0x8080808080808080

mov rcx, [rdi]      ; 8바이트 로드
mov rdx, rcx
sub rdx, r10        ; x - 0x0101...
not rcx             ; ~x
and rdx, rcx
and rdx, r11        ; NULL이 있으면 != 0
```

## 🔍 주요 개념

### 비트 연산 명령어

| 명령어 | 설명 | 예제 |
|-------|------|------|
| and | 비트 AND | `and rax, rbx` |
| or | 비트 OR | `or rax, rbx` |
| xor | 비트 XOR | `xor rax, rbx` |
| not | 비트 NOT | `not rax` |
| shl | 왼쪽 시프트 | `shl rax, 3` |
| shr | 오른쪽 시프트 | `shr rax, 3` |
| rol | 왼쪽 회전 | `rol rax, 3` |
| ror | 오른쪽 회전 | `ror rax, 3` |

### SIMD 명령어 (SSE)

| 명령어 | 설명 | 예제 |
|-------|------|------|
| movdqu | 정렬되지 않은 로드 | `movdqu xmm0, [rsi]` |
| movdqa | 정렬된 로드 | `movdqa xmm0, [rsi]` |
| paddd | 4개 정수 덧셈 | `paddd xmm0, xmm1` |
| psubd | 4개 정수 뺄셈 | `psubd xmm0, xmm1` |
| pmulld | 4개 정수 곱셈 | `pmulld xmm0, xmm1` |
| pxor | XOR 연산 | `pxor xmm0, xmm0` |

### AVX (더 빠른 SIMD)

AVX는 256비트 레지스터 (YMM)를 사용합니다:

```nasm
; YMM 레지스터 = 8개의 32비트 정수
vmovdqu ymm0, [array]       ; 8개 로드
vpaddd ymm0, ymm0, ymm1     ; 8개 동시 덧셈
```

## 💡 최적화 전략

### 1. 비트 연산 활용

```nasm
; ❌ 느림
mov rax, n
xor rdx, rdx
mov rbx, 2
div rbx         ; n % 2
cmp rdx, 0

; ✅ 빠름
test rax, 1     ; 가장 낮은 비트 확인 (홀짝)
```

### 2. 메모리 정렬

```nasm
section .data
    align 16                ; 16바이트 정렬
    array: times 16 dd 0    ; SIMD에 최적
```

정렬된 데이터는 2-3배 더 빠릅니다!

### 3. 루프 언롤링

```nasm
; ❌ 일반 루프
.loop:
    add rax, [rsi]
    add rsi, 8
    dec rcx
    jnz .loop

; ✅ 언롤링 (분기 감소)
.loop:
    add rax, [rsi]
    add rax, [rsi+8]
    add rax, [rsi+16]
    add rax, [rsi+24]
    add rsi, 32
    sub rcx, 4
    jnz .loop
```

### 4. 분기 예측 최적화

```nasm
; ❌ 예측 어려움
cmp rax, 0
je .rare_case

; ✅ 흔한 경우를 직선으로
cmp rax, 0
jne .common_case
    ; 드문 경우
    jmp .done
.common_case:
    ; 일반적인 경우
```

## 🎯 고급 연습 문제

### 비트 연산

1. **비트 반전**: 특정 비트만 토글
2. **최상위 비트**: 가장 높은 1의 위치 찾기
3. **팰린드롬**: 비트 팰린드롬 확인
4. **Gray Code**: 이진수 ↔ Gray 코드 변환

### SIMD

1. **벡터 덧셈**: 두 배열의 요소별 덧셈
2. **최대값 찾기**: SIMD로 배열 최대값
3. **평균 계산**: 큰 배열의 평균
4. **행렬 곱셈**: 작은 행렬 곱셈

### 문자열

1. **strcmp**: 문자열 비교 (8바이트씩)
2. **memcpy**: 메모리 복사 최적화
3. **대소문자 변환**: SIMD 활용
4. **문자 검색**: 특정 문자 찾기

## 📊 성능 측정

### time 명령어

```bash
time ./program

# 출력:
# real    0m0.001s
# user    0m0.000s
# sys     0m0.001s
```

### perf 사용

```bash
perf stat ./program

# 캐시 미스, 분기 예측 등 측정
```

### 사이클 카운터

```nasm
rdtsc               ; 타임스탬프 카운터
; ... 측정할 코드 ...
rdtsc               ; 다시 읽기
; 차이 = 사이클 수
```

## 🏆 전문가 팁

1. **프로파일링 먼저**: 최적화 전에 병목 찾기
2. **측정 필수**: 추측하지 말고 측정하기
3. **가독성 vs 성능**: 적절한 균형 찾기
4. **컴파일러 신뢰**: 때로는 C 컴파일러가 더 나음
5. **CPU 이해**: 파이프라인, 캐시 구조 학습

## 🚀 더 나아가기

### 학습 자료

- Intel Intrinsics Guide
- Agner Fog's Optimization Manuals
- "Computer Systems: A Programmer's Perspective"

### 실전 활용

- 게임 엔진 (렌더링, 물리)
- 이미지/비디오 처리
- 암호화 알고리즘
- 압축 알고리즘
- 머신러닝 (벡터 연산)

축하합니다! 어셈블리 튜토리얼을 완료했습니다! 🎉
