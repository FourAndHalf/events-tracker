---
name: Paper & Ink
colors:
  surface: '#F4F4F1'
  surface-dim: '#DCDCDF'
  surface-bright: '#FFFFFF'
  surface-container-lowest: '#FFFFFF'
  surface-container-low: '#FFFFFF'
  surface-container: '#F2F1EE'
  surface-container-high: '#EAE9E5'
  surface-container-highest: '#E0E0E3'
  on-surface: '#151515'
  on-surface-variant: '#5C5C58'
  inverse-surface: '#151515'
  inverse-on-surface: '#F2F2F3'
  outline: '#A2A19C'
  outline-variant: '#E5E4E0'
  surface-tint: '#151515'
  primary: '#151515'
  on-primary: '#FFFFFF'
  primary-container: '#2E2E2C'
  on-primary-container: '#F2F2F3'
  inverse-primary: '#C8C8CC'
  secondary: '#5C5C58'
  on-secondary: '#FFFFFF'
  secondary-container: '#E4E4E7'
  on-secondary-container: '#2A2A2D'
  tertiary: '#7A6A47'
  on-tertiary: '#FFFFFF'
  tertiary-container: '#EDE6D6'
  on-tertiary-container: '#4A3F28'
  error: '#B33A35'
  on-error: '#FFFFFF'
  error-container: '#F9DEDC'
  on-error-container: '#5C1612'
  primary-fixed: '#E3E3E6'
  primary-fixed-dim: '#C8C8CC'
  on-primary-fixed: '#1C1C1E'
  on-primary-fixed-variant: '#46464A'
  secondary-fixed: '#E4E4E7'
  secondary-fixed-dim: '#C9C9CD'
  on-secondary-fixed: '#1C1C1E'
  on-secondary-fixed-variant: '#46464A'
  tertiary-fixed: '#EDE6D6'
  tertiary-fixed-dim: '#D6CBB2'
  on-tertiary-fixed: '#2B2415'
  on-tertiary-fixed-variant: '#5A4E33'
  background: '#F4F4F1'
  on-background: '#151515'
  surface-variant: '#E0E0E3'
  positive: '#23784A'
  positive-container: '#DDF0E4'
  negative: '#B33A35'
  negative-container: '#F9DEDC'
  warning: '#8A5A0F'
  warning-container: '#F6E7CC'
  info: '#3F5F80'
  info-container: '#DFE8F1'
typography:
  headline-xl:
    fontFamily: Geist
    fontSize: 30px
    fontWeight: '500'
    lineHeight: 38px
    letterSpacing: -0.03em
  headline-xl-mobile:
    fontFamily: Geist
    fontSize: 30px
    fontWeight: '600'
    lineHeight: 36px
    letterSpacing: -0.03em
  headline-lg:
    fontFamily: Geist
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 30px
    letterSpacing: -0.025em
  headline-md:
    fontFamily: Geist
    fontSize: 16px
    fontWeight: '600'
    lineHeight: 22px
    letterSpacing: -0.0125em
  body-lg:
    fontFamily: Geist
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
    letterSpacing: 0em
  body-md:
    fontFamily: Geist
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
    letterSpacing: 0em
  body-sm:
    fontFamily: Geist
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 16px
    letterSpacing: 0em
  metric-hero:
    fontFamily: JetBrains Mono
    fontSize: 34px
    fontWeight: '500'
    lineHeight: 40px
    letterSpacing: -0.045em
  metric-hero-mobile:
    fontFamily: JetBrains Mono
    fontSize: 32px
    fontWeight: '500'
    lineHeight: 38px
    letterSpacing: -0.045em
  metric-card:
    fontFamily: JetBrains Mono
    fontSize: 18px
    fontWeight: '500'
    lineHeight: 24px
    letterSpacing: -0.03em
  metric-table:
    fontFamily: JetBrains Mono
    fontSize: 13px
    fontWeight: '500'
    lineHeight: 18px
    letterSpacing: -0.01em
  metric-delta:
    fontFamily: JetBrains Mono
    fontSize: 10px
    fontWeight: '600'
    lineHeight: 12px
    letterSpacing: 0em
  ledger-mono:
    fontFamily: JetBrains Mono
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 18px
    letterSpacing: 0em
  label-uppercase:
    fontFamily: Geist
    fontSize: 10px
    fontWeight: '600'
    lineHeight: 12px
    letterSpacing: 0.09em
  label-regular:
    fontFamily: Geist
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0em
rounded:
  sm: 8px
  md: 14px
  lg: 20px
  xl: 28px
  full: 9999px
spacing:
  gutter: 0.75rem
  gutter-mobile: 0.625rem
  margin: 1.5rem
  margin-mobile: 1rem
  card-padding: 1.25rem
  card-padding-mobile: 1rem
  space-xs: 0.25rem
  space-sm: 0.5rem
  space-md: 1rem
  space-lg: 1.5rem
  space-xl: 2.5rem
---

## Brand & Style

The identity is private banking: a calm, light interface in warm paper and near-black ink, closer to a well-made physical object than a trading terminal. It is built for someone who keeps rigorous books but wants the daily experience to feel composed, not clinical.

Visual characteristics:
- **Tone:** Assured, precise, discreet. Numbers are stated plainly and never dramatised.
- **Aesthetic:** Quiet luxury: warm paper surfaces, generous whitespace, flat rounded modules on a hairline, a clean sans (Geist) for words and monospaced numerals that read like a carefully kept ledger.
- **Value delivery:** Hierarchy comes from tone, type scale and spacing rather than color. Color is reserved for meaning (gain, loss, warning) and always appears small: a delta, a badge, a dot. It is never used as a fill for large areas.
- **Avoid:** Neon or saturated gradients, glows, emoji, confetti and other gamification, heavy drop shadows, boxes nested inside boxes, dense uppercase labels, and decorative illustrations inside data areas.

## Colors

The palette is a warm paper scale with one near-black ink anchor and one restrained champagne accent.

- **Canvas (`#F4F4F1`):** The warm paper page behind all content.
- **Module surfaces (`#FFFFFF`, inset `#F2F1EE`):** Cards are white on the paper canvas, edged by a `#E5E4E0` hairline; `#F2F1EE` fills segmented tracks and inset controls.
- **Ink (`#151515`):** Headlines, balances and primary values.
- **Muted ink (`#5C5C58`):** Labels, captions, axis text and metadata. It meets 4.5:1 contrast on every module surface.
- **Ink anchor (`#151515`):** The single strong tone: primary button, selected chip, active chart bar, and dark callout pills (e.g. `+12%`). Use it sparingly, as it carries emphasis.
- **Champagne accent (`#7A6A47` text / `#EDE6D6` container):** Premium moments only, such as goal milestones, the emergency-fund-complete state and the month-closed seal. No more than one champagne element per screen.

### Semantic colors (meaning only)
| Role | Text / icon | Container | Use |
|---|---|---|---|
| Positive | `#23784A` | `#DDF0E4` | Gains, inflows, ✅ verified price, on-track goals |
| Negative | `#B33A35` | `#F9DEDC` | Losses, overspend, 🔴 failed download, destructive actions |
| Warning | `#8A5A0F` | `#F6E7CC` | 🟡 stale price, budget pace risk, card due soon |
| Info | `#3F5F80` | `#DFE8F1` | ✍️ manual price, neutral notices |

- Deltas always pair color with a glyph (`▲` / `▼`) so meaning never depends on color alone.
- Inflow and outflow amounts in lists stay in ink. Direction is shown by the sign and glyph, not by tinting the whole number.

### Dark theme
The same roles mapped to a near-black palette. Keep the same restraint; do not invert to pure black.

| Token | Dark value |
|---|---|
| background | `#09090A` |
| surface-container-low / container / high | `#141416` / `#1C1C1F` / `#202023` |
| on-surface / on-surface-variant | `#F2F2EF` / `#A6A6A2` |
| outline-variant | `#26262A` |
| primary / on-primary | `#F2F2EF` / `#141416` (the anchor inverts to light) |
| positive / negative / warning | `#5BBF86` / `#E5726B` / `#D9A54A` |
| tertiary (champagne) | `#CDBB92` |

## Typography

Two families with separate jobs: **Geist** for words (titles, body, labels, buttons) and **JetBrains Mono** for figures only (`metric-*`, `ledger-mono`: times, counts, pages, durations). Words read cleanly; numbers still line up like a ledger.

- **Hierarchy by size and weight only:** 600 for titles and headlines, 500 for labels and amounts, 400 for body text. Avoid 700+; elegance comes from size, spacing and tight negative tracking on large type (−0.03em on headlines, −0.045em on hero figures), not boldness.
- **Figures run wide:** mono metrics stay one step smaller than the sans scale. Large amounts must still fit a 360dp-wide phone (e.g. `₹1,23,45,678` in `metric-hero-mobile`).
- **Ledger views (`ledger-mono`):** journal entries (Dr/Cr postings), audit logs and hashes use the same family at 12px. They differ only in being placed in an inner panel.
- **Alignment:** mono figures are fixed-width; any number set in Geist (badges) turns on `tabular-nums`.
- **Android:** bundle Geist and JetBrains Mono (both OFL) as font assets with weights 400/500/600; don't rely on downloadable fonts for a finance app that must work offline.
- **Indian number formatting:** `₹1,23,456.78`; compact forms `₹12.4L` and `₹1.2Cr`. Render the paise portion one tone lighter (`on-surface-variant`) in hero metrics, e.g. `₹5,465`**`.00`**.
- **Casing:** Sentence case by default ("Monthly spending", "This month"). `label-uppercase` is reserved for table column headers and tiny status codes.

## Layout & Spacing

- **Grid:** A 4px / 8px scale.
- **Bento modules:** Content sits in rounded modules separated by gutters of 10–12px, so the canvas shows between them.
- **Phone (primary target):**
  - Single-column stack, 16px side margins, 16px card padding.
  - The KPI strip becomes a horizontally swipeable row of metric tiles.
  - Bottom navigation.
- **Tablet / foldable:**
  - Navigation rail on the left, styled as the 2-column tile grid in the reference: icon above label, selected tile in charcoal.
  - Two- or three-column bento.
  - 24px margins and 20px card padding.
- **Rhythm:** List rows are 56px; compact rows 48px; touch targets at least 44 × 44px.
- **Page header:** The date as a small muted line in `label-regular`, with the greeting below it in `headline-xl-mobile` ("Good morning"). Action pills and icon buttons are aligned right.

## Elevation & Depth

Depth is quiet: modules sit on a hairline with one wide, faint shadow; in dark mode the hairline alone.

- **Module (resting):** Surface `#FFFFFF`, 1px `#E5E4E0` hairline, and in light mode `0 1px 1px rgba(21,21,21,0.03), 0 12px 32px rgba(21,21,21,0.04)`. No shadow in dark mode.
- **One box deep:** never put a box inside a module. Separate a sub-section with a 1px `#ECEBE7` divider and spacing instead.
- **Raised controls** (icon buttons, pills): white `#FFFFFF` fill, 1px `#DADADD` border, shadow `0 1px 2px rgba(20,20,25,0.06)`.
- **Sheets & dialogs:** `surface-container-lowest` with shadow `0 24px 48px rgba(20,20,25,0.14)`. The scrim is `rgba(21,21,21,0.32)`.
- **Frosted glass:** Allowed only on the navigation rail/bar and on sheets: 90% canvas opacity with a 24px background blur. On Android below API 31 (no `RenderEffect`), fall back to a solid surface. Never put glass behind data.
- **Motion:** 200–250ms standard easing for state changes. Numbers update in place without count-up animations.

## Shapes

Generous, consistent rounding:

| Element | Radius |
|---|---|
| Large modules, hero card, sheets | `xl` (28px) |
| Standard cards and nested panels | `lg` (20px) |
| Inputs, list groups, chart tooltips | `md` (14px) |
| Small chips and badges | `sm` (8px) |
| Buttons, segmented controls, delta and callout pills, avatar, icon buttons | `full` |

- Nested elements use a smaller radius than their parent: outer radius minus padding, never larger.

## Components

### Buttons
- **Primary:** Ink `#151515` pill, flat (no glow), white weight-500 text, 48px height. Pressed state: `#2E2E2C`.
- **Secondary:** White pill, 1px `#DADADD` border, ink text. Pressed state: `#F1F1F3`.
- **Icon button:** 44px white circle, 1px `#DADADD` border, 20px outline icon in ink. Used for notifications, chat/insights and expand (`↗`).
- **Destructive / irreversible** (e.g. *Close month*): White pill with a 1px `#B33A35` border and red text. The action requires a typed confirmation, and is never one tap.

### KPI strip
- A row of 3–4 metrics in one module, separated by 1px `#DADADD` vertical dividers.
- Each metric shows:
  - a label (`body-sm`, muted)
  - the value (`metric-card`)
  - a delta pill (`▲ 6.3%` in positive or negative, `metric-delta`)
  - a 1.25px charcoal sparkline aligned right
- In this app: **Safe to spend · Net worth · Runway (cash) · Spent this month.**

### Cards & modules
- Title in `headline-md` with an optional muted subtitle ("This month").
- Top-right holds either a secondary "View all" pill or a `↗` icon button.
- Content follows below with `space-md` separation.
- The hero module (the card carousel in the reference) becomes the **Leeway card** in this app: safe-to-spend as `metric-hero`, a daily-allowance line, days to payday, and a soft pearl gradient (`#F6F4EF → #E9E6DE`) as the one decorative surface on the screen.

### Account card stack (Samsung Wallet style)
- A deck of physical-looking account cards (savings, credit card, cash, FD ladder, investments). The front card is full width at 200px tall with an `xl` radius.
- **Cards behind it:** each sits 14px higher and 6% smaller, with only the top edge visible. At most two show; the rest are hidden.
- **Swipe:** left brings the next card forward; right brings the previous one back. Tapping a peeking card brings it forward. Arrow keys work too.
- **Drag feel:** the front card follows your finger with a slight rotation (`dx / 22` degrees). Past a 70px threshold it flies out and tucks to the back of the deck (450ms ease-out).
- **Indicator:** a dots row (the active dot stretches into an 18px charcoal pill) and a `1 / 5` counter in the section header.
- **Card finishes**, one per account type and never saturated:
  - Pearl `#F8F7F3 → #E7E4DC`: savings
  - Graphite `#36363A → #1E1E20` with white text: credit cards
  - Silver `#EEEEF1 → #D6D6DB`: cash
  - Champagne `#F1EBDD → #D9CCAE`: FDs and the emergency fund
  - Smoke `#E2E2E6 → #C4C4CA`: investments
- **Card content:** type and name at the top, the headline amount (`metric-card` at 22px) in the middle, and the masked number with one status fact at the bottom (e.g. "Due 28 Oct").
- **Context panel:** directly below the stack. It switches with the front card and shows that account's key facts, a mini visual (utilisation gauge for cards, maturity list for FDs) and one action pill.

### Navigation list rows (settings, quick actions)
- 56px row with a 36px circular icon chip (white fill, 1px border), a `body-md` label, and an optional trailing value or chevron.
- Rows are separated by 1px `#E0E0E3` dividers inset from the left by the icon width.

### Transaction rows
- **Height:** 56px.
- **Left:** a 36px category chip, then the payee in weight-500 ink over the category · account · time in `body-sm` muted.
- **Right:** the amount in `metric-table` tabular. Outflows are prefixed `−`, inflows `+` with a positive-colored `▲`.
- **Status:** shown as a small badge (Draft, Reconciled 🔒, Prior-period) under the amount. Locked entries show a 12px lock glyph.

### Badges & status pills
- Height 24px, `full` radius, Geist 12px weight 600 with tabular figures, container color plus text color from the semantic table.
- The price statuses (Verified, Manual, Mismatch, Stale, Failed, Suspicious) always use the same color and glyph across the app.
- Dark callout pills (`#2A2A2D` fill, white `metric-delta` text) mark chart highlights such as `+12%` and `84%`.

### Segmented controls & period pickers
- **Segmented:** a pill container (`#F2F1EE`). The selected segment is a white pill with a soft shadow and ink text; unselected segments are muted text.
- **Period dropdown:** a white pill reading "This month ▾".

### Form inputs
- 52px height, white fill, 1px `#DADADD` border, `md` radius.
- The label sits above the field in `label-regular` muted.
- Focus: a 1.5px charcoal border, no glow.
- Amount entry uses `metric-hero-mobile` and a calculator keypad sheet.

### Data visualization
- **Bar charts:** dense, thin vertical bars (2–3px wide, 2px gaps) in `#C9C9CD`. The current or selected period is charcoal `#2A2A2D`. A dark callout pill floats above the highlighted bar. No gridlines; just a muted axis row of month labels with the active one in ink.
- **Dot-matrix columns** (as in "Card usage"): stacked 3px dots for usage or progress-to-limit visuals. Filled dots are charcoal, empty ones `#D4D4D8`. Used for budget usage and the impact prompt's leeway-before/after.
- **Category distribution:** one horizontal stacked bar using tone steps (hatched light gray → mid gray → charcoal), with category labels and amounts above. A pinned callout pill marks the largest share.
- **Gauge:** a 270° arc, 10px stroke, track `#DADADD`, fill charcoal, with the value centered and a muted caption. Used for **budget used**, **leeway used** and **card utilisation**.
- **Sparklines:** 1.25px charcoal stroke, no fill, no axes.
- **Line charts** (net worth, goal projection): 1.5px charcoal line with an optional 8% charcoal area fill fading to transparent. Projections are dashed. The "markets fall 30%" scenario is a dashed muted line.
- **Semantic color in charts** is limited to deltas, the over-budget part of a bar (negative), and the goal-reached marker (champagne).

### Navigation
- **Phone:** a quiet bottom bar on the canvas (frosted) with a top hairline `#E5E4E0`. The active item sits on a soft `#E8E7E3` pill with ink icon and a weight-600 label; inactive items are muted. The Quick Add button is a 56px charcoal circle with a white `+`, floating bottom-right just above the bar.
- **Tablet:** the tile-grid rail from the reference. Each tile is about 96px square with an `lg` radius and white fill; the selected tile is charcoal with white content. Secondary actions are listed below as navigation list rows.

## Application notes (Money Matters)

- **Accountant mode:** journal views use `ledger-mono` in an inner panel. Debit and credit columns are right-aligned and tabular, with a positive "✓ Balanced" badge in the footer.
- **Closed months:** shown with a champagne seal badge ("Closed · Sep 2026") and a lock glyph. Editing affordances are hidden, not merely disabled.
- **Impact prompt:** a bottom sheet (`xl` radius) with dot-matrix columns for leeway before and after, a large daily-allowance figure, and three stacked full-width buttons: Confirm with reason (primary), Save as draft (secondary), Cancel (text).
- **Price status bar:** a full-width inner panel at the top of the Prices screen with one row per source (NSE, AMFI). Each row shows a semantic badge, the last success time and the failure reason in plain words, with Retry and Change URL as secondary pills.
