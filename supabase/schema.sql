create extension if not exists pgcrypto;
create table public.fabrics(
 id uuid primary key default gen_random_uuid(),
 name text not null, category text not null, price numeric not null, length text not null,
 colour text, description text, code text,
 available boolean default true, featured boolean default false,
 images text[] default '{}', created_at timestamptz default now());
alter table public.fabrics enable row level security;
create policy "public read" on public.fabrics for select using (true);
create policy "admin write" on public.fabrics for all to authenticated using (true) with check (true);
insert into storage.buckets(id,name,public) values('fabrics','fabrics',true) on conflict do nothing;
create policy "public view images" on storage.objects for select using (bucket_id='fabrics');
create policy "admin upload images" on storage.objects for insert to authenticated with check (bucket_id='fabrics');
create policy "admin delete images" on storage.objects for delete to authenticated using (bucket_id='fabrics');
