-- 日子有迹：云端档案表
-- 在 Supabase Dashboard → SQL Editor → New query 中完整运行一次。

create table if not exists public.daily_traces (
  user_id uuid primary key references auth.users (id) on delete cascade,
  data jsonb not null default '{"plans":[],"checks":[],"media":[],"life":[]}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.daily_traces enable row level security;

-- 先清理同名策略，方便重复执行初始化脚本。
drop policy if exists "Users can read their own traces" on public.daily_traces;
drop policy if exists "Users can create their own traces" on public.daily_traces;
drop policy if exists "Users can update their own traces" on public.daily_traces;

create policy "Users can read their own traces"
  on public.daily_traces for select
  to authenticated
  using (auth.uid() = user_id);

create policy "Users can create their own traces"
  on public.daily_traces for insert
  to authenticated
  with check (auth.uid() = user_id);

create policy "Users can update their own traces"
  on public.daily_traces for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update on public.daily_traces to authenticated;
revoke all on public.daily_traces from anon;
