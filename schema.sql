-- =========================================================
-- 하준이네 종이접기 : Supabase 데이터베이스 설정
-- Supabase 대시보드 > SQL Editor에서 전체 내용을 실행하세요.
-- 재실행해도 상품이 중복되지 않도록 구성했습니다.
-- =========================================================

-- 1) 상품 테이블
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  price integer not null check (price >= 0),
  description text not null default '',
  image_url text not null default '',
  is_available boolean not null default true,
  created_at timestamptz not null default now()
);

-- 상품명 중복 방지 (예시 상품을 재실행해도 중복 삽입되지 않음)
create unique index if not exists products_name_unique
  on public.products (name);

-- 2) 주문 테이블
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  phone text not null,
  items jsonb not null,
  total_amount integer not null check (total_amount >= 0),
  created_at timestamptz not null default now()
);

-- 3) RLS 활성화
alter table public.products enable row level security;
alter table public.orders enable row level security;

-- 4) 기존에 같은 이름의 정책이 있다면 제거한 뒤 필요한 정책만 생성
drop policy if exists "products_select_public" on public.products;
create policy "products_select_public"
  on public.products
  for select
  to anon, authenticated
  using (true);

drop policy if exists "orders_insert_public" on public.orders;
create policy "orders_insert_public"
  on public.orders
  for insert
  to anon, authenticated
  with check (
    char_length(trim(customer_name)) between 1 and 80
    and char_length(trim(phone)) between 7 and 30
    and jsonb_typeof(items) = 'array'
    and total_amount >= 0
  );

-- 5) 권한: 상품은 조회만, 주문은 추가만 허용
revoke all on table public.products from public, anon, authenticated;
grant select on table public.products to anon, authenticated;

revoke all on table public.orders from public, anon, authenticated;
grant insert on table public.orders to anon, authenticated;

-- 6) 예시 상품 6개
insert into public.products (name, price, description, image_url, is_available)
values
  ('종이학 세트', 5000, '행운을 부르는 종이학을 접어보세요.', '', true),
  ('색종이 세트', 8000, '다양한 색상으로 상상력을 펼쳐보세요.', '', true),
  ('캐릭터 접기 세트', 12000, '나만의 귀여운 종이 캐릭터 만들기.', '', true),
  ('우주로켓 접기', 7000, '멋진 우주로켓을 만들어 발사 준비!', '', true),
  ('공룡 접기', 9000, '생생한 공룡 친구들을 종이로 만나보세요.', '', true),
  ('동물 종이접기 세트', 11000, '다양한 동물 친구들을 접어보세요.', '', true)
on conflict (name) do nothing;

-- 참고:
-- orders에는 SELECT / UPDATE / DELETE 정책을 만들지 않았습니다.
-- 브라우저 코드에서도 주문 INSERT 후 저장된 행을 다시 읽지 않습니다.
