# Samuel Ntiamoah Digital Reading Room

A responsive author-library website for GitHub Pages and Netlify.

## Publish

- GitHub Pages: publish the repository root from the `main` branch.
- Netlify: set the publish directory to `.`. No build command is required.
- The project is a static site. It does not require a local build step.

## Included

- Six book listings with the original author-provided cover artwork.
- Search, category filters, local-device bookmarks and light/dark catalogue themes.
- Responsive navigation and author profile.
- Individual book-detail pages.
- Redesigned reader preview for *The Power of Human Attraction*, including an introduction excerpt, Chapter One sample, navigation, text-size controls, reader theme and local preview progress.
- Reader-account page with email/password sign-up, sign-in and password recovery UI.
- Supabase connection scaffolding, Row Level Security (RLS) migration, private manuscript storage policy, account-based reading progress and bookmark sync.

## Supabase setup still required

The account and private-reader features are coded but are **not live until the site owner creates a Supabase project and completes the steps in `supabase/README_SETUP.md`**. The browser configuration file `assets/js/supabase-config.js` intentionally contains empty placeholders.

The first book's private content is provided separately as a ZIP upload package. It must be uploaded to the private Supabase Storage bucket at `power-of-human-attraction/book.json`. It must not be committed to this public repository.

## Important access limitations

- No paid entitlement is created automatically.
- Reader sign-in alone does not unlock any book.
- The full manuscript is not included in the public GitHub repository.
- The reader checks a user's active entitlement before downloading a book file from private Storage. Storage access is also protected by RLS.
- Reading progress and bookmarks can sync across devices only after Supabase is configured, the private book file is uploaded, and the user has an active entitlement.
- Paystack checkout and payment verification are not connected. Do not collect or accept payment for digital reading access until a server-side payment-verification flow has been implemented and tested.
- Never put a Supabase secret/service-role key or a Paystack secret key in public HTML, JavaScript, or this repository.

