# MailBrief

A small email summarizer: Gmail forwarding → Resend inbound → Supabase Edge Function → OpenRouter → Supabase → GitHub Pages.

## Repo layout

- `index.html` — static GitHub Pages app
- `supabase/migrations/mailbrief_schema.sql` — database schema
- `supabase/functions/mailbrief/index.ts` — API + inbound processor

## Supabase already provisioned

The `360` Supabase project has the `mailbrief` Edge Function and database schema deployed.

## Required secrets

Set these as Supabase Edge Function secrets (never put them in `index.html`):

- `OPENROUTER_KEY` (or `OPENROUTER_KEY`)
- `RESEND_MAILBRIEF_KEY`
- `APP_ORIGIN=https://zakii360.github.io`
- optionally `OPENROUTER_MODEL` (defaults to `openrouter/free`)

The frontend is intentionally configured without secret keys.

## Resend receiving

You need a receiving-enabled domain in Resend and its MX/DNS records configured. Then create a webhook pointing to:

`https://wiswfpfsjiowtrdyqpxy.supabase.co/functions/v1/mailbrief/inbound`

Subscribe it to `email.received`.

Replace `YOUR-RESEND-DOMAIN` in `index.html` with your actual receiving domain.

For each MailBrief inbox named `zakii`, forwarding goes to:

`zakii@YOUR-RESEND-DOMAIN`

## Security

Inbound email is untrusted input. The summarizer explicitly treats email text as data and does not follow instructions contained in messages. Database tables have RLS enabled and no public table privileges; the Edge Function is the application data path. The frontend only receives a per-inbox bearer token, stored locally.


## Deployment

Frontend: https://zakii360.github.io/MailBrief

Server-side secrets:
- `MAILBRIEF_API_KEY`
- `RESEND_MAILBRIEF_KEY`
- `OPENROUTER_KEY`
