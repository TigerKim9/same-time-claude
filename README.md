# 쇼핑몰 템플릿

React + TypeScript + Vite + Tailwind CSS로 만든 현대적인 쇼핑몰 웹 애플리케이션 템플릿입니다.

## 주요 기능

- **메인 페이지**: 히어로 섹션과 인기 상품 표시
- **상품 목록**: 카테고리별 필터링 및 정렬 기능
- **상품 상세**: 상세 정보 및 장바구니 담기
- **장바구니**: 수량 조절, 삭제, 총액 계산
- **반응형 디자인**: 모바일, 태블릿, 데스크톱 지원

## 기술 스택

- **React 18**: UI 라이브러리
- **TypeScript**: 타입 안정성
- **Vite**: 빠른 빌드 도구
- **React Router**: 페이지 라우팅
- **Tailwind CSS**: 유틸리티 기반 스타일링
- **Context API**: 전역 상태 관리

## 설치 및 실행

```bash
# 의존성 설치
npm install

# 개발 서버 실행
npm run dev

# 프로덕션 빌드
npm run build

# 빌드된 앱 미리보기
npm run preview
```

## 프로젝트 구조

```
src/
├── components/       # 재사용 가능한 컴포넌트
│   ├── Header.tsx
│   ├── Footer.tsx
│   └── ProductCard.tsx
├── pages/           # 페이지 컴포넌트
│   ├── Home.tsx
│   ├── Products.tsx
│   ├── ProductDetail.tsx
│   └── Cart.tsx
├── context/         # Context API
│   └── CartContext.tsx
├── types/           # TypeScript 타입 정의
│   └── index.ts
├── data/            # Mock 데이터
│   └── products.ts
└── App.tsx          # 메인 앱 컴포넌트
```

## 주요 페이지

- \`/\` - 홈페이지
- \`/products\` - 상품 목록
- \`/product/:id\` - 상품 상세
- \`/cart\` - 장바구니

## 커스터마이징

1. **상품 데이터**: \`src/data/products.ts\`에서 상품 정보 수정
2. **스타일**: Tailwind CSS 클래스 수정
3. **타입**: \`src/types/index.ts\`에서 타입 정의 추가/수정

## 라이센스

MIT
