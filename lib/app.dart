import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'components/footer.dart';
import 'components/nav_bar.dart';
import 'l10n/generated/strings.g.dart';
import 'l10n/locale_codec.dart';
import 'l10n/locale_scope.dart';
import 'pages/book_meeting_page.dart';
import 'pages/contact_page.dart';
import 'pages/home_page.dart';
import 'pages/new_testimonial_page.dart';
import 'pages/projects_page.dart';

String? _ensureLocalePrefix(BuildContext context, RouteState state) {
  final uri = Uri.parse(state.location);
  final path = uri.path.isEmpty ? '/' : uri.path;

  final segments = path.split('/').where((segment) => segment.isNotEmpty).toList();

  if (segments.isEmpty) {
    return '/en';
  }

  if (localeFromPathSegment(segments.first) == null) {
    return '/en/${segments.join('/')}';
  }

  return null;
}

String _normalizePath(String location) {
  final uri = Uri.parse(location);
  var path = uri.path.isEmpty ? '/' : uri.path;

  if (path.length > 1 && path.endsWith('/')) {
    path = path.substring(0, path.length - 1);
  }

  return path;
}

String _canonicalPath(String location) {
  final path = _normalizePath(location);
  final segments = path.split('/').where((segment) => segment.isNotEmpty).toList();

  if (segments.isEmpty) {
    return '/en';
  }

  if (localeFromPathSegment(segments.first) == null) {
    return '/en$path';
  }

  return path;
}

String _withLocalePrefix(String path, AppLocale locale) {
  final segments = path.split('/').where((segment) => segment.isNotEmpty).toList();

  if (segments.isEmpty) {
    return '/${locale.languageCode}';
  }

  if (localeFromPathSegment(segments.first) == null) {
    segments.insert(0, locale.languageCode);
  } else {
    segments[0] = locale.languageCode;
  }

  return '/${segments.join('/')}';
}

bool _isIndexablePath(String path) {
  return !path.endsWith('/new-testimonial');
}

class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return Router(
      redirect: _ensureLocalePrefix,
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            final langCode = state.params['lang'];
            final locale = localeFromPathSegment(langCode) ?? AppLocale.en;
            final strings = locale.buildSync();
            final canonicalPath = _canonicalPath(state.location);
            final alternatePaths = AppLocale.values
                .map((target) => _withLocalePrefix(canonicalPath, target))
                .toList(growable: false);
            final robotsContent = _isIndexablePath(canonicalPath)
                ? 'index, follow, noai, noimageai'
                : 'noindex, nofollow, noai, noimageai';

            return .fragment([
              Document.html(
                attributes: {
                  'lang': locale.languageCode,
                  'data-type': 'service',
                  'data-radius': 'soft',
                  'data-buttons': 'block',
                  'data-motion': '',
                },
              ),
              Document.head(
                children: [
                  meta(name: 'page-type', content: 'service'),
                  meta(name: 'site-kind', content: 'other'),
                  meta(name: 'theme-color', content: '#f7f9f8'),
                  // Inline script: theme + hero entrance / moments safety marks before paint
                  script(
                    content:
                        "(function(){var t='light';try{if(localStorage.getItem('theme')==='dark')t='dark';}catch(e){}document.documentElement.setAttribute('data-theme',t);document.documentElement.classList.add('m-enter','mo-js');setTimeout(function(){document.documentElement.classList.add('m-enter-done');},700);setTimeout(function(){document.documentElement.classList.add('mo-safe');},2500);})();",
                  ),
                  link(rel: 'icon', type: 'image/svg+xml', href: '/favicon.svg'),
                  link(
                    rel: 'icon',
                    href: '/favicon.ico',
                    attributes: const {'sizes': 'any'},
                  ),
                  link(rel: 'canonical', href: canonicalPath),
                  for (final path in alternatePaths)
                    link(
                      rel: 'alternate',
                      href: path,
                      attributes: {'hreflang': Uri.parse(path).pathSegments.first},
                    ),
                  link(
                    rel: 'alternate',
                    href: _withLocalePrefix(canonicalPath, AppLocale.en),
                    attributes: const {'hreflang': 'x-default'},
                  ),
                  meta(name: 'robots', content: robotsContent),
                  link(rel: 'stylesheet', href: '/assets/taste/system.css'),
                  link(rel: 'stylesheet', href: '/assets/taste/layout.css'),
                  link(rel: 'stylesheet', href: '/assets/taste/motion/motion.css'),
                  link(rel: 'stylesheet', href: '/styles.css?v=13'),
                  link(
                    rel: 'modulepreload',
                    href: '/assets/taste/moments/moments.js',
                  ),
                  link(
                    rel: 'modulepreload',
                    href: '/assets/taste/moments/lib.js',
                  ),
                  script(src: '/theme.js?v=3', defer: true),
                  script(
                    src: '/assets/taste/motion/motion.js',
                    attributes: const {'type': 'module'},
                  ),
                  script(
                    src: '/assets/taste/moments/moments.js',
                    attributes: const {'type': 'module'},
                  ),
                  script(
                    src: 'https://stats.aquiles.dev/js/pa-72E8qMm_ZzdUZJw4uBtzt.js',
                    async: true,
                  ),
                  script(
                    content:
                        'window.plausible=window.plausible||function(){(plausible.q=plausible.q||[]).push(arguments)},plausible.init=plausible.init||function(i){plausible.o=i||{}};plausible.init()',
                  ),
                ],
              ),
              LocaleScope(
                locale: locale,
                strings: strings,
                child: .fragment([
                  const NavBar(),
                  main_(id: 'top', attributes: const {'tabindex': '-1'}, [child]),
                  const Footer(),
                ]),
              ),
            ]);
          },
          routes: [
            Route(
              path: '/:lang',
              builder: (context, state) => const HomePage(),
              routes: [
                Route(
                  path: 'projects',
                  builder: (context, state) => const ProjectsPage(),
                ),
                Route(
                  path: 'contact',
                  builder: (context, state) => const ContactPage(),
                ),
                Route(
                  path: 'book-meeting',
                  builder: (context, state) => const BookMeetingPage(),
                ),
                Route(
                  path: 'new-testimonial',
                  builder: (context, state) => const NewTestimonialPage(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
