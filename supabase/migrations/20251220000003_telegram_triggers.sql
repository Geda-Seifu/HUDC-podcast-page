-- 20251220000003_telegram_triggers.sql
-- pg_net triggers that forward new guests/projects rows to the
-- notify-telegram edge function.
--
-- !! PLACEHOLDER WARNING !!
-- This file contains the literal placeholders <YOUR_PROJECT_REF> and
-- <YOUR_ANON_KEY>. The function below is valid SQL and applies cleanly, but
-- until the placeholders are replaced the HTTP calls point at a
-- non-existent URL and Telegram notifications silently fail.
-- Read docs/TELEGRAM_TRIGGER_SETUP.md before relying on this migration:
-- it explains exactly what to substitute and how to re-run this SQL once
-- the new Supabase project ref and anon key are known.

-- 1. Enable the pg_net extension (required to make HTTP calls from SQL)
CREATE EXTENSION IF NOT EXISTS "pg_net";

-- 2. Create the trigger function
CREATE OR REPLACE FUNCTION public.handle_telegram_notification()
RETURNS TRIGGER AS $$
BEGIN
  PERFORM net.http_post(
    url := 'https://<YOUR_PROJECT_REF>.supabase.co/functions/v1/notify-telegram',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'Authorization', 'Bearer ' || '<YOUR_ANON_KEY>'
    ),
    body := jsonb_build_object(
      'record', row_to_json(NEW),
      'table', TG_TABLE_NAME,
      'type', TG_OP
    )
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- 3. Attach triggers to both tables
DROP TRIGGER IF EXISTS on_guest_submitted ON public.guests;
CREATE TRIGGER on_guest_submitted
  AFTER INSERT ON public.guests
  FOR EACH ROW EXECUTE FUNCTION public.handle_telegram_notification();

DROP TRIGGER IF EXISTS on_project_submitted ON public.projects;
CREATE TRIGGER on_project_submitted
  AFTER INSERT ON public.projects
  FOR EACH ROW EXECUTE FUNCTION public.handle_telegram_notification();
