-- Samuel Ntiamoah Digital Reading Room
-- Initial reader identity, entitlement, bookmarks and reading-progress schema.
-- Run this script in the Supabase SQL Editor for the project connected to this site.

create extension if not exists pgcrypto;

create table if not exists public.reader_books (
  id text primary key,
  title text not null,
  description text not null default '',
  is_listed boolean not null default true,
  created_at timestamptz not null default now()
);

insert into public.reader_books (id, title, description)
values
  ('power-of-human-attraction', 'The Power of Human Attraction', 'A relationship-focused exploration of connection, attraction, awareness and understanding.'),
  ('the-woman-of-you', 'The Woman of You', 'An inspirational reflection on womanhood, identity, purpose, relationships and becoming.'),
  ('life-in-numbers', 'Life in Numbers', 'Short reflections using numbers as metaphors for life seasons, choices and experiences.'),
  ('behind-the-hours-of-darkness', 'Behind the Hours of Darkness', 'An earlier published work by Samuel Ntiamoah.'),
  ('ant-of-life', 'Ant of Life', 'An earlier work in the Samuel Ntiamoah collection.'),
  ('the-mind-of-the-living', 'The Mind of the Living', 'Reflective writing on the mind, identity and the inner life.')
on conflict (id) do update set
  title = excluded.title,
  description = excluded.description;

create table if not exists public.reader_entitlements (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  book_id text not null references public.reader_books(id) on delete cascade,
  status text not null default 'active' check (status in ('active','revoked')),
  grant_source text not null default 'manual' check (grant_source in ('manual','verified_payment','collection')),
  granted_at timestamptz not null default now(),
  unique (user_id, book_id)
);

create table if not exists public.reader_progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  book_id text not null references public.reader_books(id) on delete cascade,
  chapter_id text not null,
  section_index integer not null default 0 check (section_index >= 0),
  progress_percent numeric(5,2) not null default 0 check (progress_percent >= 0 and progress_percent <= 100),
  updated_at timestamptz not null default now(),
  primary key (user_id, book_id)
);

create table if not exists public.reader_bookmarks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  book_id text not null references public.reader_books(id) on delete cascade,
  chapter_id text not null,
  section_index integer not null default 0 check (section_index >= 0),
  label text not null default '',
  created_at timestamptz not null default now(),
  unique (user_id, book_id, chapter_id, section_index)
);

create index if not exists reader_entitlements_user_book_idx
  on public.reader_entitlements(user_id, book_id, status);
create index if not exists reader_progress_user_updated_idx
  on public.reader_progress(user_id, updated_at desc);
create index if not exists reader_bookmarks_user_book_idx
  on public.reader_bookmarks(user_id, book_id);

-- This narrowly-scoped helper only reveals whether the signed-in user has
-- an active entitlement for the requested book. It exposes no other user rows.
create or replace function public.has_active_reader_access(p_book_id text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.reader_entitlements e
    where e.user_id = (select auth.uid())
      and e.book_id = p_book_id
      and e.status = 'active'
  );
$$;

revoke all on function public.has_active_reader_access(text) from public;
grant execute on function public.has_active_reader_access(text) to authenticated;

alter table public.reader_books enable row level security;
alter table public.reader_entitlements enable row level security;
alter table public.reader_progress enable row level security;
alter table public.reader_bookmarks enable row level security;

drop policy if exists "Public can read listed book descriptions" on public.reader_books;
create policy "Public can read listed book descriptions"
on public.reader_books for select
to anon, authenticated
using (is_listed = true);

drop policy if exists "Readers can view their own entitlements" on public.reader_entitlements;
create policy "Readers can view their own entitlements"
on public.reader_entitlements for select
to authenticated
using (user_id = (select auth.uid()));

drop policy if exists "Readers can view progress for books they can read" on public.reader_progress;
create policy "Readers can view progress for books they can read"
on public.reader_progress for select
to authenticated
using (user_id = (select auth.uid()) and public.has_active_reader_access(book_id));

drop policy if exists "Readers can save progress for books they can read" on public.reader_progress;
create policy "Readers can save progress for books they can read"
on public.reader_progress for insert
to authenticated
with check (user_id = (select auth.uid()) and public.has_active_reader_access(book_id));

drop policy if exists "Readers can update progress for books they can read" on public.reader_progress;
create policy "Readers can update progress for books they can read"
on public.reader_progress for update
to authenticated
using (user_id = (select auth.uid()) and public.has_active_reader_access(book_id))
with check (user_id = (select auth.uid()) and public.has_active_reader_access(book_id));

drop policy if exists "Readers can delete their own progress" on public.reader_progress;
create policy "Readers can delete their own progress"
on public.reader_progress for delete
to authenticated
using (user_id = (select auth.uid()));

drop policy if exists "Readers can view bookmarks for books they can read" on public.reader_bookmarks;
create policy "Readers can view bookmarks for books they can read"
on public.reader_bookmarks for select
to authenticated
using (user_id = (select auth.uid()) and public.has_active_reader_access(book_id));

drop policy if exists "Readers can add bookmarks for books they can read" on public.reader_bookmarks;
create policy "Readers can add bookmarks for books they can read"
on public.reader_bookmarks for insert
to authenticated
with check (user_id = (select auth.uid()) and public.has_active_reader_access(book_id));

drop policy if exists "Readers can update their bookmarks" on public.reader_bookmarks;
create policy "Readers can update their bookmarks"
on public.reader_bookmarks for update
to authenticated
using (user_id = (select auth.uid()) and public.has_active_reader_access(book_id))
with check (user_id = (select auth.uid()) and public.has_active_reader_access(book_id));

drop policy if exists "Readers can remove their bookmarks" on public.reader_bookmarks;
create policy "Readers can remove their bookmarks"
on public.reader_bookmarks for delete
to authenticated
using (user_id = (select auth.uid()));

grant select on public.reader_books to anon, authenticated;
grant select on public.reader_entitlements to authenticated;
grant select, insert, update, delete on public.reader_progress to authenticated;
grant select, insert, update, delete on public.reader_bookmarks to authenticated;

-- Private book-content storage. Keep chapter files below:
-- private-books/<book-id>/chapter-01.json
-- private-books/<book-id>/chapter-02.json
-- Example JSON: {"title":"Chapter One","content":[{"type":"paragraph","text":"..."}]}
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'private-books',
  'private-books',
  false,
  52428800,
  array['application/json','text/plain','text/markdown']
)
on conflict (id) do update set
  public = false,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Entitled readers may read their private book files" on storage.objects;
create policy "Entitled readers may read their private book files"
on storage.objects for select
to authenticated
using (
  bucket_id = 'private-books'
  and public.has_active_reader_access((storage.foldername(name))[1])
);

-- There are deliberately no client insert/update/delete policies for
-- entitlements or private book files. Those actions must be performed by
-- trusted project administrators or a future server-side verified-payment flow.
