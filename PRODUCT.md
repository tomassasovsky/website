# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Prospective clients and collaborators evaluating Tomás Sasovsky for Flutter/Dart (and related) product engineering work—often founders, product leads, or hiring managers deciding whether to start a conversation or book a meeting.

Secondary: peers and open-source contributors browsing shipped work and recommendations.

## Product Purpose

Personal portfolio that establishes credibility, showcases selected projects and client trust, and converts interest into contact or a booked intro meeting. Success is a clear path from first impression → proof of craft → conversation.

## Positioning

Opinionated personal portfolio for a Flutter/Dart specialist: bilingual (EN/ES), SSR Jaspr site with real booking (Google Calendar) and contact (Gmail), not a generic template dump of every project.

## Operating Context

Visited on desktop and mobile browsers. Primary flows: home narrative → projects → contact or book meeting; optional testimonial submission. Theme preference (light/dark) and locale (en/es) persist across pages.

## Capabilities and Constraints

- Routes under `/en` and `/es` with slang i18n
- Home, projects (filterable), contact form, meeting booking, new-testimonial
- Styling in plain CSS (`web/styles.css`); self-hosted Big Shoulders Display, Source Serif 4, Atkinson Hyperlegible
- Deployed as Docker/scratch AOT binary; assets versioned for cache busting
- Google APIs optional locally; booking UI still works without credentials

## Brand Commitments

- Name: Tomás Sasovsky
- Avatar: `web/assets/images/profile.png`
- Socials: GitHub, LinkedIn (see `lib/data/site_data.dart`)
- Voice: professional, direct, practitioner—not agency marketing speak
- Visual world: cyanotype drafting folio—work plates lead; name as title-block; cool blueprint atmosphere with copper interactive accent
- Themes: light (daylight proof desk) and dark (evening print room) both required

## Evidence on Hand

- Real project catalog and client logos under `web/assets/images/`
- Testimonials with recommender roles in localization ARBs
- About copy and services in `lib/l10n/arb/{en,es}.arb`
- Do not fabricate clients, metrics, awards, or testimonials

## Product Principles

1. Proof before persuasion—work and recommendations carry the argument.
2. Short path to talk—contact and booking stay obvious from every key surface.
3. Bilingual by default—EN and ES stay first-class, not afterthoughts.
4. Craft with atmosphere—typography, grid, and real project imagery do the brand work.
5. Honest availability—booking and forms fail gracefully when services are offline.

## Accessibility & Inclusion

Target WCAG AA where practical: keyboard focus, theme contrast, reduced-motion respect with meaningful still alternatives (not a global animation nuke alone), labeled forms, skip link. Bilingual content must remain equivalent in structure.
