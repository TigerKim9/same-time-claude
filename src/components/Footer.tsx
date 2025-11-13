const Footer = () => {
  return (
    <footer className="bg-gray-800 text-white mt-auto">
      <div className="container mx-auto px-4 py-8">
        <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
          <div>
            <h3 className="text-lg font-semibold mb-4">쇼핑몰</h3>
            <p className="text-gray-400">
              최고의 상품을 합리적인 가격에 제공합니다.
            </p>
          </div>
          <div>
            <h3 className="text-lg font-semibold mb-4">고객 지원</h3>
            <ul className="space-y-2 text-gray-400">
              <li>
                <a href="#" className="hover:text-white">
                  자주 묻는 질문
                </a>
              </li>
              <li>
                <a href="#" className="hover:text-white">
                  배송 정보
                </a>
              </li>
              <li>
                <a href="#" className="hover:text-white">
                  반품 정책
                </a>
              </li>
            </ul>
          </div>
          <div>
            <h3 className="text-lg font-semibold mb-4">연락처</h3>
            <ul className="space-y-2 text-gray-400">
              <li>이메일: info@shop.com</li>
              <li>전화: 02-1234-5678</li>
              <li>주소: 서울시 강남구</li>
            </ul>
          </div>
        </div>
        <div className="border-t border-gray-700 mt-8 pt-8 text-center text-gray-400">
          <p>&copy; 2024 쇼핑몰. All rights reserved.</p>
        </div>
      </div>
    </footer>
  );
};

export default Footer;
