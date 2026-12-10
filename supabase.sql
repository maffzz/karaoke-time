create table public.songs (
  id         bigint generated always as identity primary key,
  title      text not null check (char_length(title)  between 1 and 80),
  artist     text not null check (char_length(artist) between 1 and 60),
  name       text not null default '' check (char_length(name) <= 30),
  created_at timestamptz not null default now()
);

alter table public.songs enable row level security;

create policy "todos pueden ver" on public.songs
  for select to anon using (true);

create policy "todos pueden agregar" on public.songs
  for insert to anon with check (true);