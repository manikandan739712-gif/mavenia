-- ============================================================
-- MAVENIA Social Web — Additive Supabase Migration (Safe / Idempotent)
-- Does NOT modify or drop any existing Android MAVENIA tables.
-- Run once in: Supabase Dashboard -> SQL Editor -> New Query -> Run
-- ============================================================

-- 1. Social Posts
create table if not exists public.social_posts (
  id uuid primary key default gen_random_uuid(),
  author_id uuid not null references auth.users(id) on delete cascade,
  author_name text not null default 'MAVENIA Member',
  body text not null,
  image_url text,
  privacy text not null default 'friends' check (privacy in ('friends', 'public')),
  created_at timestamptz not null default now()
);

create index if not exists idx_social_posts_created_at on public.social_posts(created_at desc);

-- 2. Post Likes
create table if not exists public.social_post_likes (
  post_id uuid not null references public.social_posts(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (post_id, user_id)
);

-- 3. Post Comments
create table if not exists public.social_post_comments (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.social_posts(id) on delete cascade,
  author_id uuid not null references auth.users(id) on delete cascade,
  author_name text not null default 'MAVENIA Member',
  body text not null,
  created_at timestamptz not null default now()
);

create index if not exists idx_social_post_comments_post_id on public.social_post_comments(post_id, created_at asc);

-- 4. 24-Hour Stories
create table if not exists public.social_stories (
  id uuid primary key default gen_random_uuid(),
  author_id uuid not null references auth.users(id) on delete cascade,
  author_name text not null default 'MAVENIA Member',
  text_content text not null,
  bg_gradient text not null default 'linear-gradient(135deg,#ec2c7e,#7c3aed)',
  expires_at timestamptz not null default (now() + interval '24 hours'),
  created_at timestamptz not null default now()
);

create index if not exists idx_social_stories_expires on public.social_stories(expires_at desc);

-- ============================================================
-- Row-Level Security (RLS)
-- ============================================================
alter table public.social_posts enable row level security;
alter table public.social_post_likes enable row level security;
alter table public.social_post_comments enable row level security;
alter table public.social_stories enable row level security;

-- Posts policies
drop policy if exists "social_posts_select_auth" on public.social_posts;
create policy "social_posts_select_auth" on public.social_posts
  for select to authenticated using (true);

drop policy if exists "social_posts_insert_own" on public.social_posts;
create policy "social_posts_insert_own" on public.social_posts
  for insert to authenticated with check (auth.uid() = author_id);

drop policy if exists "social_posts_delete_own" on public.social_posts;
create policy "social_posts_delete_own" on public.social_posts
  for delete to authenticated using (auth.uid() = author_id);

-- Likes policies
drop policy if exists "social_post_likes_select_auth" on public.social_post_likes;
create policy "social_post_likes_select_auth" on public.social_post_likes
  for select to authenticated using (true);

drop policy if exists "social_post_likes_insert_own" on public.social_post_likes;
create policy "social_post_likes_insert_own" on public.social_post_likes
  for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "social_post_likes_delete_own" on public.social_post_likes;
create policy "social_post_likes_delete_own" on public.social_post_likes
  for delete to authenticated using (auth.uid() = user_id);

-- Comments policies
drop policy if exists "social_post_comments_select_auth" on public.social_post_comments;
create policy "social_post_comments_select_auth" on public.social_post_comments
  for select to authenticated using (true);

drop policy if exists "social_post_comments_insert_own" on public.social_post_comments;
create policy "social_post_comments_insert_own" on public.social_post_comments
  for insert to authenticated with check (auth.uid() = author_id);

drop policy if exists "social_post_comments_delete_own" on public.social_post_comments;
create policy "social_post_comments_delete_own" on public.social_post_comments
  for delete to authenticated using (auth.uid() = author_id);

-- Stories policies
drop policy if exists "social_stories_select_active" on public.social_stories;
create policy "social_stories_select_active" on public.social_stories
  for select to authenticated using (expires_at > now());

drop policy if exists "social_stories_insert_own" on public.social_stories;
create policy "social_stories_insert_own" on public.social_stories
  for insert to authenticated with check (auth.uid() = author_id);

drop policy if exists "social_stories_delete_own" on public.social_stories;
create policy "social_stories_delete_own" on public.social_stories
  for delete to authenticated using (auth.uid() = author_id);
