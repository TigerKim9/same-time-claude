#!/bin/bash

# ============================================
# 특정 어셈블리 예제를 빌드하고 실행하는 스크립트
# 사용법: ./run.sh 01-basics/hello
# ============================================

# 색상 정의
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 인자 확인
if [ $# -eq 0 ]; then
    echo -e "${RED}사용법: $0 <경로/파일명>${NC}"
    echo ""
    echo "예제:"
    echo "  $0 01-basics/hello"
    echo "  $0 02-arithmetic/multiplication"
    echo "  $0 03-functions/factorial"
    echo "  $0 04-advanced/bitwise"
    echo ""
    echo "사용 가능한 예제:"
    for dir in 01-basics 02-arithmetic 03-functions 04-advanced; do
        if [ -d "$dir" ]; then
            echo -e "${YELLOW}  $dir/${NC}"
            for file in "$dir"/*.asm; do
                if [ -f "$file" ]; then
                    name=$(basename "$file" .asm)
                    echo "    - $name"
                fi
            done
        fi
    done
    exit 1
fi

# 파일 경로 파싱
INPUT=$1
if [[ $INPUT == *.asm ]]; then
    # .asm 확장자가 있으면 제거
    INPUT="${INPUT%.asm}"
fi

DIR=$(dirname "$INPUT")
NAME=$(basename "$INPUT")
ASM_FILE="$DIR/$NAME.asm"
OBJ_FILE="$DIR/$NAME.o"
BIN_FILE="$DIR/$NAME"

# 파일 존재 확인
if [ ! -f "$ASM_FILE" ]; then
    echo -e "${RED}❌ 파일을 찾을 수 없습니다: $ASM_FILE${NC}"
    exit 1
fi

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}🔨 빌드 및 실행: $ASM_FILE${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# 어셈블
echo -e "${YELLOW}[1/3]${NC} 어셈블 중..."
if ! nasm -f elf64 "$ASM_FILE" -o "$OBJ_FILE"; then
    echo -e "${RED}❌ 어셈블 실패${NC}"
    exit 1
fi
echo -e "${GREEN}✓ 어셈블 성공${NC}"
echo ""

# 링크
echo -e "${YELLOW}[2/3]${NC} 링크 중..."
if ! ld "$OBJ_FILE" -o "$BIN_FILE"; then
    echo -e "${RED}❌ 링크 실패${NC}"
    rm -f "$OBJ_FILE"
    exit 1
fi
echo -e "${GREEN}✓ 링크 성공${NC}"
rm -f "$OBJ_FILE"
echo ""

# 실행
echo -e "${YELLOW}[3/3]${NC} 실행 중..."
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# 프로그램 실행
"$BIN_FILE"
EXIT_CODE=$?

echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# 종료 코드 출력
if [ $EXIT_CODE -eq 0 ]; then
    echo -e "${GREEN}✓ 프로그램이 정상 종료되었습니다 (exit code: 0)${NC}"
else
    echo -e "${RED}✗ 프로그램이 비정상 종료되었습니다 (exit code: $EXIT_CODE)${NC}"
fi

exit $EXIT_CODE
