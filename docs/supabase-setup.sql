-- Sneh Melava 2026 – Supabase setup. Run once in Supabase → SQL Editor.
-- Login keys are added separately (not stored in this public repo).

create extension if not exists pgcrypto with schema extensions;

create table if not exists public.app_docs (
  path text primary key,
  coll text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
create table if not exists public.app_keys (
  key_hash text primary key,
  role text not null check (role in ('member','admin'))
);
alter table public.app_docs enable row level security;
alter table public.app_keys enable row level security;  -- no policies: never readable from the page

-- Who is calling? Looks up the x-class-key header the page sends after login.
create or replace function public.class_role() returns text
language sql stable security definer set search_path = public, extensions as $$
  select role from public.app_keys
  where key_hash = encode(extensions.digest(coalesce(current_setting('request.headers', true)::json->>'x-class-key', ''), 'sha256'), 'hex')
  limit 1
$$;
revoke all on function public.class_role() from public;
grant execute on function public.class_role() to anon, authenticated;

drop policy if exists docs_read on public.app_docs;
drop policy if exists docs_insert on public.app_docs;
drop policy if exists docs_update on public.app_docs;
drop policy if exists docs_delete on public.app_docs;
create policy docs_read on public.app_docs for select to anon using (public.class_role() is not null);
create policy docs_insert on public.app_docs for insert to anon
  with check (public.class_role() = 'admin' or (public.class_role() = 'member' and coll in ('students','photos')));
create policy docs_update on public.app_docs for update to anon
  using (public.class_role() = 'admin' or (public.class_role() = 'member' and coll in ('students','photos')))
  with check (public.class_role() = 'admin' or (public.class_role() = 'member' and coll in ('students','photos')));
create policy docs_delete on public.app_docs for delete to anon using (public.class_role() = 'admin');
grant select, insert, update, delete on public.app_docs to anon;

-- Photo storage: public bucket, images only, max 5 MB each.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('photos', 'photos', true, 5242880, array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do update set public = true, file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;
drop policy if exists photos_upload on storage.objects;
create policy photos_upload on storage.objects for insert to anon with check (bucket_id = 'photos');
