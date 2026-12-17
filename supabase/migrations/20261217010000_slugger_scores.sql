-- 픽셀 슬러거 랭킹 (익명 insert만 허용, 조회는 TOP 10 view로만 공개)
create table public.slugger_scores (
  id bigint generated always as identity primary key,
  nickname text not null check (char_length(nickname) between 1 and 10),
  score int not null check (score between 0 and 500),
  homeruns int not null default 0 check (homeruns between 0 and 200),
  hits int not null default 0 check (hits between 0 and 200),
  created_at timestamptz not null default now()
);
alter table public.slugger_scores enable row level security;
create policy "anyone can insert scores" on public.slugger_scores
  for insert to anon with check (true);

create view public.slugger_top as
  select nickname, score, homeruns, hits, created_at
  from public.slugger_scores
  order by score desc, homeruns desc, created_at asc
  limit 10;

grant usage on schema public to anon;
grant insert on public.slugger_scores to anon;
grant select on public.slugger_top to anon;
