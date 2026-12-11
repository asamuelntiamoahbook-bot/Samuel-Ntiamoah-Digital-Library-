# Samuel Ntiamoah Digital Library — Mobile Revamp Plan

**Status:** Shared responsive styling and navigation have been implemented across all 16 HTML pages. The homepage and Digital Reading Room have now received dedicated visual and interaction refreshes. Repository checks have passed; latest deployment and physical-device visual QA are being confirmed.  
**Principle:** Mobile-first without changing original book-cover artwork, exact book titles, manuscript content, or the established author identity.

## Goals

1. Make the library comfortable to use on common Android and iPhone screen widths, including narrow phones.
2. Remove horizontal page overflow, clipped controls, tiny tap targets, cramped text, and layouts that become difficult to navigate on touch screens.
3. Make browsing and reading available as a guest. Signing in is optional and adds account features and assigned full-book access.
4. Keep desktop/tablet layouts usable while improving responsive behaviour.
5. Preserve private manuscript protection. Guest mode must never bypass entitlements or expose files from the private Supabase bucket.

## Work plan

### Phase 1 — Shared mobile foundation
- Introduce one shared responsive stylesheet loaded after each page's existing styles.
- Standardise touch target sizing, form-control text sizing, focus visibility, safe image sizing, page gutters, mobile headings, and reduced-motion behaviour.
- Stack legacy two-column sections where needed and keep cards, buttons, and navigation within the viewport.
- Retain each page's existing visual identity and original book artwork.

### Phase 2 — Core journeys
- Home/library: keep search, category filters, saved-book controls, book details, and mobile navigation usable. A dedicated homepage visual refresh has been implemented, including clearer top navigation, refined hero and catalogue cards, empty-search reset, and more accessible book details modal.
- Reading Room: make the collection cards, access notice, and guest route clear and responsive. A dedicated visual refresh and working search/category filters have been implemented.
- Reader Account: stack the account panel, improve input sizing and bookshelf card wrapping, and keep guest access visible.
- Main reader: provide a phone-friendly contents strip, compact book header, comfortable reading typography, and usable previous/next controls.
- Legacy book detail and reader pages: prevent clipped menus, columns, chapter controls, and long text.

### Phase 3 — Functional and security checks
- Verify all internal page links and cover-image paths.
- Check that all pages load the shared stylesheet.
- Inspect JavaScript-sensitive areas (mobile menu, search/filtering, reader navigation, account session, and access checks) after the CSS update.
- Confirm public guest previews still show only public sample material.
- Confirm the full manuscript remains accessible only to signed-in accounts with an active entitlement.
- Check deployment status and test the published pages at phone widths.

## Acceptance checklist

- No page-wide horizontal scrolling at 320, 360, 390, or 430 CSS pixels.
- Primary navigation and actions have touch-friendly hit areas.
- Reader text remains legible and does not overflow its paper panel.
- Chapter navigation is usable on small screens.
- Account forms do not trigger mobile browser zoom when focused.
- All six original cover files and exact titles remain unchanged.
- Guest visitors can browse and read public previews without sign-in.
- Sign-in remains optional and does not by itself unlock paid or unassigned books.
- Private storage and row-level security remain in force.

## Explicit non-goals for this pass

- No cover redesigns or title edits.
- No publishing private manuscripts to GitHub Pages.
- No payment automation or checkout activation.
- No automatic free grant of every full book to newly registered accounts.
- No claim of full-book access for manuscripts that have not yet been uploaded and tested.

## Current implementation notes

- A shared stylesheet was added at `assets/css/mobile-refresh.css` and linked from all 16 HTML pages.
- A dedicated navigation layer was added at `assets/css/navigation-ui.css` and `assets/js/mobile-navigation.js`.
- Mobile visitors now receive persistent Home, Books, Read, Account and Author navigation; the Reading Room and primary reader also have collapsible menus.
- The shared rules cover responsive layouts, navigation wrapping, phone-friendly reader contents, touch targets, readable form inputs, focus states, and reduced-motion preferences.
- Guest access copy has been clarified on the library, Reading Room, account page, and main reader: public previews are available without an account; account features and assigned full-book access require sign-in.
- Repository checks confirmed all 16 HTML pages link to the shared stylesheet, all have viewport metadata, and internal local page/asset references are valid.
- CSS structure check passed.
- The earlier responsive styling deployment succeeded (workflow run 48822283719); the new navigation layer was committed afterwards and requires its own deployment confirmation.
- A QA record and manual phone-width test matrix were added in `MOBILE-REVAMP-QA.md`.
- Real-device visual/touch QA remains; screenshots from a phone at narrow widths will help identify any remaining clipping or spacing issues.
- Browser/device testing cannot be fully simulated from the GitHub file editor alone; a final live check on physical phones remains part of acceptance.


## Navigation and interface refinement

The mobile navigation layer now provides a fixed five-destination quick bar for Home, Books, Read, Account and Author. The home page retains its existing hamburger menu; the Reading Room and primary book reader receive collapsible menus with Escape-key and outside-click dismissal. The layer leaves the chapter navigation inside the Life in Numbers reader intact.

See `MOBILE-REVAMP-QA.md` for the automated checks and the remaining physical-device test matrix.


## Latest implementation pass

The homepage now has a clearer top-level navigation, a more polished feature area, improved book cards, a reset action for empty searches, and improved keyboard behaviour in the book-detail dialog. The author-profile action now correctly opens the author page.

The Digital Reading Room now has a refined guest-access notice, improved collection cards, its own search field, category filters and a clear-filter action. Existing book covers and titles were preserved. Outdated links to the old `#books` anchor were corrected to the homepage's actual `#library` anchor.

See `MOBILE-REVAMP-QA.md` for the updated verification notes and physical-device test matrix.
