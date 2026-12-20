-- 20251220000000_init_schema.sql
-- Initial schema for the HUDC Podcast Page: guests, projects, system_config
-- tables plus the community_stats view used by the public hero section.
-- Source of truth: supabase/migrations/ (mirrors the SQL documented in README.md).

CREATE TABLE public.guests (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  name TEXT NOT NULL,
  role TEXT,
  telegram TEXT,
  phone TEXT,
  linkedin TEXT,
  portfolio TEXT,
  rationale TEXT NOT NULL,
  status TEXT DEFAULT 'pending'::text,
  is_verified BOOLEAN DEFAULT false,
  is_anonymous BOOLEAN DEFAULT false,
  discord_handle TEXT,
  twitter TEXT,
  availability TEXT,
  preferred_topics TEXT,
  CONSTRAINT guests_pkey PRIMARY KEY (id)
);

CREATE TABLE public.projects (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  title TEXT NOT NULL,
  description TEXT,
  tech_stack TEXT[],
  github_link TEXT,
  demo_link TEXT,
  is_approved BOOLEAN DEFAULT false,
  author TEXT,
  discord_handle TEXT,
  twitter_link TEXT,
  project_type TEXT,
  video_demo_url TEXT,
  screenshots TEXT[] DEFAULT '{}'::text[],
  CONSTRAINT projects_pkey PRIMARY KEY (id)
);

CREATE TABLE public.system_config (
  id TEXT NOT NULL,
  is_enabled BOOLEAN DEFAULT true,
  label TEXT,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  value TEXT,
  category TEXT,
  CONSTRAINT system_config_pkey PRIMARY KEY (id)
);

-- Community stats view consumed by src/api/index.js -> fetchCommunityStats()
CREATE OR REPLACE VIEW public.community_stats AS
SELECT
  (SELECT count(*) FROM public.guests) as total_guests,
  (SELECT count(*) FROM public.projects) as total_projects;

GRANT SELECT ON public.community_stats TO anon, authenticated;
