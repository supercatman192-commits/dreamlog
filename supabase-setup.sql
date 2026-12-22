-- DREAMLOG v2: таблица снов и Row Level Security.
-- Supabase Dashboard -> SQL Editor -> New query -> вставить и выполнить.

create table if not exists public.dreams (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  body text not null,
  mood text,
  clarity text,
  dream_date date not null,
  created_at timestamptz not null default now()
);

alter table public.dreams enable row level security;

drop policy if exists "Users can read own dreams" on public.dreams;
create policy "Users can read own dreams" on public.dreams
for select to authenticated using ((select auth.uid()) = user_id);

drop policy if exists "Users can insert own dreams" on public.dreams;
create policy "Users can insert own dreams" on public.dreams
for insert to authenticated with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update own dreams" on public.dreams;
create policy "Users can update own dreams" on public.dreams
for update to authenticated using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

drop policy if exists "Users can delete own dreams" on public.dreams;
create policy "Users can delete own dreams" on public.dreams
for delete to authenticated using ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.dreams to authenticated;
