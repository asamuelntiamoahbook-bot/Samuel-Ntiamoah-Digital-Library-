# Supabase reader-account and private-book setup

This repository contains the first secure-reader foundation. It is intentionally **not connected to a Supabase project yet**. The public site cannot create reader sessions or load private chapters until the site owner creates a Supabase project and adds its public browser credentials.

## What is prepared

- Email/password reader accounts.
- A reader-books catalogue.
- Per-user book entitlements.
- Per-book reading progress and bookmarks.
- A private Storage bucket for book chapters.
- Row Level Security (RLS) policies so readers cannot grant themselves access.
- Reader-page logic that checks the signed-in user's entitlement before downloading the full book JSON from the private bucket.
- Account-based progress and bookmark sync for readers with active entitlement.

The schema does not create any paid entitlement. Sign-in alone will never unlock a book. Paystack is not connected.

## One-time setup

1. Create a Supabase project from the official Supabase dashboard.
2. Open the project's SQL Editor.
3. Run the complete SQL file at `supabase/migrations/001_reader_access.sql`.
4. Open Project Settings → API (or API Keys) and copy the Project URL and the **publishable** key. The older `anon` key is also browser-safe when RLS is correctly enabled.
5. In this repository, open `assets/js/supabase-config.js` and put those two public values into `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY`.
6. In Supabase Authentication → URL Configuration, add this allowed redirect URL:
   - `https://asamuelntiamoahbook-bot.github.io/Samuel-Ntiamoah-Digital-Library-/reader-account.html`
7. Deploy the updated GitHub Pages site, then open `reader-account.html` and create a test reader account.

## Upload the first private book

A separate ZIP package is supplied outside the public repository:

`Samuel-Ntiamoah-Private-Book-Upload.zip`

1. Extract the ZIP on your device.
2. In Supabase, open Storage and select the private bucket named `private-books` (created by the SQL migration).
3. Create a folder named `power-of-human-attraction`.
4. Upload `book.json` into that folder. Its final object path must be:
   `power-of-human-attraction/book.json`
5. Keep the bucket private. Do not upload this manuscript JSON to GitHub or a public bucket.

The reader's Storage request uses the signed-in user's session. The private bucket policy and entitlement table both check the active access record before allowing the file to be downloaded.

## Grant a non-payment test entitlement

For an owner-controlled test only, find the test user's UUID under Supabase Authentication → Users. In the SQL Editor, replace the example UUID below with that account's UUID and run:

```sql
insert into public.reader_entitlements (user_id, book_id, status, grant_source)
values ('REPLACE-WITH-TEST-USER-UUID', 'power-of-human-attraction', 'active', 'manual')
on conflict (user_id, book_id)
do update set status = 'active', grant_source = 'manual', granted_at = now();
```

This manual test grant does **not** prove a payment and should not be used as a payment process. It exists only so the owner can test protected book loading, progress saving and bookmarks before a payment-verification backend is built.

To revoke the test access, run:

```sql
update public.reader_entitlements
set status = 'revoked'
where user_id = 'REPLACE-WITH-TEST-USER-UUID'
  and book_id = 'power-of-human-attraction';
```

## Very important key safety

- A Supabase Project URL and Publishable/anon key may be used in browser code when RLS is enabled.
- Never put a Supabase Secret/service-role key in this repository, any HTML file, or browser JavaScript.
- Never put a Paystack secret key in this repository or browser JavaScript.
- Keep payments disabled until a server-side Paystack verification function has been configured, tested, and connected to entitlements.

## Current limitations

- The reader account page remains in setup mode until the public Supabase configuration is completed.
- The private bucket is created when the SQL migration is run, but no manuscript is uploaded automatically.
- The first book's JSON was extracted from the supplied PDF; check the reading layout and proofread the text before opening access to readers.
- The current content delivery loads the private JSON file into the browser after an entitlement check. This prevents anonymous access through the website but cannot prevent an authorised reader from copying text they have been allowed to view.
- Paystack verification, purchase receipts, automatic entitlements, collection purchases, and account recovery email delivery settings still require configuration and testing.

## Free-plan note

The Supabase free plan currently includes Auth, 500 MB database size, 1 GB Storage and 500,000 Edge Function invocations; free projects can pause after a week of inactivity. Check the current pricing page before launch because quotas and conditions can change.
