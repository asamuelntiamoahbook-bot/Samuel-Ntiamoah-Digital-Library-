# Navigation, Homepage and Reading Room Revamp — QA Record

Date: 11 December 2026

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
