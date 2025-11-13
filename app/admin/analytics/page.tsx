import { TrendingUp, Users, Eye, MousePointer } from "lucide-react";

export default function AnalyticsPage() {
  const pageViews = [
    { page: "/dashboard", views: 1234, change: 12 },
    { page: "/users", views: 987, change: -5 },
    { page: "/products", views: 856, change: 8 },
    { page: "/settings", views: 543, change: 3 },
  ];

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-gray-900">통계</h1>
        <p className="text-gray-600 mt-1">상세한 분석 및 통계 정보</p>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        <div className="bg-white rounded-lg shadow p-6">
          <div className="flex items-center justify-between mb-4">
            <div className="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center">
              <Eye className="w-6 h-6 text-blue-600" />
            </div>
          </div>
          <p className="text-sm text-gray-600">총 페이지뷰</p>
          <p className="text-2xl font-bold text-gray-900 mt-2">45,234</p>
          <p className="text-sm text-green-600 mt-2">+12.5% 지난주 대비</p>
        </div>

        <div className="bg-white rounded-lg shadow p-6">
          <div className="flex items-center justify-between mb-4">
            <div className="w-12 h-12 bg-green-100 rounded-lg flex items-center justify-center">
              <Users className="w-6 h-6 text-green-600" />
            </div>
          </div>
          <p className="text-sm text-gray-600">순 방문자</p>
          <p className="text-2xl font-bold text-gray-900 mt-2">8,392</p>
          <p className="text-sm text-green-600 mt-2">+8.1% 지난주 대비</p>
        </div>

        <div className="bg-white rounded-lg shadow p-6">
          <div className="flex items-center justify-between mb-4">
            <div className="w-12 h-12 bg-purple-100 rounded-lg flex items-center justify-center">
              <MousePointer className="w-6 h-6 text-purple-600" />
            </div>
          </div>
          <p className="text-sm text-gray-600">평균 클릭률</p>
          <p className="text-2xl font-bold text-gray-900 mt-2">3.24%</p>
          <p className="text-sm text-red-600 mt-2">-2.1% 지난주 대비</p>
        </div>

        <div className="bg-white rounded-lg shadow p-6">
          <div className="flex items-center justify-between mb-4">
            <div className="w-12 h-12 bg-yellow-100 rounded-lg flex items-center justify-center">
              <TrendingUp className="w-6 h-6 text-yellow-600" />
            </div>
          </div>
          <p className="text-sm text-gray-600">평균 세션 시간</p>
          <p className="text-2xl font-bold text-gray-900 mt-2">4m 32s</p>
          <p className="text-sm text-green-600 mt-2">+5.3% 지난주 대비</p>
        </div>
      </div>

      <div className="bg-white rounded-lg shadow">
        <div className="p-6 border-b border-gray-200">
          <h2 className="text-lg font-semibold text-gray-900">주간 트래픽</h2>
        </div>
        <div className="p-6">
          <div className="h-64 flex items-end justify-between space-x-2">
            {[45, 52, 48, 65, 58, 72, 68].map((height, index) => (
              <div key={index} className="flex-1 flex flex-col items-center">
                <div
                  className="w-full bg-gradient-to-t from-blue-500 to-blue-400 rounded-t hover:from-blue-600 hover:to-blue-500 transition-colors cursor-pointer"
                  style={{ height: `${height}%` }}
                  title={`${height * 100} 방문자`}
                />
                <span className="text-xs text-gray-600 mt-2">
                  {["월", "화", "수", "목", "금", "토", "일"][index]}
                </span>
              </div>
            ))}
          </div>
        </div>
      </div>

      <div className="bg-white rounded-lg shadow">
        <div className="p-6 border-b border-gray-200">
          <h2 className="text-lg font-semibold text-gray-900">
            상위 페이지별 조회수
          </h2>
        </div>
        <div className="p-6">
          <div className="space-y-4">
            {pageViews.map((item, index) => (
              <div key={index} className="flex items-center">
                <div className="flex-1">
                  <div className="flex items-center justify-between mb-2">
                    <span className="text-sm font-medium text-gray-900">
                      {item.page}
                    </span>
                    <div className="flex items-center space-x-3">
                      <span className="text-sm text-gray-600">
                        {item.views.toLocaleString()} 조회
                      </span>
                      <span
                        className={`text-sm font-medium ${
                          item.change >= 0 ? "text-green-600" : "text-red-600"
                        }`}
                      >
                        {item.change >= 0 ? "+" : ""}
                        {item.change}%
                      </span>
                    </div>
                  </div>
                  <div className="w-full bg-gray-200 rounded-full h-2">
                    <div
                      className="bg-blue-600 h-2 rounded-full"
                      style={{ width: `${(item.views / 1234) * 100}%` }}
                    />
                  </div>
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
