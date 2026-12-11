# Navigation, Homepage and Reading Room Revamp — QA Record

Date: 11 December 2026

## Additional book-page, account and reader work — 11 December 2026

### Individual book pages
- Added `assets/css/book-detail-refresh.css` and connected it to all six book-detail pages.
- Standardised responsive page width, hero typography, navigation spacing, reading panels, action buttons, keyboard focus and small-screen stacking.
- Restricted the cover-image sizing rules to `img.cover` so decorative CSS book-cover treatments are not flattened by the shared stylesheet.
- Corrected the cover image references on Life in Numbers, The Power of Human Attraction and The Woman of You to use the repository's `assets/covers/` assets.

### Reader Account and main reader
- Added `assets/css/account-reader-refresh.css` for small-screen account forms, bookshelf cards, reader chapter navigation and touch controls.
- On narrow screens, the reader chapter list becomes a horizontal, snap-scrolling strip to avoid a long cramped two-column list.
- Improved mobile input sizing and touch target heights.

### Private reader access bug fix
- Changed the reader to create one Supabase client for the page lifetime rather than recreating it during each access check. This avoids competing auth/session managers.
- Added an explicit `user_id = session.user.id` filter to the active-entitlement lookup, alongside the book ID and active status filters.
- The private manuscript still downloads only after an authenticated session and active entitlement are confirmed. Guest readers continue to receive the public preview.

## Work delivered

### Mobile navigation
- Added shared `assets/js/mobile-navigation.js` and `assets/css/navigation-ui.css`.
- Added a fixed five-destination mobile bar: Home, Books, Read, Account and Author.
- Added selected-state styling and `aria-current="page"`; the active item now responds to homepage hash changes.
- Added collapsible menus to the Reading Room and main reader headers.
- Preserved the homepage's original hamburger menu and improved its accessible state.
- Added Escape-key and outside-click dismissal for collapsible menus.
- Kept the Life in Numbers chapter list as book navigation, separate from site navigation.
- Added bottom safe-area spacing to avoid covering the page footer and lower actions.

### Homepage and catalogue
- Added `assets/css/homepage-refresh.css`.
- Simplified the top navigation to Home, Books, Reading Room, Saved Books and About the Author, with a clear Reader Account call-to-action on wider screens.
- Improved the hero layout, featured cover display, catalogue spacing, search field, category chips, book cards, save controls, author section and detail modal.
- Added a clear-search-and-filters action for empty search results.
- Improved the book-detail modal with focus restoration, Escape dismissal and keyboard focus containment.
- Corrected the author-profile button so it opens `author.html`.

### Digital Reading Room
- Added `assets/css/reading-room-refresh.css`.
- Refreshed the Reading Room hero, guest-access notice, collection cards, featured preview panel and future-feature panel.
- Added a collection search field and category filters for all books, relationships, personal growth and reflection.
- Added a clear-search-and-filters action and live result count.
- Preserved all six exact book titles and original cover image paths.

### Site-wide link clean-up
- Corrected outdated `index.html#books` links to the actual homepage collection anchor `index.html#library` on the author page and relevant book pages.

## Automated checks completed

- All 16 HTML pages contain viewport metadata and link the shared mobile refresh stylesheet, navigation stylesheet and navigation script.
- JavaScript syntax checks passed for the shared navigation script and the homepage and Reading Room inline scripts.
- CSS structural checks passed for the new navigation, homepage and Reading Room stylesheets.
- Local page and asset references were checked across all 16 pages. The only root-relative link remaining in `404.html` is intentional because the page sets the GitHub Pages project base path.
- Confirmed the six original cover assets remain in the repository and were not replaced.
- Confirmed guest previews remain public while full manuscript access continues to use account entitlement checks and private storage.
- The homepage and Reading Room changes have been committed. Deployment status for the newest commits must be checked separately.

## Manual phone test matrix

| Screen width | Required test |
| --- | --- |
| 320px | No horizontal page scrolling; mobile nav labels fit; menu panel stays inside screen |
| 360px | Homepage hero, search, category chips, cards and clear-filter action |
| 390px | Reading Room search, filters, cards, guest preview routes |
| 430px | Reader Account, bookshelf, main reader toolbar and chapter navigation |
| Tablet | Desktop-style page header and collection grid remain balanced |
| Desktop | Original wide navigation and three-column catalogue remain usable |

## Not yet certified

- No physical-device browser rendering or touch simulation is available in this GitHub repository workflow. The final visual pass still requires screenshots or testing on actual phones.
- The newest navigation/homepage/Reading Room commits still need a successful deployment check.
- Paid checkout and automatic payment-to-entitlement processing are not part of this visual refresh.
- Full manuscripts must stay private and must never be placed in the public GitHub Pages repository.


## Latest change/deployment state
- Reader access/session fix commit: `30f75425f298bbc304cef8cd8d3f98e1f73a8db3`.
- Final book-cover CSS preservation commit: `8d5f6beec4e3f8450c93db61b340371836484d24`.
- Latest account/reader styling commit: `102e5a0d188bb38771d3cc49e83a880389d55485`.
- GitHub Pages workflow for the latest commit was queued at the time this record was updated. Do not treat the latest visual changes as live until that workflow completes successfully.
- The entitlement lookup correction is code-level only until tested with the signed-in reader account. A successful page deployment does not by itself prove the private book can be read.
