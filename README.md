# 하준이네 종이접기

브라우저만으로 운영할 수 있는 연습용 쇼핑몰입니다.

## 파일
- `schema.sql`: Supabase SQL Editor에서 실행할 데이터베이스 설정
- `index.html`: 상품, 장바구니, 주문서가 들어 있는 단일 페이지
- `img/`: 로고, 배너, 상품 SVG/PNG 이미지

## 시작하기
1. Supabase 프로젝트의 SQL Editor에서 `schema.sql` 전체를 실행합니다.
2. Supabase 프로젝트 연결 정보에서 Project URL과 Publishable key(또는 anon key)를 확인합니다.
3. `index.html` 상단 스크립트의 `SUPABASE_URL`, `SUPABASE_KEY` 두 값을 교체합니다.
4. GitHub 저장소 최상위에 `index.html`, `schema.sql`, `img` 폴더를 올립니다.
5. GitHub 저장소 Settings > Pages에서 배포 소스를 설정합니다. 메뉴의 정확한 명칭은 계정 화면에서 확인 필요할 수 있습니다.

## 보안 주의
- 브라우저에는 공개 키(Publishable/anon)만 넣습니다.
- `secret` 또는 `service_role` 키는 절대 공개 저장소에 올리지 않습니다.
- 현재 구조는 연습용입니다. 누구나 주문 INSERT를 시도할 수 있으므로 실제 판매 전에는 서버 측 검증, 스팸 방지, 개인정보 처리방침 등을 추가하세요.
- 주문 테이블에는 SELECT/UPDATE/DELETE 정책을 만들지 않았고, 클라이언트도 INSERT 결과를 다시 읽지 않습니다.
