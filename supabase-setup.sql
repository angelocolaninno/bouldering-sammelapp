-- ============================================================
-- Sammelbuch – Supabase Setup
-- Dieses Script einmalig im Supabase SQL-Editor ausführen
-- (Dashboard → SQL Editor → New query → Run)
-- ============================================================

-- 1. Tabellen

create table if not exists check_ins (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid references auth.users not null,
  date       date not null,
  year       smallint not null,
  level      text not null default 'normal',
  created_at timestamptz default now(),
  constraint check_ins_user_date unique (user_id, date)
);

create table if not exists routes (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid references auth.users not null,
  date       date not null,
  year       smallint not null,
  y          smallint default 0,
  g          smallint default 0,
  o          smallint default 0,
  b          smallint default 0,
  r          smallint default 0,
  w          smallint default 0,
  bl         smallint default 0,
  p          smallint default 0,
  created_at timestamptz default now(),
  constraint routes_user_date unique (user_id, date)
);

create table if not exists user_settings (
  user_id    uuid primary key references auth.users,
  goal       smallint not null default 40,
  accent     text not null default '#6b6862',
  buddy_name text default 'Kollegin',
  updated_at timestamptz default now()
);

create table if not exists buddy_weeks (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid references auth.users not null,
  week_key   text not null,
  constraint buddy_weeks_user_week unique (user_id, week_key)
);

-- 2. Row Level Security einschalten

alter table check_ins    enable row level security;
alter table routes       enable row level security;
alter table user_settings enable row level security;
alter table buddy_weeks  enable row level security;

-- 3. Policies: jede/r Nutzer/in sieht nur eigene Daten

create policy "own check_ins"    on check_ins    for all using (auth.uid() = user_id);
create policy "own routes"       on routes       for all using (auth.uid() = user_id);
create policy "own settings"     on user_settings for all using (auth.uid() = user_id);
create policy "own buddy_weeks"  on buddy_weeks  for all using (auth.uid() = user_id);
