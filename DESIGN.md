---
name: Tomás Sasovsky Portfolio
description: Cyanotype drafting folio for a Flutter/Dart engineer’s work
colors:
  blueprint-paper: "#e4ecf4"
  blueprint-deep: "#d5e2ef"
  indigo-ink: "#10233a"
  cyan-rule: "#1a7aa8"
  cyan-accent-dark: "#5eb8e8"
  copper-heat: "#8f451c"
  copper-heat-dark: "#d4a06a"
  print-room: "#0a1524"
  surface-light: "#eef3f8"
  surface-dark: "#122033"
  text-secondary-light: "#35506b"
  text-secondary-dark: "#b4c7db"
typography:
  display:
    fontFamily: "Big Shoulders Display, Arial Narrow, sans-serif"
    fontSize: "clamp(3.4rem, 8vw, 6rem)"
    fontWeight: 700
    lineHeight: 0.92
    letterSpacing: "-0.03em"
  headline:
    fontFamily: "Source Serif 4, Georgia, serif"
    fontSize: "clamp(2rem, 3.6vw, 3rem)"
    fontWeight: 400
    lineHeight: 1.15
    letterSpacing: "-0.02em"
  title:
    fontFamily: "Source Serif 4, Georgia, serif"
    fontSize: "1.0625rem"
    fontWeight: 700
    lineHeight: 1.3
  body:
    fontFamily: "Atkinson Hyperlegible, system-ui, sans-serif"
    fontSize: "16px"
    fontWeight: 400
    lineHeight: 1.65
  label:
    fontFamily: "Atkinson Hyperlegible, system-ui, sans-serif"
    fontSize: "0.8125rem"
    fontWeight: 700
    lineHeight: 1.4
rounded:
  sm: "2px"
  md: "4px"
  lg: "6px"
  xl: "8px"
spacing:
  sm: "8px"
  md: "16px"
  lg: "28px"
  xl: "40px"
  section: "4.5rem"
components:
  button-primary:
    backgroundColor: "{colors.copper-heat}"
    textColor: "#fff8f0"
    rounded: "{rounded.sm}"
    padding: "0.65rem 1.2rem"
    height: "46px"
  button-primary-hover:
    backgroundColor: "#a35228"
    textColor: "#fff8f0"
  button-ghost:
    backgroundColor: "transparent"
    textColor: "{colors.indigo-ink}"
    rounded: "{rounded.sm}"
    padding: "0.65rem 1.2rem"
    height: "46px"
  work-plate:
    backgroundColor: "{colors.surface-light}"
    textColor: "{colors.indigo-ink}"
    rounded: "{rounded.md}"
    padding: "0"
---

# Design System: Tomás Sasovsky Portfolio

## Overview

**Creative North Star: "Cyanotype Drafting Folio"**

The site reads like a drafting table covered in blueprint paper: cool grid lines, indigo ink, and copper for interactive heat. Shipped project imagery is the plate; Tomás’s name is the title block. Quiet gray SaaS portfolios, eyebrow kickers, and first-viewport metric strips are out of world.

Density stays editorial rather than dashboard-like: one job per section, generous separation above headings, modular two-column splits for about/services/clients. Light mode is a daylight proof desk; dark mode is an evening print room with luminous cyan rules.

**Key Characteristics:**
- Work imagery leads from the first viewport
- Title-block display type for the name; serif for section titles
- Blueprint grid atmosphere on page ground
- Copper reserved for primary actions
- Dark/light themes both first-class

## Colors

Committed cyanotype strategy: cool blues own large fields; copper is the interactive accent.

### Primary
- **Cyan Rule** (#1a7aa8 light / #5eb8e8 dark): structural accent, active nav underline, focus rings, stat numerals, links.
- **Indigo Ink** (#10233a): primary text on light paper.

### Secondary
- **Copper Heat** (#a85a2a light / #d4a06a dark): primary buttons and scarce warm signals (availability, badges).

### Neutral
- **Blueprint Paper** (#e4ecf4 / #d5e2ef): page ground and deep wash.
- **Print Room** (#0a1524 / #122033): dark ground and surfaces.
- **Slate Secondary** (#35506b / #b4c7db): supporting copy.
- **Rule Borders** (#a8bdd0 / #2a425c): dividers and plate edges.

### Named Rules
**The Copper Budget.** Copper is for actions and rare status, not decoration across the page.
**The Plate Rule.** Project covers carry the visual weight; chrome stays subordinate.

## Typography

**Display Font:** Big Shoulders Display (condensed title-block caps)
**Body Font:** Atkinson Hyperlegible
**Headline Font:** Source Serif 4

**Character:** Architectural title block meets readable practitioner prose—technical without mono costume.

### Hierarchy
- **Display** (700, clamp ~3.4–6rem, 0.92): brand name in the hero title block; uppercase.
- **Headline** (400, clamp ~2–3rem): section titles.
- **Title** (700 serif, ~1.06–1.2rem): work plate and service titles.
- **Body** (400, 16px, ~1.65–1.85, ≤68–75ch): about, testimonials, forms.
- **Label** (700, ~0.75–0.875rem): nav, meta, tech lines.

### Named Rules
**The Title Block Rule.** The name outranks every other text mark in the first viewport; no eyebrow above it.

## Layout

Container max-width 1160px with 40px gutters (20px on small screens). Home hero is full-bleed outside the content column; remaining sections use a 240px / 1fr split on desktop that stacks on mobile. Modular grid texture (28px) sits on the page background. Selected work and projects use a two-column plate grid collapsing to one column under 700px. Spacing: tighter groups inside plates, ~4.5rem between sections, more space above headings than below.

## Elevation & Depth

Hybrid: tonal surfaces plus soft offset shadows on plates and the hero title block. Hero depth comes from the photo plane, cyan grid overlay, and indigo veil—not glassmorphism.

### Shadow Vocabulary
- **Plate** (`0 10px 28px rgb(16 35 58 / 10%)` light / darker equivalent): resting work plates and title block.
- **Plate Hover** (`0 16px 36px …`): lifted plates and primary button hover.

## Shapes

Tight radii (2–8px) keep plates feeling like cut proofs, not soft SaaS cards. Circular controls only for theme toggle and carousel arrows. Borders are full 1px rules in cyan-tinted neutrals—no one-sided accent bars.

## Components

### Buttons
Primary fills copper with dark ink text; ghost uses a full border. Hero ghost inverts to light ink on the photo plane. Hover lifts slightly and strengthens border/shadow; reduced-motion drops the lift and uses outline emphasis instead.

### Work plates
Bordered surface with cover image, serif title, muted tech line. Hover: border toward accent, soft lift, subtle image scale. Meaningful `alt` text uses the project title.

### Navigation
Sticky translucent blueprint bar with Big Shoulders monogram, bold Atkinson links, and cyan underline for the active route.

### Forms & booking
Inputs sit on surface with mid border; focus uses cyan ring. Booking calendar/slot motion keeps its own easing; reduced-motion disables those transitions and shimmer without a global `animation-duration: 0.01ms !important` nuke.

## Do's and Don'ts

### Do
- Lead with real project covers and the name as title block
- Keep dark and light themes token-synced
- Prefer serif for section/work titles and display for the brand name
- Respect reduced motion with still-readable emphasis states

### Don't
- Add eyebrow/kicker labels above headings
- Put metric strips or stack-tag clusters in the first viewport
- Reintroduce Inter / DM Sans / Instrument Serif as display voices
- Invent clients, metrics, or testimonials
- Flatten the page to a single solid background with no grid/photo atmosphere
