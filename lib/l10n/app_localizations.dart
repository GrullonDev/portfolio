import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'GrullonDev Portfolio'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get navProjects;

  /// No description provided for @navAbout.
  ///
  /// In en, this message translates to:
  /// **'Journey'**
  String get navAbout;

  /// No description provided for @navServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get navServices;

  /// No description provided for @navContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get navContact;

  /// No description provided for @homeCtaContact.
  ///
  /// In en, this message translates to:
  /// **'Tell me about your project'**
  String get homeCtaContact;

  /// No description provided for @homeCtaProjects.
  ///
  /// In en, this message translates to:
  /// **'View my projects'**
  String get homeCtaProjects;

  /// No description provided for @homeCtaSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule a meeting'**
  String get homeCtaSchedule;

  /// No description provided for @homeCtaWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Chat on WhatsApp'**
  String get homeCtaWhatsapp;

  /// No description provided for @homeSocialProof.
  ///
  /// In en, this message translates to:
  /// **'I\'ve built apps for productivity, finance, and entertainment, helping companies and individuals launch their ideas with Flutter.'**
  String get homeSocialProof;

  /// No description provided for @homeRoleTagline.
  ///
  /// In en, this message translates to:
  /// **'Transforming ideas into high-performance digital products.'**
  String get homeRoleTagline;

  /// No description provided for @homeValuePropShort.
  ///
  /// In en, this message translates to:
  /// **'Based in Guatemala · Remote projects · Spanish & English'**
  String get homeValuePropShort;

  /// No description provided for @homeDifferentiator.
  ///
  /// In en, this message translates to:
  /// **'Specialist in productivity apps with Flutter'**
  String get homeDifferentiator;

  /// No description provided for @homeValueProp.
  ///
  /// In en, this message translates to:
  /// **'Save time and costs with cross-platform apps. I work remotely with clients worldwide.'**
  String get homeValueProp;

  /// No description provided for @homeCtaBudget.
  ///
  /// In en, this message translates to:
  /// **'Request a free quote'**
  String get homeCtaBudget;

  /// No description provided for @homeTestimonialParroquia.
  ///
  /// In en, this message translates to:
  /// **'“Jorge helped us launch our app faster than expected.” — Parroquia'**
  String get homeTestimonialParroquia;

  /// No description provided for @projectsMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile Apps'**
  String get projectsMobile;

  /// No description provided for @projectsWeb.
  ///
  /// In en, this message translates to:
  /// **'Web Projects'**
  String get projectsWeb;

  /// No description provided for @projectsPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal / Experimental'**
  String get projectsPersonal;

  /// No description provided for @projectFinanceDesc.
  ///
  /// In en, this message translates to:
  /// **'Helps users control their monthly budget with clear reports and achievable goals.'**
  String get projectFinanceDesc;

  /// No description provided for @projectPomodoroDesc.
  ///
  /// In en, this message translates to:
  /// **'Improve focus with timed sessions and simple stats for students and professionals.'**
  String get projectPomodoroDesc;

  /// No description provided for @projectTropigasName.
  ///
  /// In en, this message translates to:
  /// **'Tropigas Internal App (Private Demo)'**
  String get projectTropigasName;

  /// No description provided for @projectTropigasDesc.
  ///
  /// In en, this message translates to:
  /// **'Internal platform to digitize processes and cut manual work. Demo under NDA — request controlled access.'**
  String get projectTropigasDesc;

  /// No description provided for @projectATSTitle.
  ///
  /// In en, this message translates to:
  /// **'ATS - Applicant Tracking System'**
  String get projectATSTitle;

  /// No description provided for @projectATSDesc.
  ///
  /// In en, this message translates to:
  /// **'Applicant tracking system for recruiters and HR professionals.'**
  String get projectATSDesc;

  /// No description provided for @projectATSO.
  ///
  /// In en, this message translates to:
  /// **'Develop a mobile platform for tracking candidates for recruiters and HR professionals.'**
  String get projectATSO;

  /// No description provided for @projectATSC.
  ///
  /// In en, this message translates to:
  /// **'A key challenge was designing an intuitive and efficient interface that allowed recruiters to manage multiple candidates and selection processes simultaneously.'**
  String get projectATSC;

  /// No description provided for @aboutBio.
  ///
  /// In en, this message translates to:
  /// **'Software Developer with over 6 years of experience, specializing in creating high-impact mobile and web applications. My focus is on clean architecture, scalability, and delivering real business value through innovative technological solutions. Passionate about the Flutter ecosystem and full-stack development.'**
  String get aboutBio;

  /// No description provided for @tech.
  ///
  /// In en, this message translates to:
  /// **'Technologies'**
  String get tech;

  /// No description provided for @projectObjective.
  ///
  /// In en, this message translates to:
  /// **'Objective'**
  String get projectObjective;

  /// No description provided for @projectChallenges.
  ///
  /// In en, this message translates to:
  /// **'Challenges'**
  String get projectChallenges;

  /// No description provided for @projectSolution.
  ///
  /// In en, this message translates to:
  /// **'Solution'**
  String get projectSolution;

  /// No description provided for @projectLearning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get projectLearning;

  /// No description provided for @btnGooglePlay.
  ///
  /// In en, this message translates to:
  /// **'Google Play'**
  String get btnGooglePlay;

  /// No description provided for @btnGithub.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get btnGithub;

  /// No description provided for @btnDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo'**
  String get btnDemo;

  /// No description provided for @btnRequestBeta.
  ///
  /// In en, this message translates to:
  /// **'Request beta'**
  String get btnRequestBeta;

  /// No description provided for @btnDownloadCV.
  ///
  /// In en, this message translates to:
  /// **'Download CV'**
  String get btnDownloadCV;

  /// No description provided for @whatIDoTitle.
  ///
  /// In en, this message translates to:
  /// **'What I do'**
  String get whatIDoTitle;

  /// No description provided for @whatIDoBullet1.
  ///
  /// In en, this message translates to:
  /// **'Cross-platform mobile app development (iOS/Android).'**
  String get whatIDoBullet1;

  /// No description provided for @whatIDoBullet2.
  ///
  /// In en, this message translates to:
  /// **'API and Firebase integration (Auth, Firestore, Cloud Functions).'**
  String get whatIDoBullet2;

  /// No description provided for @whatIDoBullet3.
  ///
  /// In en, this message translates to:
  /// **'UI/UX design and performance optimization.'**
  String get whatIDoBullet3;

  /// No description provided for @whatIDoCtaTalk.
  ///
  /// In en, this message translates to:
  /// **'Let\'s talk about your project 🚀'**
  String get whatIDoCtaTalk;

  /// No description provided for @whatIDoResponseSla.
  ///
  /// In en, this message translates to:
  /// **'Reply within 24h · Free quote'**
  String get whatIDoResponseSla;

  /// No description provided for @contactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contactTitle;

  /// No description provided for @contactPersonal.
  ///
  /// In en, this message translates to:
  /// **'I\'d love to hear your idea and help you make it real.'**
  String get contactPersonal;

  /// No description provided for @contactPickOption.
  ///
  /// In en, this message translates to:
  /// **'Choose a quick option or send me a message using the form.'**
  String get contactPickOption;

  /// No description provided for @contactBtnCalendar.
  ///
  /// In en, this message translates to:
  /// **'Schedule on Google Calendar'**
  String get contactBtnCalendar;

  /// No description provided for @contactBtnWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get contactBtnWhatsapp;

  /// No description provided for @contactBtnEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get contactBtnEmail;

  /// No description provided for @contactFormName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get contactFormName;

  /// No description provided for @contactFormEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get contactFormEmail;

  /// No description provided for @contactFormMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get contactFormMessage;

  /// No description provided for @contactSend.
  ///
  /// In en, this message translates to:
  /// **'Open email draft'**
  String get contactSend;

  /// No description provided for @contactEmailUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not open an email draft. You can copy the address below.'**
  String get contactEmailUnavailable;

  /// No description provided for @contactEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'Portfolio project inquiry'**
  String get contactEmailSubject;

  /// No description provided for @contactCopyEmail.
  ///
  /// In en, this message translates to:
  /// **'Copy email address'**
  String get contactCopyEmail;

  /// No description provided for @contactEmailCopied.
  ///
  /// In en, this message translates to:
  /// **'Email address copied'**
  String get contactEmailCopied;

  /// No description provided for @contactCalendarOptional.
  ///
  /// In en, this message translates to:
  /// **'Schedule a meeting (optional)'**
  String get contactCalendarOptional;

  /// No description provided for @contactFormIntro.
  ///
  /// In en, this message translates to:
  /// **'Tell me about your project. The form opens a draft in your email app.'**
  String get contactFormIntro;

  /// No description provided for @contactWhatsAppPrefill.
  ///
  /// In en, this message translates to:
  /// **'Hi Jorge, I\'d like to talk about a project.'**
  String get contactWhatsAppPrefill;

  /// No description provided for @contactEmailCopyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Select the email address to copy it manually.'**
  String get contactEmailCopyUnavailable;

  /// No description provided for @contactErrorNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get contactErrorNameRequired;

  /// No description provided for @contactErrorEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get contactErrorEmailRequired;

  /// No description provided for @contactErrorEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get contactErrorEmailInvalid;

  /// No description provided for @contactErrorMessageRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a message'**
  String get contactErrorMessageRequired;

  /// No description provided for @contactSentOk.
  ///
  /// In en, this message translates to:
  /// **'Message sent successfully.'**
  String get contactSentOk;

  /// No description provided for @contactHeroHeadline.
  ///
  /// In en, this message translates to:
  /// **'I\'d love to hear your idea and help you '**
  String get contactHeroHeadline;

  /// No description provided for @contactHeroAction.
  ///
  /// In en, this message translates to:
  /// **'make it real'**
  String get contactHeroAction;

  /// No description provided for @contactOptionQuick.
  ///
  /// In en, this message translates to:
  /// **'Choose a quick option or send me a message using the form.'**
  String get contactOptionQuick;

  /// No description provided for @contactSla.
  ///
  /// In en, this message translates to:
  /// **'Reply within 24h 🚀  |  Spanish & English 🌍'**
  String get contactSla;

  /// No description provided for @contactBtnCalendarLong.
  ///
  /// In en, this message translates to:
  /// **'Schedule on Google Calendar'**
  String get contactBtnCalendarLong;

  /// No description provided for @contactBtnWhatsappLong.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get contactBtnWhatsappLong;

  /// No description provided for @contactBtnEmailLong.
  ///
  /// In en, this message translates to:
  /// **'Direct Email'**
  String get contactBtnEmailLong;

  /// No description provided for @contactFormClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic Form'**
  String get contactFormClassic;

  /// No description provided for @contactLinkedInPrompt.
  ///
  /// In en, this message translates to:
  /// **'Want to see more details of my journey and recommendations?'**
  String get contactLinkedInPrompt;

  /// No description provided for @contactLinkedInBtn.
  ///
  /// In en, this message translates to:
  /// **'View full profile on LinkedIn'**
  String get contactLinkedInBtn;

  /// No description provided for @servicesTitle.
  ///
  /// In en, this message translates to:
  /// **'How I can help'**
  String get servicesTitle;

  /// No description provided for @servicesIntro.
  ///
  /// In en, this message translates to:
  /// **'Three ways to work together, depending on where your product is today.'**
  String get servicesIntro;

  /// No description provided for @featuredProjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Featured Projects'**
  String get featuredProjectsTitle;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @featuredProjectsComingSoonDesc.
  ///
  /// In en, this message translates to:
  /// **'Featured projects will be added'**
  String get featuredProjectsComingSoonDesc;

  /// No description provided for @ctaReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to start your project?'**
  String get ctaReady;

  /// No description provided for @ctaContact.
  ///
  /// In en, this message translates to:
  /// **'Contact me'**
  String get ctaContact;

  /// No description provided for @ctaInvite.
  ///
  /// In en, this message translates to:
  /// **'Contact me to discuss your idea and make it real.'**
  String get ctaInvite;

  /// No description provided for @aboutTrajectoryTitle.
  ///
  /// In en, this message translates to:
  /// **'🎓 Journey'**
  String get aboutTrajectoryTitle;

  /// No description provided for @aboutImpact1.
  ///
  /// In en, this message translates to:
  /// **'6+ years building software.'**
  String get aboutImpact1;

  /// No description provided for @aboutImpact2.
  ///
  /// In en, this message translates to:
  /// **'Expert in Flutter, Firebase, REST/GraphQL APIs.'**
  String get aboutImpact2;

  /// No description provided for @aboutImpact3.
  ///
  /// In en, this message translates to:
  /// **'Backend experience with Node.js, NestJS, and Python.'**
  String get aboutImpact3;

  /// No description provided for @aboutCertificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'🏆 Certifications'**
  String get aboutCertificationsTitle;

  /// No description provided for @aboutMoreCertsLinkedIn.
  ///
  /// In en, this message translates to:
  /// **'See more certifications on LinkedIn'**
  String get aboutMoreCertsLinkedIn;

  /// No description provided for @aboutConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'🌎 Connect with me'**
  String get aboutConnectTitle;

  /// No description provided for @navMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get navMenu;

  /// No description provided for @footerMadeWith.
  ///
  /// In en, this message translates to:
  /// **'Built with Flutter'**
  String get footerMadeWith;

  /// No description provided for @projectVideoTitle.
  ///
  /// In en, this message translates to:
  /// **'Project Video'**
  String get projectVideoTitle;

  /// No description provided for @linkOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link'**
  String get linkOpenError;

  /// No description provided for @betaRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Request beta access'**
  String get betaRequestTitle;

  /// No description provided for @betaRequestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Leave your name, email and platform so I can add you to the testers list (Google Play Closed Testing, TestFlight or web access).'**
  String get betaRequestSubtitle;

  /// No description provided for @betaFieldEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get betaFieldEmail;

  /// No description provided for @betaFieldEmailHint.
  ///
  /// In en, this message translates to:
  /// **'you@email.com'**
  String get betaFieldEmailHint;

  /// No description provided for @betaFieldPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform:'**
  String get betaFieldPlatform;

  /// No description provided for @betaSendWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Send via WhatsApp'**
  String get betaSendWhatsapp;

  /// No description provided for @betaSendEmail.
  ///
  /// In en, this message translates to:
  /// **'Send via Email'**
  String get betaSendEmail;

  /// No description provided for @betaNote.
  ///
  /// In en, this message translates to:
  /// **'Note: For Android you need a Google account. For iOS, I will share a TestFlight link if applicable.'**
  String get betaNote;

  /// No description provided for @videoErrorLoading.
  ///
  /// In en, this message translates to:
  /// **'Error loading video'**
  String get videoErrorLoading;

  /// No description provided for @languageToggleLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageToggleLabel;

  /// No description provided for @platformAndroid.
  ///
  /// In en, this message translates to:
  /// **'Android'**
  String get platformAndroid;

  /// No description provided for @platformIos.
  ///
  /// In en, this message translates to:
  /// **'iOS'**
  String get platformIos;

  /// No description provided for @platformWeb.
  ///
  /// In en, this message translates to:
  /// **'Web'**
  String get platformWeb;

  /// No description provided for @btnJoinBeta.
  ///
  /// In en, this message translates to:
  /// **'Join the Beta'**
  String get btnJoinBeta;

  /// No description provided for @betaFieldName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get betaFieldName;

  /// No description provided for @betaFieldNameHint.
  ///
  /// In en, this message translates to:
  /// **'John Doe'**
  String get betaFieldNameHint;

  /// No description provided for @betaErrorRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get betaErrorRequired;

  /// No description provided for @betaErrorEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get betaErrorEmail;

  /// No description provided for @contactSlaLanguages.
  ///
  /// In en, this message translates to:
  /// **'Reply within 24h ⏱️ | Spanish & English 🌍'**
  String get contactSlaLanguages;

  /// No description provided for @contactClassicFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Classic form'**
  String get contactClassicFormTitle;

  /// No description provided for @projectParroquiaName.
  ///
  /// In en, this message translates to:
  /// **'Parish Management System'**
  String get projectParroquiaName;

  /// No description provided for @projectParroquiaDesc.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive web platform for ecclesiastical administration.'**
  String get projectParroquiaDesc;

  /// No description provided for @projectParroquiaObjective.
  ///
  /// In en, this message translates to:
  /// **'Digitize the management of sacraments and historical documents.'**
  String get projectParroquiaObjective;

  /// No description provided for @projectParroquiaChallenges.
  ///
  /// In en, this message translates to:
  /// **'Migration of legacy data and the need for a simplified interface for administration.'**
  String get projectParroquiaChallenges;

  /// No description provided for @projectParroquiaSolution.
  ///
  /// In en, this message translates to:
  /// **'Modern full-stack architecture with NestJS/Angular and PostgreSQL database.'**
  String get projectParroquiaSolution;

  /// No description provided for @projectLunaHubName.
  ///
  /// In en, this message translates to:
  /// **'LUNA HUB'**
  String get projectLunaHubName;

  /// No description provided for @projectLunaHubDesc.
  ///
  /// In en, this message translates to:
  /// **'Complete e-commerce platform with payment integration and inventory management.'**
  String get projectLunaHubDesc;

  /// No description provided for @projectLunaHubObjective.
  ///
  /// In en, this message translates to:
  /// **'Launch a robust marketplace for curated products.'**
  String get projectLunaHubObjective;

  /// No description provided for @projectLunaHubChallenges.
  ///
  /// In en, this message translates to:
  /// **'Complex integration of payment gateways and real-time stock synchronization.'**
  String get projectLunaHubChallenges;

  /// No description provided for @expSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Professional Experience'**
  String get expSectionTitle;

  /// No description provided for @skillsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Technical Skills'**
  String get skillsSectionTitle;

  /// No description provided for @expTropigasRole.
  ///
  /// In en, this message translates to:
  /// **'Senior Programmer Analyst'**
  String get expTropigasRole;

  /// No description provided for @expTropigasCompany.
  ///
  /// In en, this message translates to:
  /// **'Tropigas de Guatemala'**
  String get expTropigasCompany;

  /// No description provided for @expTropigasPeriod.
  ///
  /// In en, this message translates to:
  /// **'Jun 2025 - Present'**
  String get expTropigasPeriod;

  /// No description provided for @expTropigasBadge.
  ///
  /// In en, this message translates to:
  /// **'Corporate'**
  String get expTropigasBadge;

  /// No description provided for @expTropigasBullet1.
  ///
  /// In en, this message translates to:
  /// **'Development and evolution of corporate mobile applications for operations and sales across multiple countries.'**
  String get expTropigasBullet1;

  /// No description provided for @expTropigasBullet2.
  ///
  /// In en, this message translates to:
  /// **'Implementation of hardware integrations (Bixolon thermal printers) and backend services.'**
  String get expTropigasBullet2;

  /// No description provided for @expTropigasBullet3.
  ///
  /// In en, this message translates to:
  /// **'Automation of supervision and control processes with real-time validations for data quality.'**
  String get expTropigasBullet3;

  /// No description provided for @expTropigasBullet4.
  ///
  /// In en, this message translates to:
  /// **'Participation in technical design and best practices for maintainable and scalable apps.'**
  String get expTropigasBullet4;

  /// No description provided for @expFreelanceRole.
  ///
  /// In en, this message translates to:
  /// **'Flutter Developer'**
  String get expFreelanceRole;

  /// No description provided for @expFreelanceCompany.
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get expFreelanceCompany;

  /// No description provided for @expFreelancePeriod.
  ///
  /// In en, this message translates to:
  /// **'2024 - Present'**
  String get expFreelancePeriod;

  /// No description provided for @expFreelanceBadge.
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get expFreelanceBadge;

  /// No description provided for @expFreelanceBullet1.
  ///
  /// In en, this message translates to:
  /// **'Development of high-impact mobile and web applications for international clients.'**
  String get expFreelanceBullet1;

  /// No description provided for @expFreelanceBullet2.
  ///
  /// In en, this message translates to:
  /// **'Specialization in clean architecture, performance optimization, and UI/UX design.'**
  String get expFreelanceBullet2;

  /// No description provided for @expFreelanceBullet3.
  ///
  /// In en, this message translates to:
  /// **'Implementation of tailored solutions using Flutter, Firebase, and Node.js.'**
  String get expFreelanceBullet3;

  /// No description provided for @expIndieRole.
  ///
  /// In en, this message translates to:
  /// **'Full Stack Developer'**
  String get expIndieRole;

  /// No description provided for @expIndieCompany.
  ///
  /// In en, this message translates to:
  /// **'Independent Projects'**
  String get expIndieCompany;

  /// No description provided for @expIndiePeriod.
  ///
  /// In en, this message translates to:
  /// **'2020 - 2024'**
  String get expIndiePeriod;

  /// No description provided for @expIndieBadge.
  ///
  /// In en, this message translates to:
  /// **'Foundations'**
  String get expIndieBadge;

  /// No description provided for @expIndieBullet1.
  ///
  /// In en, this message translates to:
  /// **'Web development with PHP and related technologies.'**
  String get expIndieBullet1;

  /// No description provided for @expIndieBullet2.
  ///
  /// In en, this message translates to:
  /// **'Administrative systems and business management.'**
  String get expIndieBullet2;

  /// No description provided for @expIndieBullet3.
  ///
  /// In en, this message translates to:
  /// **'Optimization and maintenance of relational databases.'**
  String get expIndieBullet3;

  /// No description provided for @techStackTitle.
  ///
  /// In en, this message translates to:
  /// **'Technical Stack'**
  String get techStackTitle;

  /// No description provided for @techStackMobileDescription.
  ///
  /// In en, this message translates to:
  /// **'(Mobile & Backend)'**
  String get techStackMobileDescription;

  /// No description provided for @skillMobileMultiTitle.
  ///
  /// In en, this message translates to:
  /// **'Cross-Platform Mobile'**
  String get skillMobileMultiTitle;

  /// No description provided for @skillMobileMultiDesc1.
  ///
  /// In en, this message translates to:
  /// **'Flutter (Dart) – production app development, REST/GraphQL API consumption, state management, navigation, theming.'**
  String get skillMobileMultiDesc1;

  /// No description provided for @skillMobileMultiDesc2.
  ///
  /// In en, this message translates to:
  /// **'React Native – view development, reusable components, API and backend service integration.'**
  String get skillMobileMultiDesc2;

  /// No description provided for @skillMobileNativeTitle.
  ///
  /// In en, this message translates to:
  /// **'Native Mobile'**
  String get skillMobileNativeTitle;

  /// No description provided for @skillMobileNativeDesc1.
  ///
  /// In en, this message translates to:
  /// **'Android: Kotlin, Jetpack Compose, Android SDK, REST/GraphQL service consumption.'**
  String get skillMobileNativeDesc1;

  /// No description provided for @skillMobileNativeDesc2.
  ///
  /// In en, this message translates to:
  /// **'iOS: SwiftUI, basic design patterns and remote service consumption.'**
  String get skillMobileNativeDesc2;

  /// No description provided for @skillBackendTitle.
  ///
  /// In en, this message translates to:
  /// **'Backend / APIs'**
  String get skillBackendTitle;

  /// No description provided for @skillBackendDesc1.
  ///
  /// In en, this message translates to:
  /// **'NestJS, GraphQL, API design and implementation for mobile consumption.'**
  String get skillBackendDesc1;

  /// No description provided for @skillBackendDesc2.
  ///
  /// In en, this message translates to:
  /// **'Python – Script development, automation, and basic backend.'**
  String get skillBackendDesc2;

  /// No description provided for @skillCloudTitle.
  ///
  /// In en, this message translates to:
  /// **'Cloud / BaaS & Low-Code'**
  String get skillCloudTitle;

  /// No description provided for @skillCloudDesc1.
  ///
  /// In en, this message translates to:
  /// **'Firebase (Auth, Firestore), notifications.'**
  String get skillCloudDesc1;

  /// No description provided for @skillCloudDesc2.
  ///
  /// In en, this message translates to:
  /// **'WordPress, Microsoft Power Apps for support and backoffice solutions.'**
  String get skillCloudDesc2;

  /// No description provided for @skillBestPracticesTitle.
  ///
  /// In en, this message translates to:
  /// **'Best Practices'**
  String get skillBestPracticesTitle;

  /// No description provided for @skillBestPracticesDesc1.
  ///
  /// In en, this message translates to:
  /// **'Clean Code, SOLID principles.'**
  String get skillBestPracticesDesc1;

  /// No description provided for @skillBestPracticesDesc2.
  ///
  /// In en, this message translates to:
  /// **'Unit Testing.'**
  String get skillBestPracticesDesc2;

  /// No description provided for @skillBestPracticesDesc3.
  ///
  /// In en, this message translates to:
  /// **'Git versioning and collaborative work.'**
  String get skillBestPracticesDesc3;

  /// No description provided for @expPopoyanRole.
  ///
  /// In en, this message translates to:
  /// **'Mobile Developer (Jr.)'**
  String get expPopoyanRole;

  /// No description provided for @expPopoyanCompany.
  ///
  /// In en, this message translates to:
  /// **'Agropecuaria Popoyán'**
  String get expPopoyanCompany;

  /// No description provided for @expPopoyanPeriod.
  ///
  /// In en, this message translates to:
  /// **'Feb 2023 - 2025'**
  String get expPopoyanPeriod;

  /// No description provided for @expPopoyanDesc.
  ///
  /// In en, this message translates to:
  /// **'• Development of mobile and web apps using Flutter, NestJS and GraphQL, oriented to field productivity and data management.\n• Integration of Firebase (Auth, Firestore) for authentication and real-time information persistence.\n• Participation in the Agriconecta project (USAID/PROINNOVA), developing functionalities focused on connectivity, productivity and traceability of the agricultural sector through mobile solutions.'**
  String get expPopoyanDesc;

  /// No description provided for @stackCatMobileMulti.
  ///
  /// In en, this message translates to:
  /// **'Cross-Platform Mobile'**
  String get stackCatMobileMulti;

  /// No description provided for @stackItemFlutter.
  ///
  /// In en, this message translates to:
  /// **'Flutter (Dart) – productive app development, REST/GraphQL API consumption, state management, navigation, theming.'**
  String get stackItemFlutter;

  /// No description provided for @stackItemReactNative.
  ///
  /// In en, this message translates to:
  /// **'React Native – view development, reusable components, API and backend service integration.'**
  String get stackItemReactNative;

  /// No description provided for @stackCatMobileNative.
  ///
  /// In en, this message translates to:
  /// **'Native Mobile'**
  String get stackCatMobileNative;

  /// No description provided for @stackItemAndroid.
  ///
  /// In en, this message translates to:
  /// **'Android: Kotlin, Jetpack Compose, Android SDK, REST/GraphQL service consumption.'**
  String get stackItemAndroid;

  /// No description provided for @stackItemIOS.
  ///
  /// In en, this message translates to:
  /// **'iOS: SwiftUI, basic design patterns and remote service consumption.'**
  String get stackItemIOS;

  /// No description provided for @stackCatBackend.
  ///
  /// In en, this message translates to:
  /// **'Backend / APIs'**
  String get stackCatBackend;

  /// No description provided for @stackItemNest.
  ///
  /// In en, this message translates to:
  /// **'NestJS, GraphQL, API design and implementation for mobile consumption.'**
  String get stackItemNest;

  /// No description provided for @stackItemPython.
  ///
  /// In en, this message translates to:
  /// **'Python – Script development, automation, and basic backend integration.'**
  String get stackItemPython;

  /// No description provided for @stackCatCloud.
  ///
  /// In en, this message translates to:
  /// **'Cloud / BaaS & Low-Code'**
  String get stackCatCloud;

  /// No description provided for @stackItemFirebase.
  ///
  /// In en, this message translates to:
  /// **'Firebase (Auth, Firestore), notifications.'**
  String get stackItemFirebase;

  /// No description provided for @stackItemLowCode.
  ///
  /// In en, this message translates to:
  /// **'WordPress, Microsoft Power Apps for support and backoffice solutions.'**
  String get stackItemLowCode;

  /// No description provided for @stackCatBestPractices.
  ///
  /// In en, this message translates to:
  /// **'Best Practices'**
  String get stackCatBestPractices;

  /// No description provided for @stackItemCleanCode.
  ///
  /// In en, this message translates to:
  /// **'Clean Code, SOLID principles.'**
  String get stackItemCleanCode;

  /// No description provided for @stackItemTesting.
  ///
  /// In en, this message translates to:
  /// **'Unit Testing.'**
  String get stackItemTesting;

  /// No description provided for @stackItemGit.
  ///
  /// In en, this message translates to:
  /// **'Git versioning and collaborative work.'**
  String get stackItemGit;

  /// No description provided for @testimonialsTitle.
  ///
  /// In en, this message translates to:
  /// **'Testimonials'**
  String get testimonialsTitle;

  /// No description provided for @testimonialName1.
  ///
  /// In en, this message translates to:
  /// **'Colleague'**
  String get testimonialName1;

  /// No description provided for @testimonialQuote1.
  ///
  /// In en, this message translates to:
  /// **'Excellent performance and professionalism in every stage of the project.'**
  String get testimonialQuote1;

  /// No description provided for @expTropigasDesc.
  ///
  /// In en, this message translates to:
  /// **'Development of corporate mobile applications for operations and sales, integrating specialized hardware and automating supervision processes.'**
  String get expTropigasDesc;

  /// No description provided for @expFreelanceDesc.
  ///
  /// In en, this message translates to:
  /// **'Development of custom mobile and web solutions using Flutter, Firebase, and scalable architectures for various clients.'**
  String get expFreelanceDesc;

  /// No description provided for @homeAvailableStatus.
  ///
  /// In en, this message translates to:
  /// **'Available for work'**
  String get homeAvailableStatus;

  /// No description provided for @homeMissionPerformance.
  ///
  /// In en, this message translates to:
  /// **'Performance optimization to >99%'**
  String get homeMissionPerformance;

  /// No description provided for @homeMissionArchitecture.
  ///
  /// In en, this message translates to:
  /// **'Clean & Scalable Architecture'**
  String get homeMissionArchitecture;

  /// No description provided for @homeMissionUx.
  ///
  /// In en, this message translates to:
  /// **'Modern UI/UX Integration'**
  String get homeMissionUx;

  /// No description provided for @labsBadgeFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured project'**
  String get labsBadgeFeatured;

  /// No description provided for @labsBadgeSlots.
  ///
  /// In en, this message translates to:
  /// **'Limited slots this month'**
  String get labsBadgeSlots;

  /// No description provided for @labsTagline.
  ///
  /// In en, this message translates to:
  /// **'Need a website for your business? Professional web development at a fixed price from Q500, delivered fast.'**
  String get labsTagline;

  /// No description provided for @labsFeatureResponsive.
  ///
  /// In en, this message translates to:
  /// **'Responsive design'**
  String get labsFeatureResponsive;

  /// No description provided for @labsFeatureSections.
  ///
  /// In en, this message translates to:
  /// **'Up to 3 sections'**
  String get labsFeatureSections;

  /// No description provided for @labsFeatureSeo.
  ///
  /// In en, this message translates to:
  /// **'Fast loading & basic SEO'**
  String get labsFeatureSeo;

  /// No description provided for @labsFeaturePrice.
  ///
  /// In en, this message translates to:
  /// **'Fixed price, no surprises'**
  String get labsFeaturePrice;

  /// No description provided for @labsCta.
  ///
  /// In en, this message translates to:
  /// **'Get my website for Q500'**
  String get labsCta;

  /// No description provided for @labsFootnote.
  ///
  /// In en, this message translates to:
  /// **'No hidden costs · Fast delivery'**
  String get labsFootnote;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Share your experience'**
  String get reviewTitle;

  /// No description provided for @reviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Thanks for working with me. Your feedback helps other clients get to know my work.'**
  String get reviewSubtitle;

  /// No description provided for @reviewFieldName.
  ///
  /// In en, this message translates to:
  /// **'Name / Company'**
  String get reviewFieldName;

  /// No description provided for @reviewFieldJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Job title'**
  String get reviewFieldJobTitle;

  /// No description provided for @reviewFieldRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get reviewFieldRating;

  /// No description provided for @reviewFieldComment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get reviewFieldComment;

  /// No description provided for @reviewSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send testimonial'**
  String get reviewSubmit;

  /// No description provided for @reviewError.
  ///
  /// In en, this message translates to:
  /// **'Could not send. Please try again.'**
  String get reviewError;

  /// No description provided for @reviewSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Thank you!'**
  String get reviewSuccessTitle;

  /// No description provided for @reviewSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Your testimonial was received and will appear on the portfolio after review.'**
  String get reviewSuccessBody;

  /// No description provided for @reviewInvalidTitle.
  ///
  /// In en, this message translates to:
  /// **'Invalid link'**
  String get reviewInvalidTitle;

  /// No description provided for @reviewInvalidBody.
  ///
  /// In en, this message translates to:
  /// **'This link has expired or is incorrect. Ask Jorge for a new one.'**
  String get reviewInvalidBody;

  /// No description provided for @heroRole.
  ///
  /// In en, this message translates to:
  /// **'Software Engineer · iOS & Android'**
  String get heroRole;

  /// No description provided for @heroHeadline.
  ///
  /// In en, this message translates to:
  /// **'I build iOS and Android apps, and the APIs, dashboards and integrations behind them.'**
  String get heroHeadline;

  /// No description provided for @heroSupport.
  ///
  /// In en, this message translates to:
  /// **'I start with the app your customers or team use, then connect it to your data, hardware and internal tools.'**
  String get heroSupport;

  /// No description provided for @heroScreenshotCaption.
  ///
  /// In en, this message translates to:
  /// **'Finanzas Maestras · demo data'**
  String get heroScreenshotCaption;

  /// No description provided for @heroScreenshotLabel.
  ///
  /// In en, this message translates to:
  /// **'Screenshot of the Finanzas Maestras app showing demo data'**
  String get heroScreenshotLabel;

  /// No description provided for @heroScreenshotFallback.
  ///
  /// In en, this message translates to:
  /// **'The Finanzas Maestras preview is not available right now.'**
  String get heroScreenshotFallback;

  /// No description provided for @casesTitle.
  ///
  /// In en, this message translates to:
  /// **'Featured cases'**
  String get casesTitle;

  /// No description provided for @casesIntro.
  ///
  /// In en, this message translates to:
  /// **'Two apps of my own, with public code you can review.'**
  String get casesIntro;

  /// No description provided for @caseLabelProblem.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get caseLabelProblem;

  /// No description provided for @caseLabelContribution.
  ///
  /// In en, this message translates to:
  /// **'What I built'**
  String get caseLabelContribution;

  /// No description provided for @caseLabelResult.
  ///
  /// In en, this message translates to:
  /// **'Verifiable result'**
  String get caseLabelResult;

  /// No description provided for @caseActionCode.
  ///
  /// In en, this message translates to:
  /// **'View code on GitHub'**
  String get caseActionCode;

  /// No description provided for @caseScreenshotLabel.
  ///
  /// In en, this message translates to:
  /// **'Screenshot of {app}'**
  String caseScreenshotLabel(Object app);

  /// No description provided for @caseScreenshotFallback.
  ///
  /// In en, this message translates to:
  /// **'Screenshot not available'**
  String get caseScreenshotFallback;

  /// No description provided for @caseFinanceProblem.
  ///
  /// In en, this message translates to:
  /// **'People who want to control their money need to log income and expenses quickly and see where it goes each month.'**
  String get caseFinanceProblem;

  /// No description provided for @caseFinanceContribution.
  ///
  /// In en, this message translates to:
  /// **'Designed and built the Flutter app: sign-in with Firebase, income and expense tracking, budgets, debts, reports with charts, notifications and a biometric lock, organized by feature with Clean Architecture and BLoC.'**
  String get caseFinanceContribution;

  /// No description provided for @caseFinanceResult.
  ///
  /// In en, this message translates to:
  /// **'The source code is public on GitHub, and iPhone testers can join the TestFlight beta.'**
  String get caseFinanceResult;

  /// No description provided for @casePomodoroProblem.
  ///
  /// In en, this message translates to:
  /// **'Long tasks are hard to finish without a clear rhythm of focused work and breaks.'**
  String get casePomodoroProblem;

  /// No description provided for @casePomodoroContribution.
  ///
  /// In en, this message translates to:
  /// **'Designed and built the Flutter app: configurable work and break timer, tasks linked to focus sessions, local session history, a persistent timer notification and a biometric lock, using BLoC and Clean Architecture.'**
  String get casePomodoroContribution;

  /// No description provided for @casePomodoroResult.
  ///
  /// In en, this message translates to:
  /// **'You can review the full source on GitHub.'**
  String get casePomodoroResult;

  /// No description provided for @serviceLaunchTitle.
  ///
  /// In en, this message translates to:
  /// **'Launch an app'**
  String get serviceLaunchTitle;

  /// No description provided for @serviceLaunchBullet1.
  ///
  /// In en, this message translates to:
  /// **'iOS and Android apps from one Flutter codebase, with native Kotlin or SwiftUI where it is needed'**
  String get serviceLaunchBullet1;

  /// No description provided for @serviceLaunchBullet2.
  ///
  /// In en, this message translates to:
  /// **'Sign-in, data and notifications with Firebase or your own backend'**
  String get serviceLaunchBullet2;

  /// No description provided for @serviceLaunchBullet3.
  ///
  /// In en, this message translates to:
  /// **'Test builds for your team through TestFlight and Google Play testing'**
  String get serviceLaunchBullet3;

  /// No description provided for @serviceLaunchBullet4.
  ///
  /// In en, this message translates to:
  /// **'Publishing on the App Store and Google Play'**
  String get serviceLaunchBullet4;

  /// No description provided for @serviceImproveTitle.
  ///
  /// In en, this message translates to:
  /// **'Improve an existing app'**
  String get serviceImproveTitle;

  /// No description provided for @serviceImproveBullet1.
  ///
  /// In en, this message translates to:
  /// **'Finding and fixing crashes and slow screens'**
  String get serviceImproveBullet1;

  /// No description provided for @serviceImproveBullet2.
  ///
  /// In en, this message translates to:
  /// **'UI/UX and accessibility review and fixes'**
  String get serviceImproveBullet2;

  /// No description provided for @serviceImproveBullet3.
  ///
  /// In en, this message translates to:
  /// **'Refactors, migrations and Flutter upgrades'**
  String get serviceImproveBullet3;

  /// No description provided for @serviceImproveBullet4.
  ///
  /// In en, this message translates to:
  /// **'Automated tests and ongoing maintenance'**
  String get serviceImproveBullet4;

  /// No description provided for @serviceCustomTitle.
  ///
  /// In en, this message translates to:
  /// **'Build custom software'**
  String get serviceCustomTitle;

  /// No description provided for @serviceCustomBullet1.
  ///
  /// In en, this message translates to:
  /// **'REST and GraphQL APIs with Node.js and NestJS'**
  String get serviceCustomBullet1;

  /// No description provided for @serviceCustomBullet2.
  ///
  /// In en, this message translates to:
  /// **'Admin dashboards and internal web tools'**
  String get serviceCustomBullet2;

  /// No description provided for @serviceCustomBullet3.
  ///
  /// In en, this message translates to:
  /// **'Hardware integrations such as thermal printers (ESC/POS)'**
  String get serviceCustomBullet3;

  /// No description provided for @serviceCustomBullet4.
  ///
  /// In en, this message translates to:
  /// **'Automating manual processes and connecting existing systems'**
  String get serviceCustomBullet4;

  /// No description provided for @serviceTechTesting.
  ///
  /// In en, this message translates to:
  /// **'Testing'**
  String get serviceTechTesting;

  /// No description provided for @productsGithubNote.
  ///
  /// In en, this message translates to:
  /// **'These are a few examples. My GitHub has more projects and source code.'**
  String get productsGithubNote;

  /// No description provided for @productsGithubCta.
  ///
  /// In en, this message translates to:
  /// **'See all projects on GitHub'**
  String get productsGithubCta;

  /// No description provided for @labsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Website package'**
  String get labsSectionTitle;

  /// No description provided for @labsSectionIntro.
  ///
  /// In en, this message translates to:
  /// **'A separate fixed-price offer for small businesses that need a simple website.'**
  String get labsSectionIntro;

  /// No description provided for @clientWorkTitle.
  ///
  /// In en, this message translates to:
  /// **'Client projects'**
  String get clientWorkTitle;

  /// No description provided for @clientWorkIntro.
  ///
  /// In en, this message translates to:
  /// **'Work done for clients. Some details stay private.'**
  String get clientWorkIntro;

  /// No description provided for @clientConfidential.
  ///
  /// In en, this message translates to:
  /// **'Confidential project'**
  String get clientConfidential;

  /// No description provided for @projectContributionLabel.
  ///
  /// In en, this message translates to:
  /// **'My contribution'**
  String get projectContributionLabel;

  /// No description provided for @projectResultLabel.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get projectResultLabel;

  /// No description provided for @projectParroquiaContribution.
  ///
  /// In en, this message translates to:
  /// **'Architecture and development of the web platform with NestJS, Angular and PostgreSQL.'**
  String get projectParroquiaContribution;

  /// No description provided for @projectATSContribution.
  ///
  /// In en, this message translates to:
  /// **'Development of a mobile app for recruiters and HR teams to track candidates.'**
  String get projectATSContribution;

  /// No description provided for @projectLunaHubContribution.
  ///
  /// In en, this message translates to:
  /// **'Led the mobile front-end, focused on the shopping experience.'**
  String get projectLunaHubContribution;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About me'**
  String get aboutTitle;

  /// No description provided for @catalogTitle.
  ///
  /// In en, this message translates to:
  /// **'Projects to try'**
  String get catalogTitle;

  /// No description provided for @catalogIntro.
  ///
  /// In en, this message translates to:
  /// **'Apps and sites you can open today. Each button says where it takes you.'**
  String get catalogIntro;

  /// No description provided for @catalogViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get catalogViewAll;

  /// No description provided for @catalogViewLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get catalogViewLess;

  /// No description provided for @catalogInDevelopment.
  ///
  /// In en, this message translates to:
  /// **'In development'**
  String get catalogInDevelopment;

  /// No description provided for @catalogLinkWebApp.
  ///
  /// In en, this message translates to:
  /// **'Open web app'**
  String get catalogLinkWebApp;

  /// No description provided for @catalogLinkTestFlight.
  ///
  /// In en, this message translates to:
  /// **'Join on TestFlight (iOS)'**
  String get catalogLinkTestFlight;

  /// No description provided for @catalogLinkGooglePlay.
  ///
  /// In en, this message translates to:
  /// **'Get it on Google Play'**
  String get catalogLinkGooglePlay;

  /// No description provided for @catalogLinkWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit website'**
  String get catalogLinkWebsite;

  /// No description provided for @catalogLinkBeta.
  ///
  /// In en, this message translates to:
  /// **'Request beta access'**
  String get catalogLinkBeta;

  /// No description provided for @catalogNameAmarillas.
  ///
  /// In en, this message translates to:
  /// **'Amarillas'**
  String get catalogNameAmarillas;

  /// No description provided for @catalogNameFinanzas.
  ///
  /// In en, this message translates to:
  /// **'Finanzas Maestras'**
  String get catalogNameFinanzas;

  /// No description provided for @catalogNameEduPlay.
  ///
  /// In en, this message translates to:
  /// **'EduPlay'**
  String get catalogNameEduPlay;

  /// No description provided for @catalogNamePomodoro.
  ///
  /// In en, this message translates to:
  /// **'Pomodoro Focus'**
  String get catalogNamePomodoro;

  /// No description provided for @catalogNameFitMotiv.
  ///
  /// In en, this message translates to:
  /// **'FitMotiv'**
  String get catalogNameFitMotiv;

  /// No description provided for @catalogNameProSystem.
  ///
  /// In en, this message translates to:
  /// **'ProSystem Security'**
  String get catalogNameProSystem;

  /// No description provided for @catalogBenefitAmarillas.
  ///
  /// In en, this message translates to:
  /// **'Create and share a personalized yellow-flowers card.'**
  String get catalogBenefitAmarillas;

  /// No description provided for @catalogBenefitFinanzas.
  ///
  /// In en, this message translates to:
  /// **'Track income and expenses and see where your money goes.'**
  String get catalogBenefitFinanzas;

  /// No description provided for @catalogBenefitEduPlay.
  ///
  /// In en, this message translates to:
  /// **'Educational games for kids and teens, right in the browser.'**
  String get catalogBenefitEduPlay;

  /// No description provided for @catalogBenefitPomodoro.
  ///
  /// In en, this message translates to:
  /// **'Focus sessions with breaks, tasks and history.'**
  String get catalogBenefitPomodoro;

  /// No description provided for @catalogBenefitFitMotiv.
  ///
  /// In en, this message translates to:
  /// **'Exercise routines, nutrition and daily motivation.'**
  String get catalogBenefitFitMotiv;

  /// No description provided for @catalogBenefitProSystem.
  ///
  /// In en, this message translates to:
  /// **'Website for a security services business: cameras, alarms and access control.'**
  String get catalogBenefitProSystem;

  /// No description provided for @caseAccessLabel.
  ///
  /// In en, this message translates to:
  /// **'How to try it'**
  String get caseAccessLabel;

  /// No description provided for @caseTryCta.
  ///
  /// In en, this message translates to:
  /// **'See in Projects to try'**
  String get caseTryCta;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
