import type { Product } from '../types';

export const products: Product[] = [
  {
    id: 1,
    name: '무선 블루투스 헤드폰',
    price: 89000,
    description: '고품질 사운드와 노이즈 캔슬링 기능을 갖춘 프리미엄 무선 헤드폰입니다.',
    image: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500',
    category: '전자제품',
    rating: 4.5,
    stock: 50
  },
  {
    id: 2,
    name: '스마트워치',
    price: 129000,
    description: '건강 추적, 알림 기능이 있는 최신 스마트워치입니다.',
    image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500',
    category: '전자제품',
    rating: 4.3,
    stock: 30
  },
  {
    id: 3,
    name: '백팩',
    price: 59000,
    description: '편안하고 스타일리시한 일상용 백팩입니다.',
    image: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500',
    category: '패션',
    rating: 4.7,
    stock: 100
  },
  {
    id: 4,
    name: '운동화',
    price: 95000,
    description: '쿠셔닝이 뛰어난 러닝 운동화입니다.',
    image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500',
    category: '패션',
    rating: 4.6,
    stock: 75
  },
  {
    id: 5,
    name: '커피 머신',
    price: 149000,
    description: '홈 바리스타 수준의 에스프레소를 만들 수 있는 커피 머신입니다.',
    image: 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=500',
    category: '가전제품',
    rating: 4.8,
    stock: 25
  },
  {
    id: 6,
    name: '요가 매트',
    price: 35000,
    description: '미끄럼 방지 기능이 있는 고급 요가 매트입니다.',
    image: 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=500',
    category: '스포츠',
    rating: 4.4,
    stock: 120
  },
  {
    id: 7,
    name: '책상 램프',
    price: 45000,
    description: 'LED 조명과 밝기 조절 기능이 있는 책상 램프입니다.',
    image: 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=500',
    category: '인테리어',
    rating: 4.2,
    stock: 60
  },
  {
    id: 8,
    name: '선글라스',
    price: 79000,
    description: 'UV 차단 기능이 있는 패셔너블한 선글라스입니다.',
    image: 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=500',
    category: '패션',
    rating: 4.5,
    stock: 85
  }
];
