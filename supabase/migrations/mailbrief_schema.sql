create extension if not exists pgcrypto;
create table if not exists public.mailbrief_inboxes (id uuid primary key default gen_random_uuid(), slug text not null unique check (slug ~ '^[a-z0-9][a-z0-9._-]{2,48}$'), token_hash text not null unique, created_at timestamptz not null default now());
create table if not exists public.mailbrief_emails (id uuid primary key default gen_random_uuid(), inbox_id uuid not null references public.mailbrief_inboxes(id) on delete cascade, resend_email_id text not null unique, message_id text, sender text not null, subject text not null default '(no subject)', summary text not null, key_points jsonb not null default '[]'::jsonb, action_items jsonb not null default '[]'::jsonb, received_at timestamptz not null default now(), created_at timestamptz not null default now());
create index if not exists mailbrief_emails_inbox_received_idx on public.mailbrief_emails (inbox_id, received_at desc);
alter table public.mailbrief_inboxes enable row level security;
alter table public.mailbrief_emails enable row level security;
revoke all on public.mailbrief_inboxes from anon, authenticated;
revoke all on public.mailbrief_emails from anon, authenticated;
