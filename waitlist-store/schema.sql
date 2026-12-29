create table if not exists events (
  id bigserial primary key,
  created_at timestamptz not null default now(),
  session_id text not null,
  event text not null,
  meta text,
  product text, variant text, price numeric,
  utm_source text, utm_medium text, utm_campaign text, utm_content text, utm_term text,
  fbclid text, device text
);

create table if not exists leads (
  id bigserial primary key,
  created_at timestamptz not null default now(),
  kind text not null,
  name text, phone text, email text,
  address text, city text, state text, pincode text,
  quantity int, survey text,
  session_id text, product text, variant text, price numeric,
  utm_source text, utm_medium text, utm_campaign text, utm_content text, utm_term text,
  fbclid text, device text
);

alter table events enable row level security;
alter table leads enable row level security;
