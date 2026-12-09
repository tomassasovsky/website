import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/clients_data.dart';
import '../data/portfolio_content.dart';
import '../data/site_data.dart';
import '../l10n/l10n_extension.dart';
import '../l10n/paths.dart';
import '../models/models.dart';

/// Home redesigned with taste-skill service plan:
/// hero=split · palette=teal-on-paper · type=schibsted · moments=photo-chapters,word-highlight
/// nav=nav-mega · footer=footer-dark · close=close-photo · rhythm=space · buttons=block · mark=ring
class HomePage extends StatelessComponent {
  const HomePage({super.key});

  @override
  Component build(BuildContext context) {
    final s = context.strings;
    final locale = context.locale;
    final projects = loadProjects(s);
    final aboutParagraphs = loadAboutText(s);
    final services = loadServices(s);
    final testimonials = loadTestimonials(s);
    final bookHref = AppPaths.bookMeeting(locale);
    final projectsHref = AppPaths.projects(locale);

    return .fragment([
      Document.head(title: s.metaTitleHome),
      _Hero(
        brand: siteName,
        headline: s.heroHeadline,
        lead: s.heroIntro,
        badge: s.heroBadge,
        primaryCta: s.heroPrimaryCta,
        secondaryCta: s.heroSecondaryCta,
        bookHref: bookHref,
        projectsHref: projectsHref,
        floatLabel: s.heroFloatLabel,
        floatValue: s.heroFloatValue,
        floatDetail: s.heroFloatDetail,
      ),
      _SelectedWork(
        title: s.selectedWork,
        viewAll: s.viewAllProjects,
        // Unique covers: El Dorado + SportsVisio App
        projects: [projects[0], projects[1]],
        projectsHref: projectsHref,
      ),
      _PhotoChapters(
        title: s.chaptersTitle,
        lead: s.chaptersLead,
        chapters: [
          (
            title: s.chapter0Title,
            body: s.chapter0Body,
            // SportsVisio Manager — not used in selected work
            image: projects[2].image!,
            alt: s.chapter0Title,
          ),
          (
            title: s.chapter1Title,
            body: s.chapter1Body,
            image: projects[4].image!,
            alt: s.chapter1Title,
          ),
          (
            title: s.chapter2Title,
            body: s.chapter2Body,
            image: projects[5].image!,
            alt: s.chapter2Title,
          ),
        ],
      ),
      _AboutSection(
        sectionAbout: s.sectionAbout,
        sectionWhoIAm: s.sectionWhoIAm,
        sectionAboutSubtitle: s.sectionAboutSubtitle,
        paragraphs: aboutParagraphs,
        statYearsExperience: s.statYearsExperience,
        statProjectsShipped: s.statProjectsShipped,
        statContinentsServed: s.statContinentsServed,
        // Genjo cover — unique vs hero profile / selected / chapters / close
        photoSrc: projects[6].image!,
        photoAlt: projects[6].title,
      ),
      _ServicesSection(
        sectionServices: s.sectionServices,
        sectionWhatIDo: s.sectionWhatIDo,
        services: services,
        visualSrc: projects[7].image!,
        visualAlt: projects[7].title,
      ),
      _ProofSection(
        clientsTitle: s.sectionTrustedBy,
        quotesTitle: s.sectionWhatPeopleSay,
        testimonials: testimonials,
      ),
      _WordHighlight(text: s.statementText),
    ]);
  }
}

class _Hero extends StatelessComponent {
  const _Hero({
    required this.brand,
    required this.headline,
    required this.lead,
    required this.badge,
    required this.primaryCta,
    required this.secondaryCta,
    required this.bookHref,
    required this.projectsHref,
    required this.floatLabel,
    required this.floatValue,
    required this.floatDetail,
  });

  final String brand;
  final String headline;
  final String lead;
  final String badge;
  final String primaryCta;
  final String secondaryCta;
  final String bookHref;
  final String projectsHref;
  final String floatLabel;
  final String floatValue;
  final String floatDetail;

  @override
  Component build(BuildContext context) {
    return section(
      classes: 'hero hero--split',
      attributes: const {'data-enter': '', 'aria-labelledby': 'hero-h'},
      [
        div(classes: 'wrap', [
          div(classes: 'hero-text grid hero__grid', [
            div(classes: 'hero__text span-5', [
              p(classes: 'hero__brand', [.text(brand)]),
              p(classes: 'hero__kicker', [
                span(classes: 'dot', attributes: const {'aria-hidden': 'true'}, []),
                .text(badge),
              ]),
              h1(id: 'hero-h', [.text(headline)]),
              p(classes: 'hero__lead', [.text(lead)]),
              div(classes: 'btn-row', [
                a(href: bookHref, classes: 'btn btn--primary', [.text(primaryCta)]),
                a(href: projectsHref, classes: 'btn btn--secondary', [.text(secondaryCta)]),
              ]),
            ]),
            div(classes: 'hero__media span-6 start-7 m-zoom', [
              img(
                src: siteAvatar,
                alt: brand,
                attributes: const {
                  'width': '628',
                  'height': '716',
                  'fetchpriority': 'high',
                  'style': '--ly-pos: 50% 18%',
                },
              ),
              div(classes: 'ly-float', [
                div(classes: 'ly-float__row', [
                  span(classes: 'ly-live', [.text(floatLabel)]),
                  span([.text(floatValue)]),
                ]),
                div(classes: 'ly-float__title', [.text(floatDetail)]),
              ]),
            ]),
          ]),
        ]),
      ],
    );
  }
}

class _SelectedWork extends StatelessComponent {
  const _SelectedWork({
    required this.title,
    required this.viewAll,
    required this.projects,
    required this.projectsHref,
  });

  final String title;
  final String viewAll;
  final List<Project> projects;
  final String projectsHref;

  @override
  Component build(BuildContext context) {
    return section(
      id: 'selected-work',
      classes: 'section home-work',
      attributes: const {'aria-labelledby': 'work-h', 'style': '--h: 1'},
      [
        div(classes: 'wrap', [
          div(classes: 'section-head section-head--row', [
            h2(id: 'work-h', [.text(title)]),
            a(href: projectsHref, classes: 'link', [.text(viewAll)]),
          ]),
          div(classes: 'home-work__grid', [
            for (final (index, project) in projects.indexed)
              a(href: '$projectsHref#project-$index', classes: 'work-card card m-zoom', [
                img(
                  src: project.image!,
                  alt: project.title,
                  classes: 'work-card__image',
                  attributes: const {'loading': 'lazy', 'width': '640', 'height': '360'},
                ),
                div(classes: 'work-card__meta', [
                  h3([.text(project.title)]),
                  p([.text(project.tech.take(3).join(' · '))]),
                ]),
              ]),
          ]),
        ]),
      ],
    );
  }
}

class _PhotoChapters extends StatelessComponent {
  const _PhotoChapters({
    required this.title,
    required this.lead,
    required this.chapters,
  });

  final String title;
  final String lead;
  final List<({String title, String body, String image, String alt})> chapters;

  @override
  Component build(BuildContext context) {
    return section(
      classes: 'section',
      attributes: const {
        'data-moment': 'photo-chapters',
        'aria-labelledby': 'chapters-h',
        'style': '--h: 2',
      },
      [
        div(classes: 'wrap mo-ph', [
          div(classes: 'mo-ph__head', [
            h2(id: 'chapters-h', [.text(title)]),
            p([.text(lead)]),
          ]),
          ol(classes: 'mo-ph__list', [
            for (final chapter in chapters)
              li(classes: 'mo-ph__ch', [
                figure(classes: 'mo-ph__pic', [
                  img(
                    src: chapter.image,
                    alt: chapter.alt,
                    attributes: const {'width': '1800', 'height': '1200', 'loading': 'lazy'},
                  ),
                ]),
                div(classes: 'mo-ph__words', [
                  h3([.text(chapter.title)]),
                  p([.text(chapter.body)]),
                ]),
              ]),
          ]),
        ]),
      ],
    );
  }
}

class _AboutSection extends StatelessComponent {
  const _AboutSection({
    required this.sectionAbout,
    required this.sectionWhoIAm,
    required this.sectionAboutSubtitle,
    required this.paragraphs,
    required this.statYearsExperience,
    required this.statProjectsShipped,
    required this.statContinentsServed,
    required this.photoSrc,
    required this.photoAlt,
  });

  final String sectionAbout;
  final String sectionWhoIAm;
  final String sectionAboutSubtitle;
  final List<String> paragraphs;
  final String statYearsExperience;
  final String statProjectsShipped;
  final String statContinentsServed;
  final String photoSrc;
  final String photoAlt;

  @override
  Component build(BuildContext context) {
    return section(
      id: 'about-section',
      classes: 'section home-about',
      attributes: const {'aria-labelledby': 'about-h', 'style': '--h: 1'},
      [
        div(classes: 'wrap grid grid--top', [
          div(classes: 'span-5', [
            p(classes: 't-label', [.text(sectionAbout)]),
            h2(id: 'about-h', [.text(sectionWhoIAm)]),
            p(classes: 'home-about__lead', [.text(sectionAboutSubtitle)]),
          ]),
          div(classes: 'span-6 start-7', [
            div(classes: 'home-about__photo m-zoom', [
              img(
                src: photoSrc,
                alt: photoAlt,
                attributes: const {'width': '640', 'height': '800', 'loading': 'lazy'},
              ),
            ]),
            div(classes: 'about-text', [
              for (final paragraph in paragraphs) p([.text(paragraph)]),
            ]),
            div(classes: 'about-stats', [
              _Stat(value: '5+', label: statYearsExperience),
              _Stat(value: '14+', label: statProjectsShipped),
              _Stat(value: '3', label: statContinentsServed),
            ]),
          ]),
        ]),
      ],
    );
  }
}

class _ServicesSection extends StatelessComponent {
  const _ServicesSection({
    required this.sectionServices,
    required this.sectionWhatIDo,
    required this.services,
    required this.visualSrc,
    required this.visualAlt,
  });

  final String sectionServices;
  final String sectionWhatIDo;
  final List<Service> services;
  final String visualSrc;
  final String visualAlt;

  @override
  Component build(BuildContext context) {
    return section(
      id: 'services-section',
      classes: 'section home-services',
      attributes: const {'aria-labelledby': 'services-h', 'style': '--h: 1'},
      [
        div(classes: 'wrap grid grid--top', [
          div(classes: 'span-5', [
            p(classes: 't-label', [.text(sectionServices)]),
            h2(id: 'services-h', [.text(sectionWhatIDo)]),
            div(classes: 'services-grid', [
              for (var i = 0; i < services.length && i < 3; i++)
                div(classes: 'service-card', [
                  span(classes: 'service-card__number', [.text((i + 1).toString().padLeft(2, '0'))]),
                  div([
                    p(classes: 'service-card__title', [.text(services[i].title)]),
                    p(classes: 'service-card__desc', [.text(services[i].description)]),
                  ]),
                ]),
            ]),
          ]),
          div(classes: 'span-6 start-7', [
            div(classes: 'home-services__visual m-zoom fill', [
              img(
                src: visualSrc,
                alt: visualAlt,
                attributes: const {'width': '800', 'height': '1000', 'loading': 'lazy'},
              ),
            ]),
          ]),
        ]),
      ],
    );
  }
}

class _ProofSection extends StatelessComponent {
  const _ProofSection({
    required this.clientsTitle,
    required this.quotesTitle,
    required this.testimonials,
  });

  final String clientsTitle;
  final String quotesTitle;
  final List<Testimonial> testimonials;

  @override
  Component build(BuildContext context) {
    final logoClients = clients.where((c) => c.effectiveLogo != null).toList();
    return section(
      classes: 'section home-proof',
      attributes: const {'aria-labelledby': 'proof-h', 'style': '--h: 1'},
      [
        div(classes: 'wrap', [
          div(classes: 'section-head', [
            h2(id: 'proof-h', [.text(clientsTitle)]),
            p([.text(quotesTitle)]),
          ]),
          div(classes: 'clients-row', [
            for (final client in logoClients)
              a(
                href: client.url,
                classes: 'client-link',
                attributes: const {'target': '_blank', 'rel': 'noopener noreferrer'},
                [
                  img(
                    src: client.effectiveLogo!,
                    alt: client.name,
                    classes: 'client-logo',
                  ),
                ],
              ),
          ]),
          div(classes: 'quotes-stack', [
            for (final t in testimonials.take(2))
              figure(classes: 'quote-card', [
                blockquote([
                  for (final para in t.paragraphs.take(1)) p([.text(para)]),
                ]),
                figcaption(classes: 'quote-card__meta', [
                  span(classes: 'quote-card__author', [.text(t.author)]),
                  span(classes: 'quote-card__role', [.text(t.role)]),
                  if (t.linkedinUrl.isNotEmpty)
                    a(
                      href: t.linkedinUrl,
                      classes: 'quote-card__link',
                      attributes: const {'target': '_blank', 'rel': 'noopener noreferrer'},
                      [.text('LinkedIn')],
                    ),
                ]),
              ]),
          ]),
        ]),
      ],
    );
  }
}

class _WordHighlight extends StatelessComponent {
  const _WordHighlight({required this.text});

  final String text;

  @override
  Component build(BuildContext context) {
    return section(
      classes: 'section statement',
      attributes: const {
        'data-moment': 'word-highlight',
        'aria-label': 'Statement',
        'style': '--h: 1',
      },
      [
        div(classes: 'wrap', [
          p(classes: 'mo-wh__text', [
            .text(text),
          ]),
        ]),
      ],
    );
  }
}

class _Stat extends StatelessComponent {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Component build(BuildContext context) {
    return div(classes: 'about-stat', [
      span(classes: 'about-stat__value', [.text(value)]),
      span(classes: 'about-stat__label', [.text(label)]),
    ]);
  }
}
