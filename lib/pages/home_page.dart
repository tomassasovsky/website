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
    final projects = loadProjects(s);
    final featured = projects.firstWhere(
      (project) => project.image != null && project.image!.isNotEmpty,
      orElse: () => projects.first,
    );
    final featuredHref = '${AppPaths.projects(locale)}#project-0';

    return .fragment([
      Document.head(title: s.metaTitleHome),
      div(classes: 'page', [
        _Hero(
          siteName: siteName,
          headline: s.siteTagline,
          supporting: s.heroIntro,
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
            projects: projects.take(2).toList(),
            projectsHref: AppPaths.projects(locale),
          ),
          hr(classes: 'divider'),
          _AboutSection(
            sectionWhoIAm: s.sectionWhoIAm,
            sectionAboutSubtitle: s.sectionAboutSubtitle,
            paragraphs: aboutParagraphs,
            location: s.siteLocation,
            availability: s.heroBadge,
            statYearsExperience: s.statYearsExperience,
            statProjectsShipped: s.statProjectsShipped,
            statContinentsServed: s.statContinentsServed,
          ),
          hr(classes: 'divider'),
          _ServicesSection(
            sectionWhatIDo: s.sectionWhatIDo,
            services: services,
          ),
          hr(classes: 'divider'),
          _ClientsSection(
            sectionTrustedBy: s.sectionTrustedBy,
          ),
          hr(classes: 'divider'),
          _TestimonialsSection(
            sectionWhatPeopleSay: s.sectionWhatPeopleSay,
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
    required this.headline,
    required this.supporting,
    required this.primaryCta,
    required this.secondaryCta,
    required this.contactHref,
    required this.projectsHref,
    required this.featured,
    required this.featuredHref,
  });

  final String siteName;
  final String headline;
  final String supporting;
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
      div(classes: 'hero__plane', attributes: const {'aria-hidden': 'true'}, [
        img(
          src: imageSrc,
          alt: '',
          classes: 'hero__plane-image',
          attributes: const {'width': '1600', 'height': '900'},
        ),
        div(classes: 'hero__plane-grid', []),
        div(classes: 'hero__plane-veil', []),
      ]),
      div(classes: 'hero__frame container', [
        div(classes: 'hero__title-block', [
          h1(classes: 'hero__name', [.text(siteName)]),
          p(classes: 'hero__headline', [.text(headline)]),
          p(classes: 'hero__supporting', [.text(supporting)]),
          div(classes: 'hero__actions', [
            a(href: projectsHref, classes: 'btn btn-primary', [.text(secondaryCta)]),
            a(href: contactHref, classes: 'btn btn-ghost', [.text(primaryCta)]),
          ]),
        ]),
        a(
          href: featuredHref,
          classes: 'hero__plate-link',
          attributes: {'aria-label': featured.title},
          [
            span(classes: 'hero__plate-meta', [
              span(classes: 'hero__plate-title', [.text(featured.title)]),
              span(classes: 'hero__plate-tech', [
                .text(featured.tech.take(3).join(' / ')),
              ]),
            ]),
          ],
        ),
      ]),
    ]);
  }
}

class _AboutSection extends StatelessComponent {
  const _AboutSection({
    required this.sectionWhoIAm,
    required this.sectionAboutSubtitle,
    required this.paragraphs,
    required this.location,
    required this.availability,
    required this.statYearsExperience,
    required this.statProjectsShipped,
    required this.statContinentsServed,
  });

  final String sectionWhoIAm;
  final String sectionAboutSubtitle;
  final List<String> paragraphs;
  final String location;
  final String availability;
  final String statYearsExperience;
  final String statProjectsShipped;
  final String statContinentsServed;

  @override
  Component build(BuildContext context) {
    return div(classes: 'section section--split', [
      div(classes: 'section-header', [
        h2(classes: 'section-title', [.text(sectionWhoIAm)]),
        div(classes: 'about-portrait', [
          img(
            src: siteAvatar,
            alt: siteName,
            classes: 'about-portrait__image',
            attributes: const {'width': '160', 'height': '160'},
          ),
          p(classes: 'about-portrait__meta', [.text(location)]),
          p(classes: 'about-portrait__meta about-portrait__meta--live', [.text(availability)]),
        ]),
      ]),
      div(classes: 'section-content', [
        p(classes: 'about-intro', [.text(sectionAboutSubtitle)]),
        div(classes: 'about-text', [
          for (final paragraph in paragraphs) p([.text(paragraph)]),
        ]),
        div(classes: 'about-stats', [
          _Stat(value: '5+', label: statYearsExperience),
          _Stat(value: '14+', label: statProjectsShipped),
          _Stat(value: '3', label: statContinentsServed),
        ]),
      ]),
    ]);
  }
}

class _ServicesSection extends StatelessComponent {
  const _ServicesSection({
    required this.sectionWhatIDo,
    required this.services,
  });

  final String sectionWhatIDo;
  final List<Service> services;

  @override
  Component build(BuildContext context) {
    return div(classes: 'section section--split', [
      div(classes: 'section-header', [
        h2(classes: 'section-title', [.text(sectionWhatIDo)]),
      ]),
      div(classes: 'services-grid', [
        for (final service in services) _ServiceCard(service: service),
      ]),
    ]);
  }
}

class _ServiceCard extends StatelessComponent {
  const _ServiceCard({required this.service});

  final Service service;

  @override
  Component build(BuildContext context) {
    return div(classes: 'service-card', [
      h3(classes: 'service-card__title', [.text(service.title)]),
      p(classes: 'service-card__desc', [.text(service.description)]),
    ]);
  }
}

class _ClientsSection extends StatelessComponent {
  const _ClientsSection({
    required this.sectionTrustedBy,
  });

  final String sectionTrustedBy;

  @override
  Component build(BuildContext context) {
    return div(classes: 'section section--split', [
      div(classes: 'section-header', [
        h2(classes: 'section-title', [.text(sectionTrustedBy)]),
      ]),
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
    required this.sectionWhatPeopleSay,
    required this.localeCode,
  });

  final String sectionWhatPeopleSay;
  final String localeCode;

  @override
  Component build(BuildContext context) {
    return div(classes: 'section section--split', [
      div(classes: 'section-header', [
        h2(classes: 'section-title', [.text(sectionWhatPeopleSay)]),
      ]),
      TestimonialsCarousel(localeCode: localeCode),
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
  final List<Project> projects;
  final String projectsHref;

  @override
  Component build(BuildContext context) {
    return section(classes: 'section selected-work', [
      div(classes: 'section-header section-header--inline', [
        h2(classes: 'section-title', [.text(title)]),
        a(href: projectsHref, classes: 'text-link', [.text(viewAll)]),
      ]),
      div(classes: 'selected-work__grid', [
        for (final (index, project) in projects.indexed)
          a(href: '$projectsHref#project-$index', classes: 'work-preview', [
            img(
              src: project.image!,
              alt: project.title,
              classes: 'work-preview__image',
              attributes: const {'loading': 'lazy', 'width': '640', 'height': '360'},
            ),
            div(classes: 'work-preview__caption', [
              h3([.text(project.title)]),
              span(attributes: const {'aria-hidden': 'true'}, [.text('↗')]),
            ]),
            p(classes: 'work-preview__tech', [.text(project.tech.join(' / '))]),
          ]),
      ]),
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
