-- Apex Run: Supabase schema. Run once in Supabase > SQL Editor.

-- drivers: one row per player
create table public.drivers (
  id uuid primary key references auth.users on delete cascade,
  nick text default '' check (char_length(nick) <= 16),
  team text default 'apex' check (char_length(team) <= 24),
  cc text default '' check (cc = '' or cc ~ '^[A-Z]{2}$'),
  num int default 0 check (num between 0 and 99),
  updated_at timestamptz default now()
);

-- laps: each driver's best lap per daily circuit (seed = UTC date, YYYYMMDD)
create table public.laps (
  driver_id uuid references public.drivers(id) on delete cascade,
  seed int not null,
  ms int not null check (ms > 15000),
  ghost text check (char_length(ghost) < 200000),
  created_at timestamptz default now(),
  primary key (driver_id, seed)
);
create index laps_seed_ms on public.laps (seed, ms);

-- everyone can read; each driver can only write their own rows
alter table public.drivers enable row level security;
alter table public.laps enable row level security;
create policy "read drivers" on public.drivers for select using (true);
create policy "insert own driver" on public.drivers for insert with check (auth.uid() = id);
create policy "update own driver" on public.drivers for update using (auth.uid() = id);
create policy "read laps" on public.laps for select using (true);
create policy "insert own lap" on public.laps for insert with check (auth.uid() = driver_id);
create policy "update own lap" on public.laps for update using (auth.uid() = driver_id);

-- a slower lap never overwrites a faster one
create or replace function public.keep_best_lap() returns trigger language plpgsql as $$
begin
  if new.ms >= old.ms then return old; end if;
  return new;
end $$;
create trigger laps_keep_best before update on public.laps
  for each row execute function public.keep_best_lap();

-- If you already ran an older version of this file, run this line to add the team-name limit:
-- alter table public.drivers add constraint drivers_team_len check (char_length(team) <= 24);
