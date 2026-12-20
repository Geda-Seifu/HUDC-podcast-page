# Telegram Trigger Setup (post-migration)

The database triggers that notify Telegram live in
`supabase/migrations/20251220000003_telegram_triggers.sql`. That file applies
cleanly on a fresh project, but it intentionally contains two literal
placeholders that cannot be filled in until the new Supabase project exists:

- `<YOUR_PROJECT_REF>` — the 20-character project reference of the new
  Supabase project (visible in Project Settings → General → Reference ID, and
  as the subdomain of `https://<project_ref>.supabase.co`).
- `<YOUR_ANON_KEY>` — the anon (public) API key of the new project
  (Project Settings → API Keys → `anon` / `publishable` key).

Until both placeholders are replaced, the trigger fires on every insert but its
HTTP call targets `https://<YOUR_PROJECT_REF>.supabase.co/...`, which does not
resolve, so no Telegram message is sent and inserts still succeed.

## What to do after creating the new project

1. Note the new project ref and anon key from the Supabase dashboard.
2. Run the SQL below once in the Supabase **SQL Editor** (or via `psql`),
   with both placeholders replaced by the real values. Re-running the
   `CREATE OR REPLACE FUNCTION` statement overwrites the placeholder version
   installed by the migration; no other step is needed.

```sql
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
```

The `CREATE EXTENSION IF NOT EXISTS "pg_net"` and the two `CREATE TRIGGER`
statements from the migration do not need to be re-run; replacing the function
body is enough because the triggers reference the function by name.

## Related manual steps (cannot be done via SQL)

- Deploy the edge function: `supabase functions deploy notify-telegram`
  (requires `supabase link --project-ref <YOUR_PROJECT_REF>` first).
- Set its secrets: `TELEGRAM_BOT_TOKEN` and `TELEGRAM_CHAT_ID`.
- Create the public storage bucket `project_screenshots`.
- Create the admin auth user for `/login`.

If you prefer, the same substitution can be made directly inside
`supabase/migrations/20251220000003_telegram_triggers.sql` before running
`supabase db push`, so the applied migration never contains placeholders.
Keep real keys out of commits either way; the repo tracks placeholders only.
