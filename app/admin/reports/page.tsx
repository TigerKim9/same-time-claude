import { FileText, Download, Calendar, TrendingUp } from "lucide-react";

export default function ReportsPage() {
  const reports = [
    {
      id: 1,
      title: "월간 판매 리포트",
      description: "2025년 1월 판매 실적 보고서",
      date: "2025-02-01",
      size: "2.4 MB",
      type: "PDF",
    },
    {
      id: 2,
      title: "사용자 활동 리포트",
      description: "Q4 2024 사용자 활동 분석",
      date: "2025-01-15",
      size: "1.8 MB",
      type: "XLSX",
    },
    {
      id: 3,
      title: "재무 보고서",
      description: "2024년 연간 재무 현황",
      date: "2025-01-10",
      size: "3.2 MB",
      type: "PDF",
    },
    {
      id: 4,
      title: "성과 분석 리포트",
      description: "팀별 성과 분석 및 평가",
      date: "2024-12-20",
      size: "1.5 MB",
      type: "PDF",
    },
  ];

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">리포트</h1>
          <p className="text-gray-600 mt-1">생성된 리포트 및 보고서</p>
        </div>
        <button className="flex items-center justify-center px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors">
          <FileText className="w-4 h-4 mr-2" />
          새 리포트 생성
        </button>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        {reports.map((report) => (
          <div
            key={report.id}
            className="bg-white rounded-lg shadow hover:shadow-md transition-shadow p-6"
          >
            <div className="flex items-start justify-between mb-4">
              <div className="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center">
                <FileText className="w-6 h-6 text-blue-600" />
              </div>
              <span className="px-2 py-1 text-xs font-medium bg-gray-100 text-gray-700 rounded">
                {report.type}
              </span>
            </div>
            <h3 className="text-lg font-semibold text-gray-900 mb-2">
              {report.title}
            </h3>
            <p className="text-sm text-gray-600 mb-4">{report.description}</p>
            <div className="flex items-center text-xs text-gray-500 mb-4">
              <Calendar className="w-4 h-4 mr-1" />
              {report.date}
              <span className="mx-2">•</span>
              {report.size}
            </div>
            <button className="w-full flex items-center justify-center px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors">
              <Download className="w-4 h-4 mr-2" />
              다운로드
            </button>
          </div>
        ))}
      </div>

      <div className="bg-white rounded-lg shadow p-6">
        <h2 className="text-lg font-semibold text-gray-900 mb-4">
          리포트 생성 이력
        </h2>
        <div className="space-y-3">
          {[
            "월간 판매 리포트가 생성되었습니다 - 2시간 전",
            "사용자 활동 리포트가 생성되었습니다 - 1일 전",
            "재무 보고서가 생성되었습니다 - 3일 전",
          ].map((activity, index) => (
            <div
              key={index}
              className="flex items-center text-sm text-gray-600 pb-3 border-b border-gray-100 last:border-0"
            >
              <TrendingUp className="w-4 h-4 mr-2 text-green-500" />
              {activity}
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}
