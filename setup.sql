-- Run once in the Supabase SQL editor. Safe to rerun; does not overwrite existing content.
begin;
create table if not exists public.pompkin_admins (user_id uuid primary key references auth.users(id) on delete cascade);
create table if not exists public.pompkin_content (id integer primary key check (id=1), content jsonb not null default '{}'::jsonb check (jsonb_typeof(content)='object'), version integer not null default 0 check(version>=0));
insert into public.pompkin_content(id) values (1) on conflict do nothing;
alter table public.pompkin_admins enable row level security;
alter table public.pompkin_content enable row level security;
revoke all on public.pompkin_admins from anon,authenticated;
revoke all on public.pompkin_content from anon,authenticated;
grant select on public.pompkin_admins to authenticated;
grant select on public.pompkin_content to anon,authenticated;
grant update(content,version) on public.pompkin_content to authenticated;
drop policy if exists pompkin_admin_self on public.pompkin_admins;
create policy pompkin_admin_self on public.pompkin_admins for select to authenticated using (user_id=(select auth.uid()));
drop policy if exists pompkin_public_read on public.pompkin_content;
create policy pompkin_public_read on public.pompkin_content for select to anon,authenticated using (true);
drop policy if exists pompkin_owner_edit on public.pompkin_content;
create policy pompkin_owner_edit on public.pompkin_content for update to authenticated using (exists(select 1 from public.pompkin_admins where user_id=(select auth.uid()))) with check (exists(select 1 from public.pompkin_admins where user_id=(select auth.uid())));
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values ('pompkin-media','pompkin-media',true,5242880,array['image/png','image/jpeg','image/webp','image/gif']) on conflict (id) do update set public=true,file_size_limit=excluded.file_size_limit,allowed_mime_types=excluded.allowed_mime_types;
drop policy if exists pompkin_media_insert on storage.objects;
create policy pompkin_media_insert on storage.objects for insert to authenticated with check (bucket_id='pompkin-media' and exists(select 1 from public.pompkin_admins where user_id=(select auth.uid())));
commit;
-- AFTER creating your user under Authentication > Users, run the next line separately,
-- replacing the example email with your actual admin email (keep the quotes):
-- insert into public.pompkin_admins(user_id) select id from auth.users where email='YOUR_EMAIL' on conflict do nothing;
