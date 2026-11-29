# Supabase reader-account setup

This repository now contains the first secure-reader foundation. It is intentionally **not connected to a Supabase project yet**. The public site cannot securely create reader sessions until the site owner creates a Supabase project and adds its public browser credentials.

## What this prepares

- Email/password reader accounts.
- A reader-books catalogue.
- Per-user book entitlements.
- Per-book reading progress and bookmarks.
- A private Storage bucket for book chapters.
- Row Level Security policies so readers cannot grant themselves access.

The schema does not create any paid entitlement. It also does not connect Paystack. A successful sign-in alone will never unlock a book.

## One-time setup

1. Create a Supabase project from the official Supabase dashboard.
2. Open the project's SQL Editor.
3. Run the complete SQL file at `supabase/migrations/001_reader_access.sql`.
4. Open Project Settings → API (or API Keys) and copy the Project URL and the **publishable** key. The older `anon` key is also browser-safe when RLS is correctly enabled.
5. In this repository, open `assets/js/supabase-config.js` and put those two public values into `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY`.
6. In Supabase Authentication → URL Configuration, add these allowed redirect URLs:
   - `https://asamuelntiamoahbook-bot.github.io/Samuel-Ntiamoah-Digital-Library-/reader-account.html`
   - `http://localhost:8000/reader-account.html` (only if testing locally).

## Private manuscript files

The SQL creates a **private** Storage bucket named `private-books`. Later, upload one JSON chapter file per chapter using paths such as:

- `power-of-human-attraction/chapter-01.json`
- `power-of-human-attraction/chapter-02.json`

Do not upload complete manuscripts to the public GitHub repository. The bucket's read policy checks for an active entitlement for the book folder. No browser user can create or edit entitlements through the policies in this migration.

## Very important key safety

- A Supabase Project URL and Publishable/anon key may be used in browser code when RLS is enabled.
- Never put a Supabase Secret/service-role key in this repository, any HTML file, or browser JavaScript.
- Never put a Paystack secret key in this repository or browser JavaScript.
- Keep payments disabled until a server-side Paystack verification function has been configured and tested.

## Current limitations

- The reader account page remains in setup mode until the public Supabase configuration is completed.
- Progress and bookmark sync are schema-ready but have not yet been connected to the reader UI.
- The private bucket is created when the SQL migration is run, but no manuscripts are uploaded to it yet.
- The author/site owner must manually grant a test entitlement from the Supabase dashboard before private book files can be tested. Never test paid access with a real payment until payment verification is implemented.

## Free-plan note

Supabase's free plan includes authentication, 500 MB database size, 1 GB storage and 500,000 Edge Function invocations; free projects can pause after a week of inactivity. Check the current pricing page before launch because quotas and conditions can change.
