-- =====================================================
-- SapiensaLab — schema para Supabase
-- =====================================================
-- OPCIONAL: si prefieres crear las tablas manualmente en vez de usar
-- `synchronize: true` de TypeORM, ejecuta este SQL en el editor de
-- Supabase (Database → SQL Editor).
--
-- En desarrollo recomendamos dejar `synchronize: true` en el backend,
-- que crea las tablas automáticamente. Este script es para entornos
-- donde quieras control fino del schema.
-- =====================================================

-- Extensión para UUID
create extension if not exists "uuid-ossp";

-- ── USERS ───────────────────────────────────────────────
create table if not exists users (
  id              uuid primary key default uuid_generate_v4(),
  email           varchar(255) unique not null,
  password_hash   varchar(255) not null,
  display_name    varchar(100) not null,
  level           varchar(8) default 'A1' check (level in ('A1','A2','B1','B2','C1','C2')),
  interests       jsonb default '[]'::jsonb,
  availability    jsonb default '{}'::jsonb,
  avatar_url      varchar(500),
  total_points    integer default 0,
  current_streak  integer default 0,
  best_streak     integer default 0,
  last_active_date date,
  created_at      timestamptz default now(),
  updated_at      timestamptz default now()
);

-- ── LESSONS ─────────────────────────────────────────────
create table if not exists lessons (
  id               uuid primary key default uuid_generate_v4(),
  category         varchar(32) not null check (category in ('reading','listening','grammar','vocabulary','writing')),
  title            varchar(200) not null,
  description      text not null,
  difficulty       integer default 1 check (difficulty between 1 and 5),
  duration_minutes integer default 10,
  status           varchar(16) default 'published' check (status in ('draft','published')),
  "order"          integer default 0,
  metadata         jsonb default '{}'::jsonb,
  created_at       timestamptz default now(),
  updated_at       timestamptz default now()
);
create index if not exists idx_lessons_category_order on lessons (category, "order");

-- ── EXERCISES ───────────────────────────────────────────
create table if not exists exercises (
  id                  uuid primary key default uuid_generate_v4(),
  lesson_id           uuid not null references lessons(id) on delete cascade,
  type                varchar(32) not null,
  prompt              text not null,
  prompt_translation  text,
  options             jsonb not null,
  correct_answer      jsonb not null,
  explanation         text,
  "order"             integer default 0,
  created_at          timestamptz default now()
);
create index if not exists idx_exercises_lesson_order on exercises (lesson_id, "order");

-- ── USER PROGRESS ───────────────────────────────────────
create table if not exists user_progress (
  id              uuid primary key default uuid_generate_v4(),
  user_id         uuid not null references users(id) on delete cascade,
  lesson_id       uuid not null references lessons(id) on delete cascade,
  status          varchar(16) default 'not_started' check (status in ('not_started','in_progress','completed')),
  score           integer default 0,
  attempts_count  integer default 0,
  completed_at    timestamptz,
  created_at      timestamptz default now(),
  updated_at      timestamptz default now(),
  unique (user_id, lesson_id)
);

-- ── STUDY SESSIONS ──────────────────────────────────────
create table if not exists study_sessions (
  id                uuid primary key default uuid_generate_v4(),
  user_id           uuid not null references users(id) on delete cascade,
  started_at        timestamptz not null,
  ended_at          timestamptz,
  duration_seconds  integer default 0,
  activity          varchar(32),
  activity_id       uuid,
  metadata          jsonb default '{}'::jsonb,
  created_at        timestamptz default now()
);
create index if not exists idx_sessions_user_started on study_sessions (user_id, started_at);

-- ── CONVERSATIONS ───────────────────────────────────────
create table if not exists conversations (
  id          uuid primary key default uuid_generate_v4(),
  user_id     uuid not null references users(id) on delete cascade,
  title       varchar(200) default 'Nueva conversación',
  created_at  timestamptz default now(),
  updated_at  timestamptz default now()
);

-- ── CHAT MESSAGES ───────────────────────────────────────
create table if not exists chat_messages (
  id               uuid primary key default uuid_generate_v4(),
  conversation_id  uuid not null references conversations(id) on delete cascade,
  role             varchar(16) not null check (role in ('user','assistant','system')),
  content          text not null,
  created_at       timestamptz default now()
);
create index if not exists idx_messages_conv_created on chat_messages (conversation_id, created_at);

-- ── DAILY MOTIVATIONS ───────────────────────────────────
create table if not exists daily_motivations (
  id           uuid primary key default uuid_generate_v4(),
  message      text not null,
  category     varchar(32) default 'general',
  author       varchar(100),
  active_date  date,
  created_at   timestamptz default now()
);
create index if not exists idx_motivations_active on daily_motivations (active_date);

-- ── STUDY TECHNIQUES ────────────────────────────────────
create table if not exists study_techniques (
  id            uuid primary key default uuid_generate_v4(),
  title         varchar(150) not null,
  description   text not null,
  short_summary varchar(280) not null,
  steps         jsonb default '[]'::jsonb,
  reference     varchar(500),
  "order"       integer default 0,
  created_at    timestamptz default now()
);

-- ── TRIGGER updated_at ──────────────────────────────────
create or replace function set_updated_at() returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

do $$
declare t text;
begin
  for t in select unnest(array['users','lessons','user_progress','conversations'])
  loop
    execute format('drop trigger if exists trg_%I_updated_at on %I', t, t);
    execute format('create trigger trg_%I_updated_at before update on %I for each row execute function set_updated_at()', t, t);
  end loop;
end $$;
