import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/testimonials_carousel.dart';
import '../data/clients_data.dart';
import '../data/portfolio_content.dart';
import '../data/site_data.dart';
import '../l10n/l10n_extension.dart';
import '../l10n/paths.dart';
import '../models/models.dart';

class HomePage extends StatelessComponent {
  const HomePage({super.key});

  @override
  Component build(BuildContext context) {
    final s = context.strings;
    final locale = context.locale;
    final aboutParagraphs = loadAboutText(s);
    final services = loadServices(s);
    final allProjects = loadProjects(s);
    // Best-selling / flagship work first: Segno, El Dorado P2P, SportsVisio.
    const featuredImages = <String>[
      '/assets/images/segno-portfolio-cover.jpg',
      '/assets/images/eldorado-preview.jpeg',
      '/assets/images/sportsvisio-portfolio-cover.png',
    ];
    Project? byImage(String path) {
      for (final project in allProjects) {
        if (project.image == path) return project;
      }
      return null;
    }

    final featuredProjects = <({Project project, int index})>[
      for (final image in featuredImages)
        if (byImage(image) case final project?)
          (project: project, index: allProjects.indexOf(project)),
    ];
    final featured = featuredProjects.isNotEmpty
        ? featuredProjects.first.project
        : allProjects.first;
    final featuredHref =
        '${AppPaths.projects(locale)}#project-${featuredProjects.isNotEmpty ? featuredProjects.first.index : 0}';

    return .fragment([
      Document.head(title: s.metaTitleHome),
      div(classes: 'page', [
        _Hero(
          siteName: siteName,
          role: s.siteTagline,
          intro: s.heroIntro,
          location: s.siteLocation,
          availability: s.heroBadge,
          primaryCta: s.heroPrimaryCta,
          secondaryCta: s.heroSecondaryCta,
          contactHref: AppPaths.contact(locale),
          projectsHref: AppPaths.projects(locale),
          featured: featured,
          featuredHref: featuredHref,
        ),
        div(classes: 'container', [
          _SelectedWork(
            title: s.selectedWork,
            viewAll: s.viewAllProjects,
            projects: featuredProjects,
            projectsHref: AppPaths.projects(locale),
          ),
          _AboutSection(
            title: s.sectionWhoIAm,
            subtitle: s.sectionAboutSubtitle,
            paragraphs: aboutParagraphs,
            location: s.siteLocation,
            availability: s.heroBadge,
            statYearsExperience: s.statYearsExperience,
            statProjectsShipped: s.statProjectsShipped,
            statContinentsServed: s.statContinentsServed,
          ),
          _ServicesSection(
            title: s.sectionWhatIDo,
            services: services,
          ),
          _ClientsSection(title: s.sectionTrustedBy),
          _TestimonialsSection(
            title: s.sectionWhatPeopleSay,
            localeCode: locale.languageCode,
          ),
        ]),
      ]),
    ]);
  }
}

class _Hero extends StatelessComponent {
  const _Hero({
    required this.siteName,
    required this.role,
    required this.intro,
    required this.location,
    required this.availability,
    required this.primaryCta,
    required this.secondaryCta,
    required this.contactHref,
    required this.projectsHref,
    required this.featured,
    required this.featuredHref,
  });

  final String siteName;
  final String role;
  final String intro;
  final String location;
  final String availability;
  final String primaryCta;
  final String secondaryCta;
  final String contactHref;
  final String projectsHref;
  final Project featured;
  final String featuredHref;

  @override
  Component build(BuildContext context) {
    final imageSrc = featured.image ?? siteAvatar;

    return section(classes: 'hero', [
      div(classes: 'hero__media', attributes: const {'aria-hidden': 'true'}, [
        img(
          src: imageSrc,
          alt: '',
          classes: 'hero__media-img',
          attributes: const {'width': '1920', 'height': '1080'},
        ),
        div(classes: 'hero__media-veil', []),
      ]),
      div(classes: 'hero__content container', [
        p(classes: 'hero__role', [.text(role)]),
        h1(classes: 'hero__name', [.text(siteName)]),
        p(classes: 'hero__intro', [.text(intro)]),
        div(classes: 'hero__actions', [
          a(href: projectsHref, classes: 'btn btn-primary', [.text(secondaryCta)]),
          a(href: contactHref, classes: 'btn btn-ghost', [.text(primaryCta)]),
        ]),
        div(classes: 'hero__meta', [
          a(
            href: featuredHref,
            classes: 'hero__featured',
            [
              span(classes: 'hero__featured-label', [.text('Featured')]),
              span(classes: 'hero__featured-title', [.text(featured.title)]),
            ],
          ),
          span(classes: 'hero__meta-sep', attributes: const {'aria-hidden': 'true'}, [.text('·')]),
          span([.text(location)]),
          span(classes: 'hero__meta-sep', attributes: const {'aria-hidden': 'true'}, [.text('·')]),
          span(classes: 'hero__availability', [.text(availability)]),
        ]),
      ]),
    ]);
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
  final List<({Project project, int index})> projects;
  final String projectsHref;

  @override
  Component build(BuildContext context) {
    return section(classes: 'section selected-work', [
      div(classes: 'section-header section-header--inline', [
        h2(classes: 'section-title', [.text(title)]),
        a(href: projectsHref, classes: 'text-link', [.text(viewAll)]),
      ]),
      div(classes: 'selected-work__list', [
        for (final entry in projects)
          a(href: '$projectsHref#project-${entry.index}', classes: 'work-row', [
            div(classes: 'work-row__media', [
              img(
                src: entry.project.image!,
                alt: entry.project.title,
                classes: 'work-row__image',
                attributes: const {'loading': 'lazy', 'width': '1200', 'height': '675'},
              ),
            ]),
            div(classes: 'work-row__body', [
              h3(classes: 'work-row__title', [.text(entry.project.title)]),
              p(classes: 'work-row__tech', [.text(entry.project.tech.take(4).join('  ·  '))]),
            ]),
          ]),
      ]),
    ]);
  }
}

class _AboutSection extends StatelessComponent {
  const _AboutSection({
    required this.title,
    required this.subtitle,
    required this.paragraphs,
    required this.location,
    required this.availability,
    required this.statYearsExperience,
    required this.statProjectsShipped,
    required this.statContinentsServed,
  });

  final String title;
  final String subtitle;
  final List<String> paragraphs;
  final String location;
  final String availability;
  final String statYearsExperience;
  final String statProjectsShipped;
  final String statContinentsServed;

  @override
  Component build(BuildContext context) {
    return section(classes: 'section about', [
      div(classes: 'about__grid', [
        div(classes: 'about__portrait', [
          img(
            src: siteAvatar,
            alt: siteName,
            classes: 'about__image',
            attributes: const {'width': '420', 'height': '420'},
          ),
          p(classes: 'about__caption', [.text('$location — $availability')]),
        ]),
        div(classes: 'about__copy', [
          h2(classes: 'section-title', [.text(title)]),
          p(classes: 'about-intro', [.text(subtitle)]),
          div(classes: 'about-text', [
            for (final paragraph in paragraphs) p([.text(paragraph)]),
          ]),
          div(classes: 'about-stats', [
            _Stat(value: '5+', label: statYearsExperience),
            _Stat(value: '15+', label: statProjectsShipped),
            _Stat(value: '3', label: statContinentsServed),
          ]),
        ]),
      ]),
    ]);
  }
}

class _ServicesSection extends StatelessComponent {
  const _ServicesSection({
    required this.title,
    required this.services,
  });

  final String title;
  final List<Service> services;

  @override
  Component build(BuildContext context) {
    return section(classes: 'section services', [
      h2(classes: 'section-title', [.text(title)]),
      div(classes: 'services-grid', [
        for (final service in services)
          div(classes: 'service-card', [
            h3(classes: 'service-card__title', [.text(service.title)]),
            p(classes: 'service-card__desc', [.text(service.description)]),
          ]),
      ]),
    ]);
  }
}

class _ClientsSection extends StatelessComponent {
  const _ClientsSection({required this.title});

  final String title;

  @override
  Component build(BuildContext context) {
    return section(classes: 'section clients', [
      h2(classes: 'section-title section-title--sm', [.text(title)]),
      div(classes: 'clients-grid', [
        for (final client in clients)
          if (client.effectiveLogo != null)
            a(
              href: client.url,
              attributes: const {'target': '_blank', 'rel': 'noopener noreferrer'},
              [img(src: client.effectiveLogo!, alt: client.name, classes: 'client-logo')],
            ),
      ]),
    ]);
  }
}

class _TestimonialsSection extends StatelessComponent {
  const _TestimonialsSection({
    required this.title,
    required this.localeCode,
  });

  final String title;
  final String localeCode;

  @override
  Component build(BuildContext context) {
    return section(classes: 'section testimonials', [
      h2(classes: 'section-title', [.text(title)]),
      TestimonialsCarousel(localeCode: localeCode),
    ]);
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
