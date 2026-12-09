///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

part of 'strings.g.dart';

// Path: <root>
typedef AppLocalizationsEn = AppLocalizations; // ignore: unused_element

class AppLocalizations with BaseTranslations<AppLocale, AppLocalizations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  AppLocalizations({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
    TranslationMetadata<AppLocale, AppLocalizations>? meta,
  }) : assert(
         overrides == null,
         'Set "translation_overrides: true" in order to enable this feature.',
       ),
       $meta =
           meta ??
           TranslationMetadata(
             locale: AppLocale.en,
             overrides: overrides ?? {},
             cardinalResolver: cardinalResolver,
             ordinalResolver: ordinalResolver,
           ) {
    $meta.setFlatMapFunction(_flatMapFunction);
  }

  /// Metadata for the translations of <en>.
  @override
  final TranslationMetadata<AppLocale, AppLocalizations> $meta;

  /// Access flat map
  dynamic operator [](String key) => $meta.getTranslation(key);

  late final AppLocalizations _root = this; // ignore: unused_field

  AppLocalizations $copyWith({TranslationMetadata<AppLocale, AppLocalizations>? meta}) =>
      AppLocalizations(meta: meta ?? this.$meta);

  // Translations

  /// en: 'I design and ship Flutter apps, the APIs behind them, and open-source tools teams reuse. Fourteen products launched with clients on three continents.'
  String get heroIntro =>
      'I design and ship Flutter apps, the APIs behind them, and open-source tools teams reuse. Fourteen products launched with clients on three continents.';

  /// en: 'Flutter and product engineering for product teams'
  String get heroHeadline => 'Flutter and product engineering for product teams';

  /// en: 'Selected projects'
  String get selectedWork => 'Selected projects';

  /// en: 'See all projects'
  String get viewAllProjects => 'See all projects';

  /// en: 'Menu'
  String get menuLabel => 'Menu';

  /// en: 'Toggle color theme'
  String get themeToggle => 'Toggle color theme';

  /// en: 'Skip to content'
  String get skipToContent => 'Skip to content';

  /// en: 'Previous testimonial'
  String get previousTestimonial => 'Previous testimonial';

  /// en: 'Next testimonial'
  String get nextTestimonial => 'Next testimonial';

  /// en: 'Testimonial {number}'
  String testimonialNumber({required Object number}) => 'Testimonial ${number}';

  /// en: 'Close project'
  String get closeProject => 'Close project';

  /// en: 'Flutter engineer for hire — Tomás Sasovsky'
  String get metaTitleHome => 'Flutter engineer for hire — Tomás Sasovsky';

  /// en: 'Projects — Tomás Sasovsky'
  String get metaTitleProjects => 'Projects — Tomás Sasovsky';

  /// en: 'Contact — Tomás Sasovsky'
  String get metaTitleContact => 'Contact — Tomás Sasovsky';

  /// en: 'Book a meeting — Tomás Sasovsky'
  String get metaTitleBookMeeting => 'Book a meeting — Tomás Sasovsky';

  /// en: 'Sr. Flutter & Backend Engineer'
  String get siteTagline => 'Sr. Flutter & Backend Engineer';

  /// en: 'Buenos Aires, Argentina'
  String get siteLocation => 'Buenos Aires, Argentina';

  /// en: 'About'
  String get navAbout => 'About';

  /// en: 'Projects'
  String get navProjects => 'Projects';

  /// en: 'Contact'
  String get navContact => 'Contact';

  /// en: 'Book a meeting'
  String get navBook => 'Book a meeting';

  /// en: 'Work'
  String get navWork => 'Work';

  /// en: 'Services'
  String get navServices => 'Services';

  /// en: 'Open for new product work'
  String get heroBadge => 'Open for new product work';

  /// en: 'Book a meeting'
  String get heroPrimaryCta => 'Book a meeting';

  /// en: 'See the projects'
  String get heroSecondaryCta => 'See the projects';

  /// en: 'Shipped'
  String get heroFloatLabel => 'Shipped';

  /// en: '14+ products'
  String get heroFloatValue => '14+ products';

  /// en: 'Apps, APIs, and open-source tools'
  String get heroFloatDetail => 'Apps, APIs, and open-source tools';

  /// en: 'Years experience'
  String get statYearsExperience => 'Years experience';

  /// en: 'Projects shipped'
  String get statProjectsShipped => 'Projects shipped';

  /// en: 'Continents served'
  String get statContinentsServed => 'Continents served';

  /// en: 'Bugs squashed'
  String get statBugsSquashed => 'Bugs squashed';

  /// en: 'About'
  String get sectionAbout => 'About';

  /// en: 'Product teams and shipping'
  String get sectionWhoIAm => 'Product teams and shipping';

  /// en: 'Product teams that need a senior engineer who ships end to end.'
  String get sectionAboutSubtitle =>
      'Product teams that need a senior engineer who ships end to end.';

  /// en: 'Services'
  String get sectionServices => 'Services';

  /// en: 'Engineering services'
  String get sectionWhatIDo => 'Engineering services';

  /// en: 'Clients'
  String get sectionExperience => 'Clients';

  /// en: 'Client teams'
  String get sectionTrustedBy => 'Client teams';

  /// en: 'References'
  String get sectionTestimonials => 'References';

  /// en: 'Client references'
  String get sectionWhatPeopleSay => 'Client references';

  /// en: 'Portfolio product chapters'
  String get chaptersTitle => 'Portfolio product chapters';

  /// en: 'Real covers from apps I helped ship: wallets, sports video, and study abroad.'
  String get chaptersLead =>
      'Real covers from apps I helped ship: wallets, sports video, and study abroad.';

  /// en: 'SportsVisio Manager'
  String get chapter0Title => 'SportsVisio Manager';

  /// en: 'Publish schedules and upload game video so SportsVisio can turn footage into stats and highlights.'
  String get chapter0Body =>
      'Publish schedules and upload game video so SportsVisio can turn footage into stats and highlights.';

  /// en: 'APIConnect'
  String get chapter1Title => 'APIConnect';

  /// en: 'Consumer app for API Abroad with production CI/CD, secure auth, and a clear onboarding path.'
  String get chapter1Body =>
      'Consumer app for API Abroad with production CI/CD, secure auth, and a clear onboarding path.';

  /// en: 'TAZA Express'
  String get chapter2Title => 'TAZA Express';

  /// en: 'Food ordering and delivery tracking with map integrations and predictable order states.'
  String get chapter2Body =>
      'Food ordering and delivery tracking with map integrations and predictable order states.';

  /// en: 'I take a product from the first Flutter screen to a stable backend, then leave the team with code they can keep shipping.'
  String get statementText =>
      'I take a product from the first Flutter screen to a stable backend, then leave the team with code they can keep shipping.';

  /// en: 'Book a meeting'
  String get closeTitle => 'Book a meeting';

  /// en: 'Tell me about the product. We pick a time and leave with a clear next step.'
  String get closeLead =>
      'Tell me about the product. We pick a time and leave with a clear next step.';

  /// en: 'Senior Flutter and backend engineer in Buenos Aires.'
  String get footerLede => 'Senior Flutter and backend engineer in Buenos Aires.';

  /// en: 'Work'
  String get footerColWork => 'Work';

  /// en: 'Connect'
  String get footerColConnect => 'Connect';

  /// en: 'Portfolio'
  String get portfolioLabel => 'Portfolio';

  /// en: 'Projects'
  String get projectsHeading => 'Projects';

  /// en: '{projectCount: int} projects across mobile, backend, and open source.'
  String projectsSubtitle({required int projectCount}) =>
      '${projectCount} projects across mobile, backend, and open source.';

  /// en: 'All'
  String get filterAll => 'All';

  /// en: 'Apps'
  String get filterApps => 'Apps';

  /// en: 'OSS / Tools'
  String get filterOss => 'OSS / Tools';

  /// en: 'Also check out my apps →'
  String get projectsCtaApps => 'Also check out my apps →';

  /// en: 'Also check out my OSS & tools →'
  String get projectsCtaOss => 'Also check out my OSS & tools →';

  /// en: 'Unreleased'
  String get projectUnreleased => 'Unreleased';

  /// en: 'Get in touch'
  String get contactGetInTouch => 'Get in touch';

  /// en: 'Contact'
  String get contactHeading => 'Contact';

  /// en: 'Let's work together on something great.'
  String get contactSubtitle => 'Let\'s work together on something great.';

  /// en: 'Book a meeting'
  String get contactBookTitle => 'Book a meeting';

  /// en: 'Pick a time that works for you.'
  String get contactBookLine1 => 'Pick a time that works for you.';

  /// en: 'You'll get a confirmation and a video meeting link automatically.'
  String get contactBookLine2 =>
      'You\'ll get a confirmation and a video meeting link automatically.';

  /// en: 'Schedule a call →'
  String get contactScheduleCall => 'Schedule a call →';

  /// en: 'Intro call'
  String get bookingMeetingTitle => 'Intro call';

  /// en: '30 min'
  String get bookingMeetingDuration => '30 min';

  /// en: 'Select a Date & Time'
  String get bookingSelectDateTime => 'Select a Date & Time';

  /// en: 'Choose a date'
  String get bookingStepDateTitle => 'Choose a date';

  /// en: 'Choose a time'
  String get bookingStepTimeTitle => 'Choose a time';

  /// en: 'Date'
  String get bookingStepDate => 'Date';

  /// en: 'Time'
  String get bookingStepTime => 'Time';

  /// en: 'Details'
  String get bookingStepDetails => 'Details';

  /// en: 'Change date'
  String get bookingChangeDate => 'Change date';

  /// en: 'Select a highlighted date to see available times.'
  String get bookingPickDateHint => 'Select a highlighted date to see available times.';

  /// en: 'Confirm'
  String get bookingConfirmTime => 'Confirm';

  /// en: 'Enter Details'
  String get bookingEnterDetails => 'Enter Details';

  /// en: 'Back'
  String get bookingBack => 'Back';

  /// en: 'Time zone'
  String get bookingTimezoneLabel => 'Time zone';

  /// en: 'Availability is based on Buenos Aires business hours ({startHour: int}:00–{endHour: int}:00).'
  String bookingHostHoursHint({required int startHour, required int endHour}) =>
      'Availability is based on Buenos Aires business hours (${startHour}:00–${endHour}:00).';

  /// en: 'Available times'
  String get bookingTime => 'Available times';

  /// en: 'Loading times…'
  String get bookingLoadingSlots => 'Loading times…';

  /// en: 'No times available on this date. Try another day.'
  String get bookingNoSlots => 'No times available on this date. Try another day.';

  /// en: 'Selected'
  String get bookingSelected => 'Selected';

  /// en: 'Notes (optional)'
  String get bookingNotes => 'Notes (optional)';

  /// en: 'Anything you'd like me to know before we meet…'
  String get bookingNotesHint => 'Anything you\'d like me to know before we meet…';

  /// en: 'Book meeting'
  String get bookingConfirm => 'Book meeting';

  /// en: 'Booking…'
  String get bookingBooking => 'Booking…';

  /// en: 'You're booked — check your email for the calendar invite and meeting link.'
  String get bookingSuccess =>
      'You\'re booked — check your email for the calendar invite and meeting link.';

  /// en: 'Back to about'
  String get bookingSuccessCtaAbout => 'Back to about';

  /// en: 'See my work →'
  String get bookingSuccessCtaWork => 'See my work →';

  /// en: 'Open source & tools →'
  String get bookingSuccessCtaOss => 'Open source & tools →';

  /// en: 'Something went wrong. Please try again.'
  String get bookingErrorGeneric => 'Something went wrong. Please try again.';

  /// en: 'Please pick a time and fill in your name and email.'
  String get bookingErrorRequired => 'Please pick a time and fill in your name and email.';

  /// en: 'That time was just taken. Please pick another slot.'
  String get bookingErrorConflict => 'That time was just taken. Please pick another slot.';

  /// en: 'Previous month'
  String get bookingPrevMonth => 'Previous month';

  /// en: 'Next month'
  String get bookingNextMonth => 'Next month';

  /// en: 'Find me online'
  String get contactOnlineTitle => 'Find me online';

  /// en: 'Reach out directly — always happy to chat about Flutter, interesting projects, or new opportunities.'
  String get contactOnlineBody =>
      'Reach out directly — always happy to chat about Flutter, interesting projects, or new opportunities.';

  /// en: 'Send a message'
  String get contactFormTitle => 'Send a message';

  /// en: 'Fill out the form and I'll get back to you within a day or two.'
  String get contactFormDesc => 'Fill out the form and I\'ll get back to you within a day or two.';

  /// en: 'Name'
  String get formName => 'Name';

  /// en: 'Your name'
  String get formNameHint => 'Your name';

  /// en: 'Email'
  String get formEmail => 'Email';

  /// en: 'your@email.com'
  String get formEmailHint => 'your@email.com';

  /// en: 'Subject'
  String get formSubject => 'Subject';

  /// en: 'What's this about?'
  String get formSubjectHint => 'What\'s this about?';

  /// en: 'Message'
  String get formMessage => 'Message';

  /// en: 'Tell me about your project, idea, or just say hi…'
  String get formMessageHint => 'Tell me about your project, idea, or just say hi…';

  /// en: 'Send Message'
  String get formSend => 'Send Message';

  /// en: 'Sending…'
  String get formSending => 'Sending…';

  /// en: 'Message sent — I'll get back to you shortly.'
  String get formSuccess => 'Message sent — I\'ll get back to you shortly.';

  /// en: 'Something went wrong. Please try again.'
  String get formErrorGeneric => 'Something went wrong. Please try again.';

  /// en: 'Please fill in all fields.'
  String get formErrorRequired => 'Please fill in all fields.';

  /// en: 'Please enter a valid email address.'
  String get formErrorEmail => 'Please enter a valid email address.';

  /// en: '© {year: int} Tomás Sasovsky · Built with '
  String footerCopyright({required int year}) => '© ${year} Tomás Sasovsky · Built with ';

  /// en: 'EN'
  String get langSwitchEnglish => 'EN';

  /// en: 'ES'
  String get langSwitchSpanish => 'ES';

  /// en: 'Language'
  String get langSwitchLabel => 'Language';

  /// en: 'I enjoy taking ideas from "wouldn't it be cool if..." to something real that people can use. I love understanding how systems work, solving difficult problems, and building products that make an impact.'
  String get about =>
      'I enjoy taking ideas from "wouldn\'t it be cool if..." to something real that people can use. I love understanding how systems work, solving difficult problems, and building products that make an impact.';

  /// en: 'Mobile app development'
  String get svc0Title => 'Mobile app development';

  /// en: 'Design and build reliable iOS/Android apps with modern architecture and great UX.'
  String get svc0Desc =>
      'Design and build reliable iOS/Android apps with modern architecture and great UX.';

  /// en: 'Backend & API development'
  String get svc1Title => 'Backend & API development';

  /// en: 'TypeScript/Node.js services, REST APIs, authentication, payments, and docs.'
  String get svc1Desc =>
      'TypeScript/Node.js services, REST APIs, authentication, payments, and docs.';

  /// en: 'Web apps & front-end'
  String get svc2Title => 'Web apps & front-end';

  /// en: 'Responsive, accessible interfaces with performance in mind across all devices.'
  String get svc2Desc =>
      'Responsive, accessible interfaces with performance in mind across all devices.';

  /// en: 'Integrations & DevOps'
  String get svc3Title => 'Integrations & DevOps';

  /// en: 'Product integrations, monitoring, and CI/CD pipelines for dependable releases.'
  String get svc3Desc =>
      'Product integrations, monitoring, and CI/CD pipelines for dependable releases.';

  /// en: 'Open source contributions'
  String get svc4Title => 'Open source contributions';

  /// en: 'Active contributor to community tools and libraries; maintaining and shipping OSS.'
  String get svc4Desc =>
      'Active contributor to community tools and libraries; maintaining and shipping OSS.';

  /// en: 'Google Play'
  String get labelGooglePlay => 'Google Play';

  /// en: 'App Store'
  String get labelAppStore => 'App Store';

  /// en: 'Website'
  String get labelWebsite => 'Website';

  /// en: 'Documentation'
  String get labelDocumentation => 'Documentation';

  /// en: 'GitHub'
  String get labelGithub => 'GitHub';

  /// en: 'Discord'
  String get labelDiscord => 'Discord';

  /// en: 'El Dorado P2P'
  String get proj0Title => 'El Dorado P2P';

  /// en: 'A Stablecoin SuperApp for LATAM offering a USD wallet and a peer-to-peer marketplace across 70+ finance apps (PayPal, Zelle, PIX, MercadoPago, Nequi, and more). Built for reliability and ease of use to move value across borders, protect savings in USD, and enable P2P merchant workflows.'
  String get proj0Desc =>
      'A Stablecoin SuperApp for LATAM offering a USD wallet and a peer-to-peer marketplace across 70+ finance apps (PayPal, Zelle, PIX, MercadoPago, Nequi, and more). Built for reliability and ease of use to move value across borders, protect savings in USD, and enable P2P merchant workflows.';

  /// en: 'SportsVisio App'
  String get proj1Title => 'SportsVisio App';

  /// en: 'SportsVisio delivers player stats, analysis, and highlights in a secure, simple-to-use app to elevate your game with game-changing AI technology.'
  String get proj1Desc =>
      'SportsVisio delivers player stats, analysis, and highlights in a secure, simple-to-use app to elevate your game with game-changing AI technology.';

  /// en: 'SportsVisio Manager'
  String get proj2Title => 'SportsVisio Manager';

  /// en: 'Publish schedules and upload game video. SportsVisio converts footage into player stats and highlights for easy review in the SportsVisio app.'
  String get proj2Desc =>
      'Publish schedules and upload game video. SportsVisio converts footage into player stats and highlights for easy review in the SportsVisio app.';

  /// en: 'SportsVisio Track'
  String get proj3Title => 'SportsVisio Track';

  /// en: 'Experimental native Android app for single-phone player/ball tracking. YOLO + MOT (Kalman + Hungarian), homography for court mapping. Kotlin (CameraX/MediaCodec), real-time and low power.'
  String get proj3Desc =>
      'Experimental native Android app for single-phone player/ball tracking. YOLO + MOT (Kalman + Hungarian), homography for court mapping. Kotlin (CameraX/MediaCodec), real-time and low power.';

  /// en: 'APIConnect'
  String get proj4Title => 'APIConnect';

  /// en: 'Consumer app for API Abroad built with a modern stack and production-ready CI/CD. Emphasis on secure auth, dependable releases, and crisp UX to guide users through program discovery and onboarding.'
  String get proj4Desc =>
      'Consumer app for API Abroad built with a modern stack and production-ready CI/CD. Emphasis on secure auth, dependable releases, and crisp UX to guide users through program discovery and onboarding.';

  /// en: 'TAZA Express'
  String get proj5Title => 'TAZA Express';

  /// en: 'Food ordering and delivery tracking for a high-volume marketplace. Implemented map integrations and streamlined order states for a predictable end-to-end experience.'
  String get proj5Desc =>
      'Food ordering and delivery tracking for a high-volume marketplace. Implemented map integrations and streamlined order states for a predictable end-to-end experience.';

  /// en: 'Genjo'
  String get proj6Title => 'Genjo';

  /// en: 'AI-powered platform designed to transform browsers into buyers, enhance customer interactions, and generate leads. Offers personalised, 24/7 customer engagement, boosting conversions and average order values while reducing returns.'
  String get proj6Desc =>
      'AI-powered platform designed to transform browsers into buyers, enhance customer interactions, and generate leads. Offers personalised, 24/7 customer engagement, boosting conversions and average order values while reducing returns.';

  /// en: 'Genomii'
  String get proj7Title => 'Genomii';

  /// en: 'Health insights and guidance with device integrations and privacy-first design. Responsibilities covered integrations, subscriptions, and KYC/verification flows.'
  String get proj7Desc =>
      'Health insights and guidance with device integrations and privacy-first design. Responsibilities covered integrations, subscriptions, and KYC/verification flows.';

  /// en: 'Go Router Guards'
  String get proj8Title => 'Go Router Guards';

  /// en: 'Flexible and extensible guard system for Go Router with composable boolean logic and type-safe routes. Supports ALL/ANY/ONE-OF combinations, redirect semantics, and a GuardedRoute mixin. Includes examples and tests for robust, reusable route protection.'
  String get proj8Desc =>
      'Flexible and extensible guard system for Go Router with composable boolean logic and type-safe routes. Supports ALL/ANY/ONE-OF combinations, redirect semantics, and a GuardedRoute mixin. Includes examples and tests for robust, reusable route protection.';

  /// en: 'Radio Horizon (Dart)'
  String get proj9Title => 'Radio Horizon (Dart)';

  /// en: 'Discord radio playing bot with powerful song recognition technology. Identifies and announces songs currently playing on the radio, making it easy to keep track of your favourite tunes.'
  String get proj9Desc =>
      'Discord radio playing bot with powerful song recognition technology. Identifies and announces songs currently playing on the radio, making it easy to keep track of your favourite tunes.';

  /// en: 'ncnn.dart'
  String get proj10Title => 'ncnn.dart';

  /// en: 'Dart FFI bindings and tooling around Tencent NCNN for on-device neural inference. Targets mobile and desktop with zero-copy buffers where possible and pragmatic model loading. Useful for small, fast CNNs without heavyweight runtimes.'
  String get proj10Desc =>
      'Dart FFI bindings and tooling around Tencent NCNN for on-device neural inference. Targets mobile and desktop with zero-copy buffers where possible and pragmatic model loading. Useful for small, fast CNNs without heavyweight runtimes.';

  /// en: 'pytorch.dart'
  String get proj11Title => 'pytorch.dart';

  /// en: 'Experimental Dart bindings for LibTorch/PyTorch to enable native tensor ops and model execution. Explores FFI surfaces for tensors, autograd, and model invocation from Flutter. Aimed at research/prototyping.'
  String get proj11Desc =>
      'Experimental Dart bindings for LibTorch/PyTorch to enable native tensor ops and model execution. Explores FFI surfaces for tensors, autograd, and model invocation from Flutter. Aimed at research/prototyping.';

  /// en: 'automatic_version_upgrader.dart'
  String get proj12Title => 'automatic_version_upgrader.dart';

  /// en: 'CLI helper to automatically bump Dart/Flutter package versions and changelogs. Parses conventional commits, updates pubspec, and generates changelog entries with semantic versioning. Designed to fit CI pipelines.'
  String get proj12Desc =>
      'CLI helper to automatically bump Dart/Flutter package versions and changelogs. Parses conventional commits, updates pubspec, and generates changelog entries with semantic versioning. Designed to fit CI pipelines.';

  /// en: 'tus_client'
  String get proj13Title => 'tus_client';

  /// en: 'Dart client for the TUS resumable upload protocol with reliable, restartable uploads. Handles chunking, retries, and metadata, with pluggable storage for resumption across app restarts. Great for large files and flaky networks.'
  String get proj13Desc =>
      'Dart client for the TUS resumable upload protocol with reliable, restartable uploads. Handles chunking, retries, and metadata, with pluggable storage for resumption across app restarts. Great for large files and flaky networks.';

  /// en: 'radio-browser-api.dart'
  String get proj14Title => 'radio-browser-api.dart';

  /// en: 'Dart wrapper around the Radio Browser open API for discovering and streaming internet radio stations. Supports search by name, country, language, and tag, with typed models and a simple async interface.'
  String get proj14Desc =>
      'Dart wrapper around the Radio Browser open API for discovering and streaming internet radio stations. Supports search by name, country, language, and tag, with typed models and a simple async interface.';

  /// en: 'project-cover'
  String get proj15Title => 'project-cover';

  /// en: 'A Claude skill and Cursor rule for generating consistent 1920×1080 cover cards for software projects. Enforces a fixed portfolio layout while the AI picks a fresh palette and procedural mark per project — with Pillow rendering and install docs for Claude Code and Cursor.'
  String get proj15Desc =>
      'A Claude skill and Cursor rule for generating consistent 1920×1080 cover cards for software projects. Enforces a fixed portfolio layout while the AI picks a fresh palette and procedural mark per project — with Pillow rendering and install docs for Claude Code and Cursor.';

  /// en: 'Leave a Testimonial — Tomás Sasovsky'
  String get testiPageTitle => 'Leave a Testimonial — Tomás Sasovsky';

  /// en: 'Leave a testimonial'
  String get testiPageHeading => 'Leave a testimonial';

  /// en: 'If we've worked together and you'd like to share a few words, I'd really appreciate it. Your feedback helps others understand what it's like to collaborate with me.'
  String get testiPageSubtitle =>
      'If we\'ve worked together and you\'d like to share a few words, I\'d really appreciate it. Your feedback helps others understand what it\'s like to collaborate with me.';

  /// en: 'What others have said'
  String get testiPageExamplesTitle => 'What others have said';

  /// en: 'Here are a few examples from past colleagues and clients — there's no required format, just write in your own words.'
  String get testiPageExamplesDesc =>
      'Here are a few examples from past colleagues and clients — there\'s no required format, just write in your own words.';

  /// en: 'Your testimonial'
  String get testiPageFormTitle => 'Your testimonial';

  /// en: 'I'll review it and add it to the site if it's a good fit. A sentence or two is great — a paragraph or more is even better.'
  String get testiPageFormDesc =>
      'I\'ll review it and add it to the site if it\'s a good fit. A sentence or two is great — a paragraph or more is even better.';

  /// en: 'Your name *'
  String get testiFormName => 'Your name *';

  /// en: 'Jane Smith'
  String get testiFormNameHint => 'Jane Smith';

  /// en: 'Role / Company'
  String get testiFormRole => 'Role / Company';

  /// en: 'CTO at Acme Corp (optional)'
  String get testiFormRoleHint => 'CTO at Acme Corp (optional)';

  /// en: 'LinkedIn profile URL'
  String get testiFormLinkedin => 'LinkedIn profile URL';

  /// en: 'https://linkedin.com/in/yourprofile (optional)'
  String get testiFormLinkedinHint => 'https://linkedin.com/in/yourprofile (optional)';

  /// en: 'Your testimonial *'
  String get testiFormTestimonial => 'Your testimonial *';

  /// en: 'Write freely — a few sentences to a few paragraphs is perfect. Feel free to mention the project we worked on, what stood out, and anything you'd tell someone considering working with me.'
  String get testiFormTestimonialHint =>
      'Write freely — a few sentences to a few paragraphs is perfect. Feel free to mention the project we worked on, what stood out, and anything you\'d tell someone considering working with me.';

  /// en: 'Please fill in your name and testimonial.'
  String get testiFormErrorRequired => 'Please fill in your name and testimonial.';

  /// en: 'Thank you! Your testimonial has been submitted and I'll review it shortly.'
  String get testiFormSuccess =>
      'Thank you! Your testimonial has been submitted and I\'ll review it shortly.';

  /// en: 'Submit testimonial'
  String get testiFormSubmit => 'Submit testimonial';

  /// en: 'January 2025'
  String get testi0Date => 'January 2025';

  /// en: 'I had the pleasure of working closely with Tomás for 2.5 years on a variety of projects, including the development of a complex Android native app that integrated an NDK-based machine learning model.'
  String get testi0P0 =>
      'I had the pleasure of working closely with Tomás for 2.5 years on a variety of projects, including the development of a complex Android native app that integrated an NDK-based machine learning model.';

  /// en: 'Throughout our time working together, he demonstrated exceptional technical expertise, particularly as a mobile Flutter developer, where his contributions elevated our capabilities in every area of the mobile stack.'
  String get testi0P1 =>
      'Throughout our time working together, he demonstrated exceptional technical expertise, particularly as a mobile Flutter developer, where his contributions elevated our capabilities in every area of the mobile stack.';

  /// en: 'One of his standout accomplishments was designing and implementing a robust CI/CD pipeline that streamlined our development process. I strongly recommend him to any team looking for a talented, forward-thinking mobile developer.'
  String get testi0P2 =>
      'One of his standout accomplishments was designing and implementing a robust CI/CD pipeline that streamlined our development process. I strongly recommend him to any team looking for a talented, forward-thinking mobile developer.';

  /// en: 'October 2025'
  String get testi1Date => 'October 2025';

  /// en: 'I'm excited to recommend Tomás as an outstanding software engineer. I've had the unique privilege of working alongside Tomás at IT-TechGroup and later leading him as Team Lead at SportsVisio, witnessing his remarkable evolution from promising junior developer to all-star engineer.'
  String get testi1P0 =>
      'I\'m excited to recommend Tomás as an outstanding software engineer. I\'ve had the unique privilege of working alongside Tomás at IT-TechGroup and later leading him as Team Lead at SportsVisio, witnessing his remarkable evolution from promising junior developer to all-star engineer.';

  /// en: 'What distinguishes Tomás is his unwavering reliability in delivering high-quality solutions. His work on background TUS upload optimization and Bloc-based architecture rewrite at SportsVisio exemplifies his ability to tackle complex, high-impact challenges.'
  String get testi1P1 =>
      'What distinguishes Tomás is his unwavering reliability in delivering high-quality solutions. His work on background TUS upload optimization and Bloc-based architecture rewrite at SportsVisio exemplifies his ability to tackle complex, high-impact challenges.';

  /// en: 'Tomás thrives on difficult problems that would intimidate most engineers. I could confidently take holidays knowing he'd handle any critical issue. Any organisation would be fortunate to have Tomás on their most challenging projects.'
  String get testi1P2 =>
      'Tomás thrives on difficult problems that would intimidate most engineers. I could confidently take holidays knowing he\'d handle any critical issue. Any organisation would be fortunate to have Tomás on their most challenging projects.';

  /// en: 'January 2025'
  String get testi2Date => 'January 2025';

  /// en: 'I am thrilled to recommend Tomás Sasovsky as an exceptional Flutter Developer. Over the past three years, I've had the pleasure of working with Tomás as both a coworker and his team lead, and his contributions to our team have been invaluable.'
  String get testi2P0 =>
      'I am thrilled to recommend Tomás Sasovsky as an exceptional Flutter Developer. Over the past three years, I\'ve had the pleasure of working with Tomás as both a coworker and his team lead, and his contributions to our team have been invaluable.';

  /// en: 'Tomás brings deep expertise in Flutter and mobile development, consistently delivering high-quality applications. His problem-solving skills and ability to write clean, scalable code have driven the success of numerous projects.'
  String get testi2P1 =>
      'Tomás brings deep expertise in Flutter and mobile development, consistently delivering high-quality applications. His problem-solving skills and ability to write clean, scalable code have driven the success of numerous projects.';

  /// en: 'What truly sets Tomás apart is his collaborative spirit and dedication. He is a natural team player who shares knowledge generously, mentors junior developers, and fosters a positive work environment.'
  String get testi2P2 =>
      'What truly sets Tomás apart is his collaborative spirit and dedication. He is a natural team player who shares knowledge generously, mentors junior developers, and fosters a positive work environment.';

  /// en: 'November 2021'
  String get testi3Date => 'November 2021';

  /// en: 'Tomás is a very talented engineer. He has a solid knowledge of Flutter. He is very committed when he has project responsibilities. I recommend him as a co-worker or project leader, since he is always willing to learn more and help in a totally selfless way.'
  String get testi3P0 =>
      'Tomás is a very talented engineer. He has a solid knowledge of Flutter. He is very committed when he has project responsibilities. I recommend him as a co-worker or project leader, since he is always willing to learn more and help in a totally selfless way.';

  /// en: 'Full-Stack Developer — El Dorado P2P'
  String get exp0Title => 'Full-Stack Developer — El Dorado P2P';

  /// en: 'Feb 2025 — Sep 2025 · Buenos Aires (Hybrid)'
  String get exp0Range => 'Feb 2025 — Sep 2025 · Buenos Aires (Hybrid)';

  /// en: 'Built a public-facing TypeScript API for crypto-to-fiat exchanges across LATAM. Implemented U.S. bank account opening/linking to crypto wallets. Modularized the Flutter app for scalability and testability.'
  String get exp0Desc =>
      'Built a public-facing TypeScript API for crypto-to-fiat exchanges across LATAM. Implemented U.S. bank account opening/linking to crypto wallets. Modularized the Flutter app for scalability and testability.';

  /// en: 'Senior Flutter Engineer — SportsVisio'
  String get exp1Title => 'Senior Flutter Engineer — SportsVisio';

  /// en: 'Jan 2022 — Feb 2025 · Remote (US)'
  String get exp1Range => 'Jan 2022 — Feb 2025 · Remote (US)';

  /// en: 'Shipped SV Manager with background TUS uploads (−30% upload time). Delivered dual-view synchronized playback for 1200+ monthly users. Led Bloc-based rewrite (−35% code size). Built Android tracking with Kalman/Hungarian algorithms for single-angle recording.'
  String get exp1Desc =>
      'Shipped SV Manager with background TUS uploads (−30% upload time). Delivered dual-view synchronized playback for 1200+ monthly users. Led Bloc-based rewrite (−35% code size). Built Android tracking with Kalman/Hungarian algorithms for single-angle recording.';

  /// en: 'Team Lead, Senior Flutter Engineer — VisionBox'
  String get exp2Title => 'Team Lead, Senior Flutter Engineer — VisionBox';

  /// en: 'Jan 2024 — Jun 2024 · Remote (Canada)'
  String get exp2Range => 'Jan 2024 — Jun 2024 · Remote (Canada)';

  /// en: 'Led a team of four; integrated Health Connect/HealthKit for AI insights. Implemented KYC with Google ML Kit; Face verification pipeline; Subscriptions via RevenueCat.'
  String get exp2Desc =>
      'Led a team of four; integrated Health Connect/HealthKit for AI insights. Implemented KYC with Google ML Kit; Face verification pipeline; Subscriptions via RevenueCat.';

  /// en: 'Software Engineer (Freelance) — CourtAvenue'
  String get exp3Title => 'Software Engineer (Freelance) — CourtAvenue';

  /// en: 'Jul 2023 — Sep 2023 · Remote (US)'
  String get exp3Range => 'Jul 2023 — Sep 2023 · Remote (US)';

  /// en: 'Built Genjo (ChatGPT web wrapper) with Express/React; delivered ApiConnect in Flutter; internal tooling for multi-package repos; AI-driven passport/visa reader.'
  String get exp3Desc =>
      'Built Genjo (ChatGPT web wrapper) with Express/React; delivered ApiConnect in Flutter; internal tooling for multi-package repos; AI-driven passport/visa reader.';

  /// en: 'Flutter Engineer — Creative Advanced Technologies'
  String get exp4Title => 'Flutter Engineer — Creative Advanced Technologies';

  /// en: 'Sep 2021 — Mar 2022 · Remote (UAE)'
  String get exp4Range => 'Sep 2021 — Mar 2022 · Remote (UAE)';

  /// en: 'Launched food ordering and delivery tracking apps (50K+ downloads, 4.5★). Google Maps integration and backend coordination.'
  String get exp4Desc =>
      'Launched food ordering and delivery tracking apps (50K+ downloads, 4.5★). Google Maps integration and backend coordination.';

  /// en: 'Flutter Engineer — It-TechGroup'
  String get exp5Title => 'Flutter Engineer — It-TechGroup';

  /// en: 'Jan 2021 — Nov 2021 · Remote (AR)'
  String get exp5Range => 'Jan 2021 — Nov 2021 · Remote (AR)';

  /// en: 'Built a Flutter plugin to integrate MercadoPago Checkout SDK for Android/iOS (Java/Swift). Set up CI/CD for automated builds and tests.'
  String get exp5Desc =>
      'Built a Flutter plugin to integrate MercadoPago Checkout SDK for Android/iOS (Java/Swift). Set up CI/CD for automated builds and tests.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on AppLocalizations {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'heroIntro' =>
        'I design and ship Flutter apps, the APIs behind them, and open-source tools teams reuse. Fourteen products launched with clients on three continents.',
      'heroHeadline' => 'Flutter and product engineering for product teams',
      'selectedWork' => 'Selected projects',
      'viewAllProjects' => 'See all projects',
      'menuLabel' => 'Menu',
      'themeToggle' => 'Toggle color theme',
      'skipToContent' => 'Skip to content',
      'previousTestimonial' => 'Previous testimonial',
      'nextTestimonial' => 'Next testimonial',
      'testimonialNumber' => ({required Object number}) => 'Testimonial ${number}',
      'closeProject' => 'Close project',
      'metaTitleHome' => 'Flutter engineer for hire — Tomás Sasovsky',
      'metaTitleProjects' => 'Projects — Tomás Sasovsky',
      'metaTitleContact' => 'Contact — Tomás Sasovsky',
      'metaTitleBookMeeting' => 'Book a meeting — Tomás Sasovsky',
      'siteTagline' => 'Sr. Flutter & Backend Engineer',
      'siteLocation' => 'Buenos Aires, Argentina',
      'navAbout' => 'About',
      'navProjects' => 'Projects',
      'navContact' => 'Contact',
      'navBook' => 'Book a meeting',
      'navWork' => 'Work',
      'navServices' => 'Services',
      'heroBadge' => 'Open for new product work',
      'heroPrimaryCta' => 'Book a meeting',
      'heroSecondaryCta' => 'See the projects',
      'heroFloatLabel' => 'Shipped',
      'heroFloatValue' => '14+ products',
      'heroFloatDetail' => 'Apps, APIs, and open-source tools',
      'statYearsExperience' => 'Years experience',
      'statProjectsShipped' => 'Projects shipped',
      'statContinentsServed' => 'Continents served',
      'statBugsSquashed' => 'Bugs squashed',
      'sectionAbout' => 'About',
      'sectionWhoIAm' => 'Product teams and shipping',
      'sectionAboutSubtitle' => 'Product teams that need a senior engineer who ships end to end.',
      'sectionServices' => 'Services',
      'sectionWhatIDo' => 'Engineering services',
      'sectionExperience' => 'Clients',
      'sectionTrustedBy' => 'Client teams',
      'sectionTestimonials' => 'References',
      'sectionWhatPeopleSay' => 'Client references',
      'chaptersTitle' => 'Portfolio product chapters',
      'chaptersLead' =>
        'Real covers from apps I helped ship: wallets, sports video, and study abroad.',
      'chapter0Title' => 'SportsVisio Manager',
      'chapter0Body' =>
        'Publish schedules and upload game video so SportsVisio can turn footage into stats and highlights.',
      'chapter1Title' => 'APIConnect',
      'chapter1Body' =>
        'Consumer app for API Abroad with production CI/CD, secure auth, and a clear onboarding path.',
      'chapter2Title' => 'TAZA Express',
      'chapter2Body' =>
        'Food ordering and delivery tracking with map integrations and predictable order states.',
      'statementText' =>
        'I take a product from the first Flutter screen to a stable backend, then leave the team with code they can keep shipping.',
      'closeTitle' => 'Book a meeting',
      'closeLead' => 'Tell me about the product. We pick a time and leave with a clear next step.',
      'footerLede' => 'Senior Flutter and backend engineer in Buenos Aires.',
      'footerColWork' => 'Work',
      'footerColConnect' => 'Connect',
      'portfolioLabel' => 'Portfolio',
      'projectsHeading' => 'Projects',
      'projectsSubtitle' =>
        ({required int projectCount}) =>
            '${projectCount} projects across mobile, backend, and open source.',
      'filterAll' => 'All',
      'filterApps' => 'Apps',
      'filterOss' => 'OSS / Tools',
      'projectsCtaApps' => 'Also check out my apps →',
      'projectsCtaOss' => 'Also check out my OSS & tools →',
      'projectUnreleased' => 'Unreleased',
      'contactGetInTouch' => 'Get in touch',
      'contactHeading' => 'Contact',
      'contactSubtitle' => 'Let\'s work together on something great.',
      'contactBookTitle' => 'Book a meeting',
      'contactBookLine1' => 'Pick a time that works for you.',
      'contactBookLine2' => 'You\'ll get a confirmation and a video meeting link automatically.',
      'contactScheduleCall' => 'Schedule a call →',
      'bookingMeetingTitle' => 'Intro call',
      'bookingMeetingDuration' => '30 min',
      'bookingSelectDateTime' => 'Select a Date & Time',
      'bookingStepDateTitle' => 'Choose a date',
      'bookingStepTimeTitle' => 'Choose a time',
      'bookingStepDate' => 'Date',
      'bookingStepTime' => 'Time',
      'bookingStepDetails' => 'Details',
      'bookingChangeDate' => 'Change date',
      'bookingPickDateHint' => 'Select a highlighted date to see available times.',
      'bookingConfirmTime' => 'Confirm',
      'bookingEnterDetails' => 'Enter Details',
      'bookingBack' => 'Back',
      'bookingTimezoneLabel' => 'Time zone',
      'bookingHostHoursHint' =>
        ({required int startHour, required int endHour}) =>
            'Availability is based on Buenos Aires business hours (${startHour}:00–${endHour}:00).',
      'bookingTime' => 'Available times',
      'bookingLoadingSlots' => 'Loading times…',
      'bookingNoSlots' => 'No times available on this date. Try another day.',
      'bookingSelected' => 'Selected',
      'bookingNotes' => 'Notes (optional)',
      'bookingNotesHint' => 'Anything you\'d like me to know before we meet…',
      'bookingConfirm' => 'Book meeting',
      'bookingBooking' => 'Booking…',
      'bookingSuccess' =>
        'You\'re booked — check your email for the calendar invite and meeting link.',
      'bookingSuccessCtaAbout' => 'Back to about',
      'bookingSuccessCtaWork' => 'See my work →',
      'bookingSuccessCtaOss' => 'Open source & tools →',
      'bookingErrorGeneric' => 'Something went wrong. Please try again.',
      'bookingErrorRequired' => 'Please pick a time and fill in your name and email.',
      'bookingErrorConflict' => 'That time was just taken. Please pick another slot.',
      'bookingPrevMonth' => 'Previous month',
      'bookingNextMonth' => 'Next month',
      'contactOnlineTitle' => 'Find me online',
      'contactOnlineBody' =>
        'Reach out directly — always happy to chat about Flutter, interesting projects, or new opportunities.',
      'contactFormTitle' => 'Send a message',
      'contactFormDesc' => 'Fill out the form and I\'ll get back to you within a day or two.',
      'formName' => 'Name',
      'formNameHint' => 'Your name',
      'formEmail' => 'Email',
      'formEmailHint' => 'your@email.com',
      'formSubject' => 'Subject',
      'formSubjectHint' => 'What\'s this about?',
      'formMessage' => 'Message',
      'formMessageHint' => 'Tell me about your project, idea, or just say hi…',
      'formSend' => 'Send Message',
      'formSending' => 'Sending…',
      'formSuccess' => 'Message sent — I\'ll get back to you shortly.',
      'formErrorGeneric' => 'Something went wrong. Please try again.',
      'formErrorRequired' => 'Please fill in all fields.',
      'formErrorEmail' => 'Please enter a valid email address.',
      'footerCopyright' => ({required int year}) => '© ${year} Tomás Sasovsky · Built with ',
      'langSwitchEnglish' => 'EN',
      'langSwitchSpanish' => 'ES',
      'langSwitchLabel' => 'Language',
      'about' =>
        'I enjoy taking ideas from "wouldn\'t it be cool if..." to something real that people can use. I love understanding how systems work, solving difficult problems, and building products that make an impact.',
      'svc0Title' => 'Mobile app development',
      'svc0Desc' =>
        'Design and build reliable iOS/Android apps with modern architecture and great UX.',
      'svc1Title' => 'Backend & API development',
      'svc1Desc' => 'TypeScript/Node.js services, REST APIs, authentication, payments, and docs.',
      'svc2Title' => 'Web apps & front-end',
      'svc2Desc' =>
        'Responsive, accessible interfaces with performance in mind across all devices.',
      'svc3Title' => 'Integrations & DevOps',
      'svc3Desc' =>
        'Product integrations, monitoring, and CI/CD pipelines for dependable releases.',
      'svc4Title' => 'Open source contributions',
      'svc4Desc' =>
        'Active contributor to community tools and libraries; maintaining and shipping OSS.',
      'labelGooglePlay' => 'Google Play',
      'labelAppStore' => 'App Store',
      'labelWebsite' => 'Website',
      'labelDocumentation' => 'Documentation',
      'labelGithub' => 'GitHub',
      'labelDiscord' => 'Discord',
      'proj0Title' => 'El Dorado P2P',
      'proj0Desc' =>
        'A Stablecoin SuperApp for LATAM offering a USD wallet and a peer-to-peer marketplace across 70+ finance apps (PayPal, Zelle, PIX, MercadoPago, Nequi, and more). Built for reliability and ease of use to move value across borders, protect savings in USD, and enable P2P merchant workflows.',
      'proj1Title' => 'SportsVisio App',
      'proj1Desc' =>
        'SportsVisio delivers player stats, analysis, and highlights in a secure, simple-to-use app to elevate your game with game-changing AI technology.',
      'proj2Title' => 'SportsVisio Manager',
      'proj2Desc' =>
        'Publish schedules and upload game video. SportsVisio converts footage into player stats and highlights for easy review in the SportsVisio app.',
      'proj3Title' => 'SportsVisio Track',
      'proj3Desc' =>
        'Experimental native Android app for single-phone player/ball tracking. YOLO + MOT (Kalman + Hungarian), homography for court mapping. Kotlin (CameraX/MediaCodec), real-time and low power.',
      'proj4Title' => 'APIConnect',
      'proj4Desc' =>
        'Consumer app for API Abroad built with a modern stack and production-ready CI/CD. Emphasis on secure auth, dependable releases, and crisp UX to guide users through program discovery and onboarding.',
      'proj5Title' => 'TAZA Express',
      'proj5Desc' =>
        'Food ordering and delivery tracking for a high-volume marketplace. Implemented map integrations and streamlined order states for a predictable end-to-end experience.',
      'proj6Title' => 'Genjo',
      'proj6Desc' =>
        'AI-powered platform designed to transform browsers into buyers, enhance customer interactions, and generate leads. Offers personalised, 24/7 customer engagement, boosting conversions and average order values while reducing returns.',
      'proj7Title' => 'Genomii',
      'proj7Desc' =>
        'Health insights and guidance with device integrations and privacy-first design. Responsibilities covered integrations, subscriptions, and KYC/verification flows.',
      'proj8Title' => 'Go Router Guards',
      'proj8Desc' =>
        'Flexible and extensible guard system for Go Router with composable boolean logic and type-safe routes. Supports ALL/ANY/ONE-OF combinations, redirect semantics, and a GuardedRoute mixin. Includes examples and tests for robust, reusable route protection.',
      'proj9Title' => 'Radio Horizon (Dart)',
      'proj9Desc' =>
        'Discord radio playing bot with powerful song recognition technology. Identifies and announces songs currently playing on the radio, making it easy to keep track of your favourite tunes.',
      'proj10Title' => 'ncnn.dart',
      'proj10Desc' =>
        'Dart FFI bindings and tooling around Tencent NCNN for on-device neural inference. Targets mobile and desktop with zero-copy buffers where possible and pragmatic model loading. Useful for small, fast CNNs without heavyweight runtimes.',
      'proj11Title' => 'pytorch.dart',
      'proj11Desc' =>
        'Experimental Dart bindings for LibTorch/PyTorch to enable native tensor ops and model execution. Explores FFI surfaces for tensors, autograd, and model invocation from Flutter. Aimed at research/prototyping.',
      'proj12Title' => 'automatic_version_upgrader.dart',
      'proj12Desc' =>
        'CLI helper to automatically bump Dart/Flutter package versions and changelogs. Parses conventional commits, updates pubspec, and generates changelog entries with semantic versioning. Designed to fit CI pipelines.',
      'proj13Title' => 'tus_client',
      'proj13Desc' =>
        'Dart client for the TUS resumable upload protocol with reliable, restartable uploads. Handles chunking, retries, and metadata, with pluggable storage for resumption across app restarts. Great for large files and flaky networks.',
      'proj14Title' => 'radio-browser-api.dart',
      'proj14Desc' =>
        'Dart wrapper around the Radio Browser open API for discovering and streaming internet radio stations. Supports search by name, country, language, and tag, with typed models and a simple async interface.',
      'proj15Title' => 'project-cover',
      'proj15Desc' =>
        'A Claude skill and Cursor rule for generating consistent 1920×1080 cover cards for software projects. Enforces a fixed portfolio layout while the AI picks a fresh palette and procedural mark per project — with Pillow rendering and install docs for Claude Code and Cursor.',
      'testiPageTitle' => 'Leave a Testimonial — Tomás Sasovsky',
      'testiPageHeading' => 'Leave a testimonial',
      'testiPageSubtitle' =>
        'If we\'ve worked together and you\'d like to share a few words, I\'d really appreciate it. Your feedback helps others understand what it\'s like to collaborate with me.',
      'testiPageExamplesTitle' => 'What others have said',
      'testiPageExamplesDesc' =>
        'Here are a few examples from past colleagues and clients — there\'s no required format, just write in your own words.',
      'testiPageFormTitle' => 'Your testimonial',
      'testiPageFormDesc' =>
        'I\'ll review it and add it to the site if it\'s a good fit. A sentence or two is great — a paragraph or more is even better.',
      'testiFormName' => 'Your name *',
      'testiFormNameHint' => 'Jane Smith',
      'testiFormRole' => 'Role / Company',
      'testiFormRoleHint' => 'CTO at Acme Corp (optional)',
      'testiFormLinkedin' => 'LinkedIn profile URL',
      'testiFormLinkedinHint' => 'https://linkedin.com/in/yourprofile (optional)',
      'testiFormTestimonial' => 'Your testimonial *',
      'testiFormTestimonialHint' =>
        'Write freely — a few sentences to a few paragraphs is perfect. Feel free to mention the project we worked on, what stood out, and anything you\'d tell someone considering working with me.',
      'testiFormErrorRequired' => 'Please fill in your name and testimonial.',
      'testiFormSuccess' =>
        'Thank you! Your testimonial has been submitted and I\'ll review it shortly.',
      'testiFormSubmit' => 'Submit testimonial',
      'testi0Date' => 'January 2025',
      'testi0P0' =>
        'I had the pleasure of working closely with Tomás for 2.5 years on a variety of projects, including the development of a complex Android native app that integrated an NDK-based machine learning model.',
      'testi0P1' =>
        'Throughout our time working together, he demonstrated exceptional technical expertise, particularly as a mobile Flutter developer, where his contributions elevated our capabilities in every area of the mobile stack.',
      'testi0P2' =>
        'One of his standout accomplishments was designing and implementing a robust CI/CD pipeline that streamlined our development process. I strongly recommend him to any team looking for a talented, forward-thinking mobile developer.',
      'testi1Date' => 'October 2025',
      'testi1P0' =>
        'I\'m excited to recommend Tomás as an outstanding software engineer. I\'ve had the unique privilege of working alongside Tomás at IT-TechGroup and later leading him as Team Lead at SportsVisio, witnessing his remarkable evolution from promising junior developer to all-star engineer.',
      'testi1P1' =>
        'What distinguishes Tomás is his unwavering reliability in delivering high-quality solutions. His work on background TUS upload optimization and Bloc-based architecture rewrite at SportsVisio exemplifies his ability to tackle complex, high-impact challenges.',
      'testi1P2' =>
        'Tomás thrives on difficult problems that would intimidate most engineers. I could confidently take holidays knowing he\'d handle any critical issue. Any organisation would be fortunate to have Tomás on their most challenging projects.',
      'testi2Date' => 'January 2025',
      'testi2P0' =>
        'I am thrilled to recommend Tomás Sasovsky as an exceptional Flutter Developer. Over the past three years, I\'ve had the pleasure of working with Tomás as both a coworker and his team lead, and his contributions to our team have been invaluable.',
      'testi2P1' =>
        'Tomás brings deep expertise in Flutter and mobile development, consistently delivering high-quality applications. His problem-solving skills and ability to write clean, scalable code have driven the success of numerous projects.',
      'testi2P2' =>
        'What truly sets Tomás apart is his collaborative spirit and dedication. He is a natural team player who shares knowledge generously, mentors junior developers, and fosters a positive work environment.',
      'testi3Date' => 'November 2021',
      'testi3P0' =>
        'Tomás is a very talented engineer. He has a solid knowledge of Flutter. He is very committed when he has project responsibilities. I recommend him as a co-worker or project leader, since he is always willing to learn more and help in a totally selfless way.',
      'exp0Title' => 'Full-Stack Developer — El Dorado P2P',
      'exp0Range' => 'Feb 2025 — Sep 2025 · Buenos Aires (Hybrid)',
      'exp0Desc' =>
        'Built a public-facing TypeScript API for crypto-to-fiat exchanges across LATAM. Implemented U.S. bank account opening/linking to crypto wallets. Modularized the Flutter app for scalability and testability.',
      'exp1Title' => 'Senior Flutter Engineer — SportsVisio',
      'exp1Range' => 'Jan 2022 — Feb 2025 · Remote (US)',
      'exp1Desc' =>
        'Shipped SV Manager with background TUS uploads (−30% upload time). Delivered dual-view synchronized playback for 1200+ monthly users. Led Bloc-based rewrite (−35% code size). Built Android tracking with Kalman/Hungarian algorithms for single-angle recording.',
      'exp2Title' => 'Team Lead, Senior Flutter Engineer — VisionBox',
      'exp2Range' => 'Jan 2024 — Jun 2024 · Remote (Canada)',
      'exp2Desc' =>
        'Led a team of four; integrated Health Connect/HealthKit for AI insights. Implemented KYC with Google ML Kit; Face verification pipeline; Subscriptions via RevenueCat.',
      'exp3Title' => 'Software Engineer (Freelance) — CourtAvenue',
      'exp3Range' => 'Jul 2023 — Sep 2023 · Remote (US)',
      'exp3Desc' =>
        'Built Genjo (ChatGPT web wrapper) with Express/React; delivered ApiConnect in Flutter; internal tooling for multi-package repos; AI-driven passport/visa reader.',
      'exp4Title' => 'Flutter Engineer — Creative Advanced Technologies',
      'exp4Range' => 'Sep 2021 — Mar 2022 · Remote (UAE)',
      'exp4Desc' =>
        'Launched food ordering and delivery tracking apps (50K+ downloads, 4.5★). Google Maps integration and backend coordination.',
      'exp5Title' => 'Flutter Engineer — It-TechGroup',
      'exp5Range' => 'Jan 2021 — Nov 2021 · Remote (AR)',
      'exp5Desc' =>
        'Built a Flutter plugin to integrate MercadoPago Checkout SDK for Android/iOS (Java/Swift). Set up CI/CD for automated builds and tests.',
      _ => null,
    };
  }
}
