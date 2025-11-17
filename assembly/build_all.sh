#!/bin/bash

# ============================================
# 모든 어셈블리 예제를 빌드하는 스크립트
# ============================================

set -e  # 에러 발생 시 중단

echo "🔨 어셈블리 예제 빌드 시작..."
echo ""

# 색상 정의
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 카운터
SUCCESS=0
FAIL=0

# 빌드 함수
build_asm() {
    local file=$1
    local name=$(basename "$file" .asm)
    local dir=$(dirname "$file")

    echo -n "  빌드 중: $file ... "

    # 어셈블
    if nasm -f elf64 "$file" -o "$dir/$name.o" 2>/dev/null; then
        # 링크
        if ld "$dir/$name.o" -o "$dir/$name" 2>/dev/null; then
            echo -e "${GREEN}✓ 성공${NC}"
            rm "$dir/$name.o"  # 오브젝트 파일 삭제
            ((SUCCESS++))
            return 0
        fi
    fi

    echo -e "${RED}✗ 실패${NC}"
    ((FAIL++))
    return 1
}

# 각 디렉토리별 빌드
directories=("01-basics" "02-arithmetic" "03-functions" "04-advanced")

for dir in "${directories[@]}"; do
    if [ -d "$dir" ]; then
        echo -e "${YELLOW}📁 $dir${NC}"

        for file in "$dir"/*.asm; do
            if [ -f "$file" ]; then
                build_asm "$file"
            fi
        done

        echo ""
    fi
done

# 결과 출력
echo "================================"
echo -e "✅ 성공: ${GREEN}$SUCCESS${NC}"
echo -e "❌ 실패: ${RED}$FAIL${NC}"
echo "================================"

if [ $FAIL -eq 0 ]; then
    echo -e "${GREEN}모든 빌드가 성공했습니다! 🎉${NC}"
    exit 0
else
    echo -e "${RED}일부 빌드가 실패했습니다.${NC}"
    exit 1
fi
