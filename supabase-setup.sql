-- Accounts book: run this once in Supabase → SQL Editor → New query → Run

create table if not exists public.accounts (
  id       text primary key,
  user_id  uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name     text not null,
  kind     text not null check (kind in ('bank','creditor','expense')),
  open     numeric(16,2) not null default 0,
  note     text default '',
  created  bigint
);

create table if not exists public.txns (
  id          text primary key,
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  acc         text not null references public.accounts(id) on delete cascade,
  date        date not null,
  type        text default '',
  bill        text default '',
  description text default '',
  pay         text default '',
  in_a        numeric(16,2) not null default 0,
  out_a       numeric(16,2) not null default 0,
  seq         bigint,
  src         text
);

create index if not exists txns_acc_date on public.txns (acc, date);
create index if not exists txns_user on public.txns (user_id);
create index if not exists accounts_user on public.accounts (user_id);

-- Row Level Security: each signed-in user sees and changes only their own rows
alter table public.accounts enable row level security;
alter table public.txns     enable row level security;

drop policy if exists "own accounts" on public.accounts;
create policy "own accounts" on public.accounts
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

drop policy if exists "own txns" on public.txns;
create policy "own txns" on public.txns
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
