-- Migration: Initialize Car Payoff Tracker schema (6 tables + RLS + indexes + default seed RPC)
-- Project: Car Payoff Tracker (VinFast Limo Green)

create extension if not exists pgcrypto;

-- ---------------------------------------------------------------------------
-- 1. Trigger helper for updated_at (SECURITY INVOKER, fixed search_path)
-- ---------------------------------------------------------------------------
create or replace function public.set_updated_at()
returns trigger
language plpgsql
security invoker
set search_path = ''
as $$
begin
  new.updated_at = timezone('utc', now());
  return new;
end;
$$;

-- ---------------------------------------------------------------------------
-- 2. Table: loan_configs
-- ---------------------------------------------------------------------------
create table if not exists public.loan_configs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  vehicle_name text not null default 'VinFast Limo Green',
  principal numeric(15, 2) not null check (principal > 0),
  term_months integer not null check (term_months > 0 and term_months <= 240),
  prepayment_fee_rules jsonb not null default '[
    {"from_month": 1, "to_month": 12, "fee_percent": 3.0},
    {"from_month": 13, "to_month": 24, "fee_percent": 2.0},
    {"from_month": 25, "to_month": 36, "fee_percent": 1.0},
    {"from_month": 37, "to_month": 96, "fee_percent": 0.0}
  ]'::jsonb,
  start_date date not null default current_date,
  monthly_maintenance numeric(14, 2) not null default 1700000 check (monthly_maintenance >= 0),
  body_insurance_monthly numeric(14, 2) not null default 850000 check (body_insurance_monthly >= 0),
  body_insurance_start_month integer not null default 25 check (body_insurance_start_month >= 1),
  tax_rate numeric(6, 3) not null default 4.5 check (tax_rate >= 0 and tax_rate <= 100),
  savings_interest_rate numeric(6, 3) not null default 5.0 check (savings_interest_rate >= 0 and savings_interest_rate <= 100),
  initial_savings numeric(15, 2) not null default 0 check (initial_savings >= 0),
  expected_monthly_net_income numeric(15, 2) not null default 22000000 check (expected_monthly_net_income >= 0),
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now())
);

create index if not exists idx_loan_configs_user_id on public.loan_configs (user_id);

drop trigger if exists trg_loan_configs_updated_at on public.loan_configs;
create trigger trg_loan_configs_updated_at
  before update on public.loan_configs
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------------------------
-- 3. Table: interest_rate_schedules
-- ---------------------------------------------------------------------------
create table if not exists public.interest_rate_schedules (
  id uuid primary key default gen_random_uuid(),
  loan_config_id uuid not null references public.loan_configs(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  effective_month integer not null check (effective_month >= 1),
  effective_date date null,
  annual_rate numeric(6, 3) not null check (annual_rate >= 0 and annual_rate <= 100),
  note text not null default '',
  created_at timestamptz not null default timezone('utc', now()),
  constraint uq_interest_rate_loan_month unique (loan_config_id, effective_month)
);

create index if not exists idx_interest_rate_schedules_user_id
  on public.interest_rate_schedules (user_id);
create index if not exists idx_interest_rate_schedules_loan_month
  on public.interest_rate_schedules (loan_config_id, effective_month);

-- ---------------------------------------------------------------------------
-- 4. Table: card_installments
-- ---------------------------------------------------------------------------
create table if not exists public.card_installments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  card_name text not null,
  total_amount numeric(15, 2) not null check (total_amount > 0),
  term_months integer not null check (term_months > 0 and term_months <= 120),
  conversion_fee numeric(6, 3) not null default 6.99 check (conversion_fee >= 0 and conversion_fee <= 100),
  start_date date not null default current_date,
  created_at timestamptz not null default timezone('utc', now())
);

create index if not exists idx_card_installments_user_id on public.card_installments (user_id);

-- ---------------------------------------------------------------------------
-- 5. Table: transactions
-- ---------------------------------------------------------------------------
create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  date date not null default current_date,
  type text not null check (type in ('income', 'expense')),
  category text not null,
  amount numeric(15, 2) not null check (amount > 0),
  note text not null default '',
  created_at timestamptz not null default timezone('utc', now())
);

create index if not exists idx_transactions_user_date on public.transactions (user_id, date desc);

-- ---------------------------------------------------------------------------
-- 6. Table: savings_logs
-- ---------------------------------------------------------------------------
create table if not exists public.savings_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  date date not null default current_date,
  type text not null check (type in ('deposit', 'withdraw', 'monthly_surplus')),
  amount numeric(15, 2) not null check ((type = 'monthly_surplus') or amount > 0),
  note text not null default '',
  created_at timestamptz not null default timezone('utc', now())
);

create index if not exists idx_savings_logs_user_date on public.savings_logs (user_id, date desc);

-- ---------------------------------------------------------------------------
-- 7. Table: monthly_snapshots
-- ---------------------------------------------------------------------------
create table if not exists public.monthly_snapshots (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  month_key text not null check (month_key ~ '^\d{4}-(0[1-9]|1[0-2])$'),
  actual_cash_in numeric(15, 2) not null default 0,
  actual_obligation numeric(15, 2) not null default 0,
  monthly_surplus numeric(15, 2) not null default 0,
  actual_savings_balance numeric(15, 2) not null default 0,
  remaining_debt numeric(15, 2) not null default 0,
  created_at timestamptz not null default timezone('utc', now()),
  updated_at timestamptz not null default timezone('utc', now()),
  constraint uq_monthly_snapshots_user_month unique (user_id, month_key)
);

create index if not exists idx_monthly_snapshots_user_month
  on public.monthly_snapshots (user_id, month_key);

drop trigger if exists trg_monthly_snapshots_updated_at on public.monthly_snapshots;
create trigger trg_monthly_snapshots_updated_at
  before update on public.monthly_snapshots
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------------------------
-- 8. Row Level Security (RLS) & Role Grants
-- ---------------------------------------------------------------------------
alter table public.loan_configs enable row level security;
alter table public.interest_rate_schedules enable row level security;
alter table public.card_installments enable row level security;
alter table public.transactions enable row level security;
alter table public.savings_logs enable row level security;
alter table public.monthly_snapshots enable row level security;

revoke all on public.loan_configs from anon;
revoke all on public.interest_rate_schedules from anon;
revoke all on public.card_installments from anon;
revoke all on public.transactions from anon;
revoke all on public.savings_logs from anon;
revoke all on public.monthly_snapshots from anon;

grant select, insert, update, delete on public.loan_configs to authenticated;
grant select, insert, update, delete on public.interest_rate_schedules to authenticated;
grant select, insert, update, delete on public.card_installments to authenticated;
grant select, insert, update, delete on public.transactions to authenticated;
grant select, insert, update, delete on public.savings_logs to authenticated;
grant select, insert, update, delete on public.monthly_snapshots to authenticated;

-- loan_configs policies
create policy "loan_configs_select_own" on public.loan_configs
  for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "loan_configs_insert_own" on public.loan_configs
  for insert to authenticated
  with check ((select auth.uid()) = user_id);
create policy "loan_configs_update_own" on public.loan_configs
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "loan_configs_delete_own" on public.loan_configs
  for delete to authenticated
  using ((select auth.uid()) = user_id);

-- interest_rate_schedules policies (verify ownership of both user_id and parent loan_config_id)
create policy "interest_rate_schedules_select_own" on public.interest_rate_schedules
  for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "interest_rate_schedules_insert_own" on public.interest_rate_schedules
  for insert to authenticated
  with check (
    (select auth.uid()) = user_id
    and exists (
      select 1 from public.loan_configs lc
      where lc.id = loan_config_id and lc.user_id = (select auth.uid())
    )
  );
create policy "interest_rate_schedules_update_own" on public.interest_rate_schedules
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check (
    (select auth.uid()) = user_id
    and exists (
      select 1 from public.loan_configs lc
      where lc.id = loan_config_id and lc.user_id = (select auth.uid())
    )
  );
create policy "interest_rate_schedules_delete_own" on public.interest_rate_schedules
  for delete to authenticated
  using ((select auth.uid()) = user_id);

-- card_installments policies
create policy "card_installments_select_own" on public.card_installments
  for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "card_installments_insert_own" on public.card_installments
  for insert to authenticated
  with check ((select auth.uid()) = user_id);
create policy "card_installments_update_own" on public.card_installments
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "card_installments_delete_own" on public.card_installments
  for delete to authenticated
  using ((select auth.uid()) = user_id);

-- transactions policies
create policy "transactions_select_own" on public.transactions
  for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "transactions_insert_own" on public.transactions
  for insert to authenticated
  with check ((select auth.uid()) = user_id);
create policy "transactions_update_own" on public.transactions
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "transactions_delete_own" on public.transactions
  for delete to authenticated
  using ((select auth.uid()) = user_id);

-- savings_logs policies
create policy "savings_logs_select_own" on public.savings_logs
  for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "savings_logs_insert_own" on public.savings_logs
  for insert to authenticated
  with check ((select auth.uid()) = user_id);
create policy "savings_logs_update_own" on public.savings_logs
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "savings_logs_delete_own" on public.savings_logs
  for delete to authenticated
  using ((select auth.uid()) = user_id);

-- monthly_snapshots policies
create policy "monthly_snapshots_select_own" on public.monthly_snapshots
  for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "monthly_snapshots_insert_own" on public.monthly_snapshots
  for insert to authenticated
  with check ((select auth.uid()) = user_id);
create policy "monthly_snapshots_update_own" on public.monthly_snapshots
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "monthly_snapshots_delete_own" on public.monthly_snapshots
  for delete to authenticated
  using ((select auth.uid()) = user_id);

-- ---------------------------------------------------------------------------
-- 9. Idempotent Default Seed RPC (VinFast Limo Green, SECURITY INVOKER)
-- ---------------------------------------------------------------------------
create or replace function public.seed_default_vinfast_limo_green()
returns uuid
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_user_id uuid := (select auth.uid());
  v_loan_id uuid;
begin
  if v_user_id is null then
    raise exception 'Authentication required to seed default loan config';
  end if;

  select lc.id into v_loan_id
  from public.loan_configs lc
  where lc.user_id = v_user_id
  order by lc.created_at asc
  limit 1;

  if v_loan_id is not null then
    return v_loan_id;
  end if;

  insert into public.loan_configs (
    user_id,
    vehicle_name,
    principal,
    term_months,
    start_date,
    monthly_maintenance,
    body_insurance_monthly,
    body_insurance_start_month,
    tax_rate,
    savings_interest_rate,
    initial_savings,
    expected_monthly_net_income
  ) values (
    v_user_id,
    'VinFast Limo Green',
    468000000,
    96,
    date_trunc('month', current_date)::date,
    1700000,
    850000,
    25,
    4.5,
    5.0,
    0,
    22000000
  )
  returning id into v_loan_id;

  insert into public.interest_rate_schedules (
    loan_config_id,
    user_id,
    effective_month,
    annual_rate,
    note
  ) values
    (v_loan_id, v_user_id, 1, 11.0, 'Ưu đãi năm 1 VPBank'),
    (v_loan_id, v_user_id, 13, 15.4, 'Thả nổi dự kiến từ năm 2');

  if not exists (
    select 1 from public.card_installments ci where ci.user_id = v_user_id
  ) then
    insert into public.card_installments (
      user_id,
      card_name,
      total_amount,
      term_months,
      conversion_fee,
      start_date
    ) values (
      v_user_id,
      'TPBank EVO',
      56000000,
      12,
      6.99,
      date_trunc('month', current_date)::date
    );
  end if;

  return v_loan_id;
end;
$$;

revoke execute on function public.seed_default_vinfast_limo_green() from public, anon;
grant execute on function public.seed_default_vinfast_limo_green() to authenticated;
