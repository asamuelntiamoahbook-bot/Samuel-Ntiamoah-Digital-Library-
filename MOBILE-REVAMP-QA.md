# Mobile Revamp — Quality Assurance Record

Date: 11 December 2026

## Automated repository checks completed

- Confirmed that all 16 HTML pages in the repository link to `assets/css/mobile-refresh.css`.
- Confirmed that all 16 HTML pages include a mobile viewport meta tag.
- Checked local `href` and `src` references across the 16 HTML pages. No broken page or asset references were found. The single root-relative link in `404.html` is intentional: the page defines a project-site `<base>` URL.
- Checked the shared stylesheet's braces, comments and quoted strings for structural balance.
- Confirmed the stylesheet includes mobile and narrow-phone breakpoints and a reduced-motion preference.
- Confirmed the latest GitHub Pages workflow completed successfully:
  - Workflow run: 48822283719
  - Result: build, status report and deployment all succeeded.
- The six original book-cover image files were left unchanged.

## Responsive behaviour included in the shared stylesheet

- Narrow phone layouts (including a 320px minimum viewport).
- One-column layouts for book detail, account and reader sections.
- Flexible book cards and cover image sizing.
- Wrapping navigation and action buttons.
- Horizontal swipeable chapter navigation in the main reader.
- Larger touch targets and mobile-friendly form input sizing.
- Long-word and long-title wrapping.
- Reduced-motion support and visible keyboard focus styles.

## Manual device test matrix still required

A real browser/device pass is still required to confirm rendered appearance and touch interaction. Check these widths:

| Viewport | Primary checks |
| --- | --- |
| 320px | No horizontal page scroll; controls remain visible |
| 360px | Homepage cards and menus; account forms |
| 390px | Reading Room cards; book reader chapter strip |
| 430px | Typography, spacing and reader navigation |
| Tablet / desktop | Confirm existing wide layouts remain balanced |

## Manual acceptance checks

1. Open the homepage and test the hamburger menu, search field, category filters, saved-book buttons and book detail modal.
2. Open the Reading Room as a guest and confirm public previews open without signing in.
3. Open Reader Account and confirm the guest route remains obvious and the sign-in form is usable.
4. Open each available reader and test chapter selection, previous/next, font controls and bookmarks.
5. Sign in and confirm only entitlements assigned to the account expose protected manuscript content.
6. Confirm no private manuscript content is committed to the public GitHub repository.

## Known scope limits

- The stylesheet is a shared responsive refinement layered over existing page designs; it does not replace every page with a new visual design.
- This repository-level validation does not emulate touch devices or browser rendering. Manual phone screenshots are needed for a visual pass.
- Paid checkout automation is not part of the mobile revamp and must not be treated as active until secure server-side payment verification is implemented.
