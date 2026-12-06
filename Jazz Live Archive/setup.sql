-- Run in existing Supabase project SQL Editor. No changes to wine or classical tables.
create table if not exists public.jazz_archive (
 user_id uuid primary key references auth.users(id) on delete cascade,
 records jsonb not null default '[]'::jsonb check (jsonb_typeof(records)='array'),
 updated_at timestamptz not null default now()
);
alter table public.jazz_archive enable row level security;
drop policy if exists jazz_owner on public.jazz_archive;
create policy jazz_owner on public.jazz_archive for all to authenticated
 using (auth.uid() = user_id) with check (auth.uid() = user_id);
revoke all on public.jazz_archive from anon;
grant select, insert, update, delete on public.jazz_archive to authenticated;
