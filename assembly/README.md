# 🚀 x86-64 어셈블리 프로그래밍 튜토리얼

어셈블리 언어를 기초부터 고급까지 학습할 수 있는 종합 교육 자료입니다.

## 📚 목차

1. [소개](#소개)
2. [환경 설정](#환경-설정)
3. [학습 순서](#학습-순서)
4. [빌드 및 실행](#빌드-및-실행)
5. [예제 설명](#예제-설명)

## 🎯 소개

### 왜 어셈블리를 배워야 하나요?

- **성능 최적화**: CPU를 직접 제어하여 최고의 성능을 얻을 수 있습니다
- **시스템 이해**: 컴퓨터가 실제로 어떻게 작동하는지 깊이 이해할 수 있습니다
- **디버깅 능력**: 복잡한 버그를 추적하고 해결할 수 있습니다
- **보안 연구**: 리버스 엔지니어링과 보안 분석의 기초입니다
- **임베디드 시스템**: 제한된 리소스에서 효율적인 코드를 작성할 수 있습니다

### 이 튜토리얼의 특징

- ✅ **실용적인 예제**: 실제로 동작하는 프로그램들
- ✅ **한국어 주석**: 모든 코드에 상세한 한국어 설명
- ✅ **단계별 학습**: 기초부터 고급까지 체계적 구성
- ✅ **성능 최적화**: 빠른 프로그래밍 기법 소개
- ✅ **현대적 접근**: x86-64 아키텍처 사용

## 🛠️ 환경 설정

### 필요한 도구

```bash
# Ubuntu/Debian
sudo apt-get update
sudo apt-get install nasm build-essential

# macOS
brew install nasm

# Arch Linux
sudo pacman -S nasm base-devel
```

### 버전 확인

```bash
nasm --version  # NASM version 2.14 이상 권장
```

## 📖 학습 순서

### 1단계: 기초 (01-basics)

어셈블리의 기본 개념을 학습합니다.

- **hello.asm**: Hello World 프로그램
  - 시스템 콜 사용법
  - 데이터 섹션과 텍스트 섹션
  - 기본 출력 방법

- **input.asm**: 사용자 입력 처리
  - stdin/stdout 사용
  - 버퍼 관리
  - 기본 I/O 작업

### 2단계: 산술 연산 (02-arithmetic)

기본 연산과 최적화 기법을 학습합니다.

- **addition.asm**: 덧셈과 숫자 출력
  - 산술 연산
  - 숫자를 문자열로 변환
  - 진법 변환

- **multiplication.asm**: 고속 곱셈
  - 기본 곱셈 (imul)
  - 비트 시프트를 이용한 곱셈
  - 2의 거듭제곱 최적화

### 3단계: 함수와 제어 흐름 (03-functions)

함수 호출과 알고리즘을 학습합니다.

- **factorial.asm**: 재귀 함수
  - 스택 프레임 관리
  - 재귀 호출
  - 베이스 케이스 처리

- **fibonacci.asm**: 반복 알고리즘
  - 반복문 최적화
  - 레지스터 효율적 사용
  - 알고리즘 구현

### 4단계: 고급 기법 (04-advanced)

고성능 프로그래밍 기법을 학습합니다.

- **bitwise.asm**: 비트 연산 최적화
  - 2의 거듭제곱 확인 (O(1))
  - 비트 카운팅
  - XOR 스왑

- **simd_sum.asm**: SIMD 병렬 처리
  - SSE 명령어
  - 벡터 연산
  - 병렬 합계 계산

- **strlen_fast.asm**: 초고속 문자열 처리
  - 8바이트 단위 처리
  - NULL 바이트 검출 트릭
  - 메모리 정렬 최적화

## 🔨 빌드 및 실행

### 빌드 스크립트 사용

```bash
# 모든 예제 빌드
./build_all.sh

# 특정 예제 빌드 및 실행
./run.sh 01-basics/hello
```

### 수동 빌드

```bash
# 어셈블 (asm -> o)
nasm -f elf64 hello.asm -o hello.o

# 링크 (o -> 실행 파일)
ld hello.o -o hello

# 실행
./hello
```

### 디버깅

```bash
# GDB로 디버깅
gdb ./hello

# 디스어셈블 확인
objdump -d hello -M intel
```

## 💡 예제 설명

### 레지스터 사용법

x86-64에서 주요 레지스터:

| 레지스터 | 용도 | 설명 |
|---------|------|------|
| RAX | 누산기 | 시스템 콜 번호, 반환 값 |
| RBX | 베이스 | 범용 레지스터 |
| RCX | 카운터 | 루프 카운터 |
| RDX | 데이터 | 곱셈/나눗셈, I/O |
| RSI | 소스 인덱스 | 문자열 연산, 시스템 콜 인자 |
| RDI | 목적지 인덱스 | 문자열 연산, 시스템 콜 인자 |
| RSP | 스택 포인터 | 스택 관리 |
| RBP | 베이스 포인터 | 스택 프레임 |
| R8-R15 | 범용 | 추가 범용 레지스터 |

### 시스템 콜 (Linux x86-64)

| 번호 | 이름 | 설명 |
|-----|------|------|
| 0 | sys_read | 파일/stdin 읽기 |
| 1 | sys_write | 파일/stdout 쓰기 |
| 60 | sys_exit | 프로그램 종료 |

### 명령어 치트시트

```nasm
; 데이터 이동
mov rax, 10         ; rax = 10
mov rbx, rax        ; rbx = rax

; 산술 연산
add rax, rbx        ; rax += rbx
sub rax, rbx        ; rax -= rbx
imul rax, rbx       ; rax *= rbx (부호 있음)
div rbx             ; rax = rdx:rax / rbx, rdx = 나머지

; 비트 연산
and rax, rbx        ; rax &= rbx
or rax, rbx         ; rax |= rbx
xor rax, rbx        ; rax ^= rbx
shl rax, 3          ; rax <<= 3
shr rax, 3          ; rax >>= 3

; 비교와 점프
cmp rax, rbx        ; rax와 rbx 비교
je label            ; 같으면 점프
jne label           ; 다르면 점프
jg label            ; rax > rbx이면 점프
jl label            ; rax < rbx이면 점프

; 함수
call function       ; 함수 호출
ret                 ; 함수에서 반환

; 스택
push rax            ; 스택에 푸시
pop rax             ; 스택에서 팝
```

## 🎓 학습 팁

1. **순서대로 학습**: 01번부터 04번까지 순서대로 진행하세요
2. **코드 수정**: 각 예제를 직접 수정하고 실험해보세요
3. **디버거 활용**: GDB로 레지스터와 메모리를 관찰하세요
4. **성능 측정**: time 명령어로 실행 시간을 측정해보세요
5. **문서 참고**: Intel 매뉴얼과 Linux 시스템 콜 문서를 참고하세요

## 📚 추가 자료

### 공식 문서

- [Intel Software Developer Manuals](https://software.intel.com/content/www/us/en/develop/articles/intel-sdm.html)
- [NASM Documentation](https://www.nasm.us/docs.php)
- [Linux System Call Table](https://blog.rchapman.org/posts/Linux_System_Call_Table_for_x86_64/)

### 추천 도서

- "Programming from the Ground Up" - Jonathan Bartlett
- "Professional Assembly Language" - Richard Blum
- "x64 Assembly Language Step-by-Step" - Jeff Duntemann

### 온라인 도구

- [Compiler Explorer (Godbolt)](https://godbolt.org/) - C 코드를 어셈블리로 변환
- [Online GDB](https://www.onlinegdb.com/) - 온라인 어셈블리 실행
- [Defuse Security](https://defuse.ca/online-x86-assembler.htm) - 온라인 어셈블러

## 🚀 성능 최적화 팁

### 1. 레지스터 우선 사용
```nasm
; 느림: 메모리 접근
mov rax, [var]
add [var], 1

; 빠름: 레지스터 사용
mov rax, [var]
inc rax
mov [var], rax
```

### 2. 비트 시프트로 곱셈/나눗셈
```nasm
; 느림
imul rax, 8

; 빠름: 2의 거듭제곱은 시프트
shl rax, 3      ; rax *= 8
```

### 3. XOR로 초기화
```nasm
; 느림
mov rax, 0

; 빠름: 같은 값끼리 XOR = 0
xor rax, rax
```

### 4. 메모리 정렬
```nasm
section .data
    align 16        ; 16바이트 정렬
    data: times 16 dd 0
```

### 5. SIMD 활용
```nasm
; 일반: 4번 연산
add eax, [arr]
add eax, [arr+4]
add eax, [arr+8]
add eax, [arr+12]

; SIMD: 1번 연산
movdqu xmm0, [arr]      ; 4개 로드
paddd xmm1, xmm0        ; 4개 동시 덧셈
```

## 🤝 기여하기

이 교육 자료에 기여하고 싶으시다면:

1. 버그나 오타를 발견하면 이슈를 등록해주세요
2. 새로운 예제나 개선 사항을 제안해주세요
3. 더 나은 설명이나 주석을 추가해주세요

## 📝 라이선스

이 교육 자료는 학습 목적으로 자유롭게 사용할 수 있습니다.

## 🎉 마치며

어셈블리 언어는 어렵지만, 컴퓨터를 깊이 이해하는 가장 좋은 방법입니다.
이 튜토리얼을 통해 어셈블리의 아름다움과 성능을 경험하시길 바랍니다!

**Happy Assembly Coding! 🚀**

---

질문이나 피드백이 있으시면 언제든지 연락주세요!
