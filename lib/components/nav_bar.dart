import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../data/site_data.dart';
import '../l10n/generated/strings.g.dart';
import '../l10n/locale_scope.dart';
import '../l10n/paths.dart';

class NavBar extends StatelessComponent {
  const NavBar({super.key});

  @override
  Component build(BuildContext context) {
    final l10n = LocaleScope.of(context);
    final path = _normalizedPath(RouteState.of(context).location);
    final locale = l10n.locale;
    final s = l10n.strings;
    final home = AppPaths.home(locale);
    final projects = AppPaths.projects(locale);
    final contact = AppPaths.contact(locale);
    final book = AppPaths.bookMeeting(locale);
    final isHome = path == home || path == '$home/';

    return header(classes: 'nav', [
      div(classes: 'wrap nav__bar', [
        a(
          href: '#top',
          classes: 'skip-link',
          [.text(s.skipToContent)],
        ),
        Link(
          to: home,
          classes: 'nav__logo',
          children: [
            span(classes: 'mark', attributes: const {'data-mark': 'ring', 'aria-hidden': 'true'}, []),
            .text(siteName),
          ],
        ),
        nav(classes: 'nav__links', attributes: const {'aria-label': 'Main'}, [
          div(classes: 'nav__item', [
            a(href: isHome ? '#selected-work' : projects, classes: 'nav__link', [
              .text(s.navWork),
              RawText(
                '<svg class="chev" viewBox="0 0 12 12" aria-hidden="true"><path d="M3 4.5l3 3 3-3" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/></svg>',
              ),
            ]),
            div(classes: 'nav__menu', [
              div(classes: 'wrap grid', [
                div(classes: 'menu-col span-3', [
                  p(classes: 't-label', [.text(s.navWork)]),
                  a(href: isHome ? '#selected-work' : projects, [
                    .text(s.selectedWork),
                    span([.text(s.heroSecondaryCta)]),
                  ]),
                  a(href: projects, [
                    .text(s.navProjects),
                    span([.text(s.viewAllProjects)]),
                  ]),
                ]),
                div(classes: 'menu-col span-3', [
                  p(classes: 't-label', [.text(s.navServices)]),
                  a(href: isHome ? '#services-section' : '$home#services-section', [
                    .text(s.sectionWhatIDo),
                    span([.text(s.sectionServices)]),
                  ]),
                  a(href: isHome ? '#about-section' : '$home#about-section', [
                    .text(s.navAbout),
                    span([.text(s.sectionWhoIAm)]),
                  ]),
                ]),
                div(classes: 'menu-col span-3', [
                  p(classes: 't-label', [.text(s.navContact)]),
                  a(href: contact, [
                    .text(s.navContact),
                    span([.text(s.contactBookLine1)]),
                  ]),
                  a(href: book, [
                    .text(s.navBook),
                    span([.text(s.contactBookTitle)]),
                  ]),
                ]),
                a(href: projects, classes: 'menu-card span-3', [
                  img(
                    src: '/assets/images/genomii-portfolio-cover.png',
                    alt: '',
                    attributes: const {'loading': 'lazy'},
                  ),
                  span([.text(s.selectedWork)]),
                ]),
              ]),
            ]),
          ]),
          div(classes: 'nav__item', [
            Link(
              to: projects,
              classes: 'nav__link${_pathMatches(path, projects) ? ' is-active' : ''}',
              children: [.text(s.navProjects)],
              attributes: _pathMatches(path, projects) ? const {'aria-current': 'page'} : const {},
            ),
          ]),
          div(classes: 'nav__item', [
            Link(
              to: contact,
              classes: 'nav__link${_pathMatches(path, contact) ? ' is-active' : ''}',
              children: [.text(s.navContact)],
              attributes: _pathMatches(path, contact) ? const {'aria-current': 'page'} : const {},
            ),
          ]),
        ]),
        div(classes: 'nav__actions', [
          button(
            classes: 'theme-toggle',
            attributes: {
              'onclick': 'window.toggleTheme(this)',
              'title': s.themeToggle,
              'aria-label': s.themeToggle,
              'type': 'button',
            },
            [
              span(classes: 'theme-toggle__icon', attributes: const {'aria-hidden': 'true'}, []),
            ],
          ),
          div(
            classes: 'navbar__lang',
            attributes: {'title': s.langSwitchLabel},
            [
              _LangLink(
                label: s.langSwitchEnglish,
                targetLocale: AppLocale.en,
                currentLocale: locale,
                location: RouteState.of(context).location,
              ),
              .text(' · '),
              _LangLink(
                label: s.langSwitchSpanish,
                targetLocale: AppLocale.es,
                currentLocale: locale,
                location: RouteState.of(context).location,
              ),
            ],
          ),
          Link(
            to: book,
            classes: 'btn btn--primary',
            children: [.text(s.navBook)],
          ),
        ]),
        button(
          classes: 'nav__toggle',
          attributes: {
            'type': 'button',
            'aria-expanded': 'false',
            'aria-label': s.menuLabel,
            'onclick':
                "var n=this.closest('.nav');var o=n.classList.toggle('is-open');this.setAttribute('aria-expanded',o?'true':'false');",
          },
          [
            RawText(
              '<svg width="18" height="18" viewBox="0 0 18 18" aria-hidden="true"><path d="M2 5h14M2 13h14" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"/></svg>',
            ),
          ],
        ),
      ]),
      div(classes: 'nav__mobile', [
        a(href: isHome ? '#selected-work' : projects, classes: 'nav__mobile-link', [.text(s.navWork)]),
        Link(to: projects, classes: 'nav__mobile-link', children: [.text(s.navProjects)]),
        a(href: isHome ? '#services-section' : '$home#services-section', classes: 'nav__mobile-link', [
          .text(s.navServices),
        ]),
        Link(to: contact, classes: 'nav__mobile-link', children: [.text(s.navContact)]),
        Link(to: book, classes: 'btn btn--primary', children: [.text(s.navBook)]),
      ]),
    ]);
  }

  static String _normalizedPath(String location) {
    final p = Uri.parse(location).path;
    if (p.length > 1 && p.endsWith('/')) {
      return p.substring(0, p.length - 1);
    }
    return p.isEmpty ? '/' : p;
  }

  static bool _pathMatches(String current, String href) {
    final h = _normalizedPath(href);
    return current == h;
  }
}

class _LangLink extends StatelessComponent {
  const _LangLink({
    required this.label,
    required this.targetLocale,
    required this.currentLocale,
    required this.location,
  });

  final String label;
  final AppLocale targetLocale;
  final AppLocale currentLocale;
  final String location;

  @override
  Component build(BuildContext context) {
    final to = AppPaths.switchLocale(location, targetLocale);
    final active = targetLocale == currentLocale;
    return Link(
      to: to,
      classes: 'navbar__lang-link${active ? ' active' : ''}',
      children: [.text(label)],
    );
  }
}
