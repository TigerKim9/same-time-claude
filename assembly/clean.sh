#!/bin/bash

# ============================================
# 빌드된 파일들을 정리하는 스크립트
# ============================================

echo "🧹 빌드 파일 정리 중..."

# 오브젝트 파일 삭제
find . -name "*.o" -type f -delete

# 실행 파일 삭제 (확장자가 없는 파일 중 실행 가능한 것)
for dir in 01-basics 02-arithmetic 03-functions 04-advanced; do
    if [ -d "$dir" ]; then
        for file in "$dir"/*; do
            # 디렉토리가 아니고, 확장자가 없고, 실행 가능한 파일
            if [ -f "$file" ] && [ -x "$file" ] && [[ ! "$file" == *.* ]]; then
                echo "  삭제: $file"
                rm -f "$file"
            fi
        done
    fi
done

echo "✅ 정리 완료!"
