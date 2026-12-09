import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/site_data.dart';
import '../l10n/l10n_extension.dart';
import '../l10n/paths.dart';

class Footer extends StatelessComponent {
  const Footer({super.key});

  @override
  Component build(BuildContext context) {
    final s = context.strings;
    final locale = context.locale;
    final year = DateTime.now().year;
    final bookHref = AppPaths.bookMeeting(locale);
    final projectsHref = AppPaths.projects(locale);
    final contactHref = AppPaths.contact(locale);
    final homeHref = AppPaths.home(locale);

    return footer(
      id: 'book',
      classes: 'footer closing footer--dark',
      attributes: const {'aria-labelledby': 'close-h'},
      [
        div(classes: 'wrap', [
          div(classes: 'closing__cta close--photo', [
            div(classes: 'section-head section-head--split', [
              div([
                h2(id: 'close-h', [.text(s.closeTitle)]),
                p([.text(s.closeLead)]),
              ]),
              a(href: bookHref, classes: 'btn btn--primary btn--xl', [.text(s.heroPrimaryCta)]),
            ]),
            div(classes: 'close__media m-zoom', [
              img(
                src: '/assets/images/guards-portfolio-cover.png',
                alt: '',
                attributes: const {'loading': 'lazy', 'width': '1280', 'height': '720'},
              ),
            ]),
          ]),
          div(classes: 'closing__links', [
            div(classes: 'grid', [
              div(classes: 'span-6 stack-5', [
                a(href: homeHref, classes: 'nav__logo', [
                  span(classes: 'mark', attributes: const {'data-mark': 'ring', 'aria-hidden': 'true'}, []),
                  .text(siteName),
                ]),
                p(classes: 'footer__lede', [.text(s.footerLede)]),
              ]),
              div(classes: 'span-3 start-7 footer__col', [
                h4([.text(s.footerColWork)]),
                ul([
                  li([a(href: projectsHref, [.text(s.navProjects)])]),
                  li([a(href: '$homeHref#services-section', [.text(s.navServices)])]),
                  li([a(href: '$homeHref#about-section', [.text(s.navAbout)])]),
                ]),
              ]),
              div(classes: 'span-3 footer__col', [
                h4([.text(s.footerColConnect)]),
                ul([
                  li([a(href: bookHref, [.text(s.navBook)])]),
                  li([a(href: contactHref, [.text(s.navContact)])]),
                  for (final social in socials)
                    li([
                      a(
                        href: social.href,
                        attributes: const {'target': '_blank', 'rel': 'noopener noreferrer'},
                        [.text(social.label)],
                      ),
                    ]),
                ]),
              ]),
            ]),
            div(classes: 'footer__legal', [
              span([
                .text(s.footerCopyright(year: year)),
                a(
                  href: 'https://jaspr.site',
                  attributes: const {'target': '_blank', 'rel': 'noopener noreferrer'},
                  [.text('Jaspr')],
                ),
                .text(' & '),
                a(
                  href: 'https://dart.dev',
                  attributes: const {'target': '_blank', 'rel': 'noopener noreferrer'},
                  [.text('Dart')],
                ),
              ]),
            ]),
          ]),
        ]),
      ],
    );
  }
}
