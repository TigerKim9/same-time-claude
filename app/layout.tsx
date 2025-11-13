import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "관리자 페이지",
  description: "관리자 대시보드 템플릿",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="ko">
      <body className="antialiased">
        {children}
      </body>
    </html>
  );
}
