create table if not exists public.projects(id uuid primary key default gen_random_uuid(),user_id uuid not null references auth.users(id) on delete cascade,name text not null,description text not null default '',created_at timestamptz not null default now(),updated_at timestamptz not null default now());
alter table public.projects enable row level security;
create policy "Users read own projects" on public.projects for select to authenticated using(auth.uid()=user_id);
create policy "Users create own projects" on public.projects for insert to authenticated with check(auth.uid()=user_id);
create policy "Users update own projects" on public.projects for update to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "Users delete own projects" on public.projects for delete to authenticated using(auth.uid()=user_id);
