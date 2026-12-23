-- Saldo Diário: schema inicial Supabase com Row Level Security
create extension if not exists pgcrypto;
create table if not exists public.financial_accounts (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 name text not null, opening_balance numeric(14,2) not null default 0, created_at timestamptz not null default now()
);
create table if not exists public.categories (
 id uuid primary key default gen_random_uuid(), user_id uuid references auth.users(id) on delete cascade,
 name text not null, kind text not null check(kind in ('entrada','saida')), created_at timestamptz not null default now()
);
create table if not exists public.transactions (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 account_id uuid references public.financial_accounts(id) on delete set null,
 category_id uuid references public.categories(id) on delete set null,
 description text not null, kind text not null check(kind in ('entrada','saida')),
 amount numeric(14,2) not null check(amount>0), transaction_date date not null,
 status text not null default 'prevista' check(status in ('realizada','prevista')),
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.monthly_goals (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 month date not null, economy_goal numeric(14,2) not null default 0, income_goal numeric(14,2) not null default 0,
 spending_limit numeric(14,2) not null default 0, ending_balance_goal numeric(14,2) not null default 0,
 unique(user_id,month)
);
create table if not exists public.monthly_plans (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 month date not null, opening_balance numeric(14,2) not null default 0, notes text,
 unique(user_id,month)
);
alter table public.financial_accounts enable row level security;
alter table public.categories enable row level security;
alter table public.transactions enable row level security;
alter table public.monthly_goals enable row level security;
alter table public.monthly_plans enable row level security;
create policy "accounts own rows" on public.financial_accounts for all using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "categories own rows" on public.categories for all using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "transactions own rows" on public.transactions for all using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "goals own rows" on public.monthly_goals for all using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "plans own rows" on public.monthly_plans for all using(auth.uid()=user_id) with check(auth.uid()=user_id);
