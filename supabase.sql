-- To-do list: run once in Supabase → SQL Editor
create table if not exists public.tasks (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  title text not null,
  descr text not null default '',
  priority text not null check (priority in ('low','medium','high','urgent')),
  deadline date not null,
  done boolean not null default false,
  updated_at timestamptz not null default now()
);
alter table public.tasks enable row level security;
create policy "own tasks: read"   on public.tasks for select using (auth.uid() = user_id);
create policy "own tasks: insert" on public.tasks for insert with check (auth.uid() = user_id);
create policy "own tasks: update" on public.tasks for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own tasks: delete" on public.tasks for delete using (auth.uid() = user_id);
-- expose the table to the app (needed when "Grant API access to new tables automatically" is off)
grant select, insert, update, delete on public.tasks to authenticated;
