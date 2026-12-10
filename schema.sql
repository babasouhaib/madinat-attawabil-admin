-- نفّذ هذا الملف مرة واحدة في Supabase SQL Editor
create table if not exists public.products (
 id uuid primary key default gen_random_uuid(), product_code text unique, product_name text not null,
 sale_price numeric(12,2) default 0, wholesale_price numeric(12,2), dealer_price numeric(12,2),
 quantity numeric(12,2) default 0, category text, unit text, description text, image_url text,
 is_active boolean default true, created_at timestamptz default now(), updated_at timestamptz default now()
);
create table if not exists public.orders (id uuid primary key default gen_random_uuid(), customer_name text, phone text, total numeric(12,2), status text default 'جديد', created_at timestamptz default now());
alter table public.products enable row level security; alter table public.orders enable row level security;
drop policy if exists "Public can view active products" on public.products;
create policy "Public can view active products" on public.products for select using (is_active=true);
drop policy if exists "Admins manage products" on public.products;
create policy "Admins manage products" on public.products for all to authenticated using (true) with check (true);
drop policy if exists "Admins read orders" on public.orders;
create policy "Admins read orders" on public.orders for select to authenticated using (true);
insert into storage.buckets (id,name,public) values ('product-images','product-images',true) on conflict (id) do nothing;
drop policy if exists "Public read product images" on storage.objects;
create policy "Public read product images" on storage.objects for select using (bucket_id='product-images');
drop policy if exists "Authenticated upload product images" on storage.objects;
create policy "Authenticated upload product images" on storage.objects for insert to authenticated with check (bucket_id='product-images');
drop policy if exists "Authenticated update product images" on storage.objects;
create policy "Authenticated update product images" on storage.objects for update to authenticated using (bucket_id='product-images');
