# 관리자 페이지 템플릿

Next.js 15, TypeScript, Tailwind CSS로 구축된 현대적인 관리자 대시보드 템플릿입니다.

## 기능

✨ **주요 기능**
- 📊 대시보드 - 통계 및 주요 지표 확인
- 👥 사용자 관리 - 사용자 목록, 검색, 필터링
- 📄 리포트 - 다양한 리포트 생성 및 다운로드
- 📈 통계 - 상세한 분석 및 차트
- ⚙️ 설정 - 시스템 설정 및 프로필 관리
- 🔐 로그인 - 보안 로그인 페이지

## 기술 스택

- **프레임워크**: Next.js 15 (App Router)
- **언어**: TypeScript
- **스타일링**: Tailwind CSS
- **아이콘**: Lucide React

## 프로젝트 구조

```
├── app/
│   ├── admin/
│   │   ├── dashboard/      # 대시보드 페이지
│   │   ├── users/          # 사용자 관리
│   │   ├── reports/        # 리포트
│   │   ├── analytics/      # 통계
│   │   └── settings/       # 설정
│   ├── login/              # 로그인 페이지
│   ├── layout.tsx          # 루트 레이아웃
│   └── globals.css         # 전역 스타일
├── components/
│   ├── Sidebar.tsx         # 사이드바 네비게이션
│   ├── Header.tsx          # 헤더 컴포넌트
│   └── StatsCard.tsx       # 통계 카드 컴포넌트
└── public/                 # 정적 파일
```

## 시작하기

### 필수 요구사항

- Node.js 18.0 이상
- npm 또는 yarn

### 설치

1. 저장소 클론
```bash
git clone <repository-url>
cd same-time-claude
```

2. 의존성 설치
```bash
npm install
```

3. 개발 서버 실행
```bash
npm run dev
```

4. 브라우저에서 열기
```
http://localhost:3000
```

## 사용 가능한 스크립트

- `npm run dev` - 개발 서버 실행
- `npm run build` - 프로덕션 빌드
- `npm start` - 프로덕션 서버 실행
- `npm run lint` - 린트 검사

## 페이지 라우트

- `/` - 홈 (대시보드로 리다이렉트)
- `/login` - 로그인 페이지
- `/admin/dashboard` - 대시보드
- `/admin/users` - 사용자 관리
- `/admin/reports` - 리포트
- `/admin/analytics` - 통계
- `/admin/settings` - 설정

## 주요 특징

### 반응형 디자인
- 모바일, 태블릿, 데스크톱 모든 기기에서 최적화
- 모바일 메뉴 토글 지원

### 다크 모드 지원
- 시스템 설정에 따른 자동 다크 모드

### 컴포넌트 기반 구조
- 재사용 가능한 컴포넌트
- TypeScript로 타입 안정성 보장

### 사용자 친화적 UI
- 직관적인 네비게이션
- 깔끔한 디자인
- 부드러운 애니메이션

## 커스터마이징

### 색상 변경
`tailwind.config.ts`에서 색상 테마를 수정할 수 있습니다.

### 메뉴 아이템 추가
`components/Sidebar.tsx`의 `menuItems` 배열에 새 항목을 추가하세요.

```typescript
{
  title: "새 메뉴",
  icon: YourIcon,
  href: "/admin/new-page",
}
```

### 새 페이지 추가
`app/admin/` 디렉토리에 새 폴더와 `page.tsx` 파일을 생성하세요.

## 배포

### Vercel
```bash
npm run build
vercel
```

### Docker
```bash
docker build -t admin-template .
docker run -p 3000:3000 admin-template
```

## 라이선스

MIT License

## 기여

이슈와 PR을 환영합니다!

## 지원

문제가 있으시면 이슈를 등록해주세요.
