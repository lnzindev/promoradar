begin;
create table public.offers (
id uuid primary key default gen_random_uuid(), product_name text not null, variant text not null default '', store text not null, price numeric(12,2) not null check(price>0), shipping numeric(12,2) check(shipping>=0), import_tax numeric(12,2) check(import_tax>=0), seller text, warranty text, url text not null check(url like 'https://%'), checked_at timestamptz not null default now(), active boolean not null default true, unique(store,url,variant)
);
create table public.price_history (
id uuid primary key default gen_random_uuid(), offer_id uuid not null references public.offers(id) on delete cascade, price numeric(12,2) not null check(price>0), checked_at timestamptz not null default now(), unique(offer_id,checked_at)
);
create index offers_active_price_idx on public.offers(price) where active;
create index price_history_offer_date_idx on public.price_history(offer_id,checked_at desc);
alter table public.offers enable row level security;
alter table public.price_history enable row level security;
revoke all on public.offers,public.price_history from public,anon,authenticated;
grant select on public.offers,public.price_history to anon,authenticated;
create policy read_active_offers on public.offers for select to anon,authenticated using(active);
create policy read_active_history on public.price_history for select to anon,authenticated using(exists(select 1 from public.offers o where o.id=offer_id and o.active));
commit;