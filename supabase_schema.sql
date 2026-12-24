-- NexaPay Supabase Database Schema
create table if not exists public.site_settings (
  id int primary key default 1,
  brand_name text default 'NexaPay',
  primary_color text default '#2563eb',
  bkash_deposit_number text default '01700-000000',
  nagad_deposit_number text default '01800-000000',
  min_deposit_amount numeric default 2000,
  rate_bkash_personal text default '2.5%',
  rate_bkash_agent text default '3.5%',
  rate_nagad_personal text default '2.5%',
  rate_nagad_agent text default '3.5%',
  commission_per_approval numeric default 50,
  promo1_title text default 'Website One',
  promo2_title text default 'Website Two',
  updated_at timestamptz default now()
);

insert into public.site_settings (id) values (1) on conflict (id) do nothing;

create table if not exists public.users (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  contact text unique not null,
  password_hash text not null,
  status text default 'Active',
  kyc_status text default 'Unverified',
  main_balance numeric default 0,
  withdrawable_balance numeric default 0,
  commission_balance numeric default 0,
  total_deposited numeric default 0,
  created_at timestamptz default now()
);

create table if not exists public.user_gateways (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references public.users(id) on delete cascade,
  gateway_type text not null,
  account_number text not null,
  is_active boolean default true,
  created_at timestamptz default now()
);

create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references public.users(id) on delete cascade,
  type text not null,
  method text not null,
  trx_id text,
  account_number text,
  amount numeric not null,
  status text default 'Pending',
  created_at timestamptz default now()
);

alter table public.site_settings enable row level security;
alter table public.users enable row level security;
alter table public.user_gateways enable row level security;
alter table public.transactions enable row level security;

create policy "Public read settings" on public.site_settings for select using (true);
