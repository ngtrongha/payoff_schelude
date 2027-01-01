-- Migration: Add recurring_costs to loan_configs and create charging_logs table
-- Project: Car Payoff Tracker (Sạch Nợ Xe)

-- ---------------------------------------------------------------------------
-- 1. Add recurring_costs jsonb column to loan_configs
-- ---------------------------------------------------------------------------
alter table public.loan_configs
  add column if not exists recurring_costs jsonb not null default '[]'::jsonb;

do $$
begin
  alter table public.loan_configs
    add constraint chk_loan_configs_recurring_costs_array
    check (jsonb_typeof(recurring_costs) = 'array');
exception
  when duplicate_object then null;
end;
$$;

-- ---------------------------------------------------------------------------
-- 2. Table: charging_logs
-- ---------------------------------------------------------------------------
create table if not exists public.charging_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  date date not null default current_date,
  start_percent integer not null check (start_percent >= 0 and start_percent <= 100),
  end_percent integer not null check (end_percent >= 0 and end_percent <= 100 and end_percent >= start_percent),
  charge_type text not null default 'dc' check (charge_type in ('ac', 'dc')),
  cost numeric(15, 2) not null default 0 check (cost >= 0),
  transaction_id uuid null references public.transactions(id) on delete set null,
  note text not null default '',
  created_at timestamptz not null default timezone('utc', now())
);

create index if not exists idx_charging_logs_user_date
  on public.charging_logs (user_id, date desc, created_at desc);

create index if not exists idx_charging_logs_transaction_id
  on public.charging_logs (transaction_id)
  where transaction_id is not null;

-- ---------------------------------------------------------------------------
-- 3. Row Level Security (RLS) & Role Grants
-- ---------------------------------------------------------------------------
alter table public.charging_logs enable row level security;

revoke all on public.charging_logs from anon;
grant select, insert, update, delete on public.charging_logs to authenticated;

drop policy if exists "charging_logs_select_own" on public.charging_logs;
create policy "charging_logs_select_own" on public.charging_logs
  for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "charging_logs_insert_own" on public.charging_logs;
create policy "charging_logs_insert_own" on public.charging_logs
  for insert to authenticated
  with check (
    (select auth.uid()) = user_id
    and (
      transaction_id is null
      or exists (
        select 1 from public.transactions t
        where t.id = transaction_id and t.user_id = (select auth.uid())
      )
    )
  );

drop policy if exists "charging_logs_update_own" on public.charging_logs;
create policy "charging_logs_update_own" on public.charging_logs
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check (
    (select auth.uid()) = user_id
    and (
      transaction_id is null
      or exists (
        select 1 from public.transactions t
        where t.id = transaction_id and t.user_id = (select auth.uid())
      )
    )
  );

drop policy if exists "charging_logs_delete_own" on public.charging_logs;
create policy "charging_logs_delete_own" on public.charging_logs
  for delete to authenticated
  using ((select auth.uid()) = user_id);
