-- Unfold journal: cloud sync setup
-- Supabase dashboard > SQL Editor > New query > paste all of this > Run.
-- Safe to run more than once.

create table if not exists public.journal_entries (
  id         text        not null,
  user_id    uuid        not null default auth.uid() references auth.users (id) on delete cascade,
  date       text        not null default '',
  title      text        not null default '',
  body       text        not null default '',
  tags       jsonb       not null default '[]',
  fav        boolean     not null default false,
  "time"     text        not null default '',
  mood       text        not null default '',
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  primary key (user_id, id)
);

-- For a table created from an earlier version of the app
alter table public.journal_entries add column if not exists "time" text not null default '';
alter table public.journal_entries add column if not exists mood text not null default '';
create unique index if not exists journal_entries_owner_id on public.journal_entries (user_id, id);

-- Row level security: each person can only see and change their own pages.
alter table public.journal_entries enable row level security;

drop policy if exists "own pages only" on public.journal_entries;
create policy "own pages only" on public.journal_entries
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

-- Let signed-in users reach the table through the API; signed-out visitors cannot.
revoke all on public.journal_entries from anon;
grant select, insert, update, delete on public.journal_entries to authenticated;
