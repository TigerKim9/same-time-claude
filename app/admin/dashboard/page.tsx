import StatsCard from "@/components/StatsCard";
import {
  Users,
  ShoppingCart,
  DollarSign,
  TrendingUp,
  Activity,
} from "lucide-react";

export default function DashboardPage() {
  const stats = [
    {
      title: "총 사용자",
      value: "2,543",
      icon: Users,
      trend: { value: 12.5, isPositive: true },
      color: "bg-blue-500",
    },
    {
      title: "총 주문",
      value: "1,234",
      icon: ShoppingCart,
      trend: { value: 8.2, isPositive: true },
      color: "bg-green-500",
    },
    {
      title: "매출",
      value: "₩45.2M",
      icon: DollarSign,
      trend: { value: 15.3, isPositive: true },
      color: "bg-yellow-500",
    },
    {
      title: "전환율",
      value: "3.24%",
      icon: TrendingUp,
      trend: { value: 2.1, isPositive: false },
      color: "bg-purple-500",
    },
  ];

  const recentActivities = [
    {
      id: 1,
      user: "홍길동",
      action: "새로운 주문을 생성했습니다",
      time: "5분 전",
    },
    {
      id: 2,
      user: "김철수",
      action: "프로필을 업데이트했습니다",
      time: "15분 전",
    },
    {
      id: 3,
      user: "이영희",
      action: "상품을 추가했습니다",
      time: "30분 전",
    },
    {
      id: 4,
      user: "박민수",
      action: "결제를 완료했습니다",
      time: "1시간 전",
    },
    {
      id: 5,
      user: "정수진",
      action: "리뷰를 작성했습니다",
      time: "2시간 전",
    },
  ];

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-gray-900">대시보드</h1>
        <p className="text-gray-600 mt-1">전체 시스템 현황을 확인하세요</p>
      </div>

      {/* Stats Grid */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        {stats.map((stat, index) => (
          <StatsCard key={index} {...stat} />
        ))}
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        {/* Recent Activity */}
        <div className="bg-white rounded-lg shadow">
          <div className="p-6 border-b border-gray-200">
            <div className="flex items-center">
              <Activity className="w-5 h-5 text-gray-600 mr-2" />
              <h2 className="text-lg font-semibold text-gray-900">
                최근 활동
              </h2>
            </div>
          </div>
          <div className="p-6">
            <div className="space-y-4">
              {recentActivities.map((activity) => (
                <div
                  key={activity.id}
                  className="flex items-start space-x-3 pb-4 border-b border-gray-100 last:border-0 last:pb-0"
                >
                  <div className="w-8 h-8 rounded-full bg-blue-100 flex items-center justify-center flex-shrink-0">
                    <span className="text-sm font-medium text-blue-600">
                      {activity.user[0]}
                    </span>
                  </div>
                  <div className="flex-1 min-w-0">
                    <p className="text-sm font-medium text-gray-900">
                      {activity.user}
                    </p>
                    <p className="text-sm text-gray-600">{activity.action}</p>
                    <p className="text-xs text-gray-400 mt-1">
                      {activity.time}
                    </p>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </div>

        {/* Quick Stats Chart Placeholder */}
        <div className="bg-white rounded-lg shadow">
          <div className="p-6 border-b border-gray-200">
            <h2 className="text-lg font-semibold text-gray-900">
              월별 매출 추이
            </h2>
          </div>
          <div className="p-6">
            <div className="h-64 flex items-end justify-between space-x-2">
              {[65, 45, 75, 55, 85, 70, 90, 60, 80, 75, 95, 85].map(
                (height, index) => (
                  <div
                    key={index}
                    className="flex-1 bg-blue-500 rounded-t hover:bg-blue-600 transition-colors"
                    style={{ height: `${height}%` }}
                    title={`${index + 1}월`}
                  />
                )
              )}
            </div>
            <div className="mt-4 flex justify-between text-xs text-gray-600">
              <span>1월</span>
              <span>6월</span>
              <span>12월</span>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
