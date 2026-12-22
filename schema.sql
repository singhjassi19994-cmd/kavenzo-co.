-- Run in Supabase SQL Editor. Create a private admin user in Authentication first.
create extension if not exists pgcrypto;
create table if not exists public.products(
 id uuid primary key default gen_random_uuid(), name text not null, category text not null,
 description text default '', price numeric(10,2) not null default 0, images text[] not null default '{}',
 sizes text[] not null default '{}', colours text[] not null default '{}', stock integer not null default 0,
 featured boolean not null default false, is_new boolean not null default false, active boolean not null default true,
 created_at timestamptz not null default now()
);
create table if not exists public.orders(
 id uuid primary key default gen_random_uuid(), customer_name text, customer_phone text,
 product_name text not null, product_id uuid references public.products(id) on delete set null,
 quantity integer not null default 1, total numeric(10,2) not null default 0,
 details text default '', status text not null default 'pending',
 created_at timestamptz not null default now()
);
alter table public.products enable row level security;
alter table public.orders enable row level security;
create policy "Public can view active products" on public.products for select using (active=true);
create policy "Admins manage products" on public.products for all to authenticated using (true) with check (true);
create policy "Admins view and manage orders" on public.orders for all to authenticated using (true) with check (true);
insert into storage.buckets(id,name,public) values('product-images','product-images',true) on conflict(id) do nothing;
create policy "Public can view product images" on storage.objects for select using(bucket_id='product-images');
create policy "Authenticated admins upload product images" on storage.objects for insert to authenticated with check(bucket_id='product-images');
create policy "Authenticated admins update product images" on storage.objects for update to authenticated using(bucket_id='product-images') with check(bucket_id='product-images');
create policy "Authenticated admins delete product images" on storage.objects for delete to authenticated using(bucket_id='product-images');
-- Admin dashboard requires an authenticated Supabase user. Restrict admin account creation/invites in Supabase.
