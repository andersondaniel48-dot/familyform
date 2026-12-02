-- Run in Supabase: SQL Editor -> New query -> paste -> Run.
-- Safe to run more than once.
create table if not exists public.responses (
  id          uuid primary key,
  household   text not null check (char_length(household) between 1 and 60),
  adults      int  not null default 1 check (adults between 0 and 20),
  kids        int  not null default 0 check (kids between 0 and 20),
  budget      int  check (budget between 0 and 1000000),
  trip_types  text[] not null default '{}',
  length      text,
  travel      text,
  priorities  text[] not null default '{}',
  blackout    text[] not null default '{}',
  notes       text check (char_length(notes) <= 500),
  updated_at  timestamptz not null default now()
);

-- Let the page's public key use the table (newer projects don't grant this automatically)
grant usage on schema public to anon;
grant select, insert, update on public.responses to anon;

alter table public.responses enable row level security;

-- Anyone with the link can read, add and edit answers. Nobody can delete from the page
-- (delete rows yourself in Table Editor if you need to).
drop policy if exists "poll read"   on public.responses;
drop policy if exists "poll insert" on public.responses;
drop policy if exists "poll update" on public.responses;
create policy "poll read"   on public.responses for select to anon using (true);
create policy "poll insert" on public.responses for insert to anon with check (true);
create policy "poll update" on public.responses for update to anon using (true) with check (true);

-- Live updates on the Results tab
do $$
begin
  if not exists (select 1 from pg_publication_tables
                 where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'responses') then
    alter publication supabase_realtime add table public.responses;
  end if;
end $$;

-- Refresh the API's view of the table
notify pgrst, 'reload schema';
