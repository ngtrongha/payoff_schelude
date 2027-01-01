-- Migration: Add free_charging_programs jsonb column to loan_configs
-- Project: Car Payoff Tracker (Sạch Nợ Xe)

alter table public.loan_configs
  add column if not exists free_charging_programs jsonb not null default '[]'::jsonb;

do $$
begin
  alter table public.loan_configs
    add constraint chk_loan_configs_free_charging_programs_array
    check (jsonb_typeof(free_charging_programs) = 'array');
exception
  when duplicate_object then null;
end;
$$;
