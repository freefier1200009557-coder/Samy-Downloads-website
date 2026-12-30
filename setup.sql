create table public.items (
  id bigint generated always as identity primary key,
  type text not null check (type in ('site','app')),
  name text not null,
  url text not null check (url ~* '^https?://'),
  path text
);
alter table public.items enable row level security;
grant select on public.items to anon, authenticated;
grant insert, delete on public.items to authenticated;

create policy "read all" on public.items for select using (true);
create policy "admin add" on public.items for insert to authenticated
  with check ((auth.jwt()->>'email') = 'freefier1200009557@gmail.com');
create policy "admin delete" on public.items for delete to authenticated
  using ((auth.jwt()->>'email') = 'freefier1200009557@gmail.com');

insert into storage.buckets (id, name, public) values ('files','files',true);

create policy "admin upload" on storage.objects for insert to authenticated
  with check (bucket_id = 'files' and (auth.jwt()->>'email') = 'freefier1200009557@gmail.com');
create policy "admin see files" on storage.objects for select to authenticated
  using (bucket_id = 'files' and (auth.jwt()->>'email') = 'freefier1200009557@gmail.com');
create policy "admin remove files" on storage.objects for delete to authenticated
  using (bucket_id = 'files' and (auth.jwt()->>'email') = 'freefier1200009557@gmail.com');
