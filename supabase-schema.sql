begin;
create table if not exists public.pft_training_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state jsonb not null check (jsonb_typeof(state) = 'object'),
  revision bigint not null default 1 check (revision > 0),
  updated_at timestamptz not null default now()
);
alter table public.pft_training_state enable row level security;
revoke all on table public.pft_training_state from public, anon, authenticated;
drop policy if exists pft_read_own on public.pft_training_state;
drop policy if exists pft_insert_own on public.pft_training_state;
drop policy if exists pft_update_own on public.pft_training_state;
create policy pft_read_own on public.pft_training_state
  for select to authenticated using ((select auth.uid()) = user_id);
create policy pft_insert_own on public.pft_training_state
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy pft_update_own on public.pft_training_state
  for update to authenticated using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
grant select, insert, update on table public.pft_training_state to authenticated;
commit;
