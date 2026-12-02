# Brand brief - Pedal Power

Interview completed and confirmed 2026-12-01; built the same day (fresh,
clean kit `e3e4e22`). Lint exits 0 (5 known warnings). NEVER RENDERED in a
browser. Build notes and departures are at the end. Anything `?` is
outstanding.

Source: Outlook thread "Website Design Call follow up" - Neil (Pedal Power) to
Nathanael East 2026-11-24, forwarded to Theo 2026-11-30. Attachments: logo PNG,
five photographs, mock-up PDF.

---

## 1. Identity

| | |
|---|---|
| Client name | Pedal Power (Pedal Power Scotland Limited, West Calder) |
| Site code / folder on the share | PPOW |
| Site tree | `\\man-ecom-sofs.citruslime.com\Websites\www.pedalpower.org.uk\SiteSpecific\CustomContent` |
| Mode | `fresh` (observed 2026-12-01) - stock platform `default.aspx` (one BannerCollectionDisplay, bannerid 1), no `modules/`, no `01-CC-Brand.css` |
| Dev URL | ? - production domain only so far, like MRGL/YEST |
| Design source | `PEDAL POWER - CITRUS LIME copy.pdf` (Photoshop Elements, one page, a single 3305x13144 JPEG). Client: "follow it as closely as possible"; layout and feel based on Trekitt. Also likes Sigma Sports, MAAP, Assos |

**Visual language, in two or three sentences.** (draft, to confirm at close)

> One white canvas with near-black ink; photography leads, full-bleed and
> muted, with white type laid straight onto it. Chrome is ghost 1px outlines
> and square corners - outlined CTAs on photos, outlined Quick Buy on cards,
> grey product tiles with no borders. Brand red is a signal, not a surface:
> the promo bar, the sale stamp and the social squares; navy is the only other
> ground, used for one editorial band and the reviews bar. Section headings
> pair a bold word with a light one and end in an underscore ("NEW ARRIVALS_").

---

## 2. Colour - **required**

Confirmed 2026-12-01 (Q7). Client supplied ONE colour, `#fa433a`; the rest
was sampled from the mock-up JPEG (7x7 average) and accepted as-is.

| Token | Value | What it is |
|---|---|---|
| `--brand` | `#fa433a` (client) | promo bar, sale stamp, social squares |
| `--brand-focus` | `#000000` - CHANGED AT BUILD from "derived" | `--brand-dark` follows it and fills/outlines every kit button; the mock-up draws them all black |
| `--brand-accent` | `#000000` | newsletter button; mock-up draws no filled add-to-cart |
| `--brand-link` | `#252525` | |
| `--sale` | `#fa433a` | sale stamp (samples `#FA433B`); struck RRP is grey |
| `--background` | `#FFFFFF` | |
| `--background-raised` | `#F7F6F4` | product image tiles |
| `--text` | `#252525` | |
| `--text-inverse` | `#FFFFFF` | |
| `--text-on-brand` | `#000000` (Q8, 2026-12-01) | white on `#fa433a` is 3.54:1 and fails for body text; black is 5.93:1. A deliberate departure from the mock-up's white promo-bar text |
| `--text-on-accent` | `#FFFFFF` | |

`--skin-*` (confirmed): USP strip `#252525`, reviews band navy `#10172A`,
Trustpilot bar `#1C202A`, footer beige `#E9E6E1`.

Contrast (computed 2026-12-01): white on `#fa433a` = **3.54:1 - FAILS 4.5:1**
for body-size text (passes 3:1 for large text and UI). The mock-up puts
small white text on red in the promo bar. Black on `#fa433a` = 5.93:1.
**Decision (Q8): black ink on red.** The sale stamp's white lettering and the
white social glyphs are large text / graphics (3:1 applies, 3.54 passes), so
`99` may keep them white deliberately; anything body-size on red is black.
`#252525` on white ~15:1. White on `#10172A` ~17:1.

---

## 3. Type - **required**

Client spec (email): Grantha Sangam MN throughout - Medium uppercase for nav,
buttons and product brand; Bold for banner headings; Light for subheads, body,
product info and price. Sale stamp in Built Titling Light Italic uppercase.

Problems: Grantha Sangam MN is an Apple system font with no web licence route
we know of, and the mock-up itself is NOT set in it - it uses a
Helvetica/Neue Haas-style grotesk, plus a condensed sans in the newsletter
block. Fonts are a client question.

**Decision (Q9, 2026-12-01): match the mock-up with free stand-ins**, tell
Neil they are stand-ins, swap files later if he licenses something (a file
swap needs no CSS change). Static woff2 instances, not variable - `02` forces
`font-weight: normal !important`, so a variable font renders at its default
instance (HOVA/YEST lesson).

| Slot | File supplied | Role |
|---|---|---|
| `font/body.woff2` (+ `.ttf`) | Inter Tight Light 300 (Google, OFL) | running text, product info, price |
| `font/bold.woff2` (+ `.ttf`) | Inter Tight Medium 500 | nav, buttons, product brand - client spec "Medium uppercase" |
| `font/display.woff2` (+ `.ttf`) | Inter Tight Bold 700 | banner headings |
| `font/accent.*` | Barlow Condensed Light Italic (Google, OFL) | sale stamp, standing in for Built Titling Light Italic |

| | |
|---|---|
| Geometry: `--global-radius` | `0` (from source) - every button, tile and input is square |
| Nav link case | uppercase (client spec + mock-up) |
| Nav link tracking | normal (from source) |

---

## 4. Assets - **required**

| Token in 01 | Supplied |
|---|---|
| `--logo` | `Pedal Power Logo.png`, 2695x1134, black script wordmark + rule + "MAKE YOUR OWN ROAD". **Checked 2026-12-01: Format32bppArgb, transparent background (90% of samples alpha 0, no opaque white)** - a clean cutout, so it masks correctly. No SVG supplied, so `--logo` points at a PNG under `layout/generalLyout/` (JESR/HOVA precedent). Trim the transparent padding and downsize before upload. `logo.svg`/`logo.png` placeholders must not ship the Citrus Lime mark (BREM/HOVA lesson) |
| `--icon-bag` | kit glyph (Q12, 2026-12-01) |
| `--icon-account` | kit glyph |
| `--icon-search` | kit glyph - sits inside the exposed search pill |
| favicons | (Q13, 2026-12-01) crop the opening script "P" from the supplied wordmark, black on an OPAQUE white square (iOS paints transparency black); `.ico` + `.png` only. A stand-in until the client supplies a square mark |

Photographs supplied (originals 4000-9504px, must be resized before upload):
1 road rider, green alpine slope (landscape) - loyalty banner in mock-up;
2 rider pouring coffee by bike (portrait) - Assos tile;
3 rider cornering, dark lane (landscape) - gift-guide tile;
5 Specialized Crux close-up on gravel (portrait) - Specialized tile;
6 group silhouetted at sunset (landscape) - hero.

---

## 5. Copy the stylesheets write

| Token | Default | This client |
|---|---|---|
| `--copy-newsletterTitle` | "Join Our Newsletter" | "Be the first to know" (Q14 confirmed) |
| `--copy-newsletterBody` | "Sign up for news and offers." | "Sign up to receive the latest news and offers, straight to your inbox." (Q14 confirmed) |
| `--copy-statementEyebrow` | *(empty)* | |
| `--copy-signature` | *(none)* | |
| `--copy-addToCart` | "Add To Cart" | default kept (Q14). "Quick Buy" is set on homepage cards only, in `99` - the PDP button should say what it does |
| `--copy-stockNotification` | "Stock Notification" | |
| `--copy-specialOrder` | "Special Order" | |
| `--copy-comingSoon` | "Coming Soon" | |
| `--copy-search` | "Search" | "Find your next..." (Q14 confirmed) |
| `--copy-otherColours` | "Other Colours Available" | |
| `--copy-rrp` | "RRP " | |

---

## 6. Nav

| Decision | Options | This client |
|---|---|---|
| Bar floats transparent over the first stripe? | no / yes | no (from source) - solid white masthead above the hero |
| Solid-state bar | light / dark | light (Q14): white bar, black ink - the inverse of 03's default, so the nav colour tokens are set in 01 (RVCL/HOVA precedent) |
| Accent seam under the bar | keep / none | none (Q14) - the red promo bar sits directly under the nav |
| Underline-draw hover on nav links | keep / none | keep (framework default; mock-up cannot show hover) |
| Platform CTA strip above the bar | show / hide | mock-up has TWO bars UNDER the nav: red promo bar, then dark USP strip |
| Masthead | | 3 rows: centred logo / centred pill search with account + bag right / centred nav. `cl-search-exposed` (pill, centred) |

---

## 7. Homepage stripes - **required**

Confirmed 2026-12-01 (Q5): match the mock-up, retunes accepted. Section 3 is
`panels-3` retuned to an inset 2fr/1fr/1fr row with a heading; the navy band
and play glyph on section 6 are client taste in `99`. Both retunes are
unproven until rendered.

Q6 (nav over hero): no - the mock-up draws a solid white masthead above the
hero, and the hero opens on a light sky, so a transparent bar would vanish.

Ids (Q15, 2026-12-01): **collections do not exist yet. All ids below are a
sequential PLAN, UNCONFIRMED** - create them in this order or correct the ids
after. Banner 3 is left to the sitewide USP bar (`TopSubBanner.ascx`).
Q16 (data populated?): no - nothing exists, so nothing is populated.

| # | Mock-up section | Stripe | Back-office id | Entries | Notes |
|---|---|---|---|---|---|
| 1 | Hero "Meet the New Arrivals" | `hero-fade` | `bannerid=1` (unconfirmed) | 3-5 | photo 6, outlined CTA |
| 2 | NEW ARRIVALS_ carousel | `product-rail --stacked` | `repeaterid=1` (unconfirmed) | FAF | heading row + arrows above cards; title/desc/link from the repeater |
| 3 | SEASONAL NEWNESS_ 1 wide + 2 narrow | `panels-3` RETUNED: inset 2fr/1fr/1fr + heading | `bannerid=2` (unconfirmed) | heading + 3 | not an exact library shape; prove before extracting |
| 4 | BLACK FRIDAY / CLEARANCE SALE_ carousel | `product-rail --stacked` | `repeaterid=2` (unconfirmed) | FAF | sale stamp on cards |
| 5 | "Make Your Own Roads" loyalty banner | `hero-fade` (1 entry) | `bannerid=4` (unconfirmed) | 1 | photo 1 |
| 6 | Video reviews carousel on navy | `panel-grid-carousel --below` | `bannerid=5` (unconfirmed) | heading + N | play glyph, dark band |
| 7 | Brand logo strip | `logo-strip` | `bannerid=6` (unconfirmed) | logos + 1 | bannerLimit = logos + 1; mock-up shows no heading, but entry 1 still needs a non-empty ImagePath |

Build note: the mock-up has TWO bars under the nav (red promo + dark USP
strip); the kit's USP bar is one. Resolve at build: likely red = the
platform CTA strip, dark = banner 3 USP bar.

Product cards: the mock-up shows a spaced-caps BRAND label above the name.
MRGL found no repeater field for it - check what the FAF card emits before
promising it.

Footer-level (framework `06` + `99`, not stripes): newsletter, red social
squares, payment icons, Trustpilot bar, 5-column beige footer, wordmark +
"Est. 1976".

---

## 8. Carousels

| Decision | Options | This client |
|---|---|---|
| Pagination markers | dots / dashes / bars | none (Q14) - arrows only, top right of the heading row. No "none" switch exists yet: hide in `99`, or via `data-splide-opts` `pagination:false` per stripe (preferred - options live in markup) |
| Arrow hover | scale bounce / no bounce | scale bounce (framework default) |

---

## 9. Back-office data

- [ ] every banner collection listed in section 7, with images
- [ ] every FAF repeater listed in section 7
- [ ] Delivery, Returns, Privacy, opening times, address, phone, email

---

## Open items with the client

- Delivery/returns copy conflicts: promo bar GBP 50, USP strip GBP 65 next day,
  T&Cs free over GBP 100; USP "90-day returns" vs T&Cs 14 days.
- VAT number: 751 7227 44 (T&Cs) vs 751 522 744 (email signature).
- Fonts: Grantha Sangam MN is not web-licensable as far as we know; mock-up
  is set in something else.
- Mock-up typos: "PRODUCR REVIEWS"; "Make Your Own Roads" vs tagline.
- "Jimmy Macs" reviews - who supplies the videos, and where do they play?
- Trustpilot account; Pinterest account.
- DNS login and Google Analytics access - promised by 2026-11-27.

---

## Build notes (2026-12-01)

What the build found that the interview did not settle, and where the build
departs from the brief or the mock-up:

- `--brand-focus` is black (see section 2) and `--global-buttonColor` is
  pinned to `--text-inverse`: with `--text-on-brand` black, the default would
  draw black text on black buttons.
- `--font-bold` points at the bold slot (Inter Tight Medium), not the kit's
  split default of body - the client spec is Medium uppercase for nav and
  buttons. `--font-heading` and `--font-display` are Bold.
- Fonts: Google serves Inter Tight as ONE variable file for every weight
  (same URL for 300/500), so static instances came from Fontsource
  (`@fontsource/inter-tight@5.3.0`, latin, woff2). No static Inter Tight ttf
  exists, so body/bold/display are woff2-only and the kit's placeholder ttfs
  were deleted rather than left as a wrong-face fallback. Accent has woff2
  (Fontsource) + static ttf (google/fonts).
- Masthead: `cl-search-exposed cl-nav-2row` site-wide via `--navModes`
  (first site on the new TopSubBanner mechanism, see CHANGELOG), 03's
  standard two-row grid
  (logo | search | icons, links below), `--nav2RowHeight: 144px` + a 99
  rule centring the links under row 1 (grid height set directly; 03 has
  no row gap), `--searchHeight: 40px`,
  `--logoWidth: 160px`, search at the 600px default. This DEPARTS from the
  mock-up's three rows: changed 2026-12-02 at Theo's request. 99 keeps one
  rule, `#search.srchCtr { width: min(var(--searchMaxWidth), 100%) }`,
  because 03 centres the search in its 1fr cell without giving it a width,
  so it would shrink-wrap. PPOW is the first cl-nav-2row site; that rule
  belongs in 03 when the next one appears.
- Two bars from one control: banner 3 entry 1 is lifted into a full-width
  red promo line in 99 (100vmax shadow + clip-path bleed); entries 2+ are
  the dark USP row via `--cta*` in 01.
- Sale stamp: `data-onsale` on the FAF slide (matched case-insensitively),
  starburst via clip-path, ink BLACK per Q8 (mock-up shows white).
- NOT BUILT: the product-card brand label (the FAF card has no brand
  field - MRGL found the same); the header search placeholder "Find your
  next..." (platform input attribute; `--copy-search` is the PLP facet label,
  left at "Search"); the Trustpilot bar; the mock-up's footer layout (tokens
  only - colours, black button, red social squares).
- Section headings (2026-12-02, Theo): Bold = TITLE field, Light =
  DESCRIPTION field, one line, "_" after whichever ends it. Replaces the
  earlier `<strong>`-in-title idea. Banner markup emits desc before title,
  so `order` flips them. Same rules in sections 2/4, 3 and 6.
- Post-build retunes (2026-12-02, Theo): promo line white bold on red
  (overrides Q8 for that line only); product tiles `mix-blend-mode:
  multiply` onto the grey; carousel arrows hidden when Splide disables
  both (too few slides; promoted straight into `05` for every carousel,
  see CHANGELOG); logo strip 3.5rem, perPage 6/4/2, greyscale +
  brightness/contrast lift + multiply to drop pale logo tiles.
- `panel-grid-carousel` reads `var(--cardHeight, <clamp>)` and lint FAILS
  while `--cardHeight` is declared nowhere, so every site using that stripe
  must set it. Set in 01 here. Kit follow-up: give the stripe a declared
  default.
- Section 5's loyalty title is spelled "Make Your Own Road" in the setup
  sheet (the mock-up's "Roads" taken as a typo against the tagline).
- Assets: logo trimmed to 800x324 PNG (transparent cutout, masks cleanly);
  favicons from the script "P" (a separate connected shape in the
  wordmark), black on opaque white, ico 16/32/48. Photos resized for upload
  plus a back-office setup sheet in the build machine's
  `Downloads\PPOW-backoffice-uploads\`.
