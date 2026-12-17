create table if not exists public.app_items (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  item_type text not null check (item_type in ('event','task','alarm')),
  payload jsonb not null default '{}'::jsonb,
  deleted boolean not null default false,
  updated_at timestamptz not null default now()
);
create index if not exists app_items_user_updated_idx on public.app_items(user_id,updated_at desc);
alter table public.app_items enable row level security;
drop policy if exists "Agenda items: users read own" on public.app_items;
drop policy if exists "Agenda items: users insert own" on public.app_items;
drop policy if exists "Agenda items: users update own" on public.app_items;
create policy "Agenda items: users read own" on public.app_items for select to authenticated using ((select auth.uid())=user_id);
create policy "Agenda items: users insert own" on public.app_items for insert to authenticated with check ((select auth.uid())=user_id);
create policy "Agenda items: users update own" on public.app_items for update to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
revoke all on public.app_items from anon;
grant select,insert,update on public.app_items to authenticated;