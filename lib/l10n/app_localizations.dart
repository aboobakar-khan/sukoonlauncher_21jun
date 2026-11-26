import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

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
    Locale('ar'),
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @seerahHighlightsNotes.
  ///
  /// In en, this message translates to:
  /// **'Highlights & Notes'**
  String get seerahHighlightsNotes;

  /// No description provided for @seerahAnnotationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your saved passages will appear here.'**
  String get seerahAnnotationsEmpty;

  /// No description provided for @seerahAnnotationNote.
  ///
  /// In en, this message translates to:
  /// **'Personal note'**
  String get seerahAnnotationNote;

  /// No description provided for @seerahAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get seerahAddNote;

  /// No description provided for @seerahNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Write a personal note…'**
  String get seerahNoteHint;

  /// No description provided for @seerahRemoveNote.
  ///
  /// In en, this message translates to:
  /// **'Delete note'**
  String get seerahRemoveNote;

  /// No description provided for @seerahRemoveHighlight.
  ///
  /// In en, this message translates to:
  /// **'Remove highlight'**
  String get seerahRemoveHighlight;

  /// No description provided for @seerahDeleteAnnotation.
  ///
  /// In en, this message translates to:
  /// **'Delete annotation'**
  String get seerahDeleteAnnotation;

  /// No description provided for @seerahAnnotationSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save your changes. Try again.'**
  String get seerahAnnotationSaveError;

  /// No description provided for @seerahAnnotationsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your saved passages.'**
  String get seerahAnnotationsLoadError;

  /// No description provided for @seerahAnnotationPassageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Original passage unavailable'**
  String get seerahAnnotationPassageUnavailable;

  /// No description provided for @seerahHighlighter.
  ///
  /// In en, this message translates to:
  /// **'Highlighter'**
  String get seerahHighlighter;

  /// No description provided for @seerahYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get seerahYellow;

  /// No description provided for @seerahGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get seerahGreen;

  /// No description provided for @seerahBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get seerahBlue;

  /// No description provided for @seerahPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get seerahPink;

  /// No description provided for @seerahOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get seerahOrange;

  /// No description provided for @seerahAnnotationSaved.
  ///
  /// In en, this message translates to:
  /// **'Passage saved'**
  String get seerahAnnotationSaved;

  /// No description provided for @seerahIntroduction.
  ///
  /// In en, this message translates to:
  /// **'Introduction'**
  String get seerahIntroduction;

  /// No description provided for @seerahIntroductionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'About Seerah, the book and its author'**
  String get seerahIntroductionSubtitle;

  /// No description provided for @seerahIntroductionWhyStudy.
  ///
  /// In en, this message translates to:
  /// **'The importance of studying Seerah'**
  String get seerahIntroductionWhyStudy;

  /// No description provided for @seerahIntroductionAboutBook.
  ///
  /// In en, this message translates to:
  /// **'The Sealed Nectar and its author'**
  String get seerahIntroductionAboutBook;

  /// No description provided for @seerahIntroductionAuthorPreface.
  ///
  /// In en, this message translates to:
  /// **'The original author’s preface'**
  String get seerahIntroductionAuthorPreface;

  /// No description provided for @seerahIntroductionPending.
  ///
  /// In en, this message translates to:
  /// **'Published texts awaiting permission'**
  String get seerahIntroductionPending;

  /// No description provided for @seerahIntroductionPendingDetail.
  ///
  /// In en, this message translates to:
  /// **'The introductory texts will appear here after their published sources and redistribution permissions have been verified.'**
  String get seerahIntroductionPendingDetail;

  /// No description provided for @seerahIntroductionLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the introduction.'**
  String get seerahIntroductionLoadError;

  /// No description provided for @appearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceTitle;

  /// No description provided for @appearanceLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appearanceLight;

  /// No description provided for @appearanceDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appearanceDark;

  /// No description provided for @appearanceDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose a look for every screen.'**
  String get appearanceDescription;

  /// No description provided for @seerahBeginReading.
  ///
  /// In en, this message translates to:
  /// **'Begin reading'**
  String get seerahBeginReading;

  /// No description provided for @seerahYourPlace.
  ///
  /// In en, this message translates to:
  /// **'Your place'**
  String get seerahYourPlace;

  /// No description provided for @seerahAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get seerahAvailable;

  /// No description provided for @seerahAllChapters.
  ///
  /// In en, this message translates to:
  /// **'All chapters'**
  String get seerahAllChapters;

  /// No description provided for @seerahSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Find a chapter or topic'**
  String get seerahSearchHint;

  /// No description provided for @seerahNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching chapters or topics.'**
  String get seerahNoResults;

  /// No description provided for @seerahAvailableChapters.
  ///
  /// In en, this message translates to:
  /// **'{available} of {total} chapters available'**
  String seerahAvailableChapters(int available, int total);

  /// No description provided for @seerahReadingProgress.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} sections read'**
  String seerahReadingProgress(int completed, int total);

  /// No description provided for @seerahStudyAids.
  ///
  /// In en, this message translates to:
  /// **'Study aids'**
  String get seerahStudyAids;

  /// No description provided for @seerahNextSection.
  ///
  /// In en, this message translates to:
  /// **'Next section'**
  String get seerahNextSection;

  /// No description provided for @seerahPreviousSection.
  ///
  /// In en, this message translates to:
  /// **'Previous section'**
  String get seerahPreviousSection;

  /// No description provided for @seerahFinishReading.
  ///
  /// In en, this message translates to:
  /// **'Finish reading'**
  String get seerahFinishReading;

  /// No description provided for @seerahReadingComplete.
  ///
  /// In en, this message translates to:
  /// **'Reading complete'**
  String get seerahReadingComplete;

  /// No description provided for @seerahReadingCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'You have reached the end of the available chapters. You can revisit any section from the contents.'**
  String get seerahReadingCompleteBody;

  /// No description provided for @seerahBackToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Back to Seerah'**
  String get seerahBackToLibrary;

  /// No description provided for @seerahCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get seerahCorrectAnswer;

  /// No description provided for @seerahIncorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Not quite'**
  String get seerahIncorrectAnswer;

  /// No description provided for @seerahNextQuestion.
  ///
  /// In en, this message translates to:
  /// **'Next question'**
  String get seerahNextQuestion;

  /// No description provided for @seerahQuizResults.
  ///
  /// In en, this message translates to:
  /// **'Your result'**
  String get seerahQuizResults;

  /// No description provided for @seerahSectionProgress.
  ///
  /// In en, this message translates to:
  /// **'Section {current} of {total}'**
  String seerahSectionProgress(int current, int total);

  /// Application display name
  ///
  /// In en, this message translates to:
  /// **'Sukoon Launcher'**
  String get appTitle;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get commonRemove;

  /// No description provided for @commonReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get commonReset;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get commonTotal;

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get commonEnable;

  /// No description provided for @commonGrantAccess.
  ///
  /// In en, this message translates to:
  /// **'Grant Access'**
  String get commonGrantAccess;

  /// No description provided for @commonLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get commonLater;

  /// No description provided for @commonSetNow.
  ///
  /// In en, this message translates to:
  /// **'Set Now'**
  String get commonSetNow;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// No description provided for @commonSearchApps.
  ///
  /// In en, this message translates to:
  /// **'Search apps…'**
  String get commonSearchApps;

  /// No description provided for @commonClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get commonClearAll;

  /// No description provided for @commonContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get commonCreate;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get commonSkip;

  /// No description provided for @commonConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get commonConfirm;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get commonLoading;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get commonError;

  /// No description provided for @commonOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get commonOff;

  /// No description provided for @commonOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get commonOn;

  /// No description provided for @commonActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get commonActive;

  /// No description provided for @commonAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get commonAll;

  /// No description provided for @commonNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get commonNone;

  /// No description provided for @commonToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get commonToday;

  /// No description provided for @commonTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get commonTomorrow;

  /// No description provided for @commonYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get commonYesterday;

  /// No description provided for @commonMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{count}m'**
  String commonMinutesShort(int count);

  /// No description provided for @commonMinutesLong.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String commonMinutesLong(int count);

  /// No description provided for @commonHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String commonHoursMinutes(int hours, int minutes);

  /// No description provided for @languageSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSettingTitle;

  /// No description provided for @languageSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose app language'**
  String get languageSettingSubtitle;

  /// No description provided for @languageSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystemDefault;

  /// No description provided for @languageSystemDefaultDesc.
  ///
  /// In en, this message translates to:
  /// **'Follow your device language'**
  String get languageSystemDefaultDesc;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Customize your experience'**
  String get settingsSubtitle;

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'APPEARANCE'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsSectionGestures.
  ///
  /// In en, this message translates to:
  /// **'GESTURES'**
  String get settingsSectionGestures;

  /// No description provided for @settingsSectionWidgets.
  ///
  /// In en, this message translates to:
  /// **'WIDGETS'**
  String get settingsSectionWidgets;

  /// No description provided for @settingsSectionDigitalWellbeing.
  ///
  /// In en, this message translates to:
  /// **'DIGITAL WELLBEING'**
  String get settingsSectionDigitalWellbeing;

  /// No description provided for @settingsSectionSystem.
  ///
  /// In en, this message translates to:
  /// **'SYSTEM'**
  String get settingsSectionSystem;

  /// No description provided for @settingsSectionSupport.
  ///
  /// In en, this message translates to:
  /// **'SUPPORT'**
  String get settingsSectionSupport;

  /// No description provided for @settingsSectionData.
  ///
  /// In en, this message translates to:
  /// **'DATA'**
  String get settingsSectionData;

  /// No description provided for @settingsSectionHadithOffline.
  ///
  /// In en, this message translates to:
  /// **'HADITH OFFLINE'**
  String get settingsSectionHadithOffline;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'ABOUT'**
  String get settingsSectionAbout;

  /// No description provided for @settingsThemeColor.
  ///
  /// In en, this message translates to:
  /// **'Theme Color'**
  String get settingsThemeColor;

  /// No description provided for @settingsWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper'**
  String get settingsWallpaper;

  /// No description provided for @settingsFontStyle.
  ///
  /// In en, this message translates to:
  /// **'Font Style'**
  String get settingsFontStyle;

  /// No description provided for @settingsFontSize.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get settingsFontSize;

  /// No description provided for @settingsClockStyle.
  ///
  /// In en, this message translates to:
  /// **'Clock Style'**
  String get settingsClockStyle;

  /// No description provided for @settingsTimeFormat.
  ///
  /// In en, this message translates to:
  /// **'Time Format'**
  String get settingsTimeFormat;

  /// No description provided for @settingsPageIndicator.
  ///
  /// In en, this message translates to:
  /// **'Page Indicator'**
  String get settingsPageIndicator;

  /// No description provided for @settingsPageIndicatorOn.
  ///
  /// In en, this message translates to:
  /// **'Dots visible on all pages'**
  String get settingsPageIndicatorOn;

  /// No description provided for @settingsPageIndicatorOff.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get settingsPageIndicatorOff;

  /// No description provided for @settingsStatusBar.
  ///
  /// In en, this message translates to:
  /// **'Status Bar'**
  String get settingsStatusBar;

  /// No description provided for @settingsStatusBarOn.
  ///
  /// In en, this message translates to:
  /// **'Visible on home screen'**
  String get settingsStatusBarOn;

  /// No description provided for @settingsStatusBarOff.
  ///
  /// In en, this message translates to:
  /// **'Hidden for minimalism'**
  String get settingsStatusBarOff;

  /// No description provided for @settingsSwipeDown.
  ///
  /// In en, this message translates to:
  /// **'Swipe Down'**
  String get settingsSwipeDown;

  /// No description provided for @settingsSwipeUp.
  ///
  /// In en, this message translates to:
  /// **'Swipe Up'**
  String get settingsSwipeUp;

  /// No description provided for @settingsDoubleTap.
  ///
  /// In en, this message translates to:
  /// **'Double Tap'**
  String get settingsDoubleTap;

  /// No description provided for @settingsDoubleTapChooseHint.
  ///
  /// In en, this message translates to:
  /// **'Choose what happens when you double-tap on the home screen'**
  String get settingsDoubleTapChooseHint;

  /// No description provided for @settingsAutoOpenKeyboard.
  ///
  /// In en, this message translates to:
  /// **'Auto-Open Keyboard'**
  String get settingsAutoOpenKeyboard;

  /// No description provided for @settingsAutoOpenKeyboardOn.
  ///
  /// In en, this message translates to:
  /// **'Opens when App List appears'**
  String get settingsAutoOpenKeyboardOn;

  /// No description provided for @settingsAutoOpenKeyboardOff.
  ///
  /// In en, this message translates to:
  /// **'Tap search bar to type'**
  String get settingsAutoOpenKeyboardOff;

  /// No description provided for @settingsHiddenApps.
  ///
  /// In en, this message translates to:
  /// **'Hidden apps'**
  String get settingsHiddenApps;

  /// No description provided for @settingsHiddenAppsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose which apps to show again'**
  String get settingsHiddenAppsSubtitle;

  /// No description provided for @settingsNoHiddenApps.
  ///
  /// In en, this message translates to:
  /// **'No hidden apps'**
  String get settingsNoHiddenApps;

  /// No description provided for @settingsUnhide.
  ///
  /// In en, this message translates to:
  /// **'Unhide'**
  String get settingsUnhide;

  /// No description provided for @settingsManageFavorites.
  ///
  /// In en, this message translates to:
  /// **'Manage Favorites'**
  String get settingsManageFavorites;

  /// No description provided for @settingsManageFavoritesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose up to 7 favorite apps'**
  String get settingsManageFavoritesSubtitle;

  /// No description provided for @settingsInAppTimeReminder.
  ///
  /// In en, this message translates to:
  /// **'In-app time reminder'**
  String get settingsInAppTimeReminder;

  /// No description provided for @settingsInAppTimeReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set in-app time reminders for apps'**
  String get settingsInAppTimeReminderSubtitle;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Filter & view app notifications'**
  String get settingsNotificationsSubtitle;

  /// No description provided for @settingsChangeDefaultLauncher.
  ///
  /// In en, this message translates to:
  /// **'Change Default Launcher'**
  String get settingsChangeDefaultLauncher;

  /// No description provided for @settingsChangeDefaultLauncherSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set as default home app'**
  String get settingsChangeDefaultLauncherSubtitle;

  /// No description provided for @settingsLauncherSettingsError.
  ///
  /// In en, this message translates to:
  /// **'Could not open launcher settings: {error}'**
  String settingsLauncherSettingsError(String error);

  /// No description provided for @settingsAppFolders.
  ///
  /// In en, this message translates to:
  /// **'App Folders'**
  String get settingsAppFolders;

  /// No description provided for @settingsAppFoldersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage folder categorization'**
  String get settingsAppFoldersSubtitle;

  /// No description provided for @settingsWhatsAppCommunity.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp Community'**
  String get settingsWhatsAppCommunity;

  /// No description provided for @settingsWhatsAppCommunitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join our WhatsApp Community'**
  String get settingsWhatsAppCommunitySubtitle;

  /// No description provided for @settingsWhatsAppNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'Could not open WhatsApp. Please install WhatsApp first.'**
  String get settingsWhatsAppNotInstalled;

  /// No description provided for @settingsErrorWithDetails.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String settingsErrorWithDetails(String error);

  /// No description provided for @settingsExportAllData.
  ///
  /// In en, this message translates to:
  /// **'Export All Data'**
  String get settingsExportAllData;

  /// No description provided for @settingsExportAllDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save backup file to Downloads folder'**
  String get settingsExportAllDataSubtitle;

  /// No description provided for @settingsImportData.
  ///
  /// In en, this message translates to:
  /// **'Import Data'**
  String get settingsImportData;

  /// No description provided for @settingsImportDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore from a backup file'**
  String get settingsImportDataSubtitle;

  /// No description provided for @settingsPreparingExport.
  ///
  /// In en, this message translates to:
  /// **'Preparing Export...'**
  String get settingsPreparingExport;

  /// No description provided for @settingsExportDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get settingsExportDataTitle;

  /// No description provided for @settingsYourDataToExport.
  ///
  /// In en, this message translates to:
  /// **'Your data to export:'**
  String get settingsYourDataToExport;

  /// No description provided for @settingsNoDataFoundYet.
  ///
  /// In en, this message translates to:
  /// **'No data found yet.'**
  String get settingsNoDataFoundYet;

  /// No description provided for @settingsExportFooterNote.
  ///
  /// In en, this message translates to:
  /// **'All settings, preferences, and history will be included.'**
  String get settingsExportFooterNote;

  /// No description provided for @settingsSavingBackup.
  ///
  /// In en, this message translates to:
  /// **'Saving backup to Downloads...'**
  String get settingsSavingBackup;

  /// No description provided for @settingsSavedToDownloads.
  ///
  /// In en, this message translates to:
  /// **'Saved to Downloads folder'**
  String get settingsSavedToDownloads;

  /// No description provided for @settingsSavedToAppStorage.
  ///
  /// In en, this message translates to:
  /// **'Saved to app storage'**
  String get settingsSavedToAppStorage;

  /// No description provided for @settingsExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed. Please try again.'**
  String get settingsExportFailed;

  /// No description provided for @settingsSaveToDownloads.
  ///
  /// In en, this message translates to:
  /// **'Save to Downloads'**
  String get settingsSaveToDownloads;

  /// No description provided for @settingsImportConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This will replace ALL current data with the backup.\n\nYour existing data will be overwritten.\n\nThe app will need to be restarted after import.'**
  String get settingsImportConfirmBody;

  /// No description provided for @settingsChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose File'**
  String get settingsChooseFile;

  /// No description provided for @settingsImportingData.
  ///
  /// In en, this message translates to:
  /// **'Importing data...'**
  String get settingsImportingData;

  /// No description provided for @settingsImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Import Failed'**
  String get settingsImportFailed;

  /// No description provided for @settingsImportComplete.
  ///
  /// In en, this message translates to:
  /// **'Import Complete'**
  String get settingsImportComplete;

  /// No description provided for @settingsImportRefreshed.
  ///
  /// In en, this message translates to:
  /// **'{summary}\n\nAll data has been refreshed.'**
  String settingsImportRefreshed(String summary);

  /// No description provided for @settingsDownloadBooks.
  ///
  /// In en, this message translates to:
  /// **'Download Books'**
  String get settingsDownloadBooks;

  /// No description provided for @settingsDownloadBooksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save complete collections for offline use'**
  String get settingsDownloadBooksSubtitle;

  /// No description provided for @settingsClearOfflineHadiths.
  ///
  /// In en, this message translates to:
  /// **'Clear Offline Hadiths'**
  String get settingsClearOfflineHadiths;

  /// No description provided for @settingsSavedOfflineCount.
  ///
  /// In en, this message translates to:
  /// **'{count} saved offline'**
  String settingsSavedOfflineCount(int count);

  /// No description provided for @settingsOfflineHadithTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline Hadith'**
  String get settingsOfflineHadithTitle;

  /// No description provided for @settingsDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get settingsDownloading;

  /// No description provided for @settingsSelectCollectionOffline.
  ///
  /// In en, this message translates to:
  /// **'Select a collection to download for offline reading.'**
  String get settingsSelectCollectionOffline;

  /// No description provided for @settingsHadithsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} hadiths'**
  String settingsHadithsCount(int count);

  /// No description provided for @settingsRunInBackground.
  ///
  /// In en, this message translates to:
  /// **'Run in Background'**
  String get settingsRunInBackground;

  /// No description provided for @settingsClearCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear Cache?'**
  String get settingsClearCacheTitle;

  /// No description provided for @settingsClearCacheBody.
  ///
  /// In en, this message translates to:
  /// **'This will delete all offline hadith data from your device storage.'**
  String get settingsClearCacheBody;

  /// No description provided for @settingsOfflineHadithsCleared.
  ///
  /// In en, this message translates to:
  /// **'Offline hadiths cleared'**
  String get settingsOfflineHadithsCleared;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// No description provided for @settingsAppPermissions.
  ///
  /// In en, this message translates to:
  /// **'App Permissions'**
  String get settingsAppPermissions;

  /// No description provided for @settingsAppPermissionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See why each permission is used'**
  String get settingsAppPermissionsSubtitle;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsPrivacyPolicySubtitle.
  ///
  /// In en, this message translates to:
  /// **'How we handle your data'**
  String get settingsPrivacyPolicySubtitle;

  /// No description provided for @settingsCreditsLicenses.
  ///
  /// In en, this message translates to:
  /// **'Credits & Licenses'**
  String get settingsCreditsLicenses;

  /// No description provided for @settingsCreditsLicensesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Qur\'an sources and attributions'**
  String get settingsCreditsLicensesSubtitle;

  /// No description provided for @settingsOpenSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-Source Licenses'**
  String get settingsOpenSourceLicenses;

  /// No description provided for @settingsOpenSourceLicensesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Third-party package licenses'**
  String get settingsOpenSourceLicensesSubtitle;

  /// No description provided for @settingsLegalese.
  ///
  /// In en, this message translates to:
  /// **'© 2026 Sukoon Launcher. All rights reserved.'**
  String get settingsLegalese;

  /// No description provided for @settingsAboutBody.
  ///
  /// In en, this message translates to:
  /// **'Sukoon Launcher - AI focus & Minimalist\nCreated by Sukoon Foundation.\n\nThank you for choosing simplicity.'**
  String get settingsAboutBody;

  /// No description provided for @settingsRateSukoon.
  ///
  /// In en, this message translates to:
  /// **'Rate Sukoon'**
  String get settingsRateSukoon;

  /// No description provided for @settingsRateSukoonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your review helps other Muslims find us'**
  String get settingsRateSukoonSubtitle;

  /// No description provided for @settingsSupportSukoon.
  ///
  /// In en, this message translates to:
  /// **'Support Sukoon'**
  String get settingsSupportSukoon;

  /// No description provided for @settingsSupportSukoonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All features free — donate as sadaqah jariyah'**
  String get settingsSupportSukoonSubtitle;

  /// No description provided for @settingsChooseAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose App'**
  String get settingsChooseAppTitle;

  /// No description provided for @settingsChooseAppDoubleTapSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select which app to open on double-tap'**
  String get settingsChooseAppDoubleTapSubtitle;

  /// No description provided for @settingsChooseAppSwipeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select which app to open on swipe'**
  String get settingsChooseAppSwipeSubtitle;

  /// No description provided for @themeSectionBrand.
  ///
  /// In en, this message translates to:
  /// **'BRAND'**
  String get themeSectionBrand;

  /// No description provided for @themeSectionNeutral.
  ///
  /// In en, this message translates to:
  /// **'NEUTRAL'**
  String get themeSectionNeutral;

  /// No description provided for @themeSectionWarm.
  ///
  /// In en, this message translates to:
  /// **'WARM'**
  String get themeSectionWarm;

  /// No description provided for @themeSectionCool.
  ///
  /// In en, this message translates to:
  /// **'COOL'**
  String get themeSectionCool;

  /// No description provided for @themeSectionNature.
  ///
  /// In en, this message translates to:
  /// **'NATURE'**
  String get themeSectionNature;

  /// No description provided for @themeColorsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} beautiful colors'**
  String themeColorsCount(int count);

  /// No description provided for @themeNameSukoon.
  ///
  /// In en, this message translates to:
  /// **'Sukoon'**
  String get themeNameSukoon;

  /// No description provided for @themeNameWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get themeNameWhite;

  /// No description provided for @themeNameBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get themeNameBlue;

  /// No description provided for @themeNamePurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get themeNamePurple;

  /// No description provided for @themeNameGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get themeNameGreen;

  /// No description provided for @themeNameOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get themeNameOrange;

  /// No description provided for @themeNamePink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get themeNamePink;

  /// No description provided for @themeNameCyan.
  ///
  /// In en, this message translates to:
  /// **'Cyan'**
  String get themeNameCyan;

  /// No description provided for @themeNameAmber.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get themeNameAmber;

  /// No description provided for @themeNameRose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get themeNameRose;

  /// No description provided for @themeNameLavender.
  ///
  /// In en, this message translates to:
  /// **'Lavender'**
  String get themeNameLavender;

  /// No description provided for @themeNameTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get themeNameTeal;

  /// No description provided for @themeNameCoral.
  ///
  /// In en, this message translates to:
  /// **'Coral'**
  String get themeNameCoral;

  /// No description provided for @themeNameSkyBlue.
  ///
  /// In en, this message translates to:
  /// **'Sky Blue'**
  String get themeNameSkyBlue;

  /// No description provided for @themeNameEmerald.
  ///
  /// In en, this message translates to:
  /// **'Emerald'**
  String get themeNameEmerald;

  /// No description provided for @themeNameCrimson.
  ///
  /// In en, this message translates to:
  /// **'Crimson'**
  String get themeNameCrimson;

  /// No description provided for @themeNameMint.
  ///
  /// In en, this message translates to:
  /// **'Mint'**
  String get themeNameMint;

  /// No description provided for @themeNameIndigo.
  ///
  /// In en, this message translates to:
  /// **'Indigo'**
  String get themeNameIndigo;

  /// No description provided for @themeNamePeach.
  ///
  /// In en, this message translates to:
  /// **'Peach'**
  String get themeNamePeach;

  /// No description provided for @themeNameSlate.
  ///
  /// In en, this message translates to:
  /// **'Slate'**
  String get themeNameSlate;

  /// No description provided for @themeNameGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get themeNameGold;

  /// No description provided for @themeNameLilac.
  ///
  /// In en, this message translates to:
  /// **'Lilac'**
  String get themeNameLilac;

  /// No description provided for @themeNameAqua.
  ///
  /// In en, this message translates to:
  /// **'Aqua'**
  String get themeNameAqua;

  /// No description provided for @themeNameWarmRed.
  ///
  /// In en, this message translates to:
  /// **'Warm Red'**
  String get themeNameWarmRed;

  /// No description provided for @themeNameSage.
  ///
  /// In en, this message translates to:
  /// **'Sage'**
  String get themeNameSage;

  /// No description provided for @wallpaperHeader.
  ///
  /// In en, this message translates to:
  /// **'WALLPAPER'**
  String get wallpaperHeader;

  /// No description provided for @wallpaperSectionDarkMinimal.
  ///
  /// In en, this message translates to:
  /// **'DARK & MINIMAL'**
  String get wallpaperSectionDarkMinimal;

  /// No description provided for @wallpaperSectionColorGradients.
  ///
  /// In en, this message translates to:
  /// **'COLOR GRADIENTS'**
  String get wallpaperSectionColorGradients;

  /// No description provided for @wallpaperSectionIslamicPro.
  ///
  /// In en, this message translates to:
  /// **'ISLAMIC  ·  PRO'**
  String get wallpaperSectionIslamicPro;

  /// No description provided for @wallpaperSectionCustom.
  ///
  /// In en, this message translates to:
  /// **'CUSTOM'**
  String get wallpaperSectionCustom;

  /// No description provided for @wallpaperPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to pick image: {error}'**
  String wallpaperPickFailed(String error);

  /// No description provided for @wallpaperNameBlack.
  ///
  /// In en, this message translates to:
  /// **'Pure Black'**
  String get wallpaperNameBlack;

  /// No description provided for @wallpaperNameDarkGradient.
  ///
  /// In en, this message translates to:
  /// **'Dark Gradient'**
  String get wallpaperNameDarkGradient;

  /// No description provided for @wallpaperNameDesertGradient.
  ///
  /// In en, this message translates to:
  /// **'Desert Gradient'**
  String get wallpaperNameDesertGradient;

  /// No description provided for @wallpaperNameBlueGradient.
  ///
  /// In en, this message translates to:
  /// **'Blue Gradient'**
  String get wallpaperNameBlueGradient;

  /// No description provided for @wallpaperNamePurpleGradient.
  ///
  /// In en, this message translates to:
  /// **'Purple Gradient'**
  String get wallpaperNamePurpleGradient;

  /// No description provided for @wallpaperNameRedGradient.
  ///
  /// In en, this message translates to:
  /// **'Red Gradient'**
  String get wallpaperNameRedGradient;

  /// No description provided for @wallpaperNameGreenGradient.
  ///
  /// In en, this message translates to:
  /// **'Green Gradient'**
  String get wallpaperNameGreenGradient;

  /// No description provided for @wallpaperNameCustomImage.
  ///
  /// In en, this message translates to:
  /// **'Custom Image'**
  String get wallpaperNameCustomImage;

  /// No description provided for @wallpaperNameIslamicNamazMat.
  ///
  /// In en, this message translates to:
  /// **'Namaz Mat'**
  String get wallpaperNameIslamicNamazMat;

  /// No description provided for @wallpaperNameIslamicInshallah.
  ///
  /// In en, this message translates to:
  /// **'Inshallah'**
  String get wallpaperNameIslamicInshallah;

  /// No description provided for @wallpaperNameIslamicFlag.
  ///
  /// In en, this message translates to:
  /// **'Islamic Flag'**
  String get wallpaperNameIslamicFlag;

  /// No description provided for @wallpaperNameIslamicQuranDark.
  ///
  /// In en, this message translates to:
  /// **'Quran Dark'**
  String get wallpaperNameIslamicQuranDark;

  /// No description provided for @wallpaperNameYearDots.
  ///
  /// In en, this message translates to:
  /// **'Year Dots'**
  String get wallpaperNameYearDots;

  /// No description provided for @wallpaperNameLeafGreenGradient.
  ///
  /// In en, this message translates to:
  /// **'Leaf Green'**
  String get wallpaperNameLeafGreenGradient;

  /// No description provided for @wallpaperNameBeigeGradient.
  ///
  /// In en, this message translates to:
  /// **'Warm Beige'**
  String get wallpaperNameBeigeGradient;

  /// No description provided for @wallpaperNameRoseGoldGradient.
  ///
  /// In en, this message translates to:
  /// **'Rose Gold'**
  String get wallpaperNameRoseGoldGradient;

  /// No description provided for @wallpaperNameLavenderGradient.
  ///
  /// In en, this message translates to:
  /// **'Lavender Mist'**
  String get wallpaperNameLavenderGradient;

  /// No description provided for @wallpaperNameOceanTealGradient.
  ///
  /// In en, this message translates to:
  /// **'Ocean Teal'**
  String get wallpaperNameOceanTealGradient;

  /// No description provided for @wallpaperNameSunsetPeachGradient.
  ///
  /// In en, this message translates to:
  /// **'Sunset Peach'**
  String get wallpaperNameSunsetPeachGradient;

  /// No description provided for @wallpaperNameMintGradient.
  ///
  /// In en, this message translates to:
  /// **'Cool Mint'**
  String get wallpaperNameMintGradient;

  /// No description provided for @wallpaperNameDustyRoseGradient.
  ///
  /// In en, this message translates to:
  /// **'Dusty Rose'**
  String get wallpaperNameDustyRoseGradient;

  /// No description provided for @wallpaperDescBlack.
  ///
  /// In en, this message translates to:
  /// **'Pure black wallpaper'**
  String get wallpaperDescBlack;

  /// No description provided for @wallpaperDescDarkGradient.
  ///
  /// In en, this message translates to:
  /// **'Dark animated gradient'**
  String get wallpaperDescDarkGradient;

  /// No description provided for @wallpaperDescDesertGradient.
  ///
  /// In en, this message translates to:
  /// **'🌙 Desert gradient'**
  String get wallpaperDescDesertGradient;

  /// No description provided for @wallpaperDescBlueGradient.
  ///
  /// In en, this message translates to:
  /// **'Blue animated gradient'**
  String get wallpaperDescBlueGradient;

  /// No description provided for @wallpaperDescPurpleGradient.
  ///
  /// In en, this message translates to:
  /// **'Purple animated gradient'**
  String get wallpaperDescPurpleGradient;

  /// No description provided for @wallpaperDescRedGradient.
  ///
  /// In en, this message translates to:
  /// **'Red animated gradient'**
  String get wallpaperDescRedGradient;

  /// No description provided for @wallpaperDescGreenGradient.
  ///
  /// In en, this message translates to:
  /// **'Green animated gradient'**
  String get wallpaperDescGreenGradient;

  /// No description provided for @wallpaperDescCustomImage.
  ///
  /// In en, this message translates to:
  /// **'Pick image from gallery'**
  String get wallpaperDescCustomImage;

  /// No description provided for @wallpaperDescIslamicNamazMat.
  ///
  /// In en, this message translates to:
  /// **'🕌 Premium · Namaz Mat'**
  String get wallpaperDescIslamicNamazMat;

  /// No description provided for @wallpaperDescIslamicInshallah.
  ///
  /// In en, this message translates to:
  /// **'🤲 Premium · Inshallah'**
  String get wallpaperDescIslamicInshallah;

  /// No description provided for @wallpaperDescIslamicFlag.
  ///
  /// In en, this message translates to:
  /// **'☪ Premium · Islamic Flag'**
  String get wallpaperDescIslamicFlag;

  /// No description provided for @wallpaperDescIslamicQuranDark.
  ///
  /// In en, this message translates to:
  /// **'📖 Premium · Quran Dark'**
  String get wallpaperDescIslamicQuranDark;

  /// No description provided for @wallpaperDescYearDots.
  ///
  /// In en, this message translates to:
  /// **'365-dot year progress grid'**
  String get wallpaperDescYearDots;

  /// No description provided for @wallpaperDescLeafGreenGradient.
  ///
  /// In en, this message translates to:
  /// **'🌿 Fresh leaf green'**
  String get wallpaperDescLeafGreenGradient;

  /// No description provided for @wallpaperDescBeigeGradient.
  ///
  /// In en, this message translates to:
  /// **'🏜️ Warm beige sand'**
  String get wallpaperDescBeigeGradient;

  /// No description provided for @wallpaperDescRoseGoldGradient.
  ///
  /// In en, this message translates to:
  /// **'✨ Rose gold shimmer'**
  String get wallpaperDescRoseGoldGradient;

  /// No description provided for @wallpaperDescLavenderGradient.
  ///
  /// In en, this message translates to:
  /// **'💜 Soft lavender mist'**
  String get wallpaperDescLavenderGradient;

  /// No description provided for @wallpaperDescOceanTealGradient.
  ///
  /// In en, this message translates to:
  /// **'🌊 Ocean teal breeze'**
  String get wallpaperDescOceanTealGradient;

  /// No description provided for @wallpaperDescSunsetPeachGradient.
  ///
  /// In en, this message translates to:
  /// **'🌅 Sunset peach glow'**
  String get wallpaperDescSunsetPeachGradient;

  /// No description provided for @wallpaperDescMintGradient.
  ///
  /// In en, this message translates to:
  /// **'🍃 Cool mint fresh'**
  String get wallpaperDescMintGradient;

  /// No description provided for @wallpaperDescDustyRoseGradient.
  ///
  /// In en, this message translates to:
  /// **'🌸 Dusty rose bloom'**
  String get wallpaperDescDustyRoseGradient;

  /// No description provided for @fontStyleChooseTypography.
  ///
  /// In en, this message translates to:
  /// **'Choose your typography'**
  String get fontStyleChooseTypography;

  /// No description provided for @fontSystemDefaultName.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get fontSystemDefaultName;

  /// No description provided for @fontCategorySansSerif.
  ///
  /// In en, this message translates to:
  /// **'Sans-Serif'**
  String get fontCategorySansSerif;

  /// No description provided for @fontCategorySerif.
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get fontCategorySerif;

  /// No description provided for @fontCategoryDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display Pairs'**
  String get fontCategoryDisplay;

  /// No description provided for @fontPreviewHeading.
  ///
  /// In en, this message translates to:
  /// **'Heading Preview'**
  String get fontPreviewHeading;

  /// No description provided for @fontPreviewBody.
  ///
  /// In en, this message translates to:
  /// **'The quick brown fox jumps over the lazy dog'**
  String get fontPreviewBody;

  /// No description provided for @fontSystemLabel.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get fontSystemLabel;

  /// No description provided for @fontSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get fontSizeSmall;

  /// No description provided for @fontSizeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal (Default)'**
  String get fontSizeNormal;

  /// No description provided for @fontSizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get fontSizeMedium;

  /// No description provided for @fontSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get fontSizeLarge;

  /// No description provided for @clockStyleHeader.
  ///
  /// In en, this message translates to:
  /// **'CLOCK STYLE'**
  String get clockStyleHeader;

  /// No description provided for @badgePro.
  ///
  /// In en, this message translates to:
  /// **'PRO'**
  String get badgePro;

  /// No description provided for @clockStyleDigitalName.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get clockStyleDigitalName;

  /// No description provided for @clockStyleAnalogName.
  ///
  /// In en, this message translates to:
  /// **'Analog'**
  String get clockStyleAnalogName;

  /// No description provided for @clockStyleMinimalistName.
  ///
  /// In en, this message translates to:
  /// **'Minimalist'**
  String get clockStyleMinimalistName;

  /// No description provided for @clockStyleBoldName.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get clockStyleBoldName;

  /// No description provided for @clockStyleCompactName.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get clockStyleCompactName;

  /// No description provided for @clockStyleModernName.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get clockStyleModernName;

  /// No description provided for @clockStyleRetroName.
  ///
  /// In en, this message translates to:
  /// **'Retro'**
  String get clockStyleRetroName;

  /// No description provided for @clockStyleElegantName.
  ///
  /// In en, this message translates to:
  /// **'Elegant'**
  String get clockStyleElegantName;

  /// No description provided for @clockStyleBinaryName.
  ///
  /// In en, this message translates to:
  /// **'Binary'**
  String get clockStyleBinaryName;

  /// No description provided for @clockStyleProgressName.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get clockStyleProgressName;

  /// No description provided for @clockStyleVerticalName.
  ///
  /// In en, this message translates to:
  /// **'Vertical'**
  String get clockStyleVerticalName;

  /// No description provided for @clockStyleWordName.
  ///
  /// In en, this message translates to:
  /// **'Word'**
  String get clockStyleWordName;

  /// No description provided for @clockStyleDotMatrixName.
  ///
  /// In en, this message translates to:
  /// **'Dot Matrix'**
  String get clockStyleDotMatrixName;

  /// No description provided for @clockStyleZenName.
  ///
  /// In en, this message translates to:
  /// **'Zen'**
  String get clockStyleZenName;

  /// No description provided for @clockStyleTypewriterName.
  ///
  /// In en, this message translates to:
  /// **'Typewriter'**
  String get clockStyleTypewriterName;

  /// No description provided for @clockStyleArcName.
  ///
  /// In en, this message translates to:
  /// **'Arc'**
  String get clockStyleArcName;

  /// No description provided for @clockStyleDigitalDesc.
  ///
  /// In en, this message translates to:
  /// **'Classic digital clock'**
  String get clockStyleDigitalDesc;

  /// No description provided for @clockStyleAnalogDesc.
  ///
  /// In en, this message translates to:
  /// **'Traditional analog clock'**
  String get clockStyleAnalogDesc;

  /// No description provided for @clockStyleMinimalistDesc.
  ///
  /// In en, this message translates to:
  /// **'Simple and clean'**
  String get clockStyleMinimalistDesc;

  /// No description provided for @clockStyleBoldDesc.
  ///
  /// In en, this message translates to:
  /// **'Large and prominent'**
  String get clockStyleBoldDesc;

  /// No description provided for @clockStyleCompactDesc.
  ///
  /// In en, this message translates to:
  /// **'Space-saving layout'**
  String get clockStyleCompactDesc;

  /// No description provided for @clockStyleModernDesc.
  ///
  /// In en, this message translates to:
  /// **'Sleek contemporary style'**
  String get clockStyleModernDesc;

  /// No description provided for @clockStyleRetroDesc.
  ///
  /// In en, this message translates to:
  /// **'Vintage flip-clock style'**
  String get clockStyleRetroDesc;

  /// No description provided for @clockStyleElegantDesc.
  ///
  /// In en, this message translates to:
  /// **'Refined and sophisticated'**
  String get clockStyleElegantDesc;

  /// No description provided for @clockStyleBinaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Geek mode - binary time'**
  String get clockStyleBinaryDesc;

  /// No description provided for @clockStyleProgressDesc.
  ///
  /// In en, this message translates to:
  /// **'Circular arc fills with time'**
  String get clockStyleProgressDesc;

  /// No description provided for @clockStyleVerticalDesc.
  ///
  /// In en, this message translates to:
  /// **'Stacked digits, editorial feel'**
  String get clockStyleVerticalDesc;

  /// No description provided for @clockStyleWordDesc.
  ///
  /// In en, this message translates to:
  /// **'Time spoken in words'**
  String get clockStyleWordDesc;

  /// No description provided for @clockStyleDotMatrixDesc.
  ///
  /// In en, this message translates to:
  /// **'LED dot-grid display'**
  String get clockStyleDotMatrixDesc;

  /// No description provided for @clockStyleZenDesc.
  ///
  /// In en, this message translates to:
  /// **'Breathing minimal presence'**
  String get clockStyleZenDesc;

  /// No description provided for @clockStyleTypewriterDesc.
  ///
  /// In en, this message translates to:
  /// **'Monospaced typed-out look'**
  String get clockStyleTypewriterDesc;

  /// No description provided for @clockStyleArcDesc.
  ///
  /// In en, this message translates to:
  /// **'Time curved along an arc'**
  String get clockStyleArcDesc;

  /// No description provided for @timeFormat12Hour.
  ///
  /// In en, this message translates to:
  /// **'12-Hour (AM/PM)'**
  String get timeFormat12Hour;

  /// No description provided for @timeFormat24Hour.
  ///
  /// In en, this message translates to:
  /// **'24-Hour'**
  String get timeFormat24Hour;

  /// No description provided for @timeFormat12HourDesc.
  ///
  /// In en, this message translates to:
  /// **'Standard time (11:59 PM)'**
  String get timeFormat12HourDesc;

  /// No description provided for @timeFormat24HourDesc.
  ///
  /// In en, this message translates to:
  /// **'Military time (23:59)'**
  String get timeFormat24HourDesc;

  /// No description provided for @swipeActionNotificationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Notification Panel'**
  String get swipeActionNotificationsLabel;

  /// No description provided for @swipeActionNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Pull down system notifications'**
  String get swipeActionNotificationsDesc;

  /// No description provided for @swipeActionQuickAccessLabel.
  ///
  /// In en, this message translates to:
  /// **'Quick Access'**
  String get swipeActionQuickAccessLabel;

  /// No description provided for @swipeActionQuickAccessDesc.
  ///
  /// In en, this message translates to:
  /// **'Samsung-style search & app grid'**
  String get swipeActionQuickAccessDesc;

  /// No description provided for @swipeActionOpenAppLabel.
  ///
  /// In en, this message translates to:
  /// **'Open App'**
  String get swipeActionOpenAppLabel;

  /// No description provided for @swipeActionOpenAppDesc.
  ///
  /// In en, this message translates to:
  /// **'Launch a specific app'**
  String get swipeActionOpenAppDesc;

  /// No description provided for @swipeActionNoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Do Nothing'**
  String get swipeActionNoneLabel;

  /// No description provided for @swipeActionNoneDesc.
  ///
  /// In en, this message translates to:
  /// **'Disable this gesture'**
  String get swipeActionNoneDesc;

  /// No description provided for @swipeChooseActionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what happens on {direction} on the home screen'**
  String swipeChooseActionSubtitle(String direction);

  /// No description provided for @doubleTapLockScreenLabel.
  ///
  /// In en, this message translates to:
  /// **'Lock Screen'**
  String get doubleTapLockScreenLabel;

  /// No description provided for @doubleTapLockScreenDesc.
  ///
  /// In en, this message translates to:
  /// **'Turn off the display instantly'**
  String get doubleTapLockScreenDesc;

  /// No description provided for @doubleTapFlashlightLabel.
  ///
  /// In en, this message translates to:
  /// **'Flashlight'**
  String get doubleTapFlashlightLabel;

  /// No description provided for @doubleTapFlashlightDesc.
  ///
  /// In en, this message translates to:
  /// **'Toggle the camera flashlight'**
  String get doubleTapFlashlightDesc;

  /// No description provided for @doubleTapOpenCameraLabel.
  ///
  /// In en, this message translates to:
  /// **'Open Camera'**
  String get doubleTapOpenCameraLabel;

  /// No description provided for @doubleTapOpenCameraDesc.
  ///
  /// In en, this message translates to:
  /// **'Quick launch the camera'**
  String get doubleTapOpenCameraDesc;

  /// No description provided for @doubleTapOpenAppLabel.
  ///
  /// In en, this message translates to:
  /// **'Open App'**
  String get doubleTapOpenAppLabel;

  /// No description provided for @doubleTapOpenAppDesc.
  ///
  /// In en, this message translates to:
  /// **'Launch a specific app'**
  String get doubleTapOpenAppDesc;

  /// No description provided for @doubleTapNotificationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get doubleTapNotificationsLabel;

  /// No description provided for @doubleTapNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Pull down the notification shade'**
  String get doubleTapNotificationsDesc;

  /// No description provided for @doubleTapQuickAccessLabel.
  ///
  /// In en, this message translates to:
  /// **'Quick Access'**
  String get doubleTapQuickAccessLabel;

  /// No description provided for @doubleTapQuickAccessDesc.
  ///
  /// In en, this message translates to:
  /// **'Samsung-style search & app grid'**
  String get doubleTapQuickAccessDesc;

  /// No description provided for @doubleTapNoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Do Nothing'**
  String get doubleTapNoneLabel;

  /// No description provided for @doubleTapNoneDesc.
  ///
  /// In en, this message translates to:
  /// **'Disable double-tap action'**
  String get doubleTapNoneDesc;

  /// No description provided for @favoritesSelectTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Favorites'**
  String get favoritesSelectTitle;

  /// No description provided for @favoritesSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} / 7 selected'**
  String favoritesSelectedCount(int count);

  /// No description provided for @favoritesMaxReached.
  ///
  /// In en, this message translates to:
  /// **'All 7 favorites are filled — remove one first'**
  String get favoritesMaxReached;

  /// No description provided for @foldersEnableTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable Folder Categorization'**
  String get foldersEnableTitle;

  /// No description provided for @foldersEnableDesc.
  ///
  /// In en, this message translates to:
  /// **'Group your apps into smart categories at the top of the app list.'**
  String get foldersEnableDesc;

  /// No description provided for @foldersAutoCategorizeNote.
  ///
  /// In en, this message translates to:
  /// **'Categories are automatically assigned, but you can create custom folders and manually move apps into them.'**
  String get foldersAutoCategorizeNote;

  /// No description provided for @foldersYourFoldersHeader.
  ///
  /// In en, this message translates to:
  /// **'YOUR FOLDERS'**
  String get foldersYourFoldersHeader;

  /// No description provided for @foldersNewButton.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get foldersNewButton;

  /// No description provided for @foldersDefaultCategory.
  ///
  /// In en, this message translates to:
  /// **'Default Category'**
  String get foldersDefaultCategory;

  /// No description provided for @foldersNewFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'New Folder'**
  String get foldersNewFolderTitle;

  /// No description provided for @foldersNameHint.
  ///
  /// In en, this message translates to:
  /// **'Folder name...'**
  String get foldersNameHint;

  /// No description provided for @foldersCurrentlyIn.
  ///
  /// In en, this message translates to:
  /// **'Currently in: {folder}'**
  String foldersCurrentlyIn(String folder);

  /// No description provided for @folderIslamic.
  ///
  /// In en, this message translates to:
  /// **'Islamic'**
  String get folderIslamic;

  /// No description provided for @folderSocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get folderSocial;

  /// No description provided for @folderMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get folderMedia;

  /// No description provided for @folderAi.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get folderAi;

  /// No description provided for @folderProductivity.
  ///
  /// In en, this message translates to:
  /// **'Productivity'**
  String get folderProductivity;

  /// No description provided for @folderFinance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get folderFinance;

  /// No description provided for @folderShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get folderShopping;

  /// No description provided for @folderHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get folderHealth;

  /// No description provided for @folderGaming.
  ///
  /// In en, this message translates to:
  /// **'Gaming'**
  String get folderGaming;

  /// No description provided for @folderTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get folderTools;

  /// No description provided for @launcherDefaultTitle.
  ///
  /// In en, this message translates to:
  /// **'Set as Default'**
  String get launcherDefaultTitle;

  /// No description provided for @launcherDefaultBody.
  ///
  /// In en, this message translates to:
  /// **'Sukoon Launcher works best as your default home app. Set it now for the full experience.'**
  String get launcherDefaultBody;

  /// No description provided for @islamicGreetingFajr.
  ///
  /// In en, this message translates to:
  /// **'Fajr — the hour of the devoted'**
  String get islamicGreetingFajr;

  /// No description provided for @islamicGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Begin your day with His name'**
  String get islamicGreetingMorning;

  /// No description provided for @islamicGreetingDhuhr.
  ///
  /// In en, this message translates to:
  /// **'Dhuhr — pause & pray'**
  String get islamicGreetingDhuhr;

  /// No description provided for @islamicGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon — stay connected'**
  String get islamicGreetingAfternoon;

  /// No description provided for @islamicGreetingAsr.
  ///
  /// In en, this message translates to:
  /// **'Asr — the middle prayer'**
  String get islamicGreetingAsr;

  /// No description provided for @islamicGreetingMaghrib.
  ///
  /// In en, this message translates to:
  /// **'Maghrib — sunset, gratitude'**
  String get islamicGreetingMaghrib;

  /// No description provided for @islamicGreetingIsha.
  ///
  /// In en, this message translates to:
  /// **'Isha — close with prayer'**
  String get islamicGreetingIsha;

  /// No description provided for @islamicGreetingNight.
  ///
  /// In en, this message translates to:
  /// **'Night — the hour of sincere dua'**
  String get islamicGreetingNight;

  /// No description provided for @islamicHubLibraryThemeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Library theme'**
  String get islamicHubLibraryThemeTooltip;

  /// No description provided for @islamicHubSectionLibrary.
  ///
  /// In en, this message translates to:
  /// **'LIBRARY'**
  String get islamicHubSectionLibrary;

  /// No description provided for @islamicHubQuranTitle.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get islamicHubQuranTitle;

  /// No description provided for @islamicHubQuranSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Read · Listen · Reflect · Tafseer'**
  String get islamicHubQuranSubtitle;

  /// No description provided for @islamicHubDuaTitle.
  ///
  /// In en, this message translates to:
  /// **'Dua'**
  String get islamicHubDuaTitle;

  /// No description provided for @islamicHubDuaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adhkar'**
  String get islamicHubDuaSubtitle;

  /// No description provided for @islamicHubDuaScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Dua & Adhkar'**
  String get islamicHubDuaScreenTitle;

  /// No description provided for @islamicHubHadithTitle.
  ///
  /// In en, this message translates to:
  /// **'Hadith'**
  String get islamicHubHadithTitle;

  /// No description provided for @islamicHubHadithSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get islamicHubHadithSubtitle;

  /// No description provided for @islamicHubSeerahTitle.
  ///
  /// In en, this message translates to:
  /// **'Seerah'**
  String get islamicHubSeerahTitle;

  /// No description provided for @islamicHubSeerahSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sealed Nectar'**
  String get islamicHubSeerahSubtitle;

  /// No description provided for @islamicThemeModalTitle.
  ///
  /// In en, this message translates to:
  /// **'Library Theme'**
  String get islamicThemeModalTitle;

  /// No description provided for @islamicThemeModalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Customize colors and reading mode for the Islamic Library'**
  String get islamicThemeModalSubtitle;

  /// No description provided for @themeModeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeModeLight;

  /// No description provided for @themeModeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeModeDark;

  /// No description provided for @wisdomHeader.
  ///
  /// In en, this message translates to:
  /// **'TODAY\'S WISDOM'**
  String get wisdomHeader;

  /// No description provided for @wisdomReload.
  ///
  /// In en, this message translates to:
  /// **'Reload today\'s wisdom'**
  String get wisdomReload;

  /// No description provided for @wisdomRelatedAyah.
  ///
  /// In en, this message translates to:
  /// **'Related Ayah'**
  String get wisdomRelatedAyah;

  /// No description provided for @wisdomLesson.
  ///
  /// In en, this message translates to:
  /// **'Lesson'**
  String get wisdomLesson;

  /// No description provided for @wisdomContext.
  ///
  /// In en, this message translates to:
  /// **'Context'**
  String get wisdomContext;

  /// No description provided for @wisdomDeedReward.
  ///
  /// In en, this message translates to:
  /// **'Deed & Reward'**
  String get wisdomDeedReward;

  /// No description provided for @wisdomAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get wisdomAbout;

  /// No description provided for @wisdomAllahKnowsBest.
  ///
  /// In en, this message translates to:
  /// **'Allah knows best'**
  String get wisdomAllahKnowsBest;

  /// No description provided for @homeClockNotFound.
  ///
  /// In en, this message translates to:
  /// **'Clock app not found. Long-press to change style.'**
  String get homeClockNotFound;

  /// No description provided for @homeLockScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable Lock Screen'**
  String get homeLockScreenTitle;

  /// No description provided for @homeLockScreenBody.
  ///
  /// In en, this message translates to:
  /// **'To lock the screen with a double-tap, Sukoon needs Device Admin permission.\n\nTap \"Enable\" and select Sukoon in the list.'**
  String get homeLockScreenBody;

  /// No description provided for @homeCannotOpenApp.
  ///
  /// In en, this message translates to:
  /// **'Cannot open app: {error}'**
  String homeCannotOpenApp(String error);

  /// No description provided for @homeChoosePhoneApp.
  ///
  /// In en, this message translates to:
  /// **'Choose Phone App'**
  String get homeChoosePhoneApp;

  /// No description provided for @homeChooseCameraApp.
  ///
  /// In en, this message translates to:
  /// **'Choose Camera App'**
  String get homeChooseCameraApp;

  /// No description provided for @homeTapToInstallUpdate.
  ///
  /// In en, this message translates to:
  /// **'Tap to install update'**
  String get homeTapToInstallUpdate;

  /// No description provided for @homeUpdateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get homeUpdateAvailable;

  /// No description provided for @homeAddFavoriteApps.
  ///
  /// In en, this message translates to:
  /// **'Add favorite apps or folders'**
  String get homeAddFavoriteApps;

  /// No description provided for @appListRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename App'**
  String get appListRenameTitle;

  /// No description provided for @appListOriginalName.
  ///
  /// In en, this message translates to:
  /// **'Original name: {name}'**
  String appListOriginalName(String name);

  /// No description provided for @appListOriginalShort.
  ///
  /// In en, this message translates to:
  /// **'Original: {name}'**
  String appListOriginalShort(String name);

  /// No description provided for @appListEnterNewName.
  ///
  /// In en, this message translates to:
  /// **'Enter new name'**
  String get appListEnterNewName;

  /// No description provided for @appListRenameApp.
  ///
  /// In en, this message translates to:
  /// **'Rename app'**
  String get appListRenameApp;

  /// No description provided for @appListRemoveFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from Favorites'**
  String get appListRemoveFromFavorites;

  /// No description provided for @appListAddToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to Favorites'**
  String get appListAddToFavorites;

  /// No description provided for @appListMax7Apps.
  ///
  /// In en, this message translates to:
  /// **'Max 7 apps'**
  String get appListMax7Apps;

  /// No description provided for @appListMax7Reached.
  ///
  /// In en, this message translates to:
  /// **'Max 7 favorites reached'**
  String get appListMax7Reached;

  /// No description provided for @appListHideApp.
  ///
  /// In en, this message translates to:
  /// **'Hide app'**
  String get appListHideApp;

  /// No description provided for @appListHideAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from app list'**
  String get appListHideAppSubtitle;

  /// No description provided for @appListHiddenToast.
  ///
  /// In en, this message translates to:
  /// **'{name} hidden — unhide in Settings'**
  String appListHiddenToast(String name);

  /// No description provided for @appListMoveToFolder.
  ///
  /// In en, this message translates to:
  /// **'Move to folder'**
  String get appListMoveToFolder;

  /// No description provided for @appListUncategorized.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get appListUncategorized;

  /// No description provided for @appListUninstallApp.
  ///
  /// In en, this message translates to:
  /// **'Uninstall app'**
  String get appListUninstallApp;

  /// No description provided for @appListFooterCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get appListFooterCommunity;

  /// No description provided for @appListFooterDonate.
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get appListFooterDonate;

  /// No description provided for @appListFooterRate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get appListFooterRate;

  /// No description provided for @appListLoadingApps.
  ///
  /// In en, this message translates to:
  /// **'Loading apps...'**
  String get appListLoadingApps;

  /// No description provided for @appListNoAppsFound.
  ///
  /// In en, this message translates to:
  /// **'No apps found'**
  String get appListNoAppsFound;

  /// No description provided for @appListRecentlyInstalled.
  ///
  /// In en, this message translates to:
  /// **'Recently installed'**
  String get appListRecentlyInstalled;

  /// No description provided for @appListRenameFolder.
  ///
  /// In en, this message translates to:
  /// **'Rename folder'**
  String get appListRenameFolder;

  /// No description provided for @appListDeleteFolder.
  ///
  /// In en, this message translates to:
  /// **'Delete folder'**
  String get appListDeleteFolder;

  /// No description provided for @appListDeleteFolderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Apps revert to auto-category'**
  String get appListDeleteFolderSubtitle;

  /// No description provided for @appListRenameFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename Folder'**
  String get appListRenameFolderTitle;

  /// No description provided for @appListFolderNameHint.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get appListFolderNameHint;

  /// No description provided for @appListMoveAppTo.
  ///
  /// In en, this message translates to:
  /// **'Move \"{name}\" to…'**
  String appListMoveAppTo(String name);

  /// No description provided for @appListAutoNoOverride.
  ///
  /// In en, this message translates to:
  /// **'Auto (no override)'**
  String get appListAutoNoOverride;

  /// No description provided for @appListNewFolderExampleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Work, Studies, Fun…'**
  String get appListNewFolderExampleHint;

  /// No description provided for @searchOnTitle.
  ///
  /// In en, this message translates to:
  /// **'Search on'**
  String get searchOnTitle;

  /// No description provided for @searchOnWeb.
  ///
  /// In en, this message translates to:
  /// **'Web'**
  String get searchOnWeb;

  /// No description provided for @searchOnContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get searchOnContacts;

  /// No description provided for @searchOnMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get searchOnMap;

  /// No description provided for @searchOnCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get searchOnCall;

  /// No description provided for @quickSearchNoRecentApps.
  ///
  /// In en, this message translates to:
  /// **'No recent apps'**
  String get quickSearchNoRecentApps;

  /// No description provided for @quickSearchTheWeb.
  ///
  /// In en, this message translates to:
  /// **'Search the web'**
  String get quickSearchTheWeb;

  /// No description provided for @quickSearchPlayStore.
  ///
  /// In en, this message translates to:
  /// **'Search Play Store'**
  String get quickSearchPlayStore;

  /// No description provided for @quickSearchAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get quickSearchAsk;

  /// No description provided for @clockBinaryHeader.
  ///
  /// In en, this message translates to:
  /// **'BINARY TIME'**
  String get clockBinaryHeader;

  /// No description provided for @warmupBrand.
  ///
  /// In en, this message translates to:
  /// **'Sukoon'**
  String get warmupBrand;

  /// No description provided for @warmupMsg1.
  ///
  /// In en, this message translates to:
  /// **'Personalising your experience…'**
  String get warmupMsg1;

  /// No description provided for @warmupMsg2.
  ///
  /// In en, this message translates to:
  /// **'Loading your apps…'**
  String get warmupMsg2;

  /// No description provided for @warmupMsg3.
  ///
  /// In en, this message translates to:
  /// **'Setting up prayer times…'**
  String get warmupMsg3;

  /// No description provided for @warmupMsg4.
  ///
  /// In en, this message translates to:
  /// **'Preparing your space…'**
  String get warmupMsg4;

  /// No description provided for @warmupMsg5.
  ///
  /// In en, this message translates to:
  /// **'Almost there…'**
  String get warmupMsg5;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingAssalamuAlaikum.
  ///
  /// In en, this message translates to:
  /// **'Assalamu Alaikum'**
  String get onboardingAssalamuAlaikum;

  /// No description provided for @onboardingWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Sukoon'**
  String get onboardingWelcomeSubtitle;

  /// No description provided for @onboardingWelcomeTagline.
  ///
  /// In en, this message translates to:
  /// **'Your phone should serve\nyour soul, not steal it.'**
  String get onboardingWelcomeTagline;

  /// No description provided for @onboardingTrustPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get onboardingTrustPrivate;

  /// No description provided for @onboardingTrustAdFree.
  ///
  /// In en, this message translates to:
  /// **'Ad-free'**
  String get onboardingTrustAdFree;

  /// No description provided for @onboardingTrustFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get onboardingTrustFree;

  /// No description provided for @onboardingProblemBadge.
  ///
  /// In en, this message translates to:
  /// **'Average: 96 phone unlocks a day'**
  String get onboardingProblemBadge;

  /// No description provided for @onboardingProblemHeadline.
  ///
  /// In en, this message translates to:
  /// **'What if your home screen\nbrought you closer to Allah\ninstead of further away?'**
  String get onboardingProblemHeadline;

  /// No description provided for @onboardingProblemBody.
  ///
  /// In en, this message translates to:
  /// **'Sukoon replaces the chaos with calm.\nBuilt around prayer, purpose and presence.'**
  String get onboardingProblemBody;

  /// No description provided for @onboardingContrastBefore1.
  ///
  /// In en, this message translates to:
  /// **'Endless notifications'**
  String get onboardingContrastBefore1;

  /// No description provided for @onboardingContrastAfter1.
  ///
  /// In en, this message translates to:
  /// **'Filtered calm'**
  String get onboardingContrastAfter1;

  /// No description provided for @onboardingContrastBefore2.
  ///
  /// In en, this message translates to:
  /// **'App clutter'**
  String get onboardingContrastBefore2;

  /// No description provided for @onboardingContrastAfter2.
  ///
  /// In en, this message translates to:
  /// **'Quick search'**
  String get onboardingContrastAfter2;

  /// No description provided for @onboardingContrastBefore3.
  ///
  /// In en, this message translates to:
  /// **'Mindless scrolling'**
  String get onboardingContrastBefore3;

  /// No description provided for @onboardingContrastAfter3.
  ///
  /// In en, this message translates to:
  /// **'Intentional use'**
  String get onboardingContrastAfter3;

  /// No description provided for @onboardingFeaturesOverline.
  ///
  /// In en, this message translates to:
  /// **'BUILT FOR YOUR DEEN'**
  String get onboardingFeaturesOverline;

  /// No description provided for @onboardingFeaturesHeadline.
  ///
  /// In en, this message translates to:
  /// **'Everything you need.\nNothing you don\'t.'**
  String get onboardingFeaturesHeadline;

  /// No description provided for @onboardingFeaturePrayerTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer & Ramadan'**
  String get onboardingFeaturePrayerTitle;

  /// No description provided for @onboardingFeaturePrayerDesc.
  ///
  /// In en, this message translates to:
  /// **'GPS adhan alarms for all 5 prayers. Suhoor & Iftar countdowns, Islamic calendar.'**
  String get onboardingFeaturePrayerDesc;

  /// No description provided for @onboardingFeatureLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Quran, Hadith & Dhikr'**
  String get onboardingFeatureLibraryTitle;

  /// No description provided for @onboardingFeatureLibraryDesc.
  ///
  /// In en, this message translates to:
  /// **'Full Quran with tafseer, 9 hadith collections, dhikr counter with streak tracking.'**
  String get onboardingFeatureLibraryDesc;

  /// No description provided for @onboardingFeatureWellnessTitle.
  ///
  /// In en, this message translates to:
  /// **'Digital Wellness'**
  String get onboardingFeatureWellnessTitle;

  /// No description provided for @onboardingFeatureWellnessDesc.
  ///
  /// In en, this message translates to:
  /// **'Kahf Mode, Pomodoro timer, app time limits, app timer tracking.'**
  String get onboardingFeatureWellnessDesc;

  /// No description provided for @onboardingFeatureCustomTitle.
  ///
  /// In en, this message translates to:
  /// **'Fully Customisable'**
  String get onboardingFeatureCustomTitle;

  /// No description provided for @onboardingFeatureCustomDesc.
  ///
  /// In en, this message translates to:
  /// **'6 clock styles, wallpapers, themes, charity log, and more.'**
  String get onboardingFeatureCustomDesc;

  /// No description provided for @onboardingPrayerHeadline.
  ///
  /// In en, this message translates to:
  /// **'Never Miss a Prayer'**
  String get onboardingPrayerHeadline;

  /// No description provided for @onboardingPrayerBody.
  ///
  /// In en, this message translates to:
  /// **'Sukoon calculates accurate salah times\nfor your exact city — automatically.'**
  String get onboardingPrayerBody;

  /// No description provided for @onboardingPrayerItem1Title.
  ///
  /// In en, this message translates to:
  /// **'Adhan Alarms'**
  String get onboardingPrayerItem1Title;

  /// No description provided for @onboardingPrayerItem1Sub.
  ///
  /// In en, this message translates to:
  /// **'Individual on/off for each of the 5 prayers'**
  String get onboardingPrayerItem1Sub;

  /// No description provided for @onboardingPrayerItem2Title.
  ///
  /// In en, this message translates to:
  /// **'Ramadan Mode'**
  String get onboardingPrayerItem2Title;

  /// No description provided for @onboardingPrayerItem2Sub.
  ///
  /// In en, this message translates to:
  /// **'Suhoor & Iftar countdowns on your home screen'**
  String get onboardingPrayerItem2Sub;

  /// No description provided for @onboardingPrayerItem3Title.
  ///
  /// In en, this message translates to:
  /// **'Islamic Calendar'**
  String get onboardingPrayerItem3Title;

  /// No description provided for @onboardingPrayerItem3Sub.
  ///
  /// In en, this message translates to:
  /// **'Hijri date always visible. Key dates highlighted.'**
  String get onboardingPrayerItem3Sub;

  /// No description provided for @onboardingPrayerItem4Title.
  ///
  /// In en, this message translates to:
  /// **'Prayer History'**
  String get onboardingPrayerItem4Title;

  /// No description provided for @onboardingPrayerItem4Sub.
  ///
  /// In en, this message translates to:
  /// **'Track your consistency with weekly reports'**
  String get onboardingPrayerItem4Sub;

  /// No description provided for @onboardingFocusHeadline.
  ///
  /// In en, this message translates to:
  /// **'Focus on What Matters'**
  String get onboardingFocusHeadline;

  /// No description provided for @onboardingFocusBody.
  ///
  /// In en, this message translates to:
  /// **'Sukoon gives you the tools to cut\ndistractions and protect your time.'**
  String get onboardingFocusBody;

  /// No description provided for @onboardingFocusItem1Title.
  ///
  /// In en, this message translates to:
  /// **'Pomodoro Timer'**
  String get onboardingFocusItem1Title;

  /// No description provided for @onboardingFocusItem1Sub.
  ///
  /// In en, this message translates to:
  /// **'Work sessions with built-in breaks. Stay deep.'**
  String get onboardingFocusItem1Sub;

  /// No description provided for @onboardingFocusItem2Title.
  ///
  /// In en, this message translates to:
  /// **'App Blocker'**
  String get onboardingFocusItem2Title;

  /// No description provided for @onboardingFocusItem2Sub.
  ///
  /// In en, this message translates to:
  /// **'Block social media during salah or study time'**
  String get onboardingFocusItem2Sub;

  /// No description provided for @onboardingFocusItem3Title.
  ///
  /// In en, this message translates to:
  /// **'App Timer Tracking'**
  String get onboardingFocusItem3Title;

  /// No description provided for @onboardingFocusItem3Sub.
  ///
  /// In en, this message translates to:
  /// **'See exactly where your hours go each day'**
  String get onboardingFocusItem3Sub;

  /// No description provided for @onboardingFocusItem4Title.
  ///
  /// In en, this message translates to:
  /// **'Kahf Mode'**
  String get onboardingFocusItem4Title;

  /// No description provided for @onboardingFocusItem4Sub.
  ///
  /// In en, this message translates to:
  /// **'One tap to silence everything — total presence'**
  String get onboardingFocusItem4Sub;

  /// No description provided for @onboardingPersonaliseHeadline.
  ///
  /// In en, this message translates to:
  /// **'Make It Yours'**
  String get onboardingPersonaliseHeadline;

  /// No description provided for @onboardingPersonaliseBody.
  ///
  /// In en, this message translates to:
  /// **'A launcher that adapts to your taste,\nnot the other way around.'**
  String get onboardingPersonaliseBody;

  /// No description provided for @onboardingPersonaliseItem1Title.
  ///
  /// In en, this message translates to:
  /// **'6 Clock Styles'**
  String get onboardingPersonaliseItem1Title;

  /// No description provided for @onboardingPersonaliseItem1Sub.
  ///
  /// In en, this message translates to:
  /// **'From minimalist digits to elegant Arabic numerals'**
  String get onboardingPersonaliseItem1Sub;

  /// No description provided for @onboardingPersonaliseItem2Title.
  ///
  /// In en, this message translates to:
  /// **'Light & Dark Themes'**
  String get onboardingPersonaliseItem2Title;

  /// No description provided for @onboardingPersonaliseItem2Sub.
  ///
  /// In en, this message translates to:
  /// **'Choose the appearance that suits you'**
  String get onboardingPersonaliseItem2Sub;

  /// No description provided for @onboardingPersonaliseItem3Title.
  ///
  /// In en, this message translates to:
  /// **'Charity Log'**
  String get onboardingPersonaliseItem3Title;

  /// No description provided for @onboardingPersonaliseItem3Sub.
  ///
  /// In en, this message translates to:
  /// **'Track your Sadaqah. Set daily giving goals.'**
  String get onboardingPersonaliseItem3Sub;

  /// No description provided for @onboardingPersonaliseItem4Title.
  ///
  /// In en, this message translates to:
  /// **'Favourite Apps'**
  String get onboardingPersonaliseItem4Title;

  /// No description provided for @onboardingPersonaliseItem4Sub.
  ///
  /// In en, this message translates to:
  /// **'Pin up to 7 apps on your home screen — instant access'**
  String get onboardingPersonaliseItem4Sub;

  /// No description provided for @onboardingActivateHeadline.
  ///
  /// In en, this message translates to:
  /// **'One Last Step'**
  String get onboardingActivateHeadline;

  /// No description provided for @onboardingActivateBody.
  ///
  /// In en, this message translates to:
  /// **'Set Sukoon as your default launcher\nso it becomes your home screen.'**
  String get onboardingActivateBody;

  /// No description provided for @onboardingActivateStep1.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Set as Default Launcher\"'**
  String get onboardingActivateStep1;

  /// No description provided for @onboardingActivateStep2.
  ///
  /// In en, this message translates to:
  /// **'Select Sukoon from the list'**
  String get onboardingActivateStep2;

  /// No description provided for @onboardingActivateStep3.
  ///
  /// In en, this message translates to:
  /// **'Choose \"Always\"'**
  String get onboardingActivateStep3;

  /// No description provided for @onboardingActivateButton.
  ///
  /// In en, this message translates to:
  /// **'Set as Default Launcher'**
  String get onboardingActivateButton;

  /// No description provided for @onboardingActivateFootnote.
  ///
  /// In en, this message translates to:
  /// **'You can change this anytime in Android Settings.'**
  String get onboardingActivateFootnote;

  /// No description provided for @onboardingIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'A quieter home for your day'**
  String get onboardingIntroTitle;

  /// No description provided for @onboardingIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Prayer, reflection and mindful app use, gathered in one calm place.'**
  String get onboardingIntroBody;

  /// No description provided for @onboardingFocusQuestion.
  ///
  /// In en, this message translates to:
  /// **'How long feels right for one focus session?'**
  String get onboardingFocusQuestion;

  /// No description provided for @onboardingFocusHint.
  ///
  /// In en, this message translates to:
  /// **'This sets your starting Pomodoro length. You can adjust it anytime.'**
  String get onboardingFocusHint;

  /// No description provided for @onboardingHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Make Sukoon your home'**
  String get onboardingHomeTitle;

  /// No description provided for @onboardingHomeBody.
  ///
  /// In en, this message translates to:
  /// **'Bring prayer times, favourite apps and quiet tools to one place. Setting Sukoon as your home app is optional.'**
  String get onboardingHomeBody;

  /// No description provided for @onboardingHomeAction.
  ///
  /// In en, this message translates to:
  /// **'Choose Sukoon as home app'**
  String get onboardingHomeAction;

  /// No description provided for @onboardingLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Which language feels most natural?'**
  String get onboardingLanguageTitle;

  /// No description provided for @onboardingLanguageBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a language for Sukoon. You can change it later in Settings.'**
  String get onboardingLanguageBody;

  /// No description provided for @permissionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Transparency · You are in control'**
  String get permissionsSubtitle;

  /// No description provided for @permissionsEssentialHeader.
  ///
  /// In en, this message translates to:
  /// **'ESSENTIAL'**
  String get permissionsEssentialHeader;

  /// No description provided for @permissionsOptionalHeader.
  ///
  /// In en, this message translates to:
  /// **'OPTIONAL'**
  String get permissionsOptionalHeader;

  /// No description provided for @permissionsOptionalBadge.
  ///
  /// In en, this message translates to:
  /// **'Enhances features'**
  String get permissionsOptionalBadge;

  /// No description provided for @permissionsAllGrantedTitle.
  ///
  /// In en, this message translates to:
  /// **'All essential permissions granted'**
  String get permissionsAllGrantedTitle;

  /// No description provided for @permissionsMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 essential permission missing} other{{count} essential permissions missing}}'**
  String permissionsMissingTitle(int count);

  /// No description provided for @permissionsAllGrantedSub.
  ///
  /// In en, this message translates to:
  /// **'Sukoon is working at full capability.'**
  String get permissionsAllGrantedSub;

  /// No description provided for @permissionsMissingSub.
  ///
  /// In en, this message translates to:
  /// **'Some features like prayer alarms may not work.'**
  String get permissionsMissingSub;

  /// No description provided for @permissionsStatusTapToCheck.
  ///
  /// In en, this message translates to:
  /// **'Tap to check'**
  String get permissionsStatusTapToCheck;

  /// No description provided for @permissionsStatusOn.
  ///
  /// In en, this message translates to:
  /// **'ON'**
  String get permissionsStatusOn;

  /// No description provided for @permissionsStatusBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get permissionsStatusBlocked;

  /// No description provided for @permissionsStatusOff.
  ///
  /// In en, this message translates to:
  /// **'OFF'**
  String get permissionsStatusOff;

  /// No description provided for @permissionsBadgeEssential.
  ///
  /// In en, this message translates to:
  /// **'🔴 Essential'**
  String get permissionsBadgeEssential;

  /// No description provided for @permissionsBadgeOptional.
  ///
  /// In en, this message translates to:
  /// **'🟡 Optional'**
  String get permissionsBadgeOptional;

  /// No description provided for @permissionsTurnOffSettings.
  ///
  /// In en, this message translates to:
  /// **'Turn Off  (opens Android Settings)'**
  String get permissionsTurnOffSettings;

  /// No description provided for @permissionsTurnOnSettings.
  ///
  /// In en, this message translates to:
  /// **'Turn On  (opens Android Settings)'**
  String get permissionsTurnOnSettings;

  /// No description provided for @permissionsTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn On'**
  String get permissionsTurnOn;

  /// No description provided for @permissionsBatteryNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'About battery & background use'**
  String get permissionsBatteryNoteTitle;

  /// No description provided for @permissionsBatteryNoteBody.
  ///
  /// In en, this message translates to:
  /// **'Sukoon does not run constant background sync, track your location continuously, or upload any data. The background service only wakes at scheduled alarm times.\n\nBasic system permissions (VIBRATE, INTERNET, BOOT) are auto-granted by Android and have zero user impact — they are not shown here.'**
  String get permissionsBatteryNoteBody;

  /// No description provided for @permLocationName.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get permLocationName;

  /// No description provided for @permLocationSub.
  ///
  /// In en, this message translates to:
  /// **'GPS · Prayer Times'**
  String get permLocationSub;

  /// No description provided for @permLocationPurpose.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects your city to calculate accurate Fajr, Dhuhr, Asr, Maghrib and Isha times. Without it you must enter your city manually every time.'**
  String get permLocationPurpose;

  /// No description provided for @permLocationFeature.
  ///
  /// In en, this message translates to:
  /// **'🕌 Prayer Times'**
  String get permLocationFeature;

  /// No description provided for @permNotificationName.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get permNotificationName;

  /// No description provided for @permNotificationSub.
  ///
  /// In en, this message translates to:
  /// **'Alerts · Prayer Reminders'**
  String get permNotificationSub;

  /// No description provided for @permNotificationPurpose.
  ///
  /// In en, this message translates to:
  /// **'Delivers Adhan reminders at exact prayer times, app-blocker warnings, and Zen Mode alerts. Disabling this silences all Sukoon notifications.'**
  String get permNotificationPurpose;

  /// No description provided for @permNotificationFeature.
  ///
  /// In en, this message translates to:
  /// **'🔔 Prayer Alarms & Alerts'**
  String get permNotificationFeature;

  /// No description provided for @permExactAlarmName.
  ///
  /// In en, this message translates to:
  /// **'Exact Alarms'**
  String get permExactAlarmName;

  /// No description provided for @permExactAlarmSub.
  ///
  /// In en, this message translates to:
  /// **'Precise scheduling'**
  String get permExactAlarmSub;

  /// No description provided for @permExactAlarmPurpose.
  ///
  /// In en, this message translates to:
  /// **'Fires prayer alarms at the exact second of Adhan, even in low-power mode. Without this, alarms may be delayed by several minutes.'**
  String get permExactAlarmPurpose;

  /// No description provided for @permExactAlarmFeature.
  ///
  /// In en, this message translates to:
  /// **'⏰ Prayer Alarms'**
  String get permExactAlarmFeature;

  /// No description provided for @permOverlayName.
  ///
  /// In en, this message translates to:
  /// **'Draw Over Other Apps'**
  String get permOverlayName;

  /// No description provided for @permOverlaySub.
  ///
  /// In en, this message translates to:
  /// **'Overlay · Zen / App Blocker'**
  String get permOverlaySub;

  /// No description provided for @permOverlayPurpose.
  ///
  /// In en, this message translates to:
  /// **'Shows Zen Lock Screen and App Blocker focus overlay on top of other apps. Only visible when you manually activate Zen Mode or a block rule triggers.'**
  String get permOverlayPurpose;

  /// No description provided for @permOverlayFeature.
  ///
  /// In en, this message translates to:
  /// **'🔒 Zen Mode / App Blocker'**
  String get permOverlayFeature;

  /// No description provided for @permOverlayConcern.
  ///
  /// In en, this message translates to:
  /// **'⚡ No battery impact — only active when Zen Mode is on.'**
  String get permOverlayConcern;

  /// No description provided for @permUsageName.
  ///
  /// In en, this message translates to:
  /// **'Usage Access'**
  String get permUsageName;

  /// No description provided for @permUsageSub.
  ///
  /// In en, this message translates to:
  /// **'App Timer · App Stats'**
  String get permUsageSub;

  /// No description provided for @permUsagePurpose.
  ///
  /// In en, this message translates to:
  /// **'Reads how long you spend in each app to show daily screen-time stats and enforce app-blocking time limits. Data stays on-device — never uploaded.'**
  String get permUsagePurpose;

  /// No description provided for @permUsageFeature.
  ///
  /// In en, this message translates to:
  /// **'📊 App Timer Analytics'**
  String get permUsageFeature;

  /// No description provided for @permUsageConcern.
  ///
  /// In en, this message translates to:
  /// **'⚡ Minimal battery use — only reads counters Android already tracks.'**
  String get permUsageConcern;

  /// No description provided for @permDndName.
  ///
  /// In en, this message translates to:
  /// **'Do Not Disturb'**
  String get permDndName;

  /// No description provided for @permDndSub.
  ///
  /// In en, this message translates to:
  /// **'Silence during Zen Mode'**
  String get permDndSub;

  /// No description provided for @permDndPurpose.
  ///
  /// In en, this message translates to:
  /// **'Mutes all sounds and notifications while a Zen focus session is active. Has zero effect outside of Zen Mode.'**
  String get permDndPurpose;

  /// No description provided for @permDndFeature.
  ///
  /// In en, this message translates to:
  /// **'🔕 Zen Mode DND'**
  String get permDndFeature;

  /// No description provided for @permBatteryName.
  ///
  /// In en, this message translates to:
  /// **'Ignore Battery Optimisation'**
  String get permBatteryName;

  /// No description provided for @permBatterySub.
  ///
  /// In en, this message translates to:
  /// **'Background service reliability'**
  String get permBatterySub;

  /// No description provided for @permBatteryPurpose.
  ///
  /// In en, this message translates to:
  /// **'Prevents Android from killing Sukoon\'s background service so prayer alarms and screen-time tracking stay reliable all day — especially on Samsung/Xiaomi where aggressive battery management can miss alarms.'**
  String get permBatteryPurpose;

  /// No description provided for @permBatteryFeature.
  ///
  /// In en, this message translates to:
  /// **'🔋 Reliable Alarms'**
  String get permBatteryFeature;

  /// No description provided for @permBatteryConcern.
  ///
  /// In en, this message translates to:
  /// **'💡 Sukoon has no background sync or location polling. The service only wakes at scheduled alarm times — real-world battery impact is negligible.'**
  String get permBatteryConcern;

  /// No description provided for @permAudioName.
  ///
  /// In en, this message translates to:
  /// **'Audio Files'**
  String get permAudioName;

  /// No description provided for @permAudioSub.
  ///
  /// In en, this message translates to:
  /// **'Custom Adhan ringtone'**
  String get permAudioSub;

  /// No description provided for @permAudioPurpose.
  ///
  /// In en, this message translates to:
  /// **'Lets you pick an audio file from storage as your prayer-time Adhan sound. Only accessed when you tap \"Choose Audio\" in prayer settings.'**
  String get permAudioPurpose;

  /// No description provided for @permAudioFeature.
  ///
  /// In en, this message translates to:
  /// **'🔊 Custom Adhan Sound'**
  String get permAudioFeature;

  /// No description provided for @commonGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get commonGoBack;

  /// No description provided for @commonAllDays.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get commonAllDays;

  /// No description provided for @commonWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Weekdays'**
  String get commonWeekdays;

  /// No description provided for @commonWeekends.
  ///
  /// In en, this message translates to:
  /// **'Weekends'**
  String get commonWeekends;

  /// No description provided for @commonHoursShort.
  ///
  /// In en, this message translates to:
  /// **'{count}h'**
  String commonHoursShort(int count);

  /// No description provided for @commonHoursMinutesSpace.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}min'**
  String commonHoursMinutesSpace(int hours, int minutes);

  /// No description provided for @commonMinutesWord.
  ///
  /// In en, this message translates to:
  /// **'{count}min'**
  String commonMinutesWord(int count);

  /// No description provided for @commonMinutesSpaced.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String commonMinutesSpaced(int count);

  /// No description provided for @commonHoursMinutesCompact.
  ///
  /// In en, this message translates to:
  /// **'{hours}h{minutes}'**
  String commonHoursMinutesCompact(int hours, int minutes);

  /// No description provided for @weekdayMonShort.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get weekdayMonShort;

  /// No description provided for @weekdayTueShort.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get weekdayTueShort;

  /// No description provided for @weekdayWedShort.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get weekdayWedShort;

  /// No description provided for @weekdayThuShort.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get weekdayThuShort;

  /// No description provided for @weekdayFriShort.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get weekdayFriShort;

  /// No description provided for @weekdaySatShort.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get weekdaySatShort;

  /// No description provided for @weekdaySunShort.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get weekdaySunShort;

  /// No description provided for @weekdayMonNarrow.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get weekdayMonNarrow;

  /// No description provided for @weekdayTueNarrow.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get weekdayTueNarrow;

  /// No description provided for @weekdayWedNarrow.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get weekdayWedNarrow;

  /// No description provided for @weekdayThuNarrow.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get weekdayThuNarrow;

  /// No description provided for @weekdayFriNarrow.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get weekdayFriNarrow;

  /// No description provided for @weekdaySatNarrow.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get weekdaySatNarrow;

  /// No description provided for @weekdaySunNarrow.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get weekdaySunNarrow;

  /// No description provided for @blockerBadge.
  ///
  /// In en, this message translates to:
  /// **'BLOCKED'**
  String get blockerBadge;

  /// No description provided for @blockerMotivation1.
  ///
  /// In en, this message translates to:
  /// **'This urge will pass.\nYour discipline won\'t.'**
  String get blockerMotivation1;

  /// No description provided for @blockerMotivation2.
  ///
  /// In en, this message translates to:
  /// **'Every second of resistance\nrewires your brain.'**
  String get blockerMotivation2;

  /// No description provided for @blockerMotivation3.
  ///
  /// In en, this message translates to:
  /// **'You chose to block this.\nTrust your better self.'**
  String get blockerMotivation3;

  /// No description provided for @blockerMotivation4.
  ///
  /// In en, this message translates to:
  /// **'The discomfort is temporary.\nThe growth is permanent.'**
  String get blockerMotivation4;

  /// No description provided for @blockerMotivation5.
  ///
  /// In en, this message translates to:
  /// **'Stay the course.\nYour future self thanks you.'**
  String get blockerMotivation5;

  /// No description provided for @blockerMotivation6.
  ///
  /// In en, this message translates to:
  /// **'Distraction steals time\nyou can never get back.'**
  String get blockerMotivation6;

  /// No description provided for @mindfulBreatheIn.
  ///
  /// In en, this message translates to:
  /// **'Breathe in...'**
  String get mindfulBreatheIn;

  /// No description provided for @mindfulOpeningIn.
  ///
  /// In en, this message translates to:
  /// **'Opening {appName} in {seconds}...'**
  String mindfulOpeningIn(String appName, int seconds);

  /// No description provided for @mindfulChangedMind.
  ///
  /// In en, this message translates to:
  /// **'I changed my mind'**
  String get mindfulChangedMind;

  /// No description provided for @zenModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Kahf Mode'**
  String get zenModeTitle;

  /// No description provided for @zenCardRemaining.
  ///
  /// In en, this message translates to:
  /// **'{time} remaining'**
  String zenCardRemaining(String time);

  /// No description provided for @zenCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Block everything. Be present.'**
  String get zenCardSubtitle;

  /// No description provided for @zenCardStart.
  ///
  /// In en, this message translates to:
  /// **'Start →'**
  String get zenCardStart;

  /// No description provided for @zenCustomDuration.
  ///
  /// In en, this message translates to:
  /// **'Custom duration'**
  String get zenCustomDuration;

  /// No description provided for @zenEnterMinutesError.
  ///
  /// In en, this message translates to:
  /// **'Enter 5–775 minutes'**
  String get zenEnterMinutesError;

  /// No description provided for @zenMinutesLabel.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get zenMinutesLabel;

  /// No description provided for @zenMinutesHelper.
  ///
  /// In en, this message translates to:
  /// **'5–775 minutes'**
  String get zenMinutesHelper;

  /// No description provided for @zenSetDuration.
  ///
  /// In en, this message translates to:
  /// **'Set duration'**
  String get zenSetDuration;

  /// No description provided for @zenEntryHeadline.
  ///
  /// In en, this message translates to:
  /// **'Lock your phone to Kahf'**
  String get zenEntryHeadline;

  /// No description provided for @zenEntryDesc.
  ///
  /// In en, this message translates to:
  /// **'For the next {minutes} minutes, you can’t use other apps or open the camera. Returning home brings you back to this timer. You can’t end the session early in Kahf.'**
  String zenEntryDesc(int minutes);

  /// No description provided for @zenEntryNote.
  ///
  /// In en, this message translates to:
  /// **'Calls can ring. Notifications stay quiet. You can listen to rain or water sounds during your session.'**
  String get zenEntryNote;

  /// No description provided for @zenSessionLength.
  ///
  /// In en, this message translates to:
  /// **'Session length'**
  String get zenSessionLength;

  /// No description provided for @zenCustomChip.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get zenCustomChip;

  /// No description provided for @zenCustomMinEdit.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min · Edit'**
  String zenCustomMinEdit(int minutes);

  /// No description provided for @zenReviewSessionBtn.
  ///
  /// In en, this message translates to:
  /// **'Review {minutes}-minute session'**
  String zenReviewSessionBtn(int minutes);

  /// No description provided for @zenPermUsageName.
  ///
  /// In en, this message translates to:
  /// **'Usage access'**
  String get zenPermUsageName;

  /// No description provided for @zenPermUsageWhy.
  ///
  /// In en, this message translates to:
  /// **'Recognises the open app so Kahf can block distractions.'**
  String get zenPermUsageWhy;

  /// No description provided for @zenPermOverlayName.
  ///
  /// In en, this message translates to:
  /// **'Display over other apps'**
  String get zenPermOverlayName;

  /// No description provided for @zenPermOverlayWhy.
  ///
  /// In en, this message translates to:
  /// **'Covers the notification shade and navigation gestures during focus.'**
  String get zenPermOverlayWhy;

  /// No description provided for @zenPermDndName.
  ///
  /// In en, this message translates to:
  /// **'Do Not Disturb'**
  String get zenPermDndName;

  /// No description provided for @zenPermDndWhy.
  ///
  /// In en, this message translates to:
  /// **'Quiets notifications while allowing incoming calls.'**
  String get zenPermDndWhy;

  /// No description provided for @zenPermContinueError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t continue. Check Sukoon’s access in Android Settings and try again.'**
  String get zenPermContinueError;

  /// No description provided for @zenPermCheckingAccess.
  ///
  /// In en, this message translates to:
  /// **'Checking access…'**
  String get zenPermCheckingAccess;

  /// No description provided for @zenPermCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get zenPermCheckAgain;

  /// No description provided for @zenPermOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open {name} settings'**
  String zenPermOpenSettings(String name);

  /// No description provided for @zenPermStartSession.
  ///
  /// In en, this message translates to:
  /// **'Start {minutes}-minute session'**
  String zenPermStartSession(int minutes);

  /// No description provided for @zenPermTitle.
  ///
  /// In en, this message translates to:
  /// **'Session permissions'**
  String get zenPermTitle;

  /// No description provided for @zenPermSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You control these permissions in Android Settings.'**
  String get zenPermSubtitle;

  /// No description provided for @zenPermStatusChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get zenPermStatusChecking;

  /// No description provided for @zenPermStatusEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get zenPermStatusEnabled;

  /// No description provided for @zenPermStatusNeeded.
  ///
  /// In en, this message translates to:
  /// **'Access needed'**
  String get zenPermStatusNeeded;

  /// No description provided for @zenPermStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t check'**
  String get zenPermStatusFailed;

  /// No description provided for @zenPermPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Kahf checks which app is open on your device. These permissions do not give it access to your messages or call audio.'**
  String get zenPermPrivacyNote;

  /// No description provided for @zenSoundGentleWater.
  ///
  /// In en, this message translates to:
  /// **'Gentle Water'**
  String get zenSoundGentleWater;

  /// No description provided for @zenSoundRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get zenSoundRain;

  /// No description provided for @zenSoundStream.
  ///
  /// In en, this message translates to:
  /// **'Stream'**
  String get zenSoundStream;

  /// No description provided for @zenSoundWaterfall.
  ///
  /// In en, this message translates to:
  /// **'Waterfall'**
  String get zenSoundWaterfall;

  /// No description provided for @zenSoundError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t play the sound. Try again.'**
  String get zenSoundError;

  /// No description provided for @zenAmbientSound.
  ///
  /// In en, this message translates to:
  /// **'Ambient sound'**
  String get zenAmbientSound;

  /// No description provided for @zenAmbientSoundOff.
  ///
  /// In en, this message translates to:
  /// **'Ambient sound · Off'**
  String get zenAmbientSoundOff;

  /// No description provided for @zenQuote1.
  ///
  /// In en, this message translates to:
  /// **'The dunya can wait.'**
  String get zenQuote1;

  /// No description provided for @zenQuote2.
  ///
  /// In en, this message translates to:
  /// **'Less noise, more dhikr.'**
  String get zenQuote2;

  /// No description provided for @zenQuote3.
  ///
  /// In en, this message translates to:
  /// **'Renew your niyyah.'**
  String get zenQuote3;

  /// No description provided for @zenQuote4.
  ///
  /// In en, this message translates to:
  /// **'Seek barakah, not busyness.'**
  String get zenQuote4;

  /// No description provided for @zenQuote5.
  ///
  /// In en, this message translates to:
  /// **'Let your heart find sukoon.'**
  String get zenQuote5;

  /// No description provided for @zenQuote6.
  ///
  /// In en, this message translates to:
  /// **'Return to your Creator, not your feed.'**
  String get zenQuote6;

  /// No description provided for @zenQuote7.
  ///
  /// In en, this message translates to:
  /// **'Guard your precious time.'**
  String get zenQuote7;

  /// No description provided for @zenQuote8.
  ///
  /// In en, this message translates to:
  /// **'Let go, and trust Allah.'**
  String get zenQuote8;

  /// No description provided for @zenQuote9.
  ///
  /// In en, this message translates to:
  /// **'Make room for remembrance.'**
  String get zenQuote9;

  /// No description provided for @zenQuote10.
  ///
  /// In en, this message translates to:
  /// **'Make time for your akhirah.'**
  String get zenQuote10;

  /// No description provided for @zenQuote11.
  ///
  /// In en, this message translates to:
  /// **'May this moment bring you closer to Allah.'**
  String get zenQuote11;

  /// No description provided for @zenQuote12.
  ///
  /// In en, this message translates to:
  /// **'Begin again, with a sincere heart.'**
  String get zenQuote12;

  /// No description provided for @zenQuote13.
  ///
  /// In en, this message translates to:
  /// **'Take a breath. Remember Allah.'**
  String get zenQuote13;

  /// No description provided for @zenQuote14.
  ///
  /// In en, this message translates to:
  /// **'A quiet moment for your soul.'**
  String get zenQuote14;

  /// No description provided for @zenQuote15.
  ///
  /// In en, this message translates to:
  /// **'Let gratitude soften your heart.'**
  String get zenQuote15;

  /// No description provided for @zenQuote16.
  ///
  /// In en, this message translates to:
  /// **'Trust Allah with what lies ahead.'**
  String get zenQuote16;

  /// No description provided for @zenQuote17.
  ///
  /// In en, this message translates to:
  /// **'Choose what nourishes your soul.'**
  String get zenQuote17;

  /// No description provided for @zenQuote18.
  ///
  /// In en, this message translates to:
  /// **'A little sabr, a little stillness.'**
  String get zenQuote18;

  /// No description provided for @zenQuote19.
  ///
  /// In en, this message translates to:
  /// **'Your heart deserves a gentle pause.'**
  String get zenQuote19;

  /// No description provided for @zenQuote20.
  ///
  /// In en, this message translates to:
  /// **'Carry your intention with care.'**
  String get zenQuote20;

  /// No description provided for @zenQuote21.
  ///
  /// In en, this message translates to:
  /// **'Save a little space for dua.'**
  String get zenQuote21;

  /// No description provided for @zenQuote22.
  ///
  /// In en, this message translates to:
  /// **'Notice the blessings around you.'**
  String get zenQuote22;

  /// No description provided for @zenQuote23.
  ///
  /// In en, this message translates to:
  /// **'Choose presence over scrolling.'**
  String get zenQuote23;

  /// No description provided for @zenQuote24.
  ///
  /// In en, this message translates to:
  /// **'Give your heart a moment of dhikr.'**
  String get zenQuote24;

  /// No description provided for @zenQuote25.
  ///
  /// In en, this message translates to:
  /// **'Take the next step with tawakkul.'**
  String get zenQuote25;

  /// No description provided for @zenQuote26.
  ///
  /// In en, this message translates to:
  /// **'Let this pause renew your purpose.'**
  String get zenQuote26;

  /// No description provided for @zenQuote27.
  ///
  /// In en, this message translates to:
  /// **'Simple moments can hold sincere intentions.'**
  String get zenQuote27;

  /// No description provided for @zenQuote28.
  ///
  /// In en, this message translates to:
  /// **'Keep what brings you nearer to Allah.'**
  String get zenQuote28;

  /// No description provided for @zenQuote29.
  ///
  /// In en, this message translates to:
  /// **'Be gentle with your journey.'**
  String get zenQuote29;

  /// No description provided for @zenQuote30.
  ///
  /// In en, this message translates to:
  /// **'Remember what truly lasts.'**
  String get zenQuote30;

  /// No description provided for @zenQuote31.
  ///
  /// In en, this message translates to:
  /// **'Notice Allah’s blessings in the ordinary.'**
  String get zenQuote31;

  /// No description provided for @zenQuote32.
  ///
  /// In en, this message translates to:
  /// **'Begin with gratitude.'**
  String get zenQuote32;

  /// No description provided for @zenQuote33.
  ///
  /// In en, this message translates to:
  /// **'Care for the time entrusted to you.'**
  String get zenQuote33;

  /// No description provided for @zenQuote34.
  ///
  /// In en, this message translates to:
  /// **'Rest from the feed. Return to what matters.'**
  String get zenQuote34;

  /// No description provided for @zenQuote35.
  ///
  /// In en, this message translates to:
  /// **'A small pause can hold a sincere dua.'**
  String get zenQuote35;

  /// No description provided for @zenQuote36.
  ///
  /// In en, this message translates to:
  /// **'Set your worries down for a moment.'**
  String get zenQuote36;

  /// No description provided for @zenQuote37.
  ///
  /// In en, this message translates to:
  /// **'Meet this moment with sabr.'**
  String get zenQuote37;

  /// No description provided for @zenQuote38.
  ///
  /// In en, this message translates to:
  /// **'Choose a little less, with a little more intention.'**
  String get zenQuote38;

  /// No description provided for @zenQuote39.
  ///
  /// In en, this message translates to:
  /// **'Leave room for what is lasting.'**
  String get zenQuote39;

  /// No description provided for @zenQuote40.
  ///
  /// In en, this message translates to:
  /// **'Let your intention lead your time.'**
  String get zenQuote40;

  /// No description provided for @zenQuote41.
  ///
  /// In en, this message translates to:
  /// **'A moment of stillness, a heart turned to Allah.'**
  String get zenQuote41;

  /// No description provided for @zenQuote42.
  ///
  /// In en, this message translates to:
  /// **'Offer this moment a better intention.'**
  String get zenQuote42;

  /// No description provided for @zenQuote43.
  ///
  /// In en, this message translates to:
  /// **'Take a little time for your soul.'**
  String get zenQuote43;

  /// No description provided for @zenQuote44.
  ///
  /// In en, this message translates to:
  /// **'Let shukr shape your day.'**
  String get zenQuote44;

  /// No description provided for @zenQuote45.
  ///
  /// In en, this message translates to:
  /// **'Quiet the screen. Reconnect with your purpose.'**
  String get zenQuote45;

  /// No description provided for @zenQuote46.
  ///
  /// In en, this message translates to:
  /// **'Let the akhirah give today its meaning.'**
  String get zenQuote46;

  /// No description provided for @zenQuote47.
  ///
  /// In en, this message translates to:
  /// **'Keep your hope in Allah.'**
  String get zenQuote47;

  /// No description provided for @zenQuote48.
  ///
  /// In en, this message translates to:
  /// **'Breathe, and make a little dhikr.'**
  String get zenQuote48;

  /// No description provided for @zenQuote49.
  ///
  /// In en, this message translates to:
  /// **'May your time be filled with barakah.'**
  String get zenQuote49;

  /// No description provided for @zenQuote50.
  ///
  /// In en, this message translates to:
  /// **'Bismillah. Begin with purpose.'**
  String get zenQuote50;

  /// No description provided for @sessionTimerHowLong.
  ///
  /// In en, this message translates to:
  /// **'How long on {appName}?'**
  String sessionTimerHowLong(String appName);

  /// No description provided for @sessionTimerCloseApp.
  ///
  /// In en, this message translates to:
  /// **'Close app'**
  String get sessionTimerCloseApp;

  /// No description provided for @favoritesAppsTab.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get favoritesAppsTab;

  /// No description provided for @favoritesFoldersTab.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get favoritesFoldersTab;

  /// No description provided for @favoritesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search apps or folders…'**
  String get favoritesSearchHint;

  /// No description provided for @favoritesEmptyFolder.
  ///
  /// In en, this message translates to:
  /// **'No apps in this folder yet'**
  String get favoritesEmptyFolder;

  /// No description provided for @favoritesFolderAppCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 app} other{{count} apps}}'**
  String favoritesFolderAppCount(int count);

  /// No description provided for @favoritesNoFolders.
  ///
  /// In en, this message translates to:
  /// **'No folders found'**
  String get favoritesNoFolders;

  /// No description provided for @sessionTimerIntention.
  ///
  /// In en, this message translates to:
  /// **'Your time is precious.\nTake only what you need.'**
  String get sessionTimerIntention;

  /// No description provided for @sessionTimerAlreadyToday.
  ///
  /// In en, this message translates to:
  /// **'Already {time} on this today'**
  String sessionTimerAlreadyToday(String time);

  /// No description provided for @sessionTimerTimesUp.
  ///
  /// In en, this message translates to:
  /// **'Your time on {appName} is complete.'**
  String sessionTimerTimesUp(String appName);

  /// No description provided for @sessionTimerQuranQuote.
  ///
  /// In en, this message translates to:
  /// **'\"Indeed, in the remembrance of Allah do hearts find rest.\"\n— Surah Ar-Ra\'d (13:28)'**
  String get sessionTimerQuranQuote;

  /// No description provided for @sessionTimerSpentToday.
  ///
  /// In en, this message translates to:
  /// **'Spent today'**
  String get sessionTimerSpentToday;

  /// No description provided for @sessionTimerLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get sessionTimerLast7Days;

  /// No description provided for @sessionTimerTakeMeOut.
  ///
  /// In en, this message translates to:
  /// **'TAKE ME OUT OF HERE'**
  String get sessionTimerTakeMeOut;

  /// No description provided for @sessionTimerMoreTime.
  ///
  /// In en, this message translates to:
  /// **'A little more time'**
  String get sessionTimerMoreTime;

  /// No description provided for @sessionTimerAddMinutes.
  ///
  /// In en, this message translates to:
  /// **'+{minutes}m'**
  String sessionTimerAddMinutes(int minutes);

  /// No description provided for @sessionTimerExtendedWarning.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You\'ve extended 1 time.} other{You\'ve extended {count} times.}}\n\"And do not waste, for Allah does not love the wasteful.\" — Al-An\'am (6:141)'**
  String sessionTimerExtendedWarning(int count);

  /// No description provided for @focusTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get focusTitle;

  /// No description provided for @focusSessionSaved.
  ///
  /// In en, this message translates to:
  /// **'Focus session saved'**
  String get focusSessionSaved;

  /// No description provided for @focusHistoryError.
  ///
  /// In en, this message translates to:
  /// **'Unable to open focus history.'**
  String get focusHistoryError;

  /// No description provided for @focusDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Focus duration'**
  String get focusDurationLabel;

  /// No description provided for @focusStatePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get focusStatePaused;

  /// No description provided for @focusStateFocusing.
  ///
  /// In en, this message translates to:
  /// **'Focusing'**
  String get focusStateFocusing;

  /// No description provided for @focusStartButton.
  ///
  /// In en, this message translates to:
  /// **'Start focus'**
  String get focusStartButton;

  /// No description provided for @focusResumeButton.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get focusResumeButton;

  /// No description provided for @focusPauseButton.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get focusPauseButton;

  /// No description provided for @focusFinishSession.
  ///
  /// In en, this message translates to:
  /// **'Finish session'**
  String get focusFinishSession;

  /// No description provided for @focusTodaySummary.
  ///
  /// In en, this message translates to:
  /// **'Today · {minutes} min · {count, plural, =1{1 session} other{{count} sessions}}'**
  String focusTodaySummary(int minutes, int count);

  /// No description provided for @focusHistoryButton.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get focusHistoryButton;

  /// No description provided for @focusHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus history'**
  String get focusHistoryTitle;

  /// No description provided for @focusChooseDayTooltip.
  ///
  /// In en, this message translates to:
  /// **'Choose day'**
  String get focusChooseDayTooltip;

  /// No description provided for @focusHistoryReadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to read history.'**
  String get focusHistoryReadError;

  /// No description provided for @focusHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No focus sessions this day'**
  String get focusHistoryEmpty;

  /// No description provided for @notifFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification Filter'**
  String get notifFilterTitle;

  /// No description provided for @notifTabFiltered.
  ///
  /// In en, this message translates to:
  /// **'Filtered'**
  String get notifTabFiltered;

  /// No description provided for @notifTabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get notifTabSettings;

  /// No description provided for @notifEmptyFiltered.
  ///
  /// In en, this message translates to:
  /// **'Filtered notifications from apps that are not allowed will appear here.'**
  String get notifEmptyFiltered;

  /// No description provided for @notifTimeNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get notifTimeNow;

  /// No description provided for @notifTimeMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String notifTimeMinutesAgo(int count);

  /// No description provided for @notifTimeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String notifTimeHoursAgo(int count);

  /// No description provided for @notifTimeDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String notifTimeDaysAgo(int count);

  /// No description provided for @notifFilterDistractions.
  ///
  /// In en, this message translates to:
  /// **'Filter distractions'**
  String get notifFilterDistractions;

  /// No description provided for @notifOngoingVisible.
  ///
  /// In en, this message translates to:
  /// **'Ongoing notifications stay visible.'**
  String get notifOngoingVisible;

  /// No description provided for @notifGrantAccess.
  ///
  /// In en, this message translates to:
  /// **'Grant notification access'**
  String get notifGrantAccess;

  /// No description provided for @notifAllowFrom.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications from'**
  String get notifAllowFrom;

  /// No description provided for @notifClearAllConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear all notifications?'**
  String get notifClearAllConfirmTitle;

  /// No description provided for @notifClearAllConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 held notification will be removed.} other{All {count} held notifications will be removed.}}'**
  String notifClearAllConfirmBody(int count);

  /// No description provided for @notifRemoveOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove notification?'**
  String get notifRemoveOneTitle;

  /// No description provided for @notifRemoveOneBody.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" will be removed from your feed.'**
  String notifRemoveOneBody(String title);

  /// No description provided for @notifFilterOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter is off'**
  String get notifFilterOffTitle;

  /// No description provided for @notifFilterOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on the notification filter in Settings to hold distracting alerts quietly.'**
  String get notifFilterOffSubtitle;

  /// No description provided for @notifOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get notifOpenSettings;

  /// No description provided for @notifAccessNeededTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification access needed'**
  String get notifAccessNeededTitle;

  /// No description provided for @notifAccessNeededSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Grant notification access so Sukoon can hold selected apps on your device.'**
  String get notifAccessNeededSubtitle;

  /// No description provided for @notifAllQuietTitle.
  ///
  /// In en, this message translates to:
  /// **'All quiet here'**
  String get notifAllQuietTitle;

  /// No description provided for @notifAllQuietSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Held notifications from non-allowed apps will appear here.'**
  String get notifAllQuietSubtitle;

  /// No description provided for @notifHeldCount.
  ///
  /// In en, this message translates to:
  /// **'{count} held'**
  String notifHeldCount(int count);

  /// No description provided for @notifOngoingAlwaysVisible.
  ///
  /// In en, this message translates to:
  /// **'Ongoing notifications always stay visible.'**
  String get notifOngoingAlwaysVisible;

  /// No description provided for @notifFilterTurnedOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter is turned off'**
  String get notifFilterTurnedOffTitle;

  /// No description provided for @notifFilterTurnedOffSub.
  ///
  /// In en, this message translates to:
  /// **'Turn on the switch above to choose which apps may notify you.'**
  String get notifFilterTurnedOffSub;

  /// No description provided for @notifAccessDesc.
  ///
  /// In en, this message translates to:
  /// **'Allow Sukoon to intercept and hold notifications from apps you do not whitelist.'**
  String get notifAccessDesc;

  /// No description provided for @notifAccessPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Notifications are processed only on your device and never leave your phone.'**
  String get notifAccessPrivacy;

  /// No description provided for @notifOpenAccessSettings.
  ///
  /// In en, this message translates to:
  /// **'Open notification access settings'**
  String get notifOpenAccessSettings;

  /// No description provided for @notifPassThroughRule.
  ///
  /// In en, this message translates to:
  /// **'On = passes through · Off = held in your feed'**
  String get notifPassThroughRule;

  /// No description provided for @notifCloseSearch.
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get notifCloseSearch;

  /// No description provided for @notifSearchApps.
  ///
  /// In en, this message translates to:
  /// **'Search apps'**
  String get notifSearchApps;

  /// No description provided for @notifNoAppsMatch.
  ///
  /// In en, this message translates to:
  /// **'No apps match \"{query}\"'**
  String notifNoAppsMatch(String query);

  /// No description provided for @notifYesterdayTime.
  ///
  /// In en, this message translates to:
  /// **'Yesterday {time}'**
  String notifYesterdayTime(String time);

  /// No description provided for @appTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'App Timer'**
  String get appTimerTitle;

  /// No description provided for @appTimerRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh usage'**
  String get appTimerRefreshTooltip;

  /// No description provided for @appTimerOnboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Mindful screen time'**
  String get appTimerOnboardingTitle;

  /// No description provided for @appTimerOnboardingSub.
  ///
  /// In en, this message translates to:
  /// **'See where your time goes and set gentle limits on the apps that pull you in.'**
  String get appTimerOnboardingSub;

  /// No description provided for @appTimerPermUsageTitle.
  ///
  /// In en, this message translates to:
  /// **'Usage access'**
  String get appTimerPermUsageTitle;

  /// No description provided for @appTimerPermUsageSub.
  ///
  /// In en, this message translates to:
  /// **'Required · See which apps you use and for how long.'**
  String get appTimerPermUsageSub;

  /// No description provided for @appTimerPermOverlayTitle.
  ///
  /// In en, this message translates to:
  /// **'Appear on top'**
  String get appTimerPermOverlayTitle;

  /// No description provided for @appTimerPermOverlaySub.
  ///
  /// In en, this message translates to:
  /// **'Optional · Show your gentle reminder over the app you’re in.'**
  String get appTimerPermOverlaySub;

  /// No description provided for @appTimerPermNotifSub.
  ///
  /// In en, this message translates to:
  /// **'Optional · Keep the timer alive quietly in the background.'**
  String get appTimerPermNotifSub;

  /// No description provided for @appTimerPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'100% on your device. Sukoon never collects, stores, or sends your usage anywhere.'**
  String get appTimerPrivacyNote;

  /// No description provided for @appTimerOpenUsageSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Usage access settings'**
  String get appTimerOpenUsageSettings;

  /// No description provided for @appTimerPermNeeded.
  ///
  /// In en, this message translates to:
  /// **'Access needed'**
  String get appTimerPermNeeded;

  /// No description provided for @appTimerTabUsage.
  ///
  /// In en, this message translates to:
  /// **'Usage'**
  String get appTimerTabUsage;

  /// No description provided for @appTimerTabLimits.
  ///
  /// In en, this message translates to:
  /// **'Limits'**
  String get appTimerTabLimits;

  /// No description provided for @appTimerLoadingUsage.
  ///
  /// In en, this message translates to:
  /// **'Loading usage…'**
  String get appTimerLoadingUsage;

  /// No description provided for @appTimerNoUsageToday.
  ///
  /// In en, this message translates to:
  /// **'No usage yet today'**
  String get appTimerNoUsageToday;

  /// No description provided for @appTimerNoUsageTodaySub.
  ///
  /// In en, this message translates to:
  /// **'Come back after using a few apps — your day will appear here.'**
  String get appTimerNoUsageTodaySub;

  /// No description provided for @appTimerTodayApps.
  ///
  /// In en, this message translates to:
  /// **'Today · Apps'**
  String get appTimerTodayApps;

  /// No description provided for @appTimerDayApps.
  ///
  /// In en, this message translates to:
  /// **'{day} · Apps'**
  String appTimerDayApps(String day);

  /// No description provided for @appTimerOnDeviceOnly.
  ///
  /// In en, this message translates to:
  /// **'On-device only · nothing is collected or shared'**
  String get appTimerOnDeviceOnly;

  /// No description provided for @appTimerDeltaVsYesterday.
  ///
  /// In en, this message translates to:
  /// **'{pct}% vs yesterday'**
  String appTimerDeltaVsYesterday(int pct);

  /// No description provided for @appTimerMostUsed.
  ///
  /// In en, this message translates to:
  /// **'Most used'**
  String get appTimerMostUsed;

  /// No description provided for @appTimerNoDataYet.
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get appTimerNoDataYet;

  /// No description provided for @appTimerNoAppUsage.
  ///
  /// In en, this message translates to:
  /// **'No app usage recorded'**
  String get appTimerNoAppUsage;

  /// No description provided for @appTimerPctOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{pct}% of total'**
  String appTimerPctOfTotal(int pct);

  /// No description provided for @appTimerGentleReminders.
  ///
  /// In en, this message translates to:
  /// **'Gentle reminders'**
  String get appTimerGentleReminders;

  /// No description provided for @appTimerGentleRemindersSub.
  ///
  /// In en, this message translates to:
  /// **'A calm nudge when you reach a limit.'**
  String get appTimerGentleRemindersSub;

  /// No description provided for @appTimerEnableOverlayNudge.
  ///
  /// In en, this message translates to:
  /// **'Enable Appear-on-top for reliable nudges'**
  String get appTimerEnableOverlayNudge;

  /// No description provided for @appTimerFix.
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get appTimerFix;

  /// No description provided for @appTimerMonitoredApps.
  ///
  /// In en, this message translates to:
  /// **'Monitored apps'**
  String get appTimerMonitoredApps;

  /// No description provided for @appTimerAddApp.
  ///
  /// In en, this message translates to:
  /// **'Add app'**
  String get appTimerAddApp;

  /// No description provided for @appTimerNoAppsYet.
  ///
  /// In en, this message translates to:
  /// **'No apps yet'**
  String get appTimerNoAppsYet;

  /// No description provided for @appTimerNoAppsYetSub.
  ///
  /// In en, this message translates to:
  /// **'Add an app to set a gentle time limit.'**
  String get appTimerNoAppsYetSub;

  /// No description provided for @appTimerLimitsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a limit to change it · swipe a row to remove'**
  String get appTimerLimitsHint;

  /// No description provided for @appTimerAskEachTime.
  ///
  /// In en, this message translates to:
  /// **'Ask each time'**
  String get appTimerAskEachTime;

  /// No description provided for @appTimerAddAppsTitle.
  ///
  /// In en, this message translates to:
  /// **'Add apps to monitor'**
  String get appTimerAddAppsTitle;

  /// No description provided for @appTimerLimitForApp.
  ///
  /// In en, this message translates to:
  /// **'Limit for {appName}'**
  String appTimerLimitForApp(String appName);

  /// No description provided for @appTimerAskMeEachTime.
  ///
  /// In en, this message translates to:
  /// **'Ask me each time'**
  String get appTimerAskMeEachTime;

  /// No description provided for @appTimerDailyLimit.
  ///
  /// In en, this message translates to:
  /// **'Daily limit'**
  String get appTimerDailyLimit;

  /// No description provided for @scheduleAutoFocusName.
  ///
  /// In en, this message translates to:
  /// **'Focus {start} – {end}'**
  String scheduleAutoFocusName(String start, String end);

  /// No description provided for @scheduleStartTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Start time'**
  String get scheduleStartTimeTitle;

  /// No description provided for @scheduleEndTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'End time'**
  String get scheduleEndTimeTitle;

  /// No description provided for @scheduleSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save schedule'**
  String get scheduleSaveError;

  /// No description provided for @scheduleEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit schedule'**
  String get scheduleEditTitle;

  /// No description provided for @scheduleNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New schedule'**
  String get scheduleNewTitle;

  /// No description provided for @scheduleNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get scheduleNameLabel;

  /// No description provided for @scheduleNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Mindful morning'**
  String get scheduleNameHint;

  /// No description provided for @scheduleRepeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get scheduleRepeatLabel;

  /// No description provided for @scheduleStartLabel.
  ///
  /// In en, this message translates to:
  /// **'START'**
  String get scheduleStartLabel;

  /// No description provided for @scheduleEndLabel.
  ///
  /// In en, this message translates to:
  /// **'END'**
  String get scheduleEndLabel;

  /// No description provided for @scheduleTapToSet.
  ///
  /// In en, this message translates to:
  /// **'Tap to set'**
  String get scheduleTapToSet;

  /// No description provided for @scheduleChooseApps.
  ///
  /// In en, this message translates to:
  /// **'Choose apps'**
  String get scheduleChooseApps;

  /// No description provided for @scheduleScreenTime7d.
  ///
  /// In en, this message translates to:
  /// **'Screen time · last 7 days'**
  String get scheduleScreenTime7d;

  /// No description provided for @scheduleSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String scheduleSelectedCount(int count);

  /// No description provided for @scheduleNoUsageData.
  ///
  /// In en, this message translates to:
  /// **'No usage data yet'**
  String get scheduleNoUsageData;

  /// No description provided for @scheduleNoUsageDataSub.
  ///
  /// In en, this message translates to:
  /// **'Grant usage access so your most-used\napps appear here, sorted by time.'**
  String get scheduleNoUsageDataSub;

  /// No description provided for @hubGreetingLateNight.
  ///
  /// In en, this message translates to:
  /// **'Late night'**
  String get hubGreetingLateNight;

  /// No description provided for @hubGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get hubGreetingMorning;

  /// No description provided for @hubGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get hubGreetingAfternoon;

  /// No description provided for @hubGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get hubGreetingEvening;

  /// No description provided for @hubGreetingWindDown.
  ///
  /// In en, this message translates to:
  /// **'Wind down'**
  String get hubGreetingWindDown;

  /// No description provided for @hubSubLateNight.
  ///
  /// In en, this message translates to:
  /// **'Rest is productive too'**
  String get hubSubLateNight;

  /// No description provided for @hubSubMorning.
  ///
  /// In en, this message translates to:
  /// **'Start with intention'**
  String get hubSubMorning;

  /// No description provided for @hubSubAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Stay in the flow'**
  String get hubSubAfternoon;

  /// No description provided for @hubSubEvening.
  ///
  /// In en, this message translates to:
  /// **'Finish strong'**
  String get hubSubEvening;

  /// No description provided for @hubSubWindDown.
  ///
  /// In en, this message translates to:
  /// **'Reflect on your progress'**
  String get hubSubWindDown;

  /// No description provided for @hubStreakDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day streak} other{{count} day streak}}'**
  String hubStreakDays(int count);

  /// No description provided for @hubFocusedStat.
  ///
  /// In en, this message translates to:
  /// **'{time} focused'**
  String hubFocusedStat(String time);

  /// No description provided for @hubDoneStat.
  ///
  /// In en, this message translates to:
  /// **'{count} done'**
  String hubDoneStat(int count);

  /// No description provided for @hubDeepFocus.
  ///
  /// In en, this message translates to:
  /// **'Deep Focus'**
  String get hubDeepFocus;

  /// No description provided for @hubShortBreak.
  ///
  /// In en, this message translates to:
  /// **'Short Break'**
  String get hubShortBreak;

  /// No description provided for @hubLongBreak.
  ///
  /// In en, this message translates to:
  /// **'Long Break'**
  String get hubLongBreak;

  /// No description provided for @hubSessionToday.
  ///
  /// In en, this message translates to:
  /// **'Session {number} · {time} today'**
  String hubSessionToday(int number, String time);

  /// No description provided for @hubTapToStartFocusing.
  ///
  /// In en, this message translates to:
  /// **'Tap to start focusing'**
  String get hubTapToStartFocusing;

  /// No description provided for @hubNotifQueued.
  ///
  /// In en, this message translates to:
  /// **'{count} queued'**
  String hubNotifQueued(int count);

  /// No description provided for @hubAppBlockerTitle.
  ///
  /// In en, this message translates to:
  /// **'App Blocker'**
  String get hubAppBlockerTitle;

  /// No description provided for @hubBlockedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} blocked'**
  String hubBlockedCount(int count);

  /// No description provided for @hubYourToDo.
  ///
  /// In en, this message translates to:
  /// **'Your To Do'**
  String get hubYourToDo;

  /// No description provided for @hubAddNewTask.
  ///
  /// In en, this message translates to:
  /// **'Add new task'**
  String get hubAddNewTask;

  /// No description provided for @hubMoreCount.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String hubMoreCount(int count);

  /// No description provided for @hubTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get hubTasksTitle;

  /// No description provided for @hubSpaceClear.
  ///
  /// In en, this message translates to:
  /// **'Your space is clear. Relax.'**
  String get hubSpaceClear;

  /// No description provided for @hubPendingTasks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 task pending} other{{count} tasks pending}}'**
  String hubPendingTasks(int count);

  /// No description provided for @hubFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get hubFilterActive;

  /// No description provided for @hubFilterDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get hubFilterDone;

  /// No description provided for @hubNoCompletedTasks.
  ///
  /// In en, this message translates to:
  /// **'No completed tasks'**
  String get hubNoCompletedTasks;

  /// No description provided for @hubEmptyTasksBismillah.
  ///
  /// In en, this message translates to:
  /// **'A productive day starts with intention.\nAdd your first task — Bismillah.'**
  String get hubEmptyTasksBismillah;

  /// No description provided for @hubTodaysEvents.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Events'**
  String get hubTodaysEvents;

  /// No description provided for @hubUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get hubUpcoming;

  /// No description provided for @hubAddTask.
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get hubAddTask;

  /// No description provided for @hubEventLabel.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get hubEventLabel;

  /// No description provided for @hubAllDay.
  ///
  /// In en, this message translates to:
  /// **'All day'**
  String get hubAllDay;

  /// No description provided for @hubCreateTodoFromEvent.
  ///
  /// In en, this message translates to:
  /// **'Create Todo from Event'**
  String get hubCreateTodoFromEvent;

  /// No description provided for @hubBlockAppsDuringEvent.
  ///
  /// In en, this message translates to:
  /// **'Block apps during event'**
  String get hubBlockAppsDuringEvent;

  /// No description provided for @hubEventBlockRuleName.
  ///
  /// In en, this message translates to:
  /// **'{title} block'**
  String hubEventBlockRuleName(String title);

  /// No description provided for @hubNewTask.
  ///
  /// In en, this message translates to:
  /// **'New Task'**
  String get hubNewTask;

  /// No description provided for @hubTaskHint.
  ///
  /// In en, this message translates to:
  /// **'What needs to be done?'**
  String get hubTaskHint;

  /// No description provided for @hubPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority:'**
  String get hubPriority;

  /// No description provided for @hubPriorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get hubPriorityLow;

  /// No description provided for @hubPriorityMed.
  ///
  /// In en, this message translates to:
  /// **'Med'**
  String get hubPriorityMed;

  /// No description provided for @hubPriorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get hubPriorityHigh;

  /// No description provided for @hubLinkedToDoubt.
  ///
  /// In en, this message translates to:
  /// **'Linked to doubt ✓'**
  String get hubLinkedToDoubt;

  /// No description provided for @hubLinkToDoubt.
  ///
  /// In en, this message translates to:
  /// **'Link to academic doubt'**
  String get hubLinkToDoubt;

  /// No description provided for @hubNewEvent.
  ///
  /// In en, this message translates to:
  /// **'New Event'**
  String get hubNewEvent;

  /// No description provided for @hubEventTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Event title'**
  String get hubEventTitleHint;

  /// No description provided for @hubEventDescHint.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get hubEventDescHint;

  /// No description provided for @hubSetTime.
  ///
  /// In en, this message translates to:
  /// **'Set time'**
  String get hubSetTime;

  /// No description provided for @hubStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get hubStart;

  /// No description provided for @hubEndOptional.
  ///
  /// In en, this message translates to:
  /// **'End (optional)'**
  String get hubEndOptional;

  /// No description provided for @hubEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get hubEnd;

  /// No description provided for @hubOptionalTag.
  ///
  /// In en, this message translates to:
  /// **'(optional)'**
  String get hubOptionalTag;

  /// No description provided for @hubSet.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get hubSet;

  /// No description provided for @hubColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get hubColor;

  /// No description provided for @hubCreateEvent.
  ///
  /// In en, this message translates to:
  /// **'Create Event'**
  String get hubCreateEvent;

  /// No description provided for @hubDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get hubDateLabel;

  /// No description provided for @hubAddSpecificTime.
  ///
  /// In en, this message translates to:
  /// **'Add specific time'**
  String get hubAddSpecificTime;

  /// No description provided for @hubUnresolvedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} unresolved'**
  String hubUnresolvedCount(int count);

  /// No description provided for @hubTotalCount.
  ///
  /// In en, this message translates to:
  /// **'{count} total'**
  String hubTotalCount(int count);

  /// No description provided for @hubNoDoubtsYet.
  ///
  /// In en, this message translates to:
  /// **'No doubts yet'**
  String get hubNoDoubtsYet;

  /// No description provided for @hubNoteDoubts.
  ///
  /// In en, this message translates to:
  /// **'Note down academic questions'**
  String get hubNoteDoubts;

  /// No description provided for @hubAddDoubt.
  ///
  /// In en, this message translates to:
  /// **'Add Doubt'**
  String get hubAddDoubt;

  /// No description provided for @hubAnswerResolution.
  ///
  /// In en, this message translates to:
  /// **'Answer / Resolution'**
  String get hubAnswerResolution;

  /// No description provided for @hubAnswerHint.
  ///
  /// In en, this message translates to:
  /// **'Type your answer or resolution...'**
  String get hubAnswerHint;

  /// No description provided for @hubUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get hubUpdate;

  /// No description provided for @hubMarkResolved.
  ///
  /// In en, this message translates to:
  /// **'Mark Resolved'**
  String get hubMarkResolved;

  /// No description provided for @hubResolvePrefix.
  ///
  /// In en, this message translates to:
  /// **'Resolve: {question}'**
  String hubResolvePrefix(String question);

  /// No description provided for @hubTodoCreatedToast.
  ///
  /// In en, this message translates to:
  /// **'Todo created ✓'**
  String get hubTodoCreatedToast;

  /// No description provided for @hubNewDoubt.
  ///
  /// In en, this message translates to:
  /// **'New Doubt'**
  String get hubNewDoubt;

  /// No description provided for @hubSubjectHint.
  ///
  /// In en, this message translates to:
  /// **'Subject (e.g. Math, Physics)'**
  String get hubSubjectHint;

  /// No description provided for @hubDescribeDoubtHint.
  ///
  /// In en, this message translates to:
  /// **'Describe your doubt...'**
  String get hubDescribeDoubtHint;

  /// No description provided for @hubTagsHint.
  ///
  /// In en, this message translates to:
  /// **'Tags (comma separated)'**
  String get hubTagsHint;

  /// No description provided for @hubUrgency.
  ///
  /// In en, this message translates to:
  /// **'Urgency:'**
  String get hubUrgency;

  /// No description provided for @hubUrgencyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get hubUrgencyMedium;

  /// No description provided for @hubUrgencyUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get hubUrgencyUrgent;

  /// No description provided for @hubSubjectGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get hubSubjectGeneral;

  /// No description provided for @hubNoEvents.
  ///
  /// In en, this message translates to:
  /// **'No events'**
  String get hubNoEvents;

  /// No description provided for @hubAddEvent.
  ///
  /// In en, this message translates to:
  /// **'Add Event'**
  String get hubAddEvent;

  /// No description provided for @hubSelectAppsToBlock.
  ///
  /// In en, this message translates to:
  /// **'Select Apps to Block'**
  String get hubSelectAppsToBlock;

  /// No description provided for @hubBlockRulePrefix.
  ///
  /// In en, this message translates to:
  /// **'Block rule: {name}'**
  String hubBlockRulePrefix(String name);

  /// No description provided for @hubAppsWillBlockEvent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 app will be blocked during event} other{{count} apps will be blocked during event}}'**
  String hubAppsWillBlockEvent(int count);

  /// No description provided for @hubPresetFajr.
  ///
  /// In en, this message translates to:
  /// **'Fajr Focus'**
  String get hubPresetFajr;

  /// No description provided for @hubPresetWork.
  ///
  /// In en, this message translates to:
  /// **'Work Focus'**
  String get hubPresetWork;

  /// No description provided for @hubPresetEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening Wind-down'**
  String get hubPresetEvening;

  /// No description provided for @hubBlockerActiveNow.
  ///
  /// In en, this message translates to:
  /// **'{count} active now'**
  String hubBlockerActiveNow(int count);

  /// No description provided for @hubBlockerUntilTimerEnds.
  ///
  /// In en, this message translates to:
  /// **'Until timer ends'**
  String get hubBlockerUntilTimerEnds;

  /// No description provided for @hubBlockerAlwaysOn.
  ///
  /// In en, this message translates to:
  /// **'Always on'**
  String get hubBlockerAlwaysOn;

  /// No description provided for @hubBlockerPausedTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Paused — turns back on tomorrow'**
  String get hubBlockerPausedTomorrow;

  /// No description provided for @hubBlockerTurnOffPerm.
  ///
  /// In en, this message translates to:
  /// **'Turn off permanently'**
  String get hubBlockerTurnOffPerm;

  /// No description provided for @hubBlockerDhikrPauseTitle.
  ///
  /// In en, this message translates to:
  /// **'Pause the blocker?'**
  String get hubBlockerDhikrPauseTitle;

  /// No description provided for @hubBlockerDhikrDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this block rule?'**
  String get hubBlockerDhikrDeleteTitle;

  /// No description provided for @hubBlockerDhikrPrompt.
  ///
  /// In en, this message translates to:
  /// **'Recite SubhanAllah 100 times to continue.'**
  String get hubBlockerDhikrPrompt;

  /// No description provided for @hubBlockerDhikrProgress.
  ///
  /// In en, this message translates to:
  /// **'{count} / 100'**
  String hubBlockerDhikrProgress(int count);

  /// No description provided for @hubBlockerDhikrTap.
  ///
  /// In en, this message translates to:
  /// **'Tap once for each recitation'**
  String get hubBlockerDhikrTap;

  /// No description provided for @hubBlockerDhikrPauseAction.
  ///
  /// In en, this message translates to:
  /// **'Pause until tomorrow'**
  String get hubBlockerDhikrPauseAction;

  /// No description provided for @hubBlockerDhikrDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete rule'**
  String get hubBlockerDhikrDeleteAction;

  /// No description provided for @hubBlockerBlocksDistractions.
  ///
  /// In en, this message translates to:
  /// **'Blocks common distractions'**
  String get hubBlockerBlocksDistractions;

  /// No description provided for @hubBlockerAppsBlockedEdit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 app blocked  ·  tap to edit} other{{count} apps blocked  ·  tap to edit}}'**
  String hubBlockerAppsBlockedEdit(int count);

  /// No description provided for @hubDeleteScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete schedule?'**
  String get hubDeleteScheduleTitle;

  /// No description provided for @hubDeleteScheduleBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be removed.'**
  String hubDeleteScheduleBody(String name);

  /// No description provided for @hubScheduleCreated.
  ///
  /// In en, this message translates to:
  /// **'Schedule created'**
  String get hubScheduleCreated;

  /// No description provided for @hubSelectAppsTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Apps'**
  String get hubSelectAppsTitle;

  /// No description provided for @hubAppsSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 app selected} other{{count} apps selected}}'**
  String hubAppsSelectedCount(int count);

  /// No description provided for @hubSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get hubSelectAll;

  /// No description provided for @hubClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get hubClear;

  /// No description provided for @hubSetupBlockerTitle.
  ///
  /// In en, this message translates to:
  /// **'Setup App Blocker'**
  String get hubSetupBlockerTitle;

  /// No description provided for @hubSetupBlockerSub.
  ///
  /// In en, this message translates to:
  /// **'To block apps from all entry points —\nnotifications, recent apps & more'**
  String get hubSetupBlockerSub;

  /// No description provided for @hubPermissionsGrantedProgress.
  ///
  /// In en, this message translates to:
  /// **'{count} / 2 permissions granted'**
  String hubPermissionsGrantedProgress(int count);

  /// No description provided for @hubPermUsageDesc.
  ///
  /// In en, this message translates to:
  /// **'Required to detect which app is in the foreground.\nThis is how the blocker knows when a blocked app opens.'**
  String get hubPermUsageDesc;

  /// No description provided for @hubPermNotifDesc.
  ///
  /// In en, this message translates to:
  /// **'Required to keep the blocker running in the background.\nShows a small \"Focus Mode Active\" notification.'**
  String get hubPermNotifDesc;

  /// No description provided for @hubPleaseGrantAll.
  ///
  /// In en, this message translates to:
  /// **'Please grant all permissions to continue'**
  String get hubPleaseGrantAll;

  /// No description provided for @hubContinueCreateRule.
  ///
  /// In en, this message translates to:
  /// **'Continue to Create Rule'**
  String get hubContinueCreateRule;

  /// No description provided for @hubGrantAllToContinue.
  ///
  /// In en, this message translates to:
  /// **'Grant All Permissions to Continue'**
  String get hubGrantAllToContinue;

  /// No description provided for @hubPermGrantedBadge.
  ///
  /// In en, this message translates to:
  /// **'GRANTED'**
  String get hubPermGrantedBadge;

  /// No description provided for @hubPermGrantBadge.
  ///
  /// In en, this message translates to:
  /// **'GRANT'**
  String get hubPermGrantBadge;

  /// No description provided for @commonSecondsShort.
  ///
  /// In en, this message translates to:
  /// **'{count}s'**
  String commonSecondsShort(int count);

  /// No description provided for @ambientSoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Ambient Sound'**
  String get ambientSoundTitle;

  /// No description provided for @ambientSoundsSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Ambient Sounds'**
  String get ambientSoundsSheetTitle;

  /// No description provided for @ambientSoundsSheetSub.
  ///
  /// In en, this message translates to:
  /// **'Play soothing background sounds'**
  String get ambientSoundsSheetSub;

  /// No description provided for @ambientStopSound.
  ///
  /// In en, this message translates to:
  /// **'Stop Sound'**
  String get ambientStopSound;

  /// No description provided for @prayerFajr.
  ///
  /// In en, this message translates to:
  /// **'Fajr'**
  String get prayerFajr;

  /// No description provided for @prayerSunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get prayerSunrise;

  /// No description provided for @prayerDhuhr.
  ///
  /// In en, this message translates to:
  /// **'Dhuhr'**
  String get prayerDhuhr;

  /// No description provided for @prayerAsr.
  ///
  /// In en, this message translates to:
  /// **'Asr'**
  String get prayerAsr;

  /// No description provided for @prayerMaghrib.
  ///
  /// In en, this message translates to:
  /// **'Maghrib'**
  String get prayerMaghrib;

  /// No description provided for @prayerIsha.
  ///
  /// In en, this message translates to:
  /// **'Isha'**
  String get prayerIsha;

  /// No description provided for @prayerGeneric.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get prayerGeneric;

  /// No description provided for @prayerAbbrevFajr.
  ///
  /// In en, this message translates to:
  /// **'FAJ'**
  String get prayerAbbrevFajr;

  /// No description provided for @prayerAbbrevDhuhr.
  ///
  /// In en, this message translates to:
  /// **'DHU'**
  String get prayerAbbrevDhuhr;

  /// No description provided for @prayerAbbrevAsr.
  ///
  /// In en, this message translates to:
  /// **'ASR'**
  String get prayerAbbrevAsr;

  /// No description provided for @prayerAbbrevMaghrib.
  ///
  /// In en, this message translates to:
  /// **'MAG'**
  String get prayerAbbrevMaghrib;

  /// No description provided for @prayerAbbrevIsha.
  ///
  /// In en, this message translates to:
  /// **'ISH'**
  String get prayerAbbrevIsha;

  /// No description provided for @prayerNafilTahajjud.
  ///
  /// In en, this message translates to:
  /// **'Tahajjud'**
  String get prayerNafilTahajjud;

  /// No description provided for @prayerNafilIshraq.
  ///
  /// In en, this message translates to:
  /// **'Ishraq'**
  String get prayerNafilIshraq;

  /// No description provided for @prayerNafilChasht.
  ///
  /// In en, this message translates to:
  /// **'Chasht'**
  String get prayerNafilChasht;

  /// No description provided for @prayerNafilChashtDuha.
  ///
  /// In en, this message translates to:
  /// **'Chasht (Duha)'**
  String get prayerNafilChashtDuha;

  /// No description provided for @prayerNafilAwwabin.
  ///
  /// In en, this message translates to:
  /// **'Awwabin'**
  String get prayerNafilAwwabin;

  /// No description provided for @fastingSuhoor.
  ///
  /// In en, this message translates to:
  /// **'Suhoor'**
  String get fastingSuhoor;

  /// No description provided for @fastingIftar.
  ///
  /// In en, this message translates to:
  /// **'Iftar'**
  String get fastingIftar;

  /// No description provided for @fastingSuhoorUpper.
  ///
  /// In en, this message translates to:
  /// **'SUHOOR'**
  String get fastingSuhoorUpper;

  /// No description provided for @fastingIftarUpper.
  ///
  /// In en, this message translates to:
  /// **'IFTAR'**
  String get fastingIftarUpper;

  /// No description provided for @calcMethod1.
  ///
  /// In en, this message translates to:
  /// **'University of Islamic Sciences, Karachi'**
  String get calcMethod1;

  /// No description provided for @calcMethod2.
  ///
  /// In en, this message translates to:
  /// **'Islamic Society of North America (ISNA)'**
  String get calcMethod2;

  /// No description provided for @calcMethod3.
  ///
  /// In en, this message translates to:
  /// **'Muslim World League (MWL)'**
  String get calcMethod3;

  /// No description provided for @calcMethod4.
  ///
  /// In en, this message translates to:
  /// **'Umm Al-Qura University, Makkah'**
  String get calcMethod4;

  /// No description provided for @calcMethod5.
  ///
  /// In en, this message translates to:
  /// **'Egyptian General Authority of Survey'**
  String get calcMethod5;

  /// No description provided for @calcMethod7.
  ///
  /// In en, this message translates to:
  /// **'Institute of Geophysics, Tehran'**
  String get calcMethod7;

  /// No description provided for @calcMethod8.
  ///
  /// In en, this message translates to:
  /// **'Gulf Region'**
  String get calcMethod8;

  /// No description provided for @calcMethod9.
  ///
  /// In en, this message translates to:
  /// **'Kuwait'**
  String get calcMethod9;

  /// No description provided for @calcMethod10.
  ///
  /// In en, this message translates to:
  /// **'Qatar'**
  String get calcMethod10;

  /// No description provided for @calcMethod11.
  ///
  /// In en, this message translates to:
  /// **'Majlis Ugama Islam Singapura'**
  String get calcMethod11;

  /// No description provided for @calcMethod12.
  ///
  /// In en, this message translates to:
  /// **'UOIF (France)'**
  String get calcMethod12;

  /// No description provided for @calcMethod13.
  ///
  /// In en, this message translates to:
  /// **'Diyanet İşleri Başkanlığı (Turkey)'**
  String get calcMethod13;

  /// No description provided for @calcMethod14.
  ///
  /// In en, this message translates to:
  /// **'Spiritual Administration of Muslims of Russia'**
  String get calcMethod14;

  /// No description provided for @calcMethod15.
  ///
  /// In en, this message translates to:
  /// **'Moonsighting Committee Worldwide'**
  String get calcMethod15;

  /// No description provided for @asrSchoolShafii.
  ///
  /// In en, this message translates to:
  /// **'Shafi\'i'**
  String get asrSchoolShafii;

  /// No description provided for @asrSchoolStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get asrSchoolStandard;

  /// No description provided for @asrSchoolHanafi.
  ///
  /// In en, this message translates to:
  /// **'Hanafi'**
  String get asrSchoolHanafi;

  /// No description provided for @asrSchoolIndoPak.
  ///
  /// In en, this message translates to:
  /// **'Indo-Pak'**
  String get asrSchoolIndoPak;

  /// No description provided for @locationGpsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services are disabled. Please enable GPS.'**
  String get locationGpsDisabled;

  /// No description provided for @locationPermDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied.'**
  String get locationPermDenied;

  /// No description provided for @locationPermPermanent.
  ///
  /// In en, this message translates to:
  /// **'Location permission permanently denied. Please enable in Settings.'**
  String get locationPermPermanent;

  /// No description provided for @locationLatLngFallback.
  ///
  /// In en, this message translates to:
  /// **'Lat: {lat}, Lng: {lng}'**
  String locationLatLngFallback(String lat, String lng);

  /// No description provided for @notifChannelPrayerReminderName.
  ///
  /// In en, this message translates to:
  /// **'Prayer Reminders'**
  String get notifChannelPrayerReminderName;

  /// No description provided for @notifChannelPrayerReminderDesc.
  ///
  /// In en, this message translates to:
  /// **'Banner with system sound — Notify mode'**
  String get notifChannelPrayerReminderDesc;

  /// No description provided for @notifChannelPrayerAdhanName.
  ///
  /// In en, this message translates to:
  /// **'Prayer Adhan'**
  String get notifChannelPrayerAdhanName;

  /// No description provided for @notifChannelPrayerAdhanDesc.
  ///
  /// In en, this message translates to:
  /// **'Notification with Adhan sound — Adhan mode'**
  String get notifChannelPrayerAdhanDesc;

  /// No description provided for @notifChannelPrayerPreviewName.
  ///
  /// In en, this message translates to:
  /// **'Prayer Alarm Preview'**
  String get notifChannelPrayerPreviewName;

  /// No description provided for @notifChannelPrayerPreviewDesc.
  ///
  /// In en, this message translates to:
  /// **'Example alarm notifications'**
  String get notifChannelPrayerPreviewDesc;

  /// No description provided for @notifPrayerTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'🕌 {prayer} TIME'**
  String notifPrayerTimeTitle(String prayer);

  /// No description provided for @notifTapToDismiss.
  ///
  /// In en, this message translates to:
  /// **'Tap to dismiss'**
  String get notifTapToDismiss;

  /// No description provided for @notifPrayerPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'🕌 {prayer} — Example Preview'**
  String notifPrayerPreviewTitle(String prayer);

  /// No description provided for @notifPrayerMsgFajr.
  ///
  /// In en, this message translates to:
  /// **'Rise before the sun — the most beloved prayer to Allah ☀️'**
  String get notifPrayerMsgFajr;

  /// No description provided for @notifPrayerMsgDhuhr.
  ///
  /// In en, this message translates to:
  /// **'Pause your day, reconnect with your Lord 🫶'**
  String get notifPrayerMsgDhuhr;

  /// No description provided for @notifPrayerMsgAsr.
  ///
  /// In en, this message translates to:
  /// **'Don\'t let this prayer slip away — the angels are witnessing 🌤️'**
  String get notifPrayerMsgAsr;

  /// No description provided for @notifPrayerMsgMaghrib.
  ///
  /// In en, this message translates to:
  /// **'The sun has set — rush to meet your Lord 🌅'**
  String get notifPrayerMsgMaghrib;

  /// No description provided for @notifPrayerMsgIsha.
  ///
  /// In en, this message translates to:
  /// **'Close your day with peace and forgiveness 🌙'**
  String get notifPrayerMsgIsha;

  /// No description provided for @notifPrayerMsgGeneric.
  ///
  /// In en, this message translates to:
  /// **'It\'s time for {prayer} prayer'**
  String notifPrayerMsgGeneric(String prayer);

  /// No description provided for @salahWakeTitle.
  ///
  /// In en, this message translates to:
  /// **'Salah Wake'**
  String get salahWakeTitle;

  /// No description provided for @salahWakeSetLocation.
  ///
  /// In en, this message translates to:
  /// **'Set your location to see Salah times'**
  String get salahWakeSetLocation;

  /// No description provided for @salahWakeCardSub.
  ///
  /// In en, this message translates to:
  /// **'Tap to configure prayer alarms'**
  String get salahWakeCardSub;

  /// No description provided for @salahStartingIn.
  ///
  /// In en, this message translates to:
  /// **'starting in '**
  String get salahStartingIn;

  /// No description provided for @salahInPrefix.
  ///
  /// In en, this message translates to:
  /// **'in {duration}'**
  String salahInPrefix(String duration);

  /// No description provided for @salahDurationHrsMins.
  ///
  /// In en, this message translates to:
  /// **'{hours} hrs, {minutes} mins'**
  String salahDurationHrsMins(int hours, int minutes);

  /// No description provided for @salahDurationMinsSecs.
  ///
  /// In en, this message translates to:
  /// **'{minutes} mins, {seconds} secs'**
  String salahDurationMinsSecs(int minutes, int seconds);

  /// No description provided for @salahDurationSecs.
  ///
  /// In en, this message translates to:
  /// **'{seconds} secs'**
  String salahDurationSecs(int seconds);

  /// No description provided for @salahModeOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get salahModeOff;

  /// No description provided for @salahModeNotify.
  ///
  /// In en, this message translates to:
  /// **'Notify'**
  String get salahModeNotify;

  /// No description provided for @salahModeAdhan.
  ///
  /// In en, this message translates to:
  /// **'Adhan'**
  String get salahModeAdhan;

  /// No description provided for @salahModeOffDescLong.
  ///
  /// In en, this message translates to:
  /// **'No alarm or notification'**
  String get salahModeOffDescLong;

  /// No description provided for @salahModeNotifyDescLong.
  ///
  /// In en, this message translates to:
  /// **'Silent banner notification'**
  String get salahModeNotifyDescLong;

  /// No description provided for @salahModeAdhanDescLong.
  ///
  /// In en, this message translates to:
  /// **'Notification with Adhan audio'**
  String get salahModeAdhanDescLong;

  /// No description provided for @salahModeOffDescSunrise.
  ///
  /// In en, this message translates to:
  /// **'No notification'**
  String get salahModeOffDescSunrise;

  /// No description provided for @salahModeOffDescShort.
  ///
  /// In en, this message translates to:
  /// **'No alarm'**
  String get salahModeOffDescShort;

  /// No description provided for @salahModeNotifyDescShort.
  ///
  /// In en, this message translates to:
  /// **'Silent notification'**
  String get salahModeNotifyDescShort;

  /// No description provided for @salahModeAdhanDescShort.
  ///
  /// In en, this message translates to:
  /// **'Notification with Adhan'**
  String get salahModeAdhanDescShort;

  /// No description provided for @salahAlarmModeSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Alarm Mode'**
  String get salahAlarmModeSheetTitle;

  /// No description provided for @salahTapToSelect.
  ///
  /// In en, this message translates to:
  /// **'Tap to select'**
  String get salahTapToSelect;

  /// No description provided for @salahPrayerAlarmTitle.
  ///
  /// In en, this message translates to:
  /// **'{prayer} Alarm'**
  String salahPrayerAlarmTitle(String prayer);

  /// No description provided for @salahNextBadge.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get salahNextBadge;

  /// No description provided for @salahAdjOnTime.
  ///
  /// In en, this message translates to:
  /// **'On time'**
  String get salahAdjOnTime;

  /// No description provided for @salahAdjEarly.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m early'**
  String salahAdjEarly(int minutes);

  /// No description provided for @salahAdjAfter.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m after'**
  String salahAdjAfter(int minutes);

  /// No description provided for @salahPermNeededTitle.
  ///
  /// In en, this message translates to:
  /// **'Permission Needed'**
  String get salahPermNeededTitle;

  /// No description provided for @salahPermNotifHelp.
  ///
  /// In en, this message translates to:
  /// **'Notification access is needed to alert you at prayer times.'**
  String get salahPermNotifHelp;

  /// No description provided for @salahPermNotifRequiredMsg.
  ///
  /// In en, this message translates to:
  /// **'Notification permission is required. Please enable it in Settings.'**
  String get salahPermNotifRequiredMsg;

  /// No description provided for @salahPermOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get salahPermOpenSettings;

  /// No description provided for @salahPermIveEnabled.
  ///
  /// In en, this message translates to:
  /// **'I\'ve enabled it'**
  String get salahPermIveEnabled;

  /// No description provided for @salahPermHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Alarm Permissions'**
  String get salahPermHeaderTitle;

  /// No description provided for @salahPermHeaderSub.
  ///
  /// In en, this message translates to:
  /// **'These ensure your prayer alarms fire reliably.'**
  String get salahPermHeaderSub;

  /// No description provided for @salahPermNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get salahPermNotificationsTitle;

  /// No description provided for @salahPermNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Show alerts at prayer times'**
  String get salahPermNotificationsDesc;

  /// No description provided for @salahPermExactAlarmsTitle.
  ///
  /// In en, this message translates to:
  /// **'Exact Alarms'**
  String get salahPermExactAlarmsTitle;

  /// No description provided for @salahPermExactAlarmsDesc.
  ///
  /// In en, this message translates to:
  /// **'Fire at the precise prayer time'**
  String get salahPermExactAlarmsDesc;

  /// No description provided for @salahPermContinueProgress.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE  ({granted}/2 granted)'**
  String salahPermContinueProgress(int granted);

  /// No description provided for @salahPermGrantBtn.
  ///
  /// In en, this message translates to:
  /// **'GRANT PERMISSIONS'**
  String get salahPermGrantBtn;

  /// No description provided for @salahPermSkipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get salahPermSkipForNow;

  /// No description provided for @salahPermBadgeDone.
  ///
  /// In en, this message translates to:
  /// **'DONE'**
  String get salahPermBadgeDone;

  /// No description provided for @salahPermBadgeRequired.
  ///
  /// In en, this message translates to:
  /// **'REQUIRED'**
  String get salahPermBadgeRequired;

  /// No description provided for @salahPermBadgeOptional.
  ///
  /// In en, this message translates to:
  /// **'OPTIONAL'**
  String get salahPermBadgeOptional;

  /// No description provided for @salahOnboardingWhereTitle.
  ///
  /// In en, this message translates to:
  /// **'Where do you pray?'**
  String get salahOnboardingWhereTitle;

  /// No description provided for @salahOnboardingWhereSub.
  ///
  /// In en, this message translates to:
  /// **'Choose your location for prayer times. On the next screen, choose which prayers should ring.'**
  String get salahOnboardingWhereSub;

  /// No description provided for @salahOnboardingUseLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get salahOnboardingUseLocation;

  /// No description provided for @salahOnboardingCityLabel.
  ///
  /// In en, this message translates to:
  /// **'City or town'**
  String get salahOnboardingCityLabel;

  /// No description provided for @salahOnboardingCityHint.
  ///
  /// In en, this message translates to:
  /// **'Search without location access'**
  String get salahOnboardingCityHint;

  /// No description provided for @salahOnboardingSearchCitiesTip.
  ///
  /// In en, this message translates to:
  /// **'Search cities'**
  String get salahOnboardingSearchCitiesTip;

  /// No description provided for @salahOnboardingEnter2Chars.
  ///
  /// In en, this message translates to:
  /// **'Enter at least two letters of your city or town.'**
  String get salahOnboardingEnter2Chars;

  /// No description provided for @salahOnboardingNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches. Try a nearby town or check your connection.'**
  String get salahOnboardingNoMatches;

  /// No description provided for @salahOnboardingLocError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t get your location. Search for your city instead.'**
  String get salahOnboardingLocError;

  /// No description provided for @salahOnboardingSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save your location. Please try again.'**
  String get salahOnboardingSaveError;

  /// No description provided for @salahOnboardingCalcTitle.
  ///
  /// In en, this message translates to:
  /// **'Calculation settings'**
  String get salahOnboardingCalcTitle;

  /// No description provided for @salahOnboardingCalcSub.
  ///
  /// In en, this message translates to:
  /// **'Match your local mosque'**
  String get salahOnboardingCalcSub;

  /// No description provided for @salahOnboardingCalcMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Calculation method'**
  String get salahOnboardingCalcMethodLabel;

  /// No description provided for @salahOnboardingAsrLabel.
  ///
  /// In en, this message translates to:
  /// **'Asr calculation'**
  String get salahOnboardingAsrLabel;

  /// No description provided for @salahOnboardingSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get salahOnboardingSaving;

  /// No description provided for @salahOnboardingChooseAlerts.
  ///
  /// In en, this message translates to:
  /// **'Choose prayer alerts'**
  String get salahOnboardingChooseAlerts;

  /// No description provided for @salahSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer times & alarms'**
  String get salahSettingsSubtitle;

  /// No description provided for @salahSettingsSetLocation.
  ///
  /// In en, this message translates to:
  /// **'Set location'**
  String get salahSettingsSetLocation;

  /// No description provided for @salahSettingsChipLocation.
  ///
  /// In en, this message translates to:
  /// **'LOCATION'**
  String get salahSettingsChipLocation;

  /// No description provided for @salahSettingsChipMethod.
  ///
  /// In en, this message translates to:
  /// **'METHOD'**
  String get salahSettingsChipMethod;

  /// No description provided for @salahSettingsChipMadhab.
  ///
  /// In en, this message translates to:
  /// **'MADHAB'**
  String get salahSettingsChipMadhab;

  /// No description provided for @salahSettingsTimesUnavailableRetry.
  ///
  /// In en, this message translates to:
  /// **'Times unavailable · Retry'**
  String get salahSettingsTimesUnavailableRetry;

  /// No description provided for @salahSettingsModeNeedsPerms.
  ///
  /// In en, this message translates to:
  /// **'\"{mode}\" needs permissions'**
  String salahSettingsModeNeedsPerms(String mode);

  /// No description provided for @salahSettingsAlarmRequires.
  ///
  /// In en, this message translates to:
  /// **'This alarm type requires:'**
  String get salahSettingsAlarmRequires;

  /// No description provided for @salahSettingsLoadingTimes.
  ///
  /// In en, this message translates to:
  /// **'Loading prayer times…'**
  String get salahSettingsLoadingTimes;

  /// No description provided for @salahSettingsTimesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Prayer times unavailable'**
  String get salahSettingsTimesUnavailable;

  /// No description provided for @salahSettingsCheckConnRetry.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and tap to retry'**
  String get salahSettingsCheckConnRetry;

  /// No description provided for @salahSettingsSetYourLocation.
  ///
  /// In en, this message translates to:
  /// **'Set your location'**
  String get salahSettingsSetYourLocation;

  /// No description provided for @salahSettingsAutoDetectOrSearch.
  ///
  /// In en, this message translates to:
  /// **'Auto-detect or search a city to load prayer times'**
  String get salahSettingsAutoDetectOrSearch;

  /// No description provided for @salahSettingsNoUpcomingToday.
  ///
  /// In en, this message translates to:
  /// **'No upcoming time today'**
  String get salahSettingsNoUpcomingToday;

  /// No description provided for @salahSettingsViewTomorrow.
  ///
  /// In en, this message translates to:
  /// **'View tomorrow for the next prayer times'**
  String get salahSettingsViewTomorrow;

  /// No description provided for @salahSettingsNextPrayerUpper.
  ///
  /// In en, this message translates to:
  /// **'NEXT PRAYER'**
  String get salahSettingsNextPrayerUpper;

  /// No description provided for @salahSettingsInWord.
  ///
  /// In en, this message translates to:
  /// **'in'**
  String get salahSettingsInWord;

  /// No description provided for @salahSettingsDetectingLocation.
  ///
  /// In en, this message translates to:
  /// **'Detecting your location…'**
  String get salahSettingsDetectingLocation;

  /// No description provided for @salahSettingsAutoDetected.
  ///
  /// In en, this message translates to:
  /// **'Auto-detected: {city}'**
  String salahSettingsAutoDetected(String city);

  /// No description provided for @salahSettingsSearchCityHint.
  ///
  /// In en, this message translates to:
  /// **'Search city...'**
  String get salahSettingsSearchCityHint;

  /// No description provided for @salahSettingsAutoDetectTooltip.
  ///
  /// In en, this message translates to:
  /// **'Auto-detect location'**
  String get salahSettingsAutoDetectTooltip;

  /// No description provided for @salahSettingsCalcMethodUpper.
  ///
  /// In en, this message translates to:
  /// **'CALCULATION METHOD'**
  String get salahSettingsCalcMethodUpper;

  /// No description provided for @salahSettingsAsrSchoolTitle.
  ///
  /// In en, this message translates to:
  /// **'Asr Calculation School'**
  String get salahSettingsAsrSchoolTitle;

  /// No description provided for @salahSettingsDefaultMethod.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get salahSettingsDefaultMethod;

  /// No description provided for @salahSettingsLocPermPermanent.
  ///
  /// In en, this message translates to:
  /// **'Location permission is permanently denied. Enable it in Settings.'**
  String get salahSettingsLocPermPermanent;

  /// No description provided for @salahSettingsOpenSettingsAction.
  ///
  /// In en, this message translates to:
  /// **'OPEN SETTINGS'**
  String get salahSettingsOpenSettingsAction;

  /// No description provided for @salahSettingsCouldNotDetectLoc.
  ///
  /// In en, this message translates to:
  /// **'Could not detect location.'**
  String get salahSettingsCouldNotDetectLoc;

  /// No description provided for @salahSettingsAlarmTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'{label} alarm turned off'**
  String salahSettingsAlarmTurnedOff(String label);

  /// No description provided for @salahSettingsTimeUnavailableErr.
  ///
  /// In en, this message translates to:
  /// **'{label} time is unavailable'**
  String salahSettingsTimeUnavailableErr(String label);

  /// No description provided for @salahSettingsAlarmSetFor.
  ///
  /// In en, this message translates to:
  /// **'{label} alarm set for {time}'**
  String salahSettingsAlarmSetFor(String label, String time);

  /// No description provided for @salahSettingsCouldNotSetAlarm.
  ///
  /// In en, this message translates to:
  /// **'Could not set alarm: {error}'**
  String salahSettingsCouldNotSetAlarm(String error);

  /// No description provided for @salahSettingsSectionDisplay.
  ///
  /// In en, this message translates to:
  /// **'DISPLAY'**
  String get salahSettingsSectionDisplay;

  /// No description provided for @salahSettingsHomeWidget.
  ///
  /// In en, this message translates to:
  /// **'Home Screen Widget'**
  String get salahSettingsHomeWidget;

  /// No description provided for @salahSettingsHomeWidgetSub.
  ///
  /// In en, this message translates to:
  /// **'Display next prayer card on home'**
  String get salahSettingsHomeWidgetSub;

  /// No description provided for @salahSettingsWidgetStyle.
  ///
  /// In en, this message translates to:
  /// **'Widget Style'**
  String get salahSettingsWidgetStyle;

  /// No description provided for @salahSettingsWidgetStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get salahSettingsWidgetStandard;

  /// No description provided for @prayerPeriodMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get prayerPeriodMorning;

  /// No description provided for @prayerPeriodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get prayerPeriodAfternoon;

  /// No description provided for @prayerPeriodEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get prayerPeriodEvening;

  /// No description provided for @prayerPeriodNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get prayerPeriodNight;

  /// No description provided for @ramadanDayBadge.
  ///
  /// In en, this message translates to:
  /// **'RAMADAN · DAY {day}'**
  String ramadanDayBadge(int day);

  /// No description provided for @fastingSetLocInSettings.
  ///
  /// In en, this message translates to:
  /// **'Set location in Settings'**
  String get fastingSetLocInSettings;

  /// No description provided for @fastingTapToRetry.
  ///
  /// In en, this message translates to:
  /// **'Tap to retry'**
  String get fastingTapToRetry;

  /// No description provided for @salahTrackerHeader.
  ///
  /// In en, this message translates to:
  /// **'SALAH TRACKER'**
  String get salahTrackerHeader;

  /// No description provided for @salahTrackerAllDone.
  ///
  /// In en, this message translates to:
  /// **'All prayers completed! ✨'**
  String get salahTrackerAllDone;

  /// No description provided for @salahTrackerRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 prayer remaining} other{{count} prayers remaining}}'**
  String salahTrackerRemaining(int count);

  /// No description provided for @salahTrackerNafilCount.
  ///
  /// In en, this message translates to:
  /// **'NAFIL · {count}/4'**
  String salahTrackerNafilCount(int count);

  /// No description provided for @salahTrackerNafilUpper.
  ///
  /// In en, this message translates to:
  /// **'NAFIL PRAYERS'**
  String get salahTrackerNafilUpper;

  /// No description provided for @celebrationBadge.
  ///
  /// In en, this message translates to:
  /// **'MASHAALLAH · 5 / 5'**
  String get celebrationBadge;

  /// No description provided for @celebrationTitle.
  ///
  /// In en, this message translates to:
  /// **'All 5 Salah Complete'**
  String get celebrationTitle;

  /// No description provided for @celebrationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'May Allah accept it from us and from you'**
  String get celebrationSubtitle;

  /// No description provided for @celebrationTapContinue.
  ///
  /// In en, this message translates to:
  /// **'Tap anywhere to continue'**
  String get celebrationTapContinue;

  /// No description provided for @prayerWeeklyActivity.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY ACTIVITY'**
  String get prayerWeeklyActivity;

  /// No description provided for @prayerAnalyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer Analytics'**
  String get prayerAnalyticsTitle;

  /// No description provided for @prayerAnalyticsPaywallSub.
  ///
  /// In en, this message translates to:
  /// **'Track your spiritual journey with detailed\ninsights and progress metrics'**
  String get prayerAnalyticsPaywallSub;

  /// No description provided for @prayerAnalyticsUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get prayerAnalyticsUpgrade;

  /// No description provided for @prayerAnalyticsHeaderSub.
  ///
  /// In en, this message translates to:
  /// **'Your spiritual journey'**
  String get prayerAnalyticsHeaderSub;

  /// No description provided for @prayerAnalyticsTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get prayerAnalyticsTabOverview;

  /// No description provided for @prayerAnalyticsTabQadha.
  ///
  /// In en, this message translates to:
  /// **'Qadha'**
  String get prayerAnalyticsTabQadha;

  /// No description provided for @prayerAnalyticsTabCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get prayerAnalyticsTabCalendar;

  /// No description provided for @prayerAnalyticsTabAchievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get prayerAnalyticsTabAchievements;

  /// No description provided for @prayerAnalyticsRecentPrayers.
  ///
  /// In en, this message translates to:
  /// **'RECENT PRAYERS'**
  String get prayerAnalyticsRecentPrayers;

  /// No description provided for @prayerAnalyticsTotalPrayers.
  ///
  /// In en, this message translates to:
  /// **'TOTAL PRAYERS'**
  String get prayerAnalyticsTotalPrayers;

  /// No description provided for @prayerAnalyticsTodayUpper.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get prayerAnalyticsTodayUpper;

  /// No description provided for @prayerAnalyticsThisMonth.
  ///
  /// In en, this message translates to:
  /// **'THIS MONTH'**
  String get prayerAnalyticsThisMonth;

  /// No description provided for @prayerAnalyticsTotalNafil.
  ///
  /// In en, this message translates to:
  /// **'TOTAL NAFIL'**
  String get prayerAnalyticsTotalNafil;

  /// No description provided for @prayerAnalyticsDayStreakUpper.
  ///
  /// In en, this message translates to:
  /// **'DAY STREAK'**
  String get prayerAnalyticsDayStreakUpper;

  /// No description provided for @prayerAnalyticsSaveStreakHint.
  ///
  /// In en, this message translates to:
  /// **'Complete 3 prayers to save streak'**
  String get prayerAnalyticsSaveStreakHint;

  /// No description provided for @prayerAnalyticsDailyGoalDone.
  ///
  /// In en, this message translates to:
  /// **'DAILY GOAL COMPLETED'**
  String get prayerAnalyticsDailyGoalDone;

  /// No description provided for @prayerAnalyticsDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'DAILY GOAL'**
  String get prayerAnalyticsDailyGoal;

  /// No description provided for @prayerAnalyticsRemainingToday.
  ///
  /// In en, this message translates to:
  /// **'{count} remaining today'**
  String prayerAnalyticsRemainingToday(int count);

  /// No description provided for @prayerAnalyticsPerfectBadge.
  ///
  /// In en, this message translates to:
  /// **'✓ PERFECT'**
  String get prayerAnalyticsPerfectBadge;

  /// No description provided for @prayerAnalyticsTotalBadge.
  ///
  /// In en, this message translates to:
  /// **'{count} total'**
  String prayerAnalyticsTotalBadge(int count);

  /// No description provided for @prayerNafilGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Nafl Prayers Guide'**
  String get prayerNafilGuideTitle;

  /// No description provided for @prayerNafilTahajjudTime.
  ///
  /// In en, this message translates to:
  /// **'Late night (last third of the night)'**
  String get prayerNafilTahajjudTime;

  /// No description provided for @prayerNafilTahajjudDesc.
  ///
  /// In en, this message translates to:
  /// **'The most virtuous prayer after the obligatory prayers. It illuminates the heart and brings one closer to Allah.'**
  String get prayerNafilTahajjudDesc;

  /// No description provided for @prayerNafilIshraqTime.
  ///
  /// In en, this message translates to:
  /// **'15-20 mins after sunrise'**
  String get prayerNafilIshraqTime;

  /// No description provided for @prayerNafilIshraqDesc.
  ///
  /// In en, this message translates to:
  /// **'Offering 2-4 rakats brings the reward of a complete Hajj and Umrah (Tirmidhi).'**
  String get prayerNafilIshraqDesc;

  /// No description provided for @prayerNafilChashtTime.
  ///
  /// In en, this message translates to:
  /// **'Mid-morning to before Dhuhr'**
  String get prayerNafilChashtTime;

  /// No description provided for @prayerNafilChashtDesc.
  ///
  /// In en, this message translates to:
  /// **'Charity for every joint in the body. Known as the prayer of the oft-returning (Awwabin) to Allah.'**
  String get prayerNafilChashtDesc;

  /// No description provided for @prayerNafilAwwabinTime.
  ///
  /// In en, this message translates to:
  /// **'Between Maghrib and Isha'**
  String get prayerNafilAwwabinTime;

  /// No description provided for @prayerNafilAwwabinDesc.
  ///
  /// In en, this message translates to:
  /// **'6 or more rakats for forgiveness of sins. \"Whoever prays 6 rakats after Maghrib... it equals 12 years of worship.\"'**
  String get prayerNafilAwwabinDesc;

  /// No description provided for @prayerCalendarNamazSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Namaz • {year}'**
  String prayerCalendarNamazSubtitle(int year);

  /// No description provided for @prayerAchievementsUnlockedOf.
  ///
  /// In en, this message translates to:
  /// **'{unlocked} of {total}'**
  String prayerAchievementsUnlockedOf(int unlocked, int total);

  /// No description provided for @prayerAchievementsUnlockedLabel.
  ///
  /// In en, this message translates to:
  /// **'Achievements unlocked'**
  String get prayerAchievementsUnlockedLabel;

  /// No description provided for @prayerMilestonesUpper.
  ///
  /// In en, this message translates to:
  /// **'MILESTONES'**
  String get prayerMilestonesUpper;

  /// No description provided for @prayerAchievementUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Unlocked'**
  String get prayerAchievementUnlocked;

  /// No description provided for @prayerAchievementLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get prayerAchievementLocked;

  /// No description provided for @prayerAchievementTierBronze.
  ///
  /// In en, this message translates to:
  /// **'Bronze'**
  String get prayerAchievementTierBronze;

  /// No description provided for @prayerAchievementTierSilver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get prayerAchievementTierSilver;

  /// No description provided for @prayerAchievementTierGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get prayerAchievementTierGold;

  /// No description provided for @prayerAchievementTierPlatinum.
  ///
  /// In en, this message translates to:
  /// **'Platinum'**
  String get prayerAchievementTierPlatinum;

  /// No description provided for @prayerAchFirstOrd.
  ///
  /// In en, this message translates to:
  /// **'1st'**
  String get prayerAchFirstOrd;

  /// No description provided for @prayerAchSubPrayer.
  ///
  /// In en, this message translates to:
  /// **'PRAYER'**
  String get prayerAchSubPrayer;

  /// No description provided for @prayerAchDescFirstPrayer.
  ///
  /// In en, this message translates to:
  /// **'Complete your first prayer'**
  String get prayerAchDescFirstPrayer;

  /// No description provided for @prayerAchSubPerfectDay.
  ///
  /// In en, this message translates to:
  /// **'PERFECT DAY'**
  String get prayerAchSubPerfectDay;

  /// No description provided for @prayerAchDescFirstPerfect.
  ///
  /// In en, this message translates to:
  /// **'Complete all 5 prayers in a day'**
  String get prayerAchDescFirstPerfect;

  /// No description provided for @prayerAchSubDayStreak.
  ///
  /// In en, this message translates to:
  /// **'DAY STREAK'**
  String get prayerAchSubDayStreak;

  /// No description provided for @prayerAchDescStreak7.
  ///
  /// In en, this message translates to:
  /// **'Maintain a 7-day streak'**
  String get prayerAchDescStreak7;

  /// No description provided for @prayerAchSubPrayers.
  ///
  /// In en, this message translates to:
  /// **'PRAYERS'**
  String get prayerAchSubPrayers;

  /// No description provided for @prayerAchDesc100Prayers.
  ///
  /// In en, this message translates to:
  /// **'Complete 100 prayers'**
  String get prayerAchDesc100Prayers;

  /// No description provided for @prayerAchDescStreak30.
  ///
  /// In en, this message translates to:
  /// **'Maintain a 30-day streak'**
  String get prayerAchDescStreak30;

  /// No description provided for @prayerAchSubPerfectDays.
  ///
  /// In en, this message translates to:
  /// **'PERFECT DAYS'**
  String get prayerAchSubPerfectDays;

  /// No description provided for @prayerAchDesc10Perfect.
  ///
  /// In en, this message translates to:
  /// **'Achieve 10 perfect days'**
  String get prayerAchDesc10Perfect;

  /// No description provided for @prayerAchSubFajr.
  ///
  /// In en, this message translates to:
  /// **'FAJR'**
  String get prayerAchSubFajr;

  /// No description provided for @prayerAchDesc30Fajr.
  ///
  /// In en, this message translates to:
  /// **'Pray Fajr 30 times'**
  String get prayerAchDesc30Fajr;

  /// No description provided for @prayerAchDesc500Prayers.
  ///
  /// In en, this message translates to:
  /// **'Complete 500 prayers'**
  String get prayerAchDesc500Prayers;

  /// No description provided for @prayerAchDescStreak100.
  ///
  /// In en, this message translates to:
  /// **'Maintain a 100-day streak'**
  String get prayerAchDescStreak100;

  /// No description provided for @qadhaTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Qadha Tracker'**
  String get qadhaTrackerTitle;

  /// No description provided for @qadhaIntroDesc.
  ///
  /// In en, this message translates to:
  /// **'Track and make up your missed prayers.\nStart with an estimate or enter manually.'**
  String get qadhaIntroDesc;

  /// No description provided for @qadhaEstimateBtn.
  ///
  /// In en, this message translates to:
  /// **'Estimate My Qadha'**
  String get qadhaEstimateBtn;

  /// No description provided for @qadhaEnterManuallyBtn.
  ///
  /// In en, this message translates to:
  /// **'Enter Manually'**
  String get qadhaEnterManuallyBtn;

  /// No description provided for @qadhaIntentionQuote.
  ///
  /// In en, this message translates to:
  /// **'Your intention to make up prayers\nis itself a beautiful act of worship'**
  String get qadhaIntentionQuote;

  /// No description provided for @qadhaCompleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Complete!'**
  String get qadhaCompleteLabel;

  /// No description provided for @qadhaStatPrayed.
  ///
  /// In en, this message translates to:
  /// **'Prayed'**
  String get qadhaStatPrayed;

  /// No description provided for @qadhaStatRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get qadhaStatRemaining;

  /// No description provided for @qadhaStatTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get qadhaStatTotal;

  /// No description provided for @qadhaPlusFullDay.
  ///
  /// In en, this message translates to:
  /// **'+1 Full Day (all 5 prayers)'**
  String get qadhaPlusFullDay;

  /// No description provided for @qadhaBreakdownUpper.
  ///
  /// In en, this message translates to:
  /// **'PRAYER BREAKDOWN'**
  String get qadhaBreakdownUpper;

  /// No description provided for @qadhaAutoAddedNotice.
  ///
  /// In en, this message translates to:
  /// **'Missed prayers from your main Salah Tracker are tracked and added here automatically.'**
  String get qadhaAutoAddedNotice;

  /// No description provided for @qadhaCountRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count} remaining'**
  String qadhaCountRemaining(int count);

  /// No description provided for @qadhaIPrayedBtn.
  ///
  /// In en, this message translates to:
  /// **'I Prayed'**
  String get qadhaIPrayedBtn;

  /// No description provided for @qadhaReestimateBtn.
  ///
  /// In en, this message translates to:
  /// **'Re-estimate'**
  String get qadhaReestimateBtn;

  /// No description provided for @qadhaEncouragementNote.
  ///
  /// In en, this message translates to:
  /// **'Every prayer made up is a step closer to Allah'**
  String get qadhaEncouragementNote;

  /// No description provided for @qadhaManualTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Missed Prayers'**
  String get qadhaManualTitle;

  /// No description provided for @qadhaManualSub.
  ///
  /// In en, this message translates to:
  /// **'Enter your best estimate per prayer type'**
  String get qadhaManualSub;

  /// No description provided for @qadhaLockStartBtn.
  ///
  /// In en, this message translates to:
  /// **'Lock & Start Tracking'**
  String get qadhaLockStartBtn;

  /// No description provided for @qadhaResetDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Qadha Tracker?'**
  String get qadhaResetDialogTitle;

  /// No description provided for @qadhaResetDialogBody.
  ///
  /// In en, this message translates to:
  /// **'This will clear all your Qadha data.\nYou\'ll need to set up again.'**
  String get qadhaResetDialogBody;

  /// No description provided for @interruptPauseReflect.
  ///
  /// In en, this message translates to:
  /// **'Pause & Reflect'**
  String get interruptPauseReflect;

  /// No description provided for @interruptOpeningApp.
  ///
  /// In en, this message translates to:
  /// **'Opening {appName}'**
  String interruptOpeningApp(String appName);

  /// No description provided for @interruptGentleMsg.
  ///
  /// In en, this message translates to:
  /// **'Take a moment to reflect before you scroll.'**
  String get interruptGentleMsg;

  /// No description provided for @interruptModerateMsg.
  ///
  /// In en, this message translates to:
  /// **'This is your {count}th time today.\nLet\'s do some dhikr first.'**
  String interruptModerateMsg(int count);

  /// No description provided for @interruptFirmMsg.
  ///
  /// In en, this message translates to:
  /// **'You\'ve been here {count} times today.\nYour time is precious.'**
  String interruptFirmMsg(int count);

  /// No description provided for @interruptStrongMsg.
  ///
  /// In en, this message translates to:
  /// **'{count} interrupts today.\nConsider if this aligns with your goals.'**
  String interruptStrongMsg(int count);

  /// No description provided for @interruptTimeBalance.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Time Balance'**
  String get interruptTimeBalance;

  /// No description provided for @interruptIslamicLabel.
  ///
  /// In en, this message translates to:
  /// **'Islamic'**
  String get interruptIslamicLabel;

  /// No description provided for @interruptSocialLabel.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get interruptSocialLabel;

  /// No description provided for @interruptAheadOnDeen.
  ///
  /// In en, this message translates to:
  /// **'+{minutes}m ahead on deen'**
  String interruptAheadOnDeen(int minutes);

  /// No description provided for @interruptBehindOnDeen.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m behind on deen'**
  String interruptBehindOnDeen(int minutes);

  /// No description provided for @interruptDhikrToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Dhikr to Unlock'**
  String get interruptDhikrToUnlock;

  /// No description provided for @interruptTapSubhanAllah.
  ///
  /// In en, this message translates to:
  /// **'Tap to count SubhanAllah'**
  String get interruptTapSubhanAllah;

  /// No description provided for @interruptTapLabel.
  ///
  /// In en, this message translates to:
  /// **'TAP'**
  String get interruptTapLabel;

  /// No description provided for @interruptMashaAllahProceed.
  ///
  /// In en, this message translates to:
  /// **'MashaAllah! You may proceed.'**
  String get interruptMashaAllahProceed;

  /// No description provided for @interruptBreathingTitle.
  ///
  /// In en, this message translates to:
  /// **'Breathing Exercise'**
  String get interruptBreathingTitle;

  /// No description provided for @interruptBreatheIn.
  ///
  /// In en, this message translates to:
  /// **'Breathe In'**
  String get interruptBreatheIn;

  /// No description provided for @interruptBreatheOut.
  ///
  /// In en, this message translates to:
  /// **'Breathe Out'**
  String get interruptBreatheOut;

  /// No description provided for @interruptCycleProgress.
  ///
  /// In en, this message translates to:
  /// **'Cycle {current} of {total}'**
  String interruptCycleProgress(int current, int total);

  /// No description provided for @interruptCompleteCheck.
  ///
  /// In en, this message translates to:
  /// **'Complete ✓'**
  String get interruptCompleteCheck;

  /// No description provided for @interruptStartBreathing.
  ///
  /// In en, this message translates to:
  /// **'Start Breathing'**
  String get interruptStartBreathing;

  /// No description provided for @interruptContinueToApp.
  ///
  /// In en, this message translates to:
  /// **'Continue to {appName}'**
  String interruptContinueToApp(String appName);

  /// No description provided for @interruptCompleteDhikrFirst.
  ///
  /// In en, this message translates to:
  /// **'Complete dhikr to proceed'**
  String get interruptCompleteDhikrFirst;

  /// No description provided for @interruptMashaAllahExclaim.
  ///
  /// In en, this message translates to:
  /// **'MashaAllah!'**
  String get interruptMashaAllahExclaim;

  /// No description provided for @interruptCompletedDhikrCount.
  ///
  /// In en, this message translates to:
  /// **'You completed {count} dhikr'**
  String interruptCompletedDhikrCount(int count);

  /// No description provided for @interruptEarnedMindfully.
  ///
  /// In en, this message translates to:
  /// **'You earned your access mindfully.'**
  String get interruptEarnedMindfully;

  /// No description provided for @dhikrSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'DHIKR'**
  String get dhikrSectionTitle;

  /// No description provided for @dhikrSetTarget.
  ///
  /// In en, this message translates to:
  /// **'Set Target'**
  String get dhikrSetTarget;

  /// No description provided for @dhikrHowManyPerRound.
  ///
  /// In en, this message translates to:
  /// **'How many times per round?'**
  String get dhikrHowManyPerRound;

  /// No description provided for @dhikrTapToCount.
  ///
  /// In en, this message translates to:
  /// **'Tap to count'**
  String get dhikrTapToCount;

  /// No description provided for @dhikrAnalyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Dhikr Analytics'**
  String get dhikrAnalyticsTitle;

  /// No description provided for @dhikrAnalyticsSub.
  ///
  /// In en, this message translates to:
  /// **'{total} total · {streak} day streak'**
  String dhikrAnalyticsSub(String total, int streak);

  /// No description provided for @calTaskToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get calTaskToday;

  /// No description provided for @calTaskAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get calTaskAdd;

  /// No description provided for @calTaskEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Task'**
  String get calTaskEdit;

  /// No description provided for @calTaskDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete Task'**
  String get calTaskDelete;

  /// No description provided for @calTaskSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get calTaskSave;

  /// No description provided for @calTaskCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get calTaskCancel;

  /// No description provided for @weeklyBarakahTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly Barakah Report'**
  String get weeklyBarakahTitle;

  /// No description provided for @weeklyBarakahShare.
  ///
  /// In en, this message translates to:
  /// **'Share Your Progress'**
  String get weeklyBarakahShare;

  /// No description provided for @yearDotsSwipeToExit.
  ///
  /// In en, this message translates to:
  /// **'Swipe down to exit'**
  String get yearDotsSwipeToExit;

  /// No description provided for @yearDotsDay.
  ///
  /// In en, this message translates to:
  /// **'Day {n}'**
  String yearDotsDay(int n);

  /// No description provided for @yearDotsToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get yearDotsToday;

  /// No description provided for @yearDotsColor.
  ///
  /// In en, this message translates to:
  /// **'COLOR'**
  String get yearDotsColor;

  /// No description provided for @donationUpiTitle.
  ///
  /// In en, this message translates to:
  /// **'Give by UPI'**
  String get donationUpiTitle;

  /// No description provided for @donationUpiInstructions.
  ///
  /// In en, this message translates to:
  /// **'Use this ID in your preferred UPI app to support Abu Bakar.'**
  String get donationUpiInstructions;

  /// No description provided for @donationUpiCopied.
  ///
  /// In en, this message translates to:
  /// **'UPI ID copied'**
  String get donationUpiCopied;

  /// No description provided for @donationCopyUpi.
  ///
  /// In en, this message translates to:
  /// **'Copy UPI ID'**
  String get donationCopyUpi;

  /// No description provided for @donationKofiError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open Ko-fi. Please try again.'**
  String get donationKofiError;

  /// No description provided for @donationSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support Sukoon'**
  String get donationSupportTitle;

  /// No description provided for @donationHeading.
  ///
  /// In en, this message translates to:
  /// **'Help me keep Sukoon growing'**
  String get donationHeading;

  /// No description provided for @donationDeveloperMessage.
  ///
  /// In en, this message translates to:
  /// **'I built Sukoon to bring the Quran, prayer tools and a quieter home screen into one place. If it’s helped you, a gift of any size helps me fix bugs and keep the app up to date.'**
  String get donationDeveloperMessage;

  /// No description provided for @donationDeveloperSignature.
  ///
  /// In en, this message translates to:
  /// **'— Abu Bakar, developer of Sukoon'**
  String get donationDeveloperSignature;

  /// No description provided for @donationGiveUpi.
  ///
  /// In en, this message translates to:
  /// **'Give with UPI'**
  String get donationGiveUpi;

  /// No description provided for @donationGiveKofi.
  ///
  /// In en, this message translates to:
  /// **'Support on Ko-fi'**
  String get donationGiveKofi;

  /// No description provided for @donationVoluntaryNotice.
  ///
  /// In en, this message translates to:
  /// **'Choose your own amount. Gifts are voluntary and non-refundable.'**
  String get donationVoluntaryNotice;

  /// No description provided for @donationReadFullVerse.
  ///
  /// In en, this message translates to:
  /// **'Read full verse on Quran.com'**
  String get donationReadFullVerse;

  /// No description provided for @donationVerseTitle.
  ///
  /// In en, this message translates to:
  /// **'Al-Baqarah 2:195'**
  String get donationVerseTitle;

  /// No description provided for @donationVerseBrowserError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open Quran.com. Check your connection.'**
  String get donationVerseBrowserError;

  /// No description provided for @donationOpenVerseBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open verse in browser'**
  String get donationOpenVerseBrowser;

  /// No description provided for @usagePermissionNeeded.
  ///
  /// In en, this message translates to:
  /// **'Permission Needed'**
  String get usagePermissionNeeded;

  /// No description provided for @usagePermissionExplanation.
  ///
  /// In en, this message translates to:
  /// **'App Timer (Precision Mode) needs \"Usage Access\" to detect which app is open and enforce your time limits.\n\nTap \"Grant Access\" → find Sukoon → turn it on.'**
  String get usagePermissionExplanation;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Available'**
  String get updateAvailableTitle;

  /// No description provided for @updateAvailableBody.
  ///
  /// In en, this message translates to:
  /// **'A new version of Sukoon Launcher is available.'**
  String get updateAvailableBody;

  /// No description provided for @updateBackgroundBody.
  ///
  /// In en, this message translates to:
  /// **'The update will download in the background while you continue using the app.'**
  String get updateBackgroundBody;

  /// No description provided for @updateAction.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateAction;

  /// No description provided for @updateReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Ready'**
  String get updateReadyTitle;

  /// No description provided for @updateDownloadedBody.
  ///
  /// In en, this message translates to:
  /// **'Update downloaded successfully.'**
  String get updateDownloadedBody;

  /// No description provided for @updateRestartBody.
  ///
  /// In en, this message translates to:
  /// **'Restart the app to apply the update.'**
  String get updateRestartBody;

  /// No description provided for @updateRestartAction.
  ///
  /// In en, this message translates to:
  /// **'Restart Now'**
  String get updateRestartAction;

  /// No description provided for @permissionsDetail1.
  ///
  /// In en, this message translates to:
  /// **'GPS · Prayer Times'**
  String get permissionsDetail1;

  /// No description provided for @permissionsDetail2.
  ///
  /// In en, this message translates to:
  /// **'Alerts · Prayer Reminders'**
  String get permissionsDetail2;

  /// No description provided for @permissionsDetail3.
  ///
  /// In en, this message translates to:
  /// **'Precise scheduling'**
  String get permissionsDetail3;

  /// No description provided for @permissionsDetail4.
  ///
  /// In en, this message translates to:
  /// **'Overlay · Zen / App Blocker'**
  String get permissionsDetail4;

  /// No description provided for @permissionsDetail5.
  ///
  /// In en, this message translates to:
  /// **'App Timer · App Stats'**
  String get permissionsDetail5;

  /// No description provided for @permissionsDetail6.
  ///
  /// In en, this message translates to:
  /// **'Silence during Zen Mode'**
  String get permissionsDetail6;

  /// No description provided for @permissionsDetail7.
  ///
  /// In en, this message translates to:
  /// **'Background service reliability'**
  String get permissionsDetail7;

  /// No description provided for @permissionsDetail8.
  ///
  /// In en, this message translates to:
  /// **'Custom Adhan ringtone'**
  String get permissionsDetail8;

  /// No description provided for @eventNew.
  ///
  /// In en, this message translates to:
  /// **'New Event'**
  String get eventNew;

  /// No description provided for @eventTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Event title'**
  String get eventTitleHint;

  /// No description provided for @eventDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get eventDescriptionHint;

  /// No description provided for @eventDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get eventDate;

  /// No description provided for @eventAllDay.
  ///
  /// In en, this message translates to:
  /// **'All day'**
  String get eventAllDay;

  /// No description provided for @eventAddTime.
  ///
  /// In en, this message translates to:
  /// **'Add specific time'**
  String get eventAddTime;

  /// No description provided for @eventStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get eventStart;

  /// No description provided for @eventEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get eventEnd;

  /// No description provided for @eventOptional.
  ///
  /// In en, this message translates to:
  /// **'(optional)'**
  String get eventOptional;

  /// No description provided for @eventColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get eventColor;

  /// No description provided for @eventCreate.
  ///
  /// In en, this message translates to:
  /// **'Create Event'**
  String get eventCreate;

  /// No description provided for @dhikrAnalyticsLabel.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get dhikrAnalyticsLabel;

  /// No description provided for @dhikrDayStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No streak yet} =1{🔥 1 day streak} other{🔥 {count} day streak}}'**
  String dhikrDayStreak(int count);

  /// No description provided for @calendarAddDayTask.
  ///
  /// In en, this message translates to:
  /// **'Add a task for this day'**
  String get calendarAddDayTask;

  /// No description provided for @calendarFridaySunnahs.
  ///
  /// In en, this message translates to:
  /// **'Friday Sunnahs'**
  String get calendarFridaySunnahs;

  /// No description provided for @calendarTask.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get calendarTask;

  /// No description provided for @calendarTaskHint.
  ///
  /// In en, this message translates to:
  /// **'E.g., Read Quran, Call parents...'**
  String get calendarTaskHint;

  /// No description provided for @bismillahTransliteration.
  ///
  /// In en, this message translates to:
  /// **'Bismillah'**
  String get bismillahTransliteration;

  /// No description provided for @bismillahMeaning.
  ///
  /// In en, this message translates to:
  /// **'In the name of Allah'**
  String get bismillahMeaning;

  /// No description provided for @dashboardDeenMode.
  ///
  /// In en, this message translates to:
  /// **'Deen Mode'**
  String get dashboardDeenMode;

  /// No description provided for @dashboardDeenDndAccess.
  ///
  /// In en, this message translates to:
  /// **'Do Not Disturb Access'**
  String get dashboardDeenDndAccess;

  /// No description provided for @dashboardDeenDndExplanation.
  ///
  /// In en, this message translates to:
  /// **'Deen Mode needs Do Not Disturb access to silence all notifications.\n\nPlease find \"Sukoon\" and enable it.'**
  String get dashboardDeenDndExplanation;

  /// No description provided for @dashboardGrantPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant Permission'**
  String get dashboardGrantPermission;

  /// No description provided for @dashboardDeenAlreadyLeaving.
  ///
  /// In en, this message translates to:
  /// **'Already leaving?'**
  String get dashboardDeenAlreadyLeaving;

  /// No description provided for @dashboardDeenStay.
  ///
  /// In en, this message translates to:
  /// **'Stay in Deen Mode'**
  String get dashboardDeenStay;

  /// No description provided for @dashboardKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep Going'**
  String get dashboardKeepGoing;

  /// No description provided for @dashboardBeautifulSession.
  ///
  /// In en, this message translates to:
  /// **'Beautiful session!'**
  String get dashboardBeautifulSession;

  /// No description provided for @dashboardStayMore.
  ///
  /// In en, this message translates to:
  /// **'Stay a bit more'**
  String get dashboardStayMore;

  /// No description provided for @dashboardDeenFocus.
  ///
  /// In en, this message translates to:
  /// **'Distraction-free · Pure focus'**
  String get dashboardDeenFocus;

  /// No description provided for @dashboardVerseMoment.
  ///
  /// In en, this message translates to:
  /// **'Verse of the Moment'**
  String get dashboardVerseMoment;

  /// No description provided for @dashboardTafseer.
  ///
  /// In en, this message translates to:
  /// **'Tafseer'**
  String get dashboardTafseer;

  /// No description provided for @dashboardDhikrCounter.
  ///
  /// In en, this message translates to:
  /// **'Dhikr Counter'**
  String get dashboardDhikrCounter;

  /// No description provided for @dashboardTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get dashboardTarget;

  /// No description provided for @dashboardIslamicHub.
  ///
  /// In en, this message translates to:
  /// **'Islamic Hub'**
  String get dashboardIslamicHub;

  /// No description provided for @dashboardPhoneCall.
  ///
  /// In en, this message translates to:
  /// **'Phone Call'**
  String get dashboardPhoneCall;

  /// No description provided for @dashboardCallsAvailable.
  ///
  /// In en, this message translates to:
  /// **'Make or receive calls — always accessible'**
  String get dashboardCallsAvailable;

  /// No description provided for @dashboardDial.
  ///
  /// In en, this message translates to:
  /// **'Dial'**
  String get dashboardDial;

  /// No description provided for @dashboardLeaveDeen.
  ///
  /// In en, this message translates to:
  /// **'Leave Deen Mode'**
  String get dashboardLeaveDeen;

  /// No description provided for @dashboardRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get dashboardRead;

  /// No description provided for @dashboardDhikrAnalyticsIntro.
  ///
  /// In en, this message translates to:
  /// **'Track your dhikr journey with detailed\ninsights and achievements'**
  String get dashboardDhikrAnalyticsIntro;

  /// No description provided for @dashboardRememberAllah.
  ///
  /// In en, this message translates to:
  /// **'Remember Allah always'**
  String get dashboardRememberAllah;

  /// No description provided for @dashboardWeeklyActivity.
  ///
  /// In en, this message translates to:
  /// **'Weekly Activity'**
  String get dashboardWeeklyActivity;

  /// No description provided for @dashboardDhikrBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Dhikr Breakdown'**
  String get dashboardDhikrBreakdown;

  /// No description provided for @dashboardNextMilestone.
  ///
  /// In en, this message translates to:
  /// **'Next Milestone'**
  String get dashboardNextMilestone;

  /// No description provided for @dashboardTotalDhikrUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL DHIKR'**
  String get dashboardTotalDhikrUpper;

  /// No description provided for @dashboardGoalsMet.
  ///
  /// In en, this message translates to:
  /// **'GOALS MET'**
  String get dashboardGoalsMet;

  /// No description provided for @dashboardDhikrSaveStreak.
  ///
  /// In en, this message translates to:
  /// **'Count dhikr today to save your streak'**
  String get dashboardDhikrSaveStreak;

  /// No description provided for @dashboardWeeklyEstimate.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY EST'**
  String get dashboardWeeklyEstimate;

  /// No description provided for @dashboardDailyAverage.
  ///
  /// In en, this message translates to:
  /// **'DAILY AVG'**
  String get dashboardDailyAverage;

  /// No description provided for @dashboardAllMilestones.
  ///
  /// In en, this message translates to:
  /// **'ALL MILESTONES COMPLETED'**
  String get dashboardAllMilestones;

  /// No description provided for @dashboardNextMilestoneUpper.
  ///
  /// In en, this message translates to:
  /// **'NEXT MILESTONE'**
  String get dashboardNextMilestoneUpper;

  /// No description provided for @dashboardYearStats.
  ///
  /// In en, this message translates to:
  /// **'Year Stats'**
  String get dashboardYearStats;

  /// No description provided for @dashboardActiveDays.
  ///
  /// In en, this message translates to:
  /// **'Active Days'**
  String get dashboardActiveDays;

  /// No description provided for @dashboardYearTotal.
  ///
  /// In en, this message translates to:
  /// **'Year Total'**
  String get dashboardYearTotal;

  /// No description provided for @dashboardBestDay.
  ///
  /// In en, this message translates to:
  /// **'Best Day'**
  String get dashboardBestDay;

  /// No description provided for @dashboardDhikrYearHint.
  ///
  /// In en, this message translates to:
  /// **'Brighter dot = more dhikr that day. Count daily to fill your year.'**
  String get dashboardDhikrYearHint;

  /// No description provided for @dashboardNames99.
  ///
  /// In en, this message translates to:
  /// **'99 Names'**
  String get dashboardNames99;

  /// No description provided for @dashboardDuas.
  ///
  /// In en, this message translates to:
  /// **'Duas'**
  String get dashboardDuas;

  /// No description provided for @dashboardMorningAdhkar.
  ///
  /// In en, this message translates to:
  /// **'Morning Adhkar'**
  String get dashboardMorningAdhkar;

  /// No description provided for @dashboardEveningAdhkar.
  ///
  /// In en, this message translates to:
  /// **'Evening Adhkar'**
  String get dashboardEveningAdhkar;

  /// No description provided for @dashboardTapIncrement.
  ///
  /// In en, this message translates to:
  /// **'Tap +1'**
  String get dashboardTapIncrement;

  /// No description provided for @dashboardAsmaHusna.
  ///
  /// In en, this message translates to:
  /// **'Asma ul Husna'**
  String get dashboardAsmaHusna;

  /// No description provided for @dashboardPropheticDuas.
  ///
  /// In en, this message translates to:
  /// **'Prophetic Duas'**
  String get dashboardPropheticDuas;

  /// No description provided for @dashboardAuthenticSupplications.
  ///
  /// In en, this message translates to:
  /// **'Authentic supplications'**
  String get dashboardAuthenticSupplications;

  /// No description provided for @dashboardMilestone.
  ///
  /// In en, this message translates to:
  /// **'MILESTONE'**
  String get dashboardMilestone;

  /// No description provided for @dashboardFirstStep.
  ///
  /// In en, this message translates to:
  /// **'First Step'**
  String get dashboardFirstStep;

  /// No description provided for @dashboardFirstDhikr.
  ///
  /// In en, this message translates to:
  /// **'Complete your first dhikr'**
  String get dashboardFirstDhikr;

  /// No description provided for @dashboardCenturyClub.
  ///
  /// In en, this message translates to:
  /// **'Century Club'**
  String get dashboardCenturyClub;

  /// No description provided for @dashboardReach100.
  ///
  /// In en, this message translates to:
  /// **'Reach 100 total dhikr'**
  String get dashboardReach100;

  /// No description provided for @dashboardWeekWarrior.
  ///
  /// In en, this message translates to:
  /// **'Week Warrior'**
  String get dashboardWeekWarrior;

  /// No description provided for @dashboardGoalGetter.
  ///
  /// In en, this message translates to:
  /// **'Goal Getter'**
  String get dashboardGoalGetter;

  /// No description provided for @dashboardComplete10Targets.
  ///
  /// In en, this message translates to:
  /// **'Complete daily target 10 times'**
  String get dashboardComplete10Targets;

  /// No description provided for @dashboardDevoted.
  ///
  /// In en, this message translates to:
  /// **'Devoted'**
  String get dashboardDevoted;

  /// No description provided for @dashboardReach1000.
  ///
  /// In en, this message translates to:
  /// **'Reach 1,000 total dhikr'**
  String get dashboardReach1000;

  /// No description provided for @dashboardMonthMaster.
  ///
  /// In en, this message translates to:
  /// **'Month Master'**
  String get dashboardMonthMaster;

  /// No description provided for @dashboardRisingStar.
  ///
  /// In en, this message translates to:
  /// **'Rising Star'**
  String get dashboardRisingStar;

  /// No description provided for @dashboardReach10000.
  ///
  /// In en, this message translates to:
  /// **'Reach 10,000 total dhikr'**
  String get dashboardReach10000;

  /// No description provided for @dashboardDhikrMaster.
  ///
  /// In en, this message translates to:
  /// **'Dhikr Master'**
  String get dashboardDhikrMaster;

  /// No description provided for @dashboardReach100000.
  ///
  /// In en, this message translates to:
  /// **'Reach 100,000 total dhikr'**
  String get dashboardReach100000;

  /// No description provided for @dashboardFortyDuas.
  ///
  /// In en, this message translates to:
  /// **'40 Duas'**
  String get dashboardFortyDuas;

  /// No description provided for @dashboardEssentialSupplications.
  ///
  /// In en, this message translates to:
  /// **'Essential supplications'**
  String get dashboardEssentialSupplications;

  /// No description provided for @dashboardDuaCopied.
  ///
  /// In en, this message translates to:
  /// **'Dua copied'**
  String get dashboardDuaCopied;

  /// No description provided for @dashboardCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get dashboardCopy;

  /// No description provided for @dashboardTapRead.
  ///
  /// In en, this message translates to:
  /// **'tap to read'**
  String get dashboardTapRead;

  /// No description provided for @dashboardFortyHadiths.
  ///
  /// In en, this message translates to:
  /// **'40 Hadiths'**
  String get dashboardFortyHadiths;

  /// No description provided for @dashboardPropheticWisdom.
  ///
  /// In en, this message translates to:
  /// **'Prophetic wisdom'**
  String get dashboardPropheticWisdom;

  /// No description provided for @dashboardHadithCopied.
  ///
  /// In en, this message translates to:
  /// **'Hadith copied'**
  String get dashboardHadithCopied;

  /// No description provided for @dashboardShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get dashboardShare;

  /// No description provided for @dashboardTapTranslation.
  ///
  /// In en, this message translates to:
  /// **'tap to read translation'**
  String get dashboardTapTranslation;

  /// No description provided for @dashboardQadhaEstimation.
  ///
  /// In en, this message translates to:
  /// **'Qadha Estimation'**
  String get dashboardQadhaEstimation;

  /// No description provided for @dashboardAlwaysPrayed.
  ///
  /// In en, this message translates to:
  /// **'Always prayed'**
  String get dashboardAlwaysPrayed;

  /// No description provided for @dashboardLastYear.
  ///
  /// In en, this message translates to:
  /// **'Last 1 year'**
  String get dashboardLastYear;

  /// No description provided for @dashboardStartedRecently.
  ///
  /// In en, this message translates to:
  /// **'Started recently'**
  String get dashboardStartedRecently;

  /// No description provided for @dashboardLast3Years.
  ///
  /// In en, this message translates to:
  /// **'Last 2–3 years'**
  String get dashboardLast3Years;

  /// No description provided for @dashboardFewYearsAgo.
  ///
  /// In en, this message translates to:
  /// **'A few years ago'**
  String get dashboardFewYearsAgo;

  /// No description provided for @dashboardLast5Years.
  ///
  /// In en, this message translates to:
  /// **'Last 5 years'**
  String get dashboardLast5Years;

  /// No description provided for @dashboardHalfDecade.
  ///
  /// In en, this message translates to:
  /// **'Half a decade'**
  String get dashboardHalfDecade;

  /// No description provided for @dashboardMore5Years.
  ///
  /// In en, this message translates to:
  /// **'More than 5 years'**
  String get dashboardMore5Years;

  /// No description provided for @dashboardLongTime.
  ///
  /// In en, this message translates to:
  /// **'A long time'**
  String get dashboardLongTime;

  /// No description provided for @dashboardEnterExactYears.
  ///
  /// In en, this message translates to:
  /// **'Enter exact years'**
  String get dashboardEnterExactYears;

  /// No description provided for @dashboardQadhaWhen.
  ///
  /// In en, this message translates to:
  /// **'When did you start\npraying regularly?'**
  String get dashboardQadhaWhen;

  /// No description provided for @dashboardQadhaWhenHint.
  ///
  /// In en, this message translates to:
  /// **'Think about when you became consistent with 5 daily prayers.'**
  String get dashboardQadhaWhenHint;

  /// No description provided for @dashboardQadhaNone.
  ///
  /// In en, this message translates to:
  /// **'MashaAllah! No qadha needed.'**
  String get dashboardQadhaNone;

  /// No description provided for @dashboardYearsNotPraying.
  ///
  /// In en, this message translates to:
  /// **'Years not praying'**
  String get dashboardYearsNotPraying;

  /// No description provided for @dashboardRarely.
  ///
  /// In en, this message translates to:
  /// **'Rarely'**
  String get dashboardRarely;

  /// No description provided for @dashboardMissedFew.
  ///
  /// In en, this message translates to:
  /// **'Missed a few here and there'**
  String get dashboardMissedFew;

  /// No description provided for @dashboardSometimes.
  ///
  /// In en, this message translates to:
  /// **'Sometimes'**
  String get dashboardSometimes;

  /// No description provided for @dashboardMissedRegular.
  ///
  /// In en, this message translates to:
  /// **'Missed regularly but not daily'**
  String get dashboardMissedRegular;

  /// No description provided for @dashboardOften.
  ///
  /// In en, this message translates to:
  /// **'Often'**
  String get dashboardOften;

  /// No description provided for @dashboardMissedMost.
  ///
  /// In en, this message translates to:
  /// **'Missed most prayers'**
  String get dashboardMissedMost;

  /// No description provided for @dashboardAlmostAll.
  ///
  /// In en, this message translates to:
  /// **'Almost all'**
  String get dashboardAlmostAll;

  /// No description provided for @dashboardRarelyPrayed.
  ///
  /// In en, this message translates to:
  /// **'Rarely prayed during that time'**
  String get dashboardRarelyPrayed;

  /// No description provided for @dashboardQadhaFrequency.
  ///
  /// In en, this message translates to:
  /// **'Before that, how often\ndid you miss salah?'**
  String get dashboardQadhaFrequency;

  /// No description provided for @dashboardQadhaHonesty.
  ///
  /// In en, this message translates to:
  /// **'Be honest with yourself. There\'s no judgment here.'**
  String get dashboardQadhaHonesty;

  /// No description provided for @dashboardConservative.
  ///
  /// In en, this message translates to:
  /// **'Conservative'**
  String get dashboardConservative;

  /// No description provided for @dashboardLowerEstimate.
  ///
  /// In en, this message translates to:
  /// **'Lower estimate — start lighter'**
  String get dashboardLowerEstimate;

  /// No description provided for @dashboardBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get dashboardBalanced;

  /// No description provided for @dashboardMiddleEstimate.
  ///
  /// In en, this message translates to:
  /// **'Recommended — middle ground'**
  String get dashboardMiddleEstimate;

  /// No description provided for @dashboardStrict.
  ///
  /// In en, this message translates to:
  /// **'Strict'**
  String get dashboardStrict;

  /// No description provided for @dashboardHigherEstimate.
  ///
  /// In en, this message translates to:
  /// **'Higher estimate — be thorough'**
  String get dashboardHigherEstimate;

  /// No description provided for @dashboardQadhaChooseStyle.
  ///
  /// In en, this message translates to:
  /// **'Choose your\nestimation style'**
  String get dashboardQadhaChooseStyle;

  /// No description provided for @dashboardQadhaStyleHint.
  ///
  /// In en, this message translates to:
  /// **'This adjusts how many prayers are estimated. You can always change it later.'**
  String get dashboardQadhaStyleHint;

  /// No description provided for @dashboardRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get dashboardRecommended;

  /// No description provided for @dashboardPrayersLower.
  ///
  /// In en, this message translates to:
  /// **'prayers'**
  String get dashboardPrayersLower;

  /// No description provided for @dashboardEstimatedQadha.
  ///
  /// In en, this message translates to:
  /// **'Estimated Qadha'**
  String get dashboardEstimatedQadha;

  /// No description provided for @dashboardYears.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get dashboardYears;

  /// No description provided for @dashboardFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get dashboardFrequency;

  /// No description provided for @dashboardStyle.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get dashboardStyle;

  /// No description provided for @dashboardQadhaEstimateNotice.
  ///
  /// In en, this message translates to:
  /// **'This is only an estimate.\nYour sincere intention matters most.'**
  String get dashboardQadhaEstimateNotice;

  /// No description provided for @dashboardAcceptEstimate.
  ///
  /// In en, this message translates to:
  /// **'Accept Estimate'**
  String get dashboardAcceptEstimate;

  /// No description provided for @dashboardEditManually.
  ///
  /// In en, this message translates to:
  /// **'Edit Manually'**
  String get dashboardEditManually;

  /// No description provided for @dashboardSavedVerses.
  ///
  /// In en, this message translates to:
  /// **'Saved Verses'**
  String get dashboardSavedVerses;

  /// No description provided for @dashboardNoSavedVerses.
  ///
  /// In en, this message translates to:
  /// **'No saved verses yet'**
  String get dashboardNoSavedVerses;

  /// No description provided for @dashboardBookmarkHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark icon on\n\"Verse of the Moment\" to save'**
  String get dashboardBookmarkHint;

  /// No description provided for @dashboardWidgets.
  ///
  /// In en, this message translates to:
  /// **'Widgets'**
  String get dashboardWidgets;

  /// No description provided for @dashboardDeenSummary.
  ///
  /// In en, this message translates to:
  /// **'Quran · Dhikr · Calls only'**
  String get dashboardDeenSummary;

  /// No description provided for @dashboardSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get dashboardSaved;

  /// No description provided for @dashboardEditWidgets.
  ///
  /// In en, this message translates to:
  /// **'Edit Widgets'**
  String get dashboardEditWidgets;

  /// No description provided for @dashboardWidgetsHint.
  ///
  /// In en, this message translates to:
  /// **'Toggle widgets to show or hide them on your dashboard'**
  String get dashboardWidgetsHint;

  /// No description provided for @dashboardCharityLog.
  ///
  /// In en, this message translates to:
  /// **'CHARITY LOG'**
  String get dashboardCharityLog;

  /// No description provided for @dashboardTotalCharity.
  ///
  /// In en, this message translates to:
  /// **'Total Charity'**
  String get dashboardTotalCharity;

  /// No description provided for @dashboardEntries.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get dashboardEntries;

  /// No description provided for @dashboardCharityHint.
  ///
  /// In en, this message translates to:
  /// **'Tap + to record your sadaqah'**
  String get dashboardCharityHint;

  /// No description provided for @dashboardLogCharity.
  ///
  /// In en, this message translates to:
  /// **'Log Charity'**
  String get dashboardLogCharity;

  /// No description provided for @dashboardCharityDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'What did you give? (e.g. Masjid donation)'**
  String get dashboardCharityDescriptionHint;

  /// No description provided for @dashboardAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get dashboardAmount;

  /// No description provided for @dashboardCategoryUpper.
  ///
  /// In en, this message translates to:
  /// **'CATEGORY'**
  String get dashboardCategoryUpper;

  /// No description provided for @dashboardSupportSukoonCharity.
  ///
  /// In en, this message translates to:
  /// **'Support Sukoon — donate as sadaqah jariyah'**
  String get dashboardSupportSukoonCharity;

  /// No description provided for @dashboardSaveEntry.
  ///
  /// In en, this message translates to:
  /// **'Save Entry'**
  String get dashboardSaveEntry;

  /// No description provided for @dashboardAllCharityEntries.
  ///
  /// In en, this message translates to:
  /// **'All Charity Entries'**
  String get dashboardAllCharityEntries;

  /// No description provided for @dashboardDuaUpper.
  ///
  /// In en, this message translates to:
  /// **'DUA'**
  String get dashboardDuaUpper;

  /// No description provided for @dashboardArabicUpper.
  ///
  /// In en, this message translates to:
  /// **'ARABIC'**
  String get dashboardArabicUpper;

  /// No description provided for @dashboardTapSeeTranslation.
  ///
  /// In en, this message translates to:
  /// **'Tap to see translation'**
  String get dashboardTapSeeTranslation;

  /// No description provided for @dashboardTranslationUpper.
  ///
  /// In en, this message translates to:
  /// **'TRANSLATION'**
  String get dashboardTranslationUpper;

  /// No description provided for @dashboardTapSeeArabic.
  ///
  /// In en, this message translates to:
  /// **'Tap to see Arabic'**
  String get dashboardTapSeeArabic;

  /// No description provided for @dashboardFastingTimes.
  ///
  /// In en, this message translates to:
  /// **'FASTING TIMES'**
  String get dashboardFastingTimes;

  /// No description provided for @dashboardUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get dashboardUnavailable;

  /// No description provided for @dashboardFetchingTimes.
  ///
  /// In en, this message translates to:
  /// **'Fetching times…'**
  String get dashboardFetchingTimes;

  /// No description provided for @dashboardFastingDone.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get dashboardFastingDone;

  /// No description provided for @dashboardLoadingFasting.
  ///
  /// In en, this message translates to:
  /// **'Loading fasting times…'**
  String get dashboardLoadingFasting;

  /// No description provided for @dashboardQuickNote.
  ///
  /// In en, this message translates to:
  /// **'Quick Note'**
  String get dashboardQuickNote;

  /// No description provided for @dashboardWriteNote.
  ///
  /// In en, this message translates to:
  /// **'Write something...'**
  String get dashboardWriteNote;

  /// No description provided for @dashboardPreparingOffline.
  ///
  /// In en, this message translates to:
  /// **'Preparing offline content...'**
  String get dashboardPreparingOffline;

  /// No description provided for @dashboardOfflinePending.
  ///
  /// In en, this message translates to:
  /// **'Offline content pending'**
  String get dashboardOfflinePending;

  /// No description provided for @dashboardOfflineContent.
  ///
  /// In en, this message translates to:
  /// **'Offline Content'**
  String get dashboardOfflineContent;

  /// No description provided for @dashboardHadiths.
  ///
  /// In en, this message translates to:
  /// **'Hadiths'**
  String get dashboardHadiths;

  /// No description provided for @dashboardDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get dashboardDownloaded;

  /// No description provided for @dashboardPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get dashboardPending;

  /// No description provided for @dashboardPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing...'**
  String get dashboardPreparing;

  /// No description provided for @dashboardStartDownload.
  ///
  /// In en, this message translates to:
  /// **'Start Download'**
  String get dashboardStartDownload;

  /// No description provided for @dashboardRedownloadAll.
  ///
  /// In en, this message translates to:
  /// **'Re-download All'**
  String get dashboardRedownloadAll;

  /// No description provided for @dashboardJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get dashboardJustNow;

  /// No description provided for @dashboardAllSurahs.
  ///
  /// In en, this message translates to:
  /// **'All 114 surahs'**
  String get dashboardAllSurahs;

  /// No description provided for @dashboardNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded'**
  String get dashboardNotDownloaded;

  /// No description provided for @dashboardDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get dashboardDownload;

  /// No description provided for @dashboardThanksSukoon.
  ///
  /// In en, this message translates to:
  /// **'JazakAllah for using Sukoon'**
  String get dashboardThanksSukoon;

  /// No description provided for @dashboardRatingExplanation.
  ///
  /// In en, this message translates to:
  /// **'Your rating helps other Muslims discover this app. We read every review and improve based on your feedback.'**
  String get dashboardRatingExplanation;

  /// No description provided for @dashboardConstantlyImproving.
  ///
  /// In en, this message translates to:
  /// **'We\'re constantly improving'**
  String get dashboardConstantlyImproving;

  /// No description provided for @dashboardImproveQuranSeerah.
  ///
  /// In en, this message translates to:
  /// **'Richer Quran & Seerah experience'**
  String get dashboardImproveQuranSeerah;

  /// No description provided for @dashboardImproveFocus.
  ///
  /// In en, this message translates to:
  /// **'Smarter app timer & focus tools'**
  String get dashboardImproveFocus;

  /// No description provided for @dashboardImproveDhikrDua.
  ///
  /// In en, this message translates to:
  /// **'Dhikr, Dua & Islamic content growing'**
  String get dashboardImproveDhikrDua;

  /// No description provided for @dashboardImproveBugs.
  ///
  /// In en, this message translates to:
  /// **'Bugs fixed in every single update'**
  String get dashboardImproveBugs;

  /// No description provided for @dashboardImproveFeedback.
  ///
  /// In en, this message translates to:
  /// **'Your feedback directly shapes the app'**
  String get dashboardImproveFeedback;

  /// No description provided for @dashboardFeedbackFirst.
  ///
  /// In en, this message translates to:
  /// **'Facing an issue? Share feedback first — we fix things fast, insha\'Allah.'**
  String get dashboardFeedbackFirst;

  /// No description provided for @dashboardShareFeedback.
  ///
  /// In en, this message translates to:
  /// **'Share Feedback Instead'**
  String get dashboardShareFeedback;

  /// No description provided for @reviewFeedbackUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open the feedback link. Please try again later.'**
  String get reviewFeedbackUnavailable;

  /// No description provided for @dashboardMaybeLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get dashboardMaybeLater;

  /// No description provided for @dashboardUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get dashboardUpgrade;

  /// No description provided for @dashboardPremiumActive.
  ///
  /// In en, this message translates to:
  /// **'Premium Active'**
  String get dashboardPremiumActive;

  /// No description provided for @dashboardThanksSupport.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your support!'**
  String get dashboardThanksSupport;

  /// No description provided for @dashboardPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get dashboardPlan;

  /// No description provided for @dashboardLifetimeFree.
  ///
  /// In en, this message translates to:
  /// **'Lifetime — Free'**
  String get dashboardLifetimeFree;

  /// No description provided for @dashboardStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get dashboardStatus;

  /// No description provided for @dashboardAllUnlocked.
  ///
  /// In en, this message translates to:
  /// **'All features unlocked'**
  String get dashboardAllUnlocked;

  /// No description provided for @dashboardAllUnlockedCheck.
  ///
  /// In en, this message translates to:
  /// **'All features unlocked ✓'**
  String get dashboardAllUnlockedCheck;

  /// No description provided for @dashboardUnlockAll.
  ///
  /// In en, this message translates to:
  /// **'Unlock all features & themes'**
  String get dashboardUnlockAll;

  /// No description provided for @dashboardPremiumActiveCheck.
  ///
  /// In en, this message translates to:
  /// **'Premium Active ✓'**
  String get dashboardPremiumActiveCheck;

  /// No description provided for @dashboardAllUnlockedFree.
  ///
  /// In en, this message translates to:
  /// **'All features unlocked — Free forever'**
  String get dashboardAllUnlockedFree;

  /// No description provided for @dashboardPremiumFeature.
  ///
  /// In en, this message translates to:
  /// **'Premium Feature'**
  String get dashboardPremiumFeature;

  /// No description provided for @dashboardTapUnlock.
  ///
  /// In en, this message translates to:
  /// **'Tap to unlock'**
  String get dashboardTapUnlock;

  /// No description provided for @dashboardQadhaUpper.
  ///
  /// In en, this message translates to:
  /// **'QADHA NAMAZ'**
  String get dashboardQadhaUpper;

  /// No description provided for @dashboardQadhaEnterEstimate.
  ///
  /// In en, this message translates to:
  /// **'Enter your estimated missed prayers'**
  String get dashboardQadhaEnterEstimate;

  /// No description provided for @dashboardQadhaSetupHint.
  ///
  /// In en, this message translates to:
  /// **'Estimate how many prayers you missed since becoming baligh. Once locked, track your progress.'**
  String get dashboardQadhaSetupHint;

  /// No description provided for @dashboardQadhaAtLeastOne.
  ///
  /// In en, this message translates to:
  /// **'Enter at least one prayer count'**
  String get dashboardQadhaAtLeastOne;

  /// No description provided for @dashboardQadhaResetHint.
  ///
  /// In en, this message translates to:
  /// **'You can reset this later from settings if needed.'**
  String get dashboardQadhaResetHint;

  /// No description provided for @dashboardLock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get dashboardLock;

  /// No description provided for @dashboardQadhaAllComplete.
  ///
  /// In en, this message translates to:
  /// **'All qadha prayers completed! ✨'**
  String get dashboardQadhaAllComplete;

  /// No description provided for @dashboardQadhaClearWarning.
  ///
  /// In en, this message translates to:
  /// **'This will clear all your Qadha data. You\'ll need to set up again.'**
  String get dashboardQadhaClearWarning;

  /// No description provided for @dashboardRamadanMubarak.
  ///
  /// In en, this message translates to:
  /// **'Ramadan Mubarak'**
  String get dashboardRamadanMubarak;

  /// No description provided for @dashboardTaraweeh.
  ///
  /// In en, this message translates to:
  /// **'Taraweeh'**
  String get dashboardTaraweeh;

  /// No description provided for @dashboardPrayedCheck.
  ///
  /// In en, this message translates to:
  /// **'Prayed ✓'**
  String get dashboardPrayedCheck;

  /// No description provided for @dashboardTapMark.
  ///
  /// In en, this message translates to:
  /// **'Tap to mark'**
  String get dashboardTapMark;

  /// No description provided for @dashboardFasting.
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get dashboardFasting;

  /// No description provided for @dashboardKeptCheck.
  ///
  /// In en, this message translates to:
  /// **'Kept ✓'**
  String get dashboardKeptCheck;

  /// No description provided for @dashboardPossibleQadr.
  ///
  /// In en, this message translates to:
  /// **'Possible Laylatul Qadr!'**
  String get dashboardPossibleQadr;

  /// No description provided for @dashboardQadr.
  ///
  /// In en, this message translates to:
  /// **'Laylatul Qadr'**
  String get dashboardQadr;

  /// No description provided for @dashboardOpenDeen.
  ///
  /// In en, this message translates to:
  /// **'Open Deen Mode →'**
  String get dashboardOpenDeen;

  /// No description provided for @dashboardSeekOddNights.
  ///
  /// In en, this message translates to:
  /// **'Seek in odd nights'**
  String get dashboardSeekOddNights;

  /// No description provided for @dashboardFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get dashboardFast;

  /// No description provided for @dashboardGuardian.
  ///
  /// In en, this message translates to:
  /// **'Guardian'**
  String get dashboardGuardian;

  /// No description provided for @dashboardSeeker.
  ///
  /// In en, this message translates to:
  /// **'Seeker'**
  String get dashboardSeeker;

  /// No description provided for @dashboardMindful.
  ///
  /// In en, this message translates to:
  /// **'Mindful'**
  String get dashboardMindful;

  /// No description provided for @dashboardBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get dashboardBeginner;

  /// No description provided for @dashboardDhikr.
  ///
  /// In en, this message translates to:
  /// **'Dhikr'**
  String get dashboardDhikr;

  /// No description provided for @dashboardPrayers.
  ///
  /// In en, this message translates to:
  /// **'Prayers'**
  String get dashboardPrayers;

  /// No description provided for @dashboardIslamicTime.
  ///
  /// In en, this message translates to:
  /// **'Islamic Time'**
  String get dashboardIslamicTime;

  /// No description provided for @dashboardTimeSaved.
  ///
  /// In en, this message translates to:
  /// **'Time Saved'**
  String get dashboardTimeSaved;

  /// No description provided for @dashboardCalculatingBarakah.
  ///
  /// In en, this message translates to:
  /// **'Calculating your Barakah...'**
  String get dashboardCalculatingBarakah;

  /// No description provided for @dashboardWeeklyBarakah.
  ///
  /// In en, this message translates to:
  /// **'Weekly Barakah'**
  String get dashboardWeeklyBarakah;

  /// No description provided for @dashboardKeepItGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep it going!'**
  String get dashboardKeepItGoing;

  /// No description provided for @libraryNoVersesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No verses available'**
  String get libraryNoVersesAvailable;

  /// No description provided for @libraryCopyVerse.
  ///
  /// In en, this message translates to:
  /// **'Copy verse'**
  String get libraryCopyVerse;

  /// No description provided for @libraryTafseer.
  ///
  /// In en, this message translates to:
  /// **'Tafseer'**
  String get libraryTafseer;

  /// No description provided for @libraryJumpToVerse.
  ///
  /// In en, this message translates to:
  /// **'Jump to verse'**
  String get libraryJumpToVerse;

  /// No description provided for @libraryPlayRecitation.
  ///
  /// In en, this message translates to:
  /// **'Play Recitation'**
  String get libraryPlayRecitation;

  /// No description provided for @libraryAudioNotAvailableForThisSurah.
  ///
  /// In en, this message translates to:
  /// **'Audio not available for this surah'**
  String get libraryAudioNotAvailableForThisSurah;

  /// No description provided for @libraryFailedToLoadAudioRecitation.
  ///
  /// In en, this message translates to:
  /// **'Failed to load audio recitation'**
  String get libraryFailedToLoadAudioRecitation;

  /// No description provided for @libraryReadingGoal.
  ///
  /// In en, this message translates to:
  /// **'Reading goal: '**
  String get libraryReadingGoal;

  /// No description provided for @libraryClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get libraryClassic;

  /// No description provided for @libraryMushaf.
  ///
  /// In en, this message translates to:
  /// **'Mushaf'**
  String get libraryMushaf;

  /// No description provided for @libraryAppTheme.
  ///
  /// In en, this message translates to:
  /// **'App Theme'**
  String get libraryAppTheme;

  /// No description provided for @libraryMasterTheme.
  ///
  /// In en, this message translates to:
  /// **'Master Theme'**
  String get libraryMasterTheme;

  /// No description provided for @libraryPickTheVisualPersonality.
  ///
  /// In en, this message translates to:
  /// **'Pick the visual personality'**
  String get libraryPickTheVisualPersonality;

  /// No description provided for @libraryAppearanceMode.
  ///
  /// In en, this message translates to:
  /// **'Appearance Mode'**
  String get libraryAppearanceMode;

  /// No description provided for @libraryChooseHowLightDarkShouldApply.
  ///
  /// In en, this message translates to:
  /// **'Choose how light/dark should apply'**
  String get libraryChooseHowLightDarkShouldApply;

  /// No description provided for @libraryErrorLoadingQuran.
  ///
  /// In en, this message translates to:
  /// **'Error loading Quran'**
  String get libraryErrorLoadingQuran;

  /// No description provided for @libraryAllSurahs.
  ///
  /// In en, this message translates to:
  /// **'All Surahs'**
  String get libraryAllSurahs;

  /// No description provided for @libraryAlQuran.
  ///
  /// In en, this message translates to:
  /// **'Al-Quran'**
  String get libraryAlQuran;

  /// No description provided for @libraryReadHistory.
  ///
  /// In en, this message translates to:
  /// **'Read History'**
  String get libraryReadHistory;

  /// No description provided for @libraryFrequentlyRead.
  ///
  /// In en, this message translates to:
  /// **'Frequently Read'**
  String get libraryFrequentlyRead;

  /// No description provided for @libraryMeccan.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get libraryMeccan;

  /// No description provided for @libraryMedinan.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get libraryMedinan;

  /// No description provided for @libraryTryChapterNameAlKahfOrChapterVerse2188.
  ///
  /// In en, this message translates to:
  /// **'Try chapter name (Al-Kahf) or chapter:verse (2:188)'**
  String get libraryTryChapterNameAlKahfOrChapterVerse2188;

  /// No description provided for @librarySearchTheQuranByNameOrVerse.
  ///
  /// In en, this message translates to:
  /// **'Search the Quran by name or verse'**
  String get librarySearchTheQuranByNameOrVerse;

  /// No description provided for @libraryRecentSearches.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get libraryRecentSearches;

  /// No description provided for @libraryVerse.
  ///
  /// In en, this message translates to:
  /// **'Verse'**
  String get libraryVerse;

  /// No description provided for @libraryChapterName.
  ///
  /// In en, this message translates to:
  /// **'Chapter name'**
  String get libraryChapterName;

  /// No description provided for @libraryNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get libraryNoResults;

  /// No description provided for @libraryTRANSLATION.
  ///
  /// In en, this message translates to:
  /// **'TRANSLATION'**
  String get libraryTRANSLATION;

  /// No description provided for @libraryAUDIORECITATION.
  ///
  /// In en, this message translates to:
  /// **'AUDIO RECITATION'**
  String get libraryAUDIORECITATION;

  /// No description provided for @libraryREADING.
  ///
  /// In en, this message translates to:
  /// **'READING'**
  String get libraryREADING;

  /// No description provided for @libraryOFFLINEDOWNLOADS.
  ///
  /// In en, this message translates to:
  /// **'OFFLINE DOWNLOADS'**
  String get libraryOFFLINEDOWNLOADS;

  /// No description provided for @libraryShowTranslation.
  ///
  /// In en, this message translates to:
  /// **'Show Translation'**
  String get libraryShowTranslation;

  /// No description provided for @libraryDisplayVerseTranslationBelowArabic.
  ///
  /// In en, this message translates to:
  /// **'Display verse translation below Arabic'**
  String get libraryDisplayVerseTranslationBelowArabic;

  /// No description provided for @libraryQuranSettings.
  ///
  /// In en, this message translates to:
  /// **'Quran Settings'**
  String get libraryQuranSettings;

  /// No description provided for @libraryTranslationLanguage.
  ///
  /// In en, this message translates to:
  /// **'Translation Language'**
  String get libraryTranslationLanguage;

  /// No description provided for @librarySelectTheLanguageForQuranTranslation.
  ///
  /// In en, this message translates to:
  /// **'Select the language for Quran translation'**
  String get librarySelectTheLanguageForQuranTranslation;

  /// No description provided for @libraryNoLanguagesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No languages available'**
  String get libraryNoLanguagesAvailable;

  /// No description provided for @libraryRTL.
  ///
  /// In en, this message translates to:
  /// **'RTL'**
  String get libraryRTL;

  /// No description provided for @libraryCouldNotLoadLanguages.
  ///
  /// In en, this message translates to:
  /// **'Could not load languages'**
  String get libraryCouldNotLoadLanguages;

  /// No description provided for @libraryAudioReciter.
  ///
  /// In en, this message translates to:
  /// **'Audio Reciter'**
  String get libraryAudioReciter;

  /// No description provided for @libraryChooseYourPreferredQuranReciter.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred Quran reciter'**
  String get libraryChooseYourPreferredQuranReciter;

  /// No description provided for @libraryCouldNotLoadReciters.
  ///
  /// In en, this message translates to:
  /// **'Could not load reciters'**
  String get libraryCouldNotLoadReciters;

  /// No description provided for @libraryArabicFont.
  ///
  /// In en, this message translates to:
  /// **'Arabic Font'**
  String get libraryArabicFont;

  /// No description provided for @libraryChooseYourPreferredQuranArabicFont.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred Quran Arabic font'**
  String get libraryChooseYourPreferredQuranArabicFont;

  /// No description provided for @libraryTafseerEdition.
  ///
  /// In en, this message translates to:
  /// **'Tafseer Edition'**
  String get libraryTafseerEdition;

  /// No description provided for @libraryChooseYourPreferredTafseerCommentary.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred tafseer commentary'**
  String get libraryChooseYourPreferredTafseerCommentary;

  /// No description provided for @libraryCouldNotLoadEditions.
  ///
  /// In en, this message translates to:
  /// **'Could not load editions'**
  String get libraryCouldNotLoadEditions;

  /// No description provided for @librarySomeSurahsFailedTapToRetry.
  ///
  /// In en, this message translates to:
  /// **'Some surahs failed. Tap to retry.'**
  String get librarySomeSurahsFailedTapToRetry;

  /// No description provided for @libraryDownloadTranslationsToReadTheQuranOfflineInAnyLanguage.
  ///
  /// In en, this message translates to:
  /// **'Download translations to read the Quran offline in any language.'**
  String get libraryDownloadTranslationsToReadTheQuranOfflineInAnyLanguage;

  /// No description provided for @libraryThisWillRemoveTheOfflineTranslationYouCanReDownloadItLater.
  ///
  /// In en, this message translates to:
  /// **'This will remove the offline translation. You can re-download it later.'**
  String get libraryThisWillRemoveTheOfflineTranslationYouCanReDownloadItLater;

  /// No description provided for @libraryCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get libraryCopiedToClipboard;

  /// No description provided for @libraryTafseerNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Tafseer not available'**
  String get libraryTafseerNotAvailable;

  /// No description provided for @libraryTrySelectingADifferentEditionInSettings.
  ///
  /// In en, this message translates to:
  /// **'Try selecting a different edition in Settings'**
  String get libraryTrySelectingADifferentEditionInSettings;

  /// No description provided for @libraryCouldNotLoadTafseer.
  ///
  /// In en, this message translates to:
  /// **'Could not load tafseer'**
  String get libraryCouldNotLoadTafseer;

  /// No description provided for @libraryCheckYourInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection'**
  String get libraryCheckYourInternetConnection;

  /// No description provided for @libraryChooseTafseer.
  ///
  /// In en, this message translates to:
  /// **'Choose Tafseer'**
  String get libraryChooseTafseer;

  /// No description provided for @librarySearchSurahNameOr2188.
  ///
  /// In en, this message translates to:
  /// **'Search surah name or 2:188'**
  String get librarySearchSurahNameOr2188;

  /// No description provided for @libraryDuasAdhkar.
  ///
  /// In en, this message translates to:
  /// **'Duas & Adhkar'**
  String get libraryDuasAdhkar;

  /// No description provided for @librarySupplicationsFromQuranSunnah.
  ///
  /// In en, this message translates to:
  /// **'Supplications from Quran & Sunnah'**
  String get librarySupplicationsFromQuranSunnah;

  /// No description provided for @librarySelectACategory.
  ///
  /// In en, this message translates to:
  /// **'Select a category'**
  String get librarySelectACategory;

  /// No description provided for @librarySahih.
  ///
  /// In en, this message translates to:
  /// **'Sahih'**
  String get librarySahih;

  /// No description provided for @libraryCouldNotLoadChapters.
  ///
  /// In en, this message translates to:
  /// **'Could not load chapters'**
  String get libraryCouldNotLoadChapters;

  /// No description provided for @libraryLoadingChapters.
  ///
  /// In en, this message translates to:
  /// **'Loading chapters…'**
  String get libraryLoadingChapters;

  /// No description provided for @libraryFailedToLoadChapters.
  ///
  /// In en, this message translates to:
  /// **'Failed to load chapters'**
  String get libraryFailedToLoadChapters;

  /// No description provided for @libraryAllHadiths.
  ///
  /// In en, this message translates to:
  /// **'All Hadiths'**
  String get libraryAllHadiths;

  /// No description provided for @libraryCouldNotLoadHadiths.
  ///
  /// In en, this message translates to:
  /// **'Could not load hadiths'**
  String get libraryCouldNotLoadHadiths;

  /// No description provided for @libraryNoHadithsFound.
  ///
  /// In en, this message translates to:
  /// **'No hadiths found'**
  String get libraryNoHadithsFound;

  /// No description provided for @libraryCheckYourConnectionAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again'**
  String get libraryCheckYourConnectionAndTryAgain;

  /// No description provided for @libraryTryADifferentFilter.
  ///
  /// In en, this message translates to:
  /// **'Try a different filter'**
  String get libraryTryADifferentFilter;

  /// No description provided for @libraryRetryLoadingMore.
  ///
  /// In en, this message translates to:
  /// **'Retry loading more'**
  String get libraryRetryLoadingMore;

  /// No description provided for @libraryLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get libraryLoadMore;

  /// No description provided for @libraryLoadingHadiths.
  ///
  /// In en, this message translates to:
  /// **'Loading hadiths…'**
  String get libraryLoadingHadiths;

  /// No description provided for @libraryFailedToLoadHadiths.
  ///
  /// In en, this message translates to:
  /// **'Failed to load hadiths'**
  String get libraryFailedToLoadHadiths;

  /// No description provided for @libraryTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get libraryTryAgain;

  /// No description provided for @libraryTransliteration.
  ///
  /// In en, this message translates to:
  /// **'Transliteration'**
  String get libraryTransliteration;

  /// No description provided for @libraryTranslation.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get libraryTranslation;

  /// No description provided for @librarySource.
  ///
  /// In en, this message translates to:
  /// **'Source: '**
  String get librarySource;

  /// No description provided for @libraryBenefitReward.
  ///
  /// In en, this message translates to:
  /// **'Benefit & Reward'**
  String get libraryBenefitReward;

  /// No description provided for @librarySwipeForMore.
  ///
  /// In en, this message translates to:
  /// **'← swipe for more →'**
  String get librarySwipeForMore;

  /// No description provided for @libraryNoDuasFound.
  ///
  /// In en, this message translates to:
  /// **'No duas found'**
  String get libraryNoDuasFound;

  /// No description provided for @libraryTryAnotherCategory.
  ///
  /// In en, this message translates to:
  /// **'Try another category'**
  String get libraryTryAnotherCategory;

  /// No description provided for @librarySearchHadithOrDua.
  ///
  /// In en, this message translates to:
  /// **'Search hadith or dua...'**
  String get librarySearchHadithOrDua;

  /// No description provided for @libraryCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get libraryCopy;

  /// No description provided for @libraryShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get libraryShare;

  /// No description provided for @libraryLoadingHadithsAlt.
  ///
  /// In en, this message translates to:
  /// **'Loading hadiths...'**
  String get libraryLoadingHadithsAlt;

  /// No description provided for @libraryAllGrades.
  ///
  /// In en, this message translates to:
  /// **'All Grades'**
  String get libraryAllGrades;

  /// No description provided for @libraryHasan.
  ///
  /// In en, this message translates to:
  /// **'Hasan'**
  String get libraryHasan;

  /// No description provided for @libraryTypeToSearch.
  ///
  /// In en, this message translates to:
  /// **'Type to search...'**
  String get libraryTypeToSearch;

  /// No description provided for @librarySearching.
  ///
  /// In en, this message translates to:
  /// **'Searching...'**
  String get librarySearching;

  /// No description provided for @libraryNoResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get libraryNoResultsFound;

  /// No description provided for @libraryNarrator.
  ///
  /// In en, this message translates to:
  /// **'Narrator'**
  String get libraryNarrator;

  /// No description provided for @libraryArabicText.
  ///
  /// In en, this message translates to:
  /// **'Arabic Text'**
  String get libraryArabicText;

  /// No description provided for @libraryArabicTextCopied.
  ///
  /// In en, this message translates to:
  /// **'Arabic text copied'**
  String get libraryArabicTextCopied;

  /// No description provided for @libraryCopyArabic.
  ///
  /// In en, this message translates to:
  /// **'Copy Arabic'**
  String get libraryCopyArabic;

  /// No description provided for @libraryTranslationCopied.
  ///
  /// In en, this message translates to:
  /// **'Translation copied'**
  String get libraryTranslationCopied;

  /// No description provided for @libraryCopyTranslation.
  ///
  /// In en, this message translates to:
  /// **'Copy Translation'**
  String get libraryCopyTranslation;

  /// No description provided for @libraryCopyAll.
  ///
  /// In en, this message translates to:
  /// **'Copy All'**
  String get libraryCopyAll;

  /// No description provided for @libraryArabicCopied.
  ///
  /// In en, this message translates to:
  /// **'Arabic copied'**
  String get libraryArabicCopied;

  /// No description provided for @libraryReferenceCopied.
  ///
  /// In en, this message translates to:
  /// **'Reference copied'**
  String get libraryReferenceCopied;

  /// No description provided for @libraryCopyReference.
  ///
  /// In en, this message translates to:
  /// **'Copy Reference'**
  String get libraryCopyReference;

  /// No description provided for @librarySaveToCollection.
  ///
  /// In en, this message translates to:
  /// **'Save to Collection'**
  String get librarySaveToCollection;

  /// No description provided for @librarySearch.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get librarySearch;

  /// No description provided for @libraryShowArabic.
  ///
  /// In en, this message translates to:
  /// **'Show Arabic'**
  String get libraryShowArabic;

  /// No description provided for @libraryHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get libraryHide;

  /// No description provided for @libraryHideReward.
  ///
  /// In en, this message translates to:
  /// **'Hide Reward'**
  String get libraryHideReward;

  /// No description provided for @libraryShowReward.
  ///
  /// In en, this message translates to:
  /// **'Show Reward'**
  String get libraryShowReward;

  /// No description provided for @libraryNoBookmarksYet.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet'**
  String get libraryNoBookmarksYet;

  /// No description provided for @libraryErrorLoadingData.
  ///
  /// In en, this message translates to:
  /// **'Error loading data'**
  String get libraryErrorLoadingData;

  /// No description provided for @librarySearchAlt.
  ///
  /// In en, this message translates to:
  /// **'Search…'**
  String get librarySearchAlt;

  /// No description provided for @libraryNoSavedDuasYet.
  ///
  /// In en, this message translates to:
  /// **'No saved duas yet'**
  String get libraryNoSavedDuasYet;

  /// No description provided for @libraryNoEntries.
  ///
  /// In en, this message translates to:
  /// **'No entries'**
  String get libraryNoEntries;

  /// No description provided for @libraryCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied ✓'**
  String get libraryCopied;

  /// No description provided for @libraryRewardVirtue.
  ///
  /// In en, this message translates to:
  /// **'Reward & virtue'**
  String get libraryRewardVirtue;

  /// No description provided for @libraryFailedToLoadData.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data'**
  String get libraryFailedToLoadData;

  /// No description provided for @libraryHisnulMuslimFortressOfTheMuslim.
  ///
  /// In en, this message translates to:
  /// **'Hisnul Muslim — Fortress of the Muslim'**
  String get libraryHisnulMuslimFortressOfTheMuslim;

  /// No description provided for @libraryCATEGORIES.
  ///
  /// In en, this message translates to:
  /// **'CATEGORIES'**
  String get libraryCATEGORIES;

  /// No description provided for @libraryMySavedDuas.
  ///
  /// In en, this message translates to:
  /// **'My Saved Duas'**
  String get libraryMySavedDuas;

  /// No description provided for @libraryChapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get libraryChapters;

  /// No description provided for @libraryContentComingSoonStayTuned.
  ///
  /// In en, this message translates to:
  /// **'Content coming soon, stay tuned!'**
  String get libraryContentComingSoonStayTuned;

  /// No description provided for @libraryTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get libraryTheme;

  /// No description provided for @libraryContinueReading.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get libraryContinueReading;

  /// No description provided for @libraryNoContentAvailable.
  ///
  /// In en, this message translates to:
  /// **'No content available.'**
  String get libraryNoContentAvailable;

  /// No description provided for @libraryContents.
  ///
  /// In en, this message translates to:
  /// **'Contents'**
  String get libraryContents;

  /// No description provided for @libraryContentComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Content Coming Soon'**
  String get libraryContentComingSoon;

  /// No description provided for @libraryWeAreCurrentlyAddingMoreChaptersCheckBackSoon.
  ///
  /// In en, this message translates to:
  /// **'We are currently adding more chapters.\nCheck back soon.'**
  String get libraryWeAreCurrentlyAddingMoreChaptersCheckBackSoon;

  /// No description provided for @libraryBackToChapters.
  ///
  /// In en, this message translates to:
  /// **'Back to Chapters'**
  String get libraryBackToChapters;

  /// No description provided for @libraryTESTYOURSELF.
  ///
  /// In en, this message translates to:
  /// **'TEST YOURSELF'**
  String get libraryTESTYOURSELF;

  /// No description provided for @libraryExcellentMastery.
  ///
  /// In en, this message translates to:
  /// **'Excellent mastery!'**
  String get libraryExcellentMastery;

  /// No description provided for @libraryGoodUnderstanding.
  ///
  /// In en, this message translates to:
  /// **'Good understanding!'**
  String get libraryGoodUnderstanding;

  /// No description provided for @libraryKeepStudyingYouLlGetThere.
  ///
  /// In en, this message translates to:
  /// **'Keep studying, you\'ll get there!'**
  String get libraryKeepStudyingYouLlGetThere;

  /// No description provided for @libraryRetryQuiz.
  ///
  /// In en, this message translates to:
  /// **'Retry Quiz'**
  String get libraryRetryQuiz;

  /// No description provided for @libraryComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get libraryComingSoon;

  /// No description provided for @libraryRelease.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get libraryRelease;

  /// No description provided for @libraryPullUpForNextUnit.
  ///
  /// In en, this message translates to:
  /// **'Pull up for next unit'**
  String get libraryPullUpForNextUnit;

  /// No description provided for @libraryBookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get libraryBookmark;

  /// No description provided for @librarySUMMARY.
  ///
  /// In en, this message translates to:
  /// **'SUMMARY'**
  String get librarySUMMARY;

  /// No description provided for @libraryKEYLEARNINGS.
  ///
  /// In en, this message translates to:
  /// **'KEY LEARNINGS'**
  String get libraryKEYLEARNINGS;

  /// No description provided for @libraryCOMPREHENSION.
  ///
  /// In en, this message translates to:
  /// **'COMPREHENSION'**
  String get libraryCOMPREHENSION;

  /// No description provided for @libraryGoodUnderstandingAlt.
  ///
  /// In en, this message translates to:
  /// **'Good understanding.'**
  String get libraryGoodUnderstandingAlt;

  /// No description provided for @libraryKeepStudyingYouWillGetThere.
  ///
  /// In en, this message translates to:
  /// **'Keep studying — you will get there.'**
  String get libraryKeepStudyingYouWillGetThere;

  /// No description provided for @libraryReadingTheme.
  ///
  /// In en, this message translates to:
  /// **'Reading Theme'**
  String get libraryReadingTheme;

  /// No description provided for @libraryAppliesAcrossTheWholeLibrary.
  ///
  /// In en, this message translates to:
  /// **'Applies across the whole library'**
  String get libraryAppliesAcrossTheWholeLibrary;

  /// No description provided for @libraryReadingSettings.
  ///
  /// In en, this message translates to:
  /// **'Reading Settings'**
  String get libraryReadingSettings;

  /// No description provided for @libraryLineSpacing.
  ///
  /// In en, this message translates to:
  /// **'Line Spacing'**
  String get libraryLineSpacing;

  /// No description provided for @libraryComfortable.
  ///
  /// In en, this message translates to:
  /// **'Comfortable'**
  String get libraryComfortable;

  /// No description provided for @libraryRelaxed.
  ///
  /// In en, this message translates to:
  /// **'Relaxed'**
  String get libraryRelaxed;

  /// No description provided for @libraryOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get libraryOriginal;

  /// No description provided for @libraryHinglish.
  ///
  /// In en, this message translates to:
  /// **'Hinglish'**
  String get libraryHinglish;

  /// No description provided for @libraryRomanUrdu.
  ///
  /// In en, this message translates to:
  /// **'Roman Urdu'**
  String get libraryRomanUrdu;

  /// No description provided for @libraryReadingLanguage.
  ///
  /// In en, this message translates to:
  /// **'Reading Language'**
  String get libraryReadingLanguage;

  /// No description provided for @libraryAppliesAcrossTheWholeBook.
  ///
  /// In en, this message translates to:
  /// **'Applies across the whole book'**
  String get libraryAppliesAcrossTheWholeBook;

  /// No description provided for @libraryMorningEvening.
  ///
  /// In en, this message translates to:
  /// **'Morning & Evening'**
  String get libraryMorningEvening;

  /// No description provided for @libraryDailyMorningAndEveningRemembrance.
  ///
  /// In en, this message translates to:
  /// **'Daily morning and evening remembrance'**
  String get libraryDailyMorningAndEveningRemembrance;

  /// No description provided for @libraryProtection.
  ///
  /// In en, this message translates to:
  /// **'Protection'**
  String get libraryProtection;

  /// No description provided for @librarySeekingAllahSProtection.
  ///
  /// In en, this message translates to:
  /// **'Seeking Allah\'s protection'**
  String get librarySeekingAllahSProtection;

  /// No description provided for @libraryAfterSalah.
  ///
  /// In en, this message translates to:
  /// **'After Salah'**
  String get libraryAfterSalah;

  /// No description provided for @librarySupplicationsAfterPrayer.
  ///
  /// In en, this message translates to:
  /// **'Supplications after prayer'**
  String get librarySupplicationsAfterPrayer;

  /// No description provided for @libraryRamadan.
  ///
  /// In en, this message translates to:
  /// **'Ramadan'**
  String get libraryRamadan;

  /// No description provided for @libraryFastingSuhoorIftarLaylatulQadr.
  ///
  /// In en, this message translates to:
  /// **'Fasting, Suhoor, Iftar, Laylatul Qadr'**
  String get libraryFastingSuhoorIftarLaylatulQadr;

  /// No description provided for @libraryDaroodSalawat.
  ///
  /// In en, this message translates to:
  /// **'Darood & Salawat'**
  String get libraryDaroodSalawat;

  /// No description provided for @libraryBlessingsUponProphetMuhammad.
  ///
  /// In en, this message translates to:
  /// **'Blessings upon Prophet Muhammad ﷺ'**
  String get libraryBlessingsUponProphetMuhammad;

  /// No description provided for @libraryOtherBeneficialSupplications.
  ///
  /// In en, this message translates to:
  /// **'Other beneficial supplications'**
  String get libraryOtherBeneficialSupplications;

  /// No description provided for @libraryMorningAdhkar.
  ///
  /// In en, this message translates to:
  /// **'Morning Adhkar'**
  String get libraryMorningAdhkar;

  /// No description provided for @libraryEveningAdhkar.
  ///
  /// In en, this message translates to:
  /// **'Evening Adhkar'**
  String get libraryEveningAdhkar;

  /// No description provided for @libraryAfterSalahAdhkar.
  ///
  /// In en, this message translates to:
  /// **'After Salah Adhkar'**
  String get libraryAfterSalahAdhkar;

  /// No description provided for @libraryWakingUpSleeping.
  ///
  /// In en, this message translates to:
  /// **'Waking Up & Sleeping'**
  String get libraryWakingUpSleeping;

  /// No description provided for @libraryHomeFamily.
  ///
  /// In en, this message translates to:
  /// **'Home & Family'**
  String get libraryHomeFamily;

  /// No description provided for @libraryGeneralPraiseRepentance.
  ///
  /// In en, this message translates to:
  /// **'General Praise & Repentance'**
  String get libraryGeneralPraiseRepentance;

  /// No description provided for @libraryFoodDrink.
  ///
  /// In en, this message translates to:
  /// **'Food & Drink'**
  String get libraryFoodDrink;

  /// No description provided for @libraryTravelingMoving.
  ///
  /// In en, this message translates to:
  /// **'Traveling & Moving'**
  String get libraryTravelingMoving;

  /// No description provided for @libraryHardshipAnxiety.
  ///
  /// In en, this message translates to:
  /// **'Hardship & Anxiety'**
  String get libraryHardshipAnxiety;

  /// No description provided for @libraryIllnessDeath.
  ///
  /// In en, this message translates to:
  /// **'Illness & Death'**
  String get libraryIllnessDeath;

  /// No description provided for @libraryKnowledgeProtection.
  ///
  /// In en, this message translates to:
  /// **'Knowledge & Protection'**
  String get libraryKnowledgeProtection;

  /// No description provided for @libraryMosquePrayer.
  ///
  /// In en, this message translates to:
  /// **'Mosque & Prayer'**
  String get libraryMosquePrayer;

  /// No description provided for @librarySocialInteractions.
  ///
  /// In en, this message translates to:
  /// **'Social Interactions'**
  String get librarySocialInteractions;

  /// No description provided for @libraryDressAppearance.
  ///
  /// In en, this message translates to:
  /// **'Dress & Appearance'**
  String get libraryDressAppearance;

  /// No description provided for @libraryToiletCleanliness.
  ///
  /// In en, this message translates to:
  /// **'Toilet & Cleanliness'**
  String get libraryToiletCleanliness;

  /// No description provided for @libraryPaper.
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get libraryPaper;

  /// No description provided for @librarySepia.
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get librarySepia;

  /// No description provided for @libraryBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get libraryBlack;

  /// No description provided for @libraryNord.
  ///
  /// In en, this message translates to:
  /// **'Nord'**
  String get libraryNord;

  /// No description provided for @libraryForest.
  ///
  /// In en, this message translates to:
  /// **'Forest'**
  String get libraryForest;

  /// No description provided for @libraryFollowDeviceSettings.
  ///
  /// In en, this message translates to:
  /// **'Follow device settings'**
  String get libraryFollowDeviceSettings;

  /// No description provided for @libraryAlwaysLight.
  ///
  /// In en, this message translates to:
  /// **'Always light'**
  String get libraryAlwaysLight;

  /// No description provided for @libraryAlwaysDark.
  ///
  /// In en, this message translates to:
  /// **'Always dark'**
  String get libraryAlwaysDark;

  /// No description provided for @libraryManuscriptWarmthClassicDefault.
  ///
  /// In en, this message translates to:
  /// **'Manuscript warmth, classic default'**
  String get libraryManuscriptWarmthClassicDefault;

  /// No description provided for @libraryPastelModernTonesCalmAndClean.
  ///
  /// In en, this message translates to:
  /// **'Pastel modern tones, calm and clean'**
  String get libraryPastelModernTonesCalmAndClean;

  /// No description provided for @libraryNeonNightContrastModernAndFocused.
  ///
  /// In en, this message translates to:
  /// **'Neon-night contrast, modern and focused'**
  String get libraryNeonNightContrastModernAndFocused;

  /// No description provided for @libraryElegantAndSoftContrastPalette.
  ///
  /// In en, this message translates to:
  /// **'Elegant and soft contrast palette'**
  String get libraryElegantAndSoftContrastPalette;

  /// No description provided for @libraryEarthyVintageContrastTheme.
  ///
  /// In en, this message translates to:
  /// **'Earthy vintage contrast theme'**
  String get libraryEarthyVintageContrastTheme;

  /// No description provided for @libraryDeveloperFavoriteNeutralPalette.
  ///
  /// In en, this message translates to:
  /// **'Developer favorite neutral palette'**
  String get libraryDeveloperFavoriteNeutralPalette;

  /// No description provided for @libraryTheMostAuthenticCollection.
  ///
  /// In en, this message translates to:
  /// **'The most authentic collection'**
  String get libraryTheMostAuthenticCollection;

  /// No description provided for @librarySecondMostAuthenticCollection.
  ///
  /// In en, this message translates to:
  /// **'Second most authentic collection'**
  String get librarySecondMostAuthenticCollection;

  /// No description provided for @libraryFocusedOnJurisprudence.
  ///
  /// In en, this message translates to:
  /// **'Focused on jurisprudence'**
  String get libraryFocusedOnJurisprudence;

  /// No description provided for @libraryJurisprudenceCommentary.
  ///
  /// In en, this message translates to:
  /// **'Jurisprudence & commentary'**
  String get libraryJurisprudenceCommentary;

  /// No description provided for @libraryStrictAuthenticationCriteria.
  ///
  /// In en, this message translates to:
  /// **'Strict authentication criteria'**
  String get libraryStrictAuthenticationCriteria;

  /// No description provided for @libraryComprehensiveLegalTraditions.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive legal traditions'**
  String get libraryComprehensiveLegalTraditions;

  /// No description provided for @creditsText0.
  ///
  /// In en, this message translates to:
  /// **'Credits & Licenses'**
  String get creditsText0;

  /// No description provided for @creditsText1.
  ///
  /// In en, this message translates to:
  /// **'📖 Qur\'an Text & Translation'**
  String get creditsText1;

  /// No description provided for @creditsText2.
  ///
  /// In en, this message translates to:
  /// **'This application includes Qur\'an text and translations for reading and reflection.'**
  String get creditsText2;

  /// No description provided for @creditsText3.
  ///
  /// In en, this message translates to:
  /// **'Arabic Qur\'an Text'**
  String get creditsText3;

  /// No description provided for @creditsText4.
  ///
  /// In en, this message translates to:
  /// **'The Arabic Qur\'an text is sourced from public domain datasets based on the Uthmanic script.'**
  String get creditsText4;

  /// No description provided for @creditsText5.
  ///
  /// In en, this message translates to:
  /// **'English Translation'**
  String get creditsText5;

  /// No description provided for @creditsText6.
  ///
  /// In en, this message translates to:
  /// **'English translation of the Qur\'an meanings provided by public domain sources.\n\nThe translation is used for educational and spiritual purposes.\n\nNote: This is a translation of the meanings and is not a substitute for the original Arabic text.'**
  String get creditsText6;

  /// No description provided for @creditsText7.
  ///
  /// In en, this message translates to:
  /// **'Qur\'an Data Source'**
  String get creditsText7;

  /// No description provided for @creditsText8.
  ///
  /// In en, this message translates to:
  /// **'Qur\'an data structure and organization inspired by open-source Islamic resources.\n\nWe acknowledge the contributions of the global Muslim open-source community in making Qur\'an data accessible.'**
  String get creditsText8;

  /// No description provided for @creditsText9.
  ///
  /// In en, this message translates to:
  /// **'🕌 Prayer Times'**
  String get creditsText9;

  /// No description provided for @creditsText10.
  ///
  /// In en, this message translates to:
  /// **'Accurate prayer time calculation is powered by an external API service.'**
  String get creditsText10;

  /// No description provided for @creditsText11.
  ///
  /// In en, this message translates to:
  /// **'Aladhan Prayer Times API'**
  String get creditsText11;

  /// No description provided for @creditsText12.
  ///
  /// In en, this message translates to:
  /// **'Prayer times are fetched from the Aladhan API (api.aladhan.com).\n\nThis free public API provides prayer times based on multiple calculation methods (ISNA, MWL, Egyptian, Umm Al-Qura, etc.).'**
  String get creditsText12;

  /// No description provided for @creditsText13.
  ///
  /// In en, this message translates to:
  /// **'🔊 Audio & Sounds'**
  String get creditsText13;

  /// No description provided for @creditsText14.
  ///
  /// In en, this message translates to:
  /// **'Ambient sounds and audio used in the app:'**
  String get creditsText14;

  /// No description provided for @creditsText15.
  ///
  /// In en, this message translates to:
  /// **'Ambient Sounds'**
  String get creditsText15;

  /// No description provided for @creditsText16.
  ///
  /// In en, this message translates to:
  /// **'Waterfall and nature ambient sounds sourced from Chosic.com and other royalty-free sound libraries.\n\nUsed for Kahf Mode and Pomodoro focus sessions.'**
  String get creditsText16;

  /// No description provided for @creditsText17.
  ///
  /// In en, this message translates to:
  /// **'🎨 Design & Icons'**
  String get creditsText17;

  /// No description provided for @creditsText18.
  ///
  /// In en, this message translates to:
  /// **'This application uses carefully selected resources:'**
  String get creditsText18;

  /// No description provided for @creditsText19.
  ///
  /// In en, this message translates to:
  /// **'Material Design Icons'**
  String get creditsText19;

  /// No description provided for @creditsText20.
  ///
  /// In en, this message translates to:
  /// **'Icons provided by Google\'s Material Design.'**
  String get creditsText20;

  /// No description provided for @creditsText22.
  ///
  /// In en, this message translates to:
  /// **'Typography powered by Google Fonts — fonts are downloaded on-demand and cached locally.'**
  String get creditsText22;

  /// No description provided for @creditsText23.
  ///
  /// In en, this message translates to:
  /// **'Lottie Animations'**
  String get creditsText23;

  /// No description provided for @creditsText24.
  ///
  /// In en, this message translates to:
  /// **'Animated backgrounds using Lottie by Airbnb.'**
  String get creditsText24;

  /// No description provided for @creditsText25.
  ///
  /// In en, this message translates to:
  /// **'Voluntary Support'**
  String get creditsText25;

  /// No description provided for @creditsText26.
  ///
  /// In en, this message translates to:
  /// **'All features are free. Optional donations open your UPI app or Ko-fi outside Sukoon Launcher. Your chosen provider handles payment under its own terms.'**
  String get creditsText26;

  /// No description provided for @creditsText29.
  ///
  /// In en, this message translates to:
  /// **'📦 Open-Source Packages'**
  String get creditsText29;

  /// No description provided for @creditsText30.
  ///
  /// In en, this message translates to:
  /// **'This app is built with Flutter and relies on the following open-source packages:'**
  String get creditsText30;

  /// No description provided for @creditsText32.
  ///
  /// In en, this message translates to:
  /// **'Cross-platform UI toolkit by Google.'**
  String get creditsText32;

  /// No description provided for @creditsText34.
  ///
  /// In en, this message translates to:
  /// **'Reactive state management for Flutter.'**
  String get creditsText34;

  /// No description provided for @creditsText36.
  ///
  /// In en, this message translates to:
  /// **'Lightweight, fast key-value database for local storage.'**
  String get creditsText36;

  /// No description provided for @creditsText38.
  ///
  /// In en, this message translates to:
  /// **'GPS location access for prayer time calculation.'**
  String get creditsText38;

  /// No description provided for @creditsText40.
  ///
  /// In en, this message translates to:
  /// **'Local notification scheduling for prayer alarms.'**
  String get creditsText40;

  /// No description provided for @creditsText42.
  ///
  /// In en, this message translates to:
  /// **'Background alarm scheduling for precise prayer times.'**
  String get creditsText42;

  /// No description provided for @creditsText44.
  ///
  /// In en, this message translates to:
  /// **'Audio playback for ambient sounds and alarm tones.'**
  String get creditsText44;

  /// No description provided for @creditsText45.
  ///
  /// In en, this message translates to:
  /// **'Other packages'**
  String get creditsText45;

  /// No description provided for @creditsText47.
  ///
  /// In en, this message translates to:
  /// **'View All Open-Source Licenses'**
  String get creditsText47;

  /// No description provided for @creditsText48.
  ///
  /// In en, this message translates to:
  /// **'💙 Acknowledgments'**
  String get creditsText48;

  /// No description provided for @creditsText49.
  ///
  /// In en, this message translates to:
  /// **'We are deeply grateful to:\n\n• The global Muslim community for preserving and sharing the Qur\'an\n\n• Open-source contributors who make Islamic resources accessible\n\n• The Flutter community for building amazing tools\n\n• Aladhan.com for providing free prayer time data\n\n• All users who support this project through donations'**
  String get creditsText49;

  /// No description provided for @creditsText51.
  ///
  /// In en, this message translates to:
  /// **'Important Note'**
  String get creditsText51;

  /// No description provided for @creditsText52.
  ///
  /// In en, this message translates to:
  /// **'While we strive for accuracy, the English translation is a translation of meanings and should not replace reading the original Arabic Qur\'an.\n\nFor religious study, please consult qualified scholars and authentic sources.'**
  String get creditsText52;

  /// No description provided for @privacyText0.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyText0;

  /// No description provided for @privacyText1.
  ///
  /// In en, this message translates to:
  /// **'Last updated: 2 April 2026'**
  String get privacyText1;

  /// No description provided for @privacyText2.
  ///
  /// In en, this message translates to:
  /// **'Sukoon Launcher (\"we\", \"our\", or \"the app\") is a peaceful Islamic launcher application designed for a focused, mindful digital life. Your privacy is very important to us. This Privacy Policy explains how we handle information when you use our application.\n\nBy using this app, you agree to the practices described in this policy.'**
  String get privacyText2;

  /// No description provided for @privacyText3.
  ///
  /// In en, this message translates to:
  /// **'1. Information We Collect'**
  String get privacyText3;

  /// No description provided for @privacyText4.
  ///
  /// In en, this message translates to:
  /// **'• We do not collect, store, or sell any personal data.\n\n• All user preferences — including wallpaper selection, favorites, hidden apps, prayer records, dhikr counts, Pomodoro history, app block rules, fasting logs, charity logs, Calm Watch saved videos, and settings — are stored locally on your device only using Hive local storage.\n\n• We do not require you to create an account.\n\n• No analytics, tracking, or telemetry data is collected or transmitted.'**
  String get privacyText4;

  /// No description provided for @privacyText5.
  ///
  /// In en, this message translates to:
  /// **'2. Location Access'**
  String get privacyText5;

  /// No description provided for @privacyText6.
  ///
  /// In en, this message translates to:
  /// **'• The app requests location permission (GPS and network) solely to calculate accurate prayer times (Salah times) and Qibla direction based on your geographic coordinates.\n\n• Location data is processed on-device only and is never transmitted, stored on any server, or shared with third parties.\n\n• Granting location permission is optional — you can manually set your location in settings if preferred.'**
  String get privacyText6;

  /// No description provided for @privacyText7.
  ///
  /// In en, this message translates to:
  /// **'3. App Usage Access Permission'**
  String get privacyText7;

  /// No description provided for @privacyText8.
  ///
  /// In en, this message translates to:
  /// **'• If you enable the App Timer or App Blocker features, the app may request Usage Access permission.\n\n• Usage data is processed only on your device to show you how long you spend in each app and to enforce time limits you set.\n\n• We do not collect, store, or transmit app usage information to any server.\n\n• Granting this permission is entirely optional.'**
  String get privacyText8;

  /// No description provided for @privacyText9.
  ///
  /// In en, this message translates to:
  /// **'4. Notification Access'**
  String get privacyText9;

  /// No description provided for @privacyText10.
  ///
  /// In en, this message translates to:
  /// **'• If you enable the Notification Filter feature, the app requests Notification Listener permission to capture and display your notifications inside the launcher.\n\n• Notification data is cached locally on your device and never transmitted externally.\n\n• This feature allows you to manage, filter, and dismiss notifications without leaving the launcher.\n\n• Granting this permission is entirely optional.'**
  String get privacyText10;

  /// No description provided for @privacyText11.
  ///
  /// In en, this message translates to:
  /// **'5. Installed Apps Information'**
  String get privacyText11;

  /// No description provided for @privacyText12.
  ///
  /// In en, this message translates to:
  /// **'• As a launcher application, Sukoon reads the list of installed applications that have a launcher activity, in order to display, search, and launch apps on your home screen and app drawer.\n\n• This information is processed entirely on your device and is never transmitted, uploaded, or shared with any server or third party.'**
  String get privacyText12;

  /// No description provided for @privacyText13.
  ///
  /// In en, this message translates to:
  /// **'6. Alarms, Notifications & Background Services'**
  String get privacyText13;

  /// No description provided for @privacyText14.
  ///
  /// In en, this message translates to:
  /// **'• The app uses exact alarm scheduling (SCHEDULE_EXACT_ALARM) to deliver Prayer Alarms (Salah Wake) at precise prayer times.\n\n• The app uses a foreground service for the App Blocker feature to monitor and enforce app time limits you configure.\n\n• The app may show notifications for prayer reminders, Pomodoro timer completion, and app time-limit alerts.\n\n• Wake Lock permission is used to ensure alarm sounds play reliably even when the screen is off.\n\n• Boot Completed permission is used to restart the App Blocker service after device reboot.\n\n• All alarm and notification data is stored and processed locally.'**
  String get privacyText14;

  /// No description provided for @privacyText15.
  ///
  /// In en, this message translates to:
  /// **'7. Overlay & Do Not Disturb'**
  String get privacyText15;

  /// No description provided for @privacyText16.
  ///
  /// In en, this message translates to:
  /// **'• The app uses System Alert Window (overlay) permission for the Kahf Mode feature, which displays a full-screen focus overlay and blocks notification bar pull-down during focus sessions.\n\n• Do Not Disturb (DND) access is requested to silence notifications during Kahf Mode sessions.\n\n• These permissions are only used when you actively start a Kahf Mode session.\n\n• Granting these permissions is entirely optional.'**
  String get privacyText16;

  /// No description provided for @privacyText17.
  ///
  /// In en, this message translates to:
  /// **'8. Device Admin'**
  String get privacyText17;

  /// No description provided for @privacyText18.
  ///
  /// In en, this message translates to:
  /// **'• The app optionally requests Device Admin privilege solely for the double-tap-to-lock-screen feature.\n\n• This permission is never used to control, wipe, or modify your device in any other way.\n\n• You can revoke Device Admin at any time in Android Settings.'**
  String get privacyText18;

  /// No description provided for @privacyText19.
  ///
  /// In en, this message translates to:
  /// **'9. Qur\'an & Islamic Content'**
  String get privacyText19;

  /// No description provided for @privacyText20.
  ///
  /// In en, this message translates to:
  /// **'• The app displays Qur\'an verses, Hadith, Duas, and Adhkar for inspiration and reading purposes.\n\n• All Islamic content is stored locally for offline use.\n\n• Translation sources are credited in the app\'s Credits section.\n\n• We do not track or collect reading activity.'**
  String get privacyText20;

  /// No description provided for @privacyText21.
  ///
  /// In en, this message translates to:
  /// **'10. Voluntary Donations & Payment Processing'**
  String get privacyText21;

  /// No description provided for @privacyText22.
  ///
  /// In en, this message translates to:
  /// **'• The app offers optional voluntary donations to support development. Donating does not unlock or restrict any features — the entire app is free.\n\n• Donation links open a UPI app or the Ko-fi website outside Sukoon Launcher. Your chosen provider handles payment under its own terms and privacy policy.\n\n• Sukoon Launcher does not collect payment card details, payer bank information, or transaction confirmations. It does not verify donations or purchases to grant access to features.'**
  String get privacyText22;

  /// No description provided for @privacyText23.
  ///
  /// In en, this message translates to:
  /// **'11. Refund & Cancellation Policy'**
  String get privacyText23;

  /// No description provided for @privacyText24.
  ///
  /// In en, this message translates to:
  /// **'• All donations made through the app are voluntary contributions (sadaqah) to support the development and maintenance of Sukoon Launcher.\n\n• Since donations are not payments for goods or services, they are generally non-refundable.\n\n• However, if a transaction was made in error (e.g., duplicate payment, unauthorized transaction, or technical glitch), you may request a refund by contacting us within 7 days of the transaction.\n\n• To request a refund, please email us at mewatxpro2@gmail.com with your transaction ID, payment method, date of transaction, and reason for the refund request.\n\n• Refund requests will be reviewed within 5–7 business days. If approved, the refund will be processed to the original payment method within 7–10 business days.\n\n• Cancellation: Since donations are one-time voluntary payments (not subscriptions), there is no recurring billing to cancel. Each donation is a single, standalone transaction.'**
  String get privacyText24;

  /// No description provided for @privacyText25.
  ///
  /// In en, this message translates to:
  /// **'12. Terms of Service'**
  String get privacyText25;

  /// No description provided for @privacyText26.
  ///
  /// In en, this message translates to:
  /// **'• By using Sukoon Launcher, you agree to the following terms:\n\n• License: You are granted a non-exclusive, non-transferable license to use the app on your personal Android device.\n\n• Free to Use: All features of the app are provided free of charge. No purchases are required to access any functionality.\n\n• Voluntary Donations: Any donations you make are entirely voluntary and are used to support development, server infrastructure, and community growth. Donations do not constitute a purchase and do not entitle you to any additional features or services beyond what is already freely available.\n\n• Content Accuracy: While we strive to provide accurate Islamic content (prayer times, Qur\'an text, Hadith, Duas), we do not guarantee absolute accuracy. Users should verify with qualified scholars for religious rulings.\n\n• No Warranty: The app is provided \"as is\" without warranties of any kind, express or implied.\n\n• Limitation of Liability: We shall not be liable for any direct, indirect, incidental, or consequential damages arising from the use of this app.\n\n• Modifications: We reserve the right to modify, update, or discontinue any feature of the app at any time.\n\n• Governing Law: These terms shall be governed by and construed in accordance with the laws of India.'**
  String get privacyText26;

  /// No description provided for @privacyText27.
  ///
  /// In en, this message translates to:
  /// **'13. Internet Access'**
  String get privacyText27;

  /// No description provided for @privacyText28.
  ///
  /// In en, this message translates to:
  /// **'• Internet permission is used for:\n\n  – Fetching prayer times from the Aladhan API.\n\n  – Downloading Hadith content for offline access from hadithapi.com.\n\n  – Fetching video titles from YouTube\'s public oEmbed API when you save a link to Calm Watch.\n\n• Calm Watch uses the YouTube IFrame Player API (YouTube\'s official embedding method) to play videos inside the app. No personal data is sent to YouTube.\n\n• No other personal data is ever transmitted over the network.'**
  String get privacyText28;

  /// No description provided for @privacyText29.
  ///
  /// In en, this message translates to:
  /// **'14. Storage & Media Access'**
  String get privacyText29;

  /// No description provided for @privacyText30.
  ///
  /// In en, this message translates to:
  /// **'• The app may request storage/media access to let you select custom alarm sounds from your device.\n\n• Files are read locally and never uploaded or transmitted.'**
  String get privacyText30;

  /// No description provided for @privacyText31.
  ///
  /// In en, this message translates to:
  /// **'15. Third-Party Services'**
  String get privacyText31;

  /// No description provided for @privacyText32.
  ///
  /// In en, this message translates to:
  /// **'The app uses trusted third-party services including:\n\n• Aladhan API (for prayer time calculation)\n\n• UPI apps and Ko-fi (opened externally for optional donations — ko-fi.com/privacy)\n\n• hadithapi.com (for Hadith content)\n\n• YouTube IFrame Player API (for Calm Watch in-app video playback)\n\n• YouTube oEmbed API (for fetching video titles in Calm Watch)\n\nThese services operate under their own privacy policies. Donation payment details are handled by the external provider you choose, not by Sukoon Launcher.'**
  String get privacyText32;

  /// No description provided for @privacyText33.
  ///
  /// In en, this message translates to:
  /// **'16. Children\'s Privacy'**
  String get privacyText33;

  /// No description provided for @privacyText34.
  ///
  /// In en, this message translates to:
  /// **'This app does not knowingly collect any personal information from children under the age of 13.'**
  String get privacyText34;

  /// No description provided for @privacyText35.
  ///
  /// In en, this message translates to:
  /// **'17. Data Security'**
  String get privacyText35;

  /// No description provided for @privacyText36.
  ///
  /// In en, this message translates to:
  /// **'All user data and settings are stored locally on the device using encrypted local storage. No data is transmitted to external servers. We take reasonable steps to protect the app from unauthorized access.'**
  String get privacyText36;

  /// No description provided for @privacyText37.
  ///
  /// In en, this message translates to:
  /// **'18. Changes to This Policy'**
  String get privacyText37;

  /// No description provided for @privacyText38.
  ///
  /// In en, this message translates to:
  /// **'We may update this Privacy Policy from time to time. Any changes will be reflected on this page with an updated date.'**
  String get privacyText38;

  /// No description provided for @privacyText39.
  ///
  /// In en, this message translates to:
  /// **'19. Merchant / Developer Information'**
  String get privacyText39;

  /// No description provided for @privacyText40.
  ///
  /// In en, this message translates to:
  /// **'App Name: Sukoon Launcher\n\nDeveloper: Abu Bakar (Sukoon Foundation)\n\nRegistered Address: India\n\nEmail: mewatxpro2@gmail.com\n\nWebsite: https://sukoon-launcher.web.app (if applicable)'**
  String get privacyText40;

  /// No description provided for @privacyText41.
  ///
  /// In en, this message translates to:
  /// **'20. Contact Us'**
  String get privacyText41;

  /// No description provided for @privacyText42.
  ///
  /// In en, this message translates to:
  /// **'If you have any questions, concerns, or refund requests regarding this Privacy Policy, you may contact us at:\n\n📧 mewatxpro2@gmail.com\n\n💬 WhatsApp: +91 81711 14186\n\nWe aim to respond to all inquiries within 48 hours.'**
  String get privacyText42;

  /// No description provided for @creditsLicenseLabel.
  ///
  /// In en, this message translates to:
  /// **'License: {license}'**
  String creditsLicenseLabel(String license);

  /// No description provided for @dashboardPrayerTimes.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get dashboardPrayerTimes;

  /// No description provided for @dashboardPrayerTracker.
  ///
  /// In en, this message translates to:
  /// **'Prayer Tracker'**
  String get dashboardPrayerTracker;

  /// No description provided for @dashboardQadhaNamaz.
  ///
  /// In en, this message translates to:
  /// **'Qadha Namaz'**
  String get dashboardQadhaNamaz;

  /// No description provided for @dashboardSadaqah.
  ///
  /// In en, this message translates to:
  /// **'Sadaqah'**
  String get dashboardSadaqah;

  /// No description provided for @dashboardZakat.
  ///
  /// In en, this message translates to:
  /// **'Zakat'**
  String get dashboardZakat;

  /// No description provided for @dashboardKaffarah.
  ///
  /// In en, this message translates to:
  /// **'Kaffarah'**
  String get dashboardKaffarah;

  /// No description provided for @dashboardFidyah.
  ///
  /// In en, this message translates to:
  /// **'Fidyah'**
  String get dashboardFidyah;

  /// No description provided for @dashboardLillah.
  ///
  /// In en, this message translates to:
  /// **'Lillah'**
  String get dashboardLillah;

  /// No description provided for @dashboardHadithGift.
  ///
  /// In en, this message translates to:
  /// **'Hadith Gift'**
  String get dashboardHadithGift;

  /// No description provided for @dashboardOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get dashboardOther;

  /// No description provided for @dashboardCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get dashboardCategoryAll;

  /// No description provided for @dashboardCategoryFaith.
  ///
  /// In en, this message translates to:
  /// **'Faith'**
  String get dashboardCategoryFaith;

  /// No description provided for @dashboardCategoryCharacter.
  ///
  /// In en, this message translates to:
  /// **'Character'**
  String get dashboardCategoryCharacter;

  /// No description provided for @dashboardCategoryWorship.
  ///
  /// In en, this message translates to:
  /// **'Worship'**
  String get dashboardCategoryWorship;

  /// No description provided for @dashboardCategorySocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get dashboardCategorySocial;

  /// No description provided for @dashboardCategoryWisdom.
  ///
  /// In en, this message translates to:
  /// **'Wisdom'**
  String get dashboardCategoryWisdom;

  /// No description provided for @dashboardCategoryParadise.
  ///
  /// In en, this message translates to:
  /// **'Paradise'**
  String get dashboardCategoryParadise;

  /// No description provided for @dashboardCategoryMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get dashboardCategoryMorning;

  /// No description provided for @dashboardCategoryEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get dashboardCategoryEvening;

  /// No description provided for @dashboardCategoryProtection.
  ///
  /// In en, this message translates to:
  /// **'Protection'**
  String get dashboardCategoryProtection;

  /// No description provided for @dashboardCategoryWaking.
  ///
  /// In en, this message translates to:
  /// **'Waking'**
  String get dashboardCategoryWaking;

  /// No description provided for @dashboardCategorySleeping.
  ///
  /// In en, this message translates to:
  /// **'Sleeping'**
  String get dashboardCategorySleeping;

  /// No description provided for @dashboardCategoryBeforeEating.
  ///
  /// In en, this message translates to:
  /// **'Before Eating'**
  String get dashboardCategoryBeforeEating;

  /// No description provided for @dashboardCategoryAfterEating.
  ///
  /// In en, this message translates to:
  /// **'After Eating'**
  String get dashboardCategoryAfterEating;

  /// No description provided for @dashboardCategoryEnteringMosque.
  ///
  /// In en, this message translates to:
  /// **'Entering Mosque'**
  String get dashboardCategoryEnteringMosque;

  /// No description provided for @dashboardCategoryLeavingMosque.
  ///
  /// In en, this message translates to:
  /// **'Leaving Mosque'**
  String get dashboardCategoryLeavingMosque;

  /// No description provided for @dashboardCategoryBeforePrayer.
  ///
  /// In en, this message translates to:
  /// **'Before Prayer'**
  String get dashboardCategoryBeforePrayer;

  /// No description provided for @dashboardCategoryAfterPrayer.
  ///
  /// In en, this message translates to:
  /// **'After Prayer'**
  String get dashboardCategoryAfterPrayer;

  /// No description provided for @dashboardCategoryTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get dashboardCategoryTravel;

  /// No description provided for @dashboardCategoryReturning.
  ///
  /// In en, this message translates to:
  /// **'Returning'**
  String get dashboardCategoryReturning;

  /// No description provided for @dashboardCategoryEnteringHome.
  ///
  /// In en, this message translates to:
  /// **'Entering Home'**
  String get dashboardCategoryEnteringHome;

  /// No description provided for @dashboardCategoryLeavingHome.
  ///
  /// In en, this message translates to:
  /// **'Leaving Home'**
  String get dashboardCategoryLeavingHome;

  /// No description provided for @dashboardCategoryEnteringBathroom.
  ///
  /// In en, this message translates to:
  /// **'Entering Bathroom'**
  String get dashboardCategoryEnteringBathroom;

  /// No description provided for @dashboardCategoryLeavingBathroom.
  ///
  /// In en, this message translates to:
  /// **'Leaving Bathroom'**
  String get dashboardCategoryLeavingBathroom;

  /// No description provided for @dashboardCategoryDistress.
  ///
  /// In en, this message translates to:
  /// **'Distress'**
  String get dashboardCategoryDistress;

  /// No description provided for @dashboardCategoryAnxiety.
  ///
  /// In en, this message translates to:
  /// **'Anxiety'**
  String get dashboardCategoryAnxiety;

  /// No description provided for @dashboardCategoryDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get dashboardCategoryDifficulty;

  /// No description provided for @dashboardCategoryRelief.
  ///
  /// In en, this message translates to:
  /// **'Relief'**
  String get dashboardCategoryRelief;

  /// No description provided for @dashboardCategoryForgiveness.
  ///
  /// In en, this message translates to:
  /// **'Forgiveness'**
  String get dashboardCategoryForgiveness;

  /// No description provided for @dashboardCategoryMasterIstighfar.
  ///
  /// In en, this message translates to:
  /// **'Sayyidul Istighfar'**
  String get dashboardCategoryMasterIstighfar;

  /// No description provided for @dashboardCategoryGuidance.
  ///
  /// In en, this message translates to:
  /// **'Guidance'**
  String get dashboardCategoryGuidance;

  /// No description provided for @dashboardCategoryIstikhara.
  ///
  /// In en, this message translates to:
  /// **'Istikhara'**
  String get dashboardCategoryIstikhara;

  /// No description provided for @dashboardCategoryVisitingSick.
  ///
  /// In en, this message translates to:
  /// **'Visiting Sick'**
  String get dashboardCategoryVisitingSick;

  /// No description provided for @dashboardCategoryHealing.
  ///
  /// In en, this message translates to:
  /// **'Healing'**
  String get dashboardCategoryHealing;

  /// No description provided for @dashboardCategoryGratitude.
  ///
  /// In en, this message translates to:
  /// **'Gratitude'**
  String get dashboardCategoryGratitude;

  /// No description provided for @dashboardCategoryBlessing.
  ///
  /// In en, this message translates to:
  /// **'Blessing'**
  String get dashboardCategoryBlessing;

  /// No description provided for @dashboardCategoryEvilEye.
  ///
  /// In en, this message translates to:
  /// **'Evil Eye'**
  String get dashboardCategoryEvilEye;

  /// No description provided for @dashboardCategoryParents.
  ///
  /// In en, this message translates to:
  /// **'Parents'**
  String get dashboardCategoryParents;

  /// No description provided for @dashboardCategoryFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get dashboardCategoryFamily;

  /// No description provided for @dashboardCategoryDeceased.
  ///
  /// In en, this message translates to:
  /// **'Deceased'**
  String get dashboardCategoryDeceased;

  /// No description provided for @dashboardCategoryPatience.
  ///
  /// In en, this message translates to:
  /// **'Patience'**
  String get dashboardCategoryPatience;

  /// No description provided for @dashboardDuaQadr.
  ///
  /// In en, this message translates to:
  /// **'Laylat-al-Qadr'**
  String get dashboardDuaQadr;

  /// No description provided for @dashboardDuaIftar.
  ///
  /// In en, this message translates to:
  /// **'Iftar Dua'**
  String get dashboardDuaIftar;

  /// No description provided for @dashboardDuaSuhoor.
  ///
  /// In en, this message translates to:
  /// **'Suhoor Dua'**
  String get dashboardDuaSuhoor;

  /// No description provided for @dashboardDuaBothWorlds.
  ///
  /// In en, this message translates to:
  /// **'Best of Both Worlds'**
  String get dashboardDuaBothWorlds;

  /// No description provided for @dashboardDuaRamadan.
  ///
  /// In en, this message translates to:
  /// **'Approaching Ramadan'**
  String get dashboardDuaRamadan;

  /// No description provided for @dashboardDuaGuidance.
  ///
  /// In en, this message translates to:
  /// **'Guidance'**
  String get dashboardDuaGuidance;

  /// No description provided for @dashboardDuaDirection.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get dashboardDuaDirection;

  /// No description provided for @dashboardDuaDeceased.
  ///
  /// In en, this message translates to:
  /// **'For the Deceased'**
  String get dashboardDuaDeceased;

  /// No description provided for @dashboardDuaSteadfast.
  ///
  /// In en, this message translates to:
  /// **'Steadfast in Prayer'**
  String get dashboardDuaSteadfast;

  /// No description provided for @dashboardDuaGratitude.
  ///
  /// In en, this message translates to:
  /// **'Remembrance & Gratitude'**
  String get dashboardDuaGratitude;

  /// No description provided for @dashboardDuaCrescent.
  ///
  /// In en, this message translates to:
  /// **'Seeing Crescent Moon'**
  String get dashboardDuaCrescent;

  /// No description provided for @dashboardDuaAnger.
  ///
  /// In en, this message translates to:
  /// **'Anger while Fasting'**
  String get dashboardDuaAnger;

  /// No description provided for @dashboardReminderBismillah.
  ///
  /// In en, this message translates to:
  /// **'Begin with Bismillah'**
  String get dashboardReminderBismillah;

  /// No description provided for @dashboardReminderHamd.
  ///
  /// In en, this message translates to:
  /// **'Say Alhamdulillah'**
  String get dashboardReminderHamd;

  /// No description provided for @dashboardReminderSubhan.
  ///
  /// In en, this message translates to:
  /// **'Remember SubhanAllah'**
  String get dashboardReminderSubhan;

  /// No description provided for @dashboardReminderIstighfar.
  ///
  /// In en, this message translates to:
  /// **'Seek Istighfar'**
  String get dashboardReminderIstighfar;

  /// No description provided for @dashboardReminderTawhid.
  ///
  /// In en, this message translates to:
  /// **'La ilaha illallah'**
  String get dashboardReminderTawhid;

  /// No description provided for @dashboardReminderTakbir.
  ///
  /// In en, this message translates to:
  /// **'Allah is Greatest'**
  String get dashboardReminderTakbir;

  /// No description provided for @dashboardReminderDua.
  ///
  /// In en, this message translates to:
  /// **'Make Dua for goodness'**
  String get dashboardReminderDua;

  /// No description provided for @dashboardReminderSalawat.
  ///
  /// In en, this message translates to:
  /// **'Send salawat upon the Prophet ﷺ'**
  String get dashboardReminderSalawat;

  /// No description provided for @dashboardLessMinute.
  ///
  /// In en, this message translates to:
  /// **'less than a minute'**
  String get dashboardLessMinute;

  /// No description provided for @dashboardNotificationsSilent.
  ///
  /// In en, this message translates to:
  /// **'🔕 Notifications silenced · Pure focus'**
  String get dashboardNotificationsSilent;

  /// No description provided for @dashboardAlhamdulillah.
  ///
  /// In en, this message translates to:
  /// **'AlHamdulillah'**
  String get dashboardAlhamdulillah;

  /// No description provided for @dashboardDeenElapsedTitle.
  ///
  /// In en, this message translates to:
  /// **'MashaAllah, {count} minutes!'**
  String dashboardDeenElapsedTitle(int count);

  /// No description provided for @dashboardDeenLeaveDelay.
  ///
  /// In en, this message translates to:
  /// **'Leave ({count} s)'**
  String dashboardDeenLeaveDelay(int count);

  /// No description provided for @dashboardDeenLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'You’ve spent {count} minutes in Deen Mode — MashaAllah!\n\nMay Allah accept your efforts and grant you tranquility.\n\nAre you sure you want to leave?'**
  String dashboardDeenLeaveBody(int count);

  /// No description provided for @dashboardDeenEarlyBefore.
  ///
  /// In en, this message translates to:
  /// **'You’ve only been here {duration}.'**
  String dashboardDeenEarlyBefore(String duration);

  /// No description provided for @dashboardDeenEarlyAfter.
  ///
  /// In en, this message translates to:
  /// **'Stay a little longer — your soul deserves this peace.'**
  String get dashboardDeenEarlyAfter;

  /// No description provided for @dashboardDeenMidBefore.
  ///
  /// In en, this message translates to:
  /// **'You’re building a beautiful habit.'**
  String get dashboardDeenMidBefore;

  /// No description provided for @dashboardDeenMidAfter.
  ///
  /// In en, this message translates to:
  /// **'Continue your journey — every second counts.'**
  String get dashboardDeenMidAfter;

  /// No description provided for @dashboardSurahs114.
  ///
  /// In en, this message translates to:
  /// **'114 Surahs'**
  String get dashboardSurahs114;

  /// No description provided for @dashboardBooks9.
  ///
  /// In en, this message translates to:
  /// **'9 Books'**
  String get dashboardBooks9;

  /// No description provided for @dashboardDhikrFallback.
  ///
  /// In en, this message translates to:
  /// **'Dhikr {count}'**
  String dashboardDhikrFallback(int count);

  /// No description provided for @dashboardDhikrYear.
  ///
  /// In en, this message translates to:
  /// **'Dhikr • {year}'**
  String dashboardDhikrYear(int year);

  /// No description provided for @dashboardSavedVersesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No verses saved} =1{1 verse saved} other{{count} verses saved}}'**
  String dashboardSavedVersesCount(int count);

  /// No description provided for @dashboardCharityMore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{+ 1 more entry} other{+ {count} more entries}}'**
  String dashboardCharityMore(int count);

  /// No description provided for @dashboardTotalCount.
  ///
  /// In en, this message translates to:
  /// **'{count} total'**
  String dashboardTotalCount(int count);

  /// No description provided for @dashboardDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String dashboardDaysAgo(int count);

  /// No description provided for @dashboardMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute ago} other{{count} minutes ago}}'**
  String dashboardMinutesAgo(int count);

  /// No description provided for @dashboardHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour ago} other{{count} hours ago}}'**
  String dashboardHoursAgo(int count);

  /// No description provided for @dashboardNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get dashboardNow;

  /// No description provided for @dashboardInMinutes.
  ///
  /// In en, this message translates to:
  /// **'in {count}m'**
  String dashboardInMinutes(int count);

  /// No description provided for @dashboardInHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'in {hours}h {minutes}m'**
  String dashboardInHoursMinutes(int hours, int minutes);

  /// No description provided for @dashboardInHours.
  ///
  /// In en, this message translates to:
  /// **'in {count}h'**
  String dashboardInHours(int count);

  /// No description provided for @dashboardLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: {time}'**
  String dashboardLastUpdated(String time);

  /// No description provided for @dashboardSurahsDownloaded.
  ///
  /// In en, this message translates to:
  /// **'{count}/114 surahs'**
  String dashboardSurahsDownloaded(int count);

  /// No description provided for @dashboardLockQadhaTitle.
  ///
  /// In en, this message translates to:
  /// **'Lock {count} Qadha Prayers?'**
  String dashboardLockQadhaTitle(int count);

  /// No description provided for @dashboardQadhaSummary.
  ///
  /// In en, this message translates to:
  /// **'Fajr: {fajr} · Dhuhr: {dhuhr} · Asr: {asr}\nMaghrib: {maghrib} · Isha: {isha}'**
  String dashboardQadhaSummary(
    int fajr,
    int dhuhr,
    int asr,
    int maghrib,
    int isha,
  );

  /// No description provided for @dashboardQadhaRemainingOf.
  ///
  /// In en, this message translates to:
  /// **'{remaining} remaining of {total}'**
  String dashboardQadhaRemainingOf(int remaining, int total);

  /// No description provided for @dashboardQadhaPrayedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} prayed'**
  String dashboardQadhaPrayedCount(int count);

  /// No description provided for @dashboardRamadanNight.
  ///
  /// In en, this message translates to:
  /// **'Night {night} of 30'**
  String dashboardRamadanNight(int night);

  /// No description provided for @dashboardPercentComplete.
  ///
  /// In en, this message translates to:
  /// **'{percent}% complete'**
  String dashboardPercentComplete(int percent);

  /// No description provided for @dashboardNightsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No nights left} =1{1 night left} other{{count} nights left}}'**
  String dashboardNightsLeft(int count);

  /// No description provided for @dashboardHideWeek.
  ///
  /// In en, this message translates to:
  /// **'Hide Week {week} History'**
  String dashboardHideWeek(int week);

  /// No description provided for @dashboardSeeWeek.
  ///
  /// In en, this message translates to:
  /// **'See Week {week} History'**
  String dashboardSeeWeek(int week);

  /// No description provided for @dashboardNextOddNight.
  ///
  /// In en, this message translates to:
  /// **'Next odd: Night {night}'**
  String dashboardNextOddNight(int night);

  /// No description provided for @dashboardWeekShort.
  ///
  /// In en, this message translates to:
  /// **'Wk {week}'**
  String dashboardWeekShort(int week);

  /// No description provided for @dashboardWeekNights.
  ///
  /// In en, this message translates to:
  /// **'Week {week}  ·  Nights {start}–{end}'**
  String dashboardWeekNights(int week, int start, int end);

  /// No description provided for @dashboardNightShort.
  ///
  /// In en, this message translates to:
  /// **'N{night}'**
  String dashboardNightShort(int night);

  /// No description provided for @dashboardDayStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day streak!} other{{count} day streak!}}'**
  String dashboardDayStreak(int count);

  /// No description provided for @dashboardBarakahScore.
  ///
  /// In en, this message translates to:
  /// **'Barakah {score}%'**
  String dashboardBarakahScore(int score);

  /// No description provided for @dashboardWeeklyShare.
  ///
  /// In en, this message translates to:
  /// **'📿 My Weekly Barakah Report\n\n✨ Spiritual Score: {score}/100\n🏆 Level: {level}\n\n📊 This Week:\n• {dhikr} dhikr completed\n• {worshipTime} of Islamic time\n• {savedTime} saved from distractions\n• {streak} day streak 🔥\n\nMay Allah bless our efforts. 🤲\n\n#Barakah #IslamicProductivity #SukoonLauncher'**
  String dashboardWeeklyShare(
    int score,
    String level,
    int dhikr,
    String worshipTime,
    String savedTime,
    int streak,
  );

  /// No description provided for @libraryVerseCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 verse} other{{count} verses}}'**
  String libraryVerseCount(int count);

  /// No description provided for @libraryChapterCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chapter} other{{count} chapters}}'**
  String libraryChapterCount(int count);

  /// No description provided for @libraryHadithCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hadith} other{{count} hadiths}}'**
  String libraryHadithCount(int count);

  /// No description provided for @libraryDuaCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 supplication} other{{count} supplications}}'**
  String libraryDuaCount(int count);

  /// No description provided for @libraryUnitCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unit} other{{count} units}}'**
  String libraryUnitCount(int count);

  /// No description provided for @libraryReciteTimes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Recite once} other{Recite {count} times}}'**
  String libraryReciteTimes(int count);

  /// No description provided for @libraryReadCount.
  ///
  /// In en, this message translates to:
  /// **'{count} read'**
  String libraryReadCount(int count);

  /// No description provided for @libraryLoadedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} loaded'**
  String libraryLoadedCount(int count);

  /// No description provided for @libraryRemainingCount.
  ///
  /// In en, this message translates to:
  /// **'Load more · {count} remaining'**
  String libraryRemainingCount(int count);

  /// No description provided for @libraryQuestionProgress.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String libraryQuestionProgress(int current, int total);

  /// No description provided for @libraryCorrectScore.
  ///
  /// In en, this message translates to:
  /// **'{score}/{total} Correct'**
  String libraryCorrectScore(int score, int total);

  /// No description provided for @libraryUnitProgress.
  ///
  /// In en, this message translates to:
  /// **'Unit {current} / {total}'**
  String libraryUnitProgress(int current, int total);

  /// No description provided for @libraryChapterNumber.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}'**
  String libraryChapterNumber(int number);

  /// No description provided for @libraryHadithChapterNumber.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}'**
  String libraryHadithChapterNumber(int number);

  /// No description provided for @libraryReadMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min read'**
  String libraryReadMinutes(int count);

  /// No description provided for @librarySurahVerse.
  ///
  /// In en, this message translates to:
  /// **'{surah} · verse {verse}'**
  String librarySurahVerse(String surah, int verse);

  /// No description provided for @libraryGoToVerse.
  ///
  /// In en, this message translates to:
  /// **'Go to {reference}'**
  String libraryGoToVerse(String reference);

  /// No description provided for @librarySurahNumber.
  ///
  /// In en, this message translates to:
  /// **'Surah {number}'**
  String librarySurahNumber(int number);

  /// No description provided for @libraryDownloadProgress.
  ///
  /// In en, this message translates to:
  /// **'Downloading… {completed}/{total}'**
  String libraryDownloadProgress(int completed, int total);

  /// No description provided for @libraryTafseerDownloaded.
  ///
  /// In en, this message translates to:
  /// **'{edition} – Tafseer downloaded!'**
  String libraryTafseerDownloaded(String edition);

  /// No description provided for @libraryDeleteTranslation.
  ///
  /// In en, this message translates to:
  /// **'Delete {language} Translation?'**
  String libraryDeleteTranslation(String language);

  /// No description provided for @librarySavedToCollection.
  ///
  /// In en, this message translates to:
  /// **'Saved to {collection}'**
  String librarySavedToCollection(String collection);

  /// No description provided for @libraryNarratorChain.
  ///
  /// In en, this message translates to:
  /// **'Chain: {chain}'**
  String libraryNarratorChain(String chain);

  /// No description provided for @libraryBookLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load book'**
  String get libraryBookLoadError;

  /// No description provided for @libraryStudyAidDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'The summary, key learnings and quiz below are AI-generated study aids — not from the book — and may contain mistakes. Please verify against the text above and authentic sources.'**
  String get libraryStudyAidDisclaimer;

  /// No description provided for @libraryHisnulTitle1.
  ///
  /// In en, this message translates to:
  /// **'Opening morning remembrance'**
  String get libraryHisnulTitle1;

  /// No description provided for @libraryHisnulTitle2.
  ///
  /// In en, this message translates to:
  /// **'Morning tawhid and gratitude'**
  String get libraryHisnulTitle2;

  /// No description provided for @libraryHisnulTitle3.
  ///
  /// In en, this message translates to:
  /// **'Sayyid al-Istighfar – Master supplication for forgiveness'**
  String get libraryHisnulTitle3;

  /// No description provided for @libraryHisnulTitle4.
  ///
  /// In en, this message translates to:
  /// **'Morning testimony of faith (x4)'**
  String get libraryHisnulTitle4;

  /// No description provided for @libraryHisnulTitle5.
  ///
  /// In en, this message translates to:
  /// **'Morning gratitude for blessings'**
  String get libraryHisnulTitle5;

  /// No description provided for @libraryHisnulTitle6.
  ///
  /// In en, this message translates to:
  /// **'Morning surahs of protection (x3)'**
  String get libraryHisnulTitle6;

  /// No description provided for @libraryHisnulTitle7.
  ///
  /// In en, this message translates to:
  /// **'Contentment with Allah, Islam, and the Prophet'**
  String get libraryHisnulTitle7;

  /// No description provided for @libraryHisnulTitle8.
  ///
  /// In en, this message translates to:
  /// **'Opening evening remembrance'**
  String get libraryHisnulTitle8;

  /// No description provided for @libraryHisnulTitle9.
  ///
  /// In en, this message translates to:
  /// **'Evening tawhid and gratitude'**
  String get libraryHisnulTitle9;

  /// No description provided for @libraryHisnulTitle10.
  ///
  /// In en, this message translates to:
  /// **'Protection in the name of Allah (x3)'**
  String get libraryHisnulTitle10;

  /// No description provided for @libraryHisnulTitle11.
  ///
  /// In en, this message translates to:
  /// **'Evening testimony of faith (x4)'**
  String get libraryHisnulTitle11;

  /// No description provided for @libraryHisnulTitle12.
  ///
  /// In en, this message translates to:
  /// **'Seeking refuge from evil of creation (x3)'**
  String get libraryHisnulTitle12;

  /// No description provided for @libraryHisnulTitle13.
  ///
  /// In en, this message translates to:
  /// **'Evening Sayyid al-Istighfar'**
  String get libraryHisnulTitle13;

  /// No description provided for @libraryHisnulTitle14.
  ///
  /// In en, this message translates to:
  /// **'Evening surahs of protection (x3)'**
  String get libraryHisnulTitle14;

  /// No description provided for @libraryHisnulTitle15.
  ///
  /// In en, this message translates to:
  /// **'Seeking forgiveness and salutation of peace'**
  String get libraryHisnulTitle15;

  /// No description provided for @libraryHisnulTitle16.
  ///
  /// In en, this message translates to:
  /// **'Tahlil after salah'**
  String get libraryHisnulTitle16;

  /// No description provided for @libraryHisnulTitle17.
  ///
  /// In en, this message translates to:
  /// **'Post-salah tasbeeh, tahmid, and takbir'**
  String get libraryHisnulTitle17;

  /// No description provided for @libraryHisnulTitle18.
  ///
  /// In en, this message translates to:
  /// **'Ayat al-Kursi after every obligatory salah'**
  String get libraryHisnulTitle18;

  /// No description provided for @libraryHisnulTitle19.
  ///
  /// In en, this message translates to:
  /// **'Surahs after Fajr and Maghrib (x3)'**
  String get libraryHisnulTitle19;

  /// No description provided for @libraryHisnulTitle20.
  ///
  /// In en, this message translates to:
  /// **'Supplication for help in worship'**
  String get libraryHisnulTitle20;

  /// No description provided for @libraryHisnulTitle21.
  ///
  /// In en, this message translates to:
  /// **'Protection from cowardice, miserliness, and the grave'**
  String get libraryHisnulTitle21;

  /// No description provided for @libraryHisnulTitle22.
  ///
  /// In en, this message translates to:
  /// **'Upon waking from sleep'**
  String get libraryHisnulTitle22;

  /// No description provided for @libraryHisnulTitle23.
  ///
  /// In en, this message translates to:
  /// **'Before going to sleep'**
  String get libraryHisnulTitle23;

  /// No description provided for @libraryHisnulTitle24.
  ///
  /// In en, this message translates to:
  /// **'Protection from punishment before sleep (x3)'**
  String get libraryHisnulTitle24;

  /// No description provided for @libraryHisnulTitle25.
  ///
  /// In en, this message translates to:
  /// **'Tasbeeh, Tahmid, and Takbir before sleep'**
  String get libraryHisnulTitle25;

  /// No description provided for @libraryHisnulTitle26.
  ///
  /// In en, this message translates to:
  /// **'Three surahs before sleep (x3)'**
  String get libraryHisnulTitle26;

  /// No description provided for @libraryHisnulTitle27.
  ///
  /// In en, this message translates to:
  /// **'Ayat al-Kursi before sleeping'**
  String get libraryHisnulTitle27;

  /// No description provided for @libraryHisnulTitle28.
  ///
  /// In en, this message translates to:
  /// **'Glorification before sleep'**
  String get libraryHisnulTitle28;

  /// No description provided for @libraryHisnulTitle29.
  ///
  /// In en, this message translates to:
  /// **'Upon entering the home'**
  String get libraryHisnulTitle29;

  /// No description provided for @libraryHisnulTitle30.
  ///
  /// In en, this message translates to:
  /// **'Upon leaving the home'**
  String get libraryHisnulTitle30;

  /// No description provided for @libraryHisnulTitle31.
  ///
  /// In en, this message translates to:
  /// **'Protection of family and children'**
  String get libraryHisnulTitle31;

  /// No description provided for @libraryHisnulTitle32.
  ///
  /// In en, this message translates to:
  /// **'Before marital relations'**
  String get libraryHisnulTitle32;

  /// No description provided for @libraryHisnulTitle33.
  ///
  /// In en, this message translates to:
  /// **'Entering home greeting'**
  String get libraryHisnulTitle33;

  /// No description provided for @libraryHisnulTitle34.
  ///
  /// In en, this message translates to:
  /// **'Upon wearing new or any clothing'**
  String get libraryHisnulTitle34;

  /// No description provided for @libraryHisnulTitle35.
  ///
  /// In en, this message translates to:
  /// **'Congratulating someone on new clothing'**
  String get libraryHisnulTitle35;

  /// No description provided for @libraryHisnulTitle36.
  ///
  /// In en, this message translates to:
  /// **'Asking good from a new garment'**
  String get libraryHisnulTitle36;

  /// No description provided for @libraryHisnulTitle37.
  ///
  /// In en, this message translates to:
  /// **'Dua when looking in the mirror'**
  String get libraryHisnulTitle37;

  /// No description provided for @libraryHisnulTitle38.
  ///
  /// In en, this message translates to:
  /// **'Before entering the toilet'**
  String get libraryHisnulTitle38;

  /// No description provided for @libraryHisnulTitle39.
  ///
  /// In en, this message translates to:
  /// **'Upon exiting the toilet'**
  String get libraryHisnulTitle39;

  /// No description provided for @libraryHisnulTitle40.
  ///
  /// In en, this message translates to:
  /// **'Before performing wudu'**
  String get libraryHisnulTitle40;

  /// No description provided for @libraryHisnulTitle41.
  ///
  /// In en, this message translates to:
  /// **'Before eating'**
  String get libraryHisnulTitle41;

  /// No description provided for @libraryHisnulTitle42.
  ///
  /// In en, this message translates to:
  /// **'When forgetting to say Bismillah at the start'**
  String get libraryHisnulTitle42;

  /// No description provided for @libraryHisnulTitle43.
  ///
  /// In en, this message translates to:
  /// **'After eating'**
  String get libraryHisnulTitle43;

  /// No description provided for @libraryHisnulTitle44.
  ///
  /// In en, this message translates to:
  /// **'When breaking the fast'**
  String get libraryHisnulTitle44;

  /// No description provided for @libraryHisnulTitle45.
  ///
  /// In en, this message translates to:
  /// **'Supplication for the host who feeds you'**
  String get libraryHisnulTitle45;

  /// No description provided for @libraryHisnulTitle46.
  ///
  /// In en, this message translates to:
  /// **'Upon entering the mosque'**
  String get libraryHisnulTitle46;

  /// No description provided for @libraryHisnulTitle47.
  ///
  /// In en, this message translates to:
  /// **'Upon leaving the mosque'**
  String get libraryHisnulTitle47;

  /// No description provided for @libraryHisnulTitle48.
  ///
  /// In en, this message translates to:
  /// **'After hearing the adhan'**
  String get libraryHisnulTitle48;

  /// No description provided for @libraryHisnulTitle49.
  ///
  /// In en, this message translates to:
  /// **'Opening supplication of prayer (Istiftah)'**
  String get libraryHisnulTitle49;

  /// No description provided for @libraryHisnulTitle50.
  ///
  /// In en, this message translates to:
  /// **'Tasbeeh in ruku (x3)'**
  String get libraryHisnulTitle50;

  /// No description provided for @libraryHisnulTitle51.
  ///
  /// In en, this message translates to:
  /// **'Tasbeeh in sujud (x3)'**
  String get libraryHisnulTitle51;

  /// No description provided for @libraryHisnulTitle52.
  ///
  /// In en, this message translates to:
  /// **'The Tashahud'**
  String get libraryHisnulTitle52;

  /// No description provided for @libraryHisnulTitle53.
  ///
  /// In en, this message translates to:
  /// **'Upon riding a vehicle or starting a journey'**
  String get libraryHisnulTitle53;

  /// No description provided for @libraryHisnulTitle54.
  ///
  /// In en, this message translates to:
  /// **'Returning from a journey'**
  String get libraryHisnulTitle54;

  /// No description provided for @libraryHisnulTitle55.
  ///
  /// In en, this message translates to:
  /// **'Upon entering a new town or city'**
  String get libraryHisnulTitle55;

  /// No description provided for @libraryHisnulTitle56.
  ///
  /// In en, this message translates to:
  /// **'When stopping at a place during travel'**
  String get libraryHisnulTitle56;

  /// No description provided for @libraryHisnulTitle57.
  ///
  /// In en, this message translates to:
  /// **'Dua for protection during travel at night'**
  String get libraryHisnulTitle57;

  /// No description provided for @libraryHisnulTitle58.
  ///
  /// In en, this message translates to:
  /// **'Protection from being led astray'**
  String get libraryHisnulTitle58;

  /// No description provided for @libraryHisnulTitle59.
  ///
  /// In en, this message translates to:
  /// **'Protection from anxiety and grief'**
  String get libraryHisnulTitle59;

  /// No description provided for @libraryHisnulTitle60.
  ///
  /// In en, this message translates to:
  /// **'Dua of Yunus (as) in distress'**
  String get libraryHisnulTitle60;

  /// No description provided for @libraryHisnulTitle61.
  ///
  /// In en, this message translates to:
  /// **'Dua when afflicted by calamity'**
  String get libraryHisnulTitle61;

  /// No description provided for @libraryHisnulTitle62.
  ///
  /// In en, this message translates to:
  /// **'Reliance on Allah when overwhelmed'**
  String get libraryHisnulTitle62;

  /// No description provided for @libraryHisnulTitle63.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive dua for removing sadness'**
  String get libraryHisnulTitle63;

  /// No description provided for @libraryHisnulTitle64.
  ///
  /// In en, this message translates to:
  /// **'Dua when facing a difficult matter'**
  String get libraryHisnulTitle64;

  /// No description provided for @libraryHisnulTitle65.
  ///
  /// In en, this message translates to:
  /// **'Ruqyah – seeking cure from Allah'**
  String get libraryHisnulTitle65;

  /// No description provided for @libraryHisnulTitle66.
  ///
  /// In en, this message translates to:
  /// **'Ruqyah using Allah\'s name and refuge from pain (x7)'**
  String get libraryHisnulTitle66;

  /// No description provided for @libraryHisnulTitle67.
  ///
  /// In en, this message translates to:
  /// **'Visiting the sick'**
  String get libraryHisnulTitle67;

  /// No description provided for @libraryHisnulTitle68.
  ///
  /// In en, this message translates to:
  /// **'Ruqyah by Jibril (as)'**
  String get libraryHisnulTitle68;

  /// No description provided for @libraryHisnulTitle69.
  ///
  /// In en, this message translates to:
  /// **'Supplication for the deceased in funeral prayer'**
  String get libraryHisnulTitle69;

  /// No description provided for @libraryHisnulTitle70.
  ///
  /// In en, this message translates to:
  /// **'Closing the eyes of the deceased'**
  String get libraryHisnulTitle70;

  /// No description provided for @libraryHisnulTitle71.
  ///
  /// In en, this message translates to:
  /// **'Islamic greeting'**
  String get libraryHisnulTitle71;

  /// No description provided for @libraryHisnulTitle72.
  ///
  /// In en, this message translates to:
  /// **'Response to the Islamic greeting'**
  String get libraryHisnulTitle72;

  /// No description provided for @libraryHisnulTitle73.
  ///
  /// In en, this message translates to:
  /// **'When sneezing'**
  String get libraryHisnulTitle73;

  /// No description provided for @libraryHisnulTitle74.
  ///
  /// In en, this message translates to:
  /// **'When becoming angry'**
  String get libraryHisnulTitle74;

  /// No description provided for @libraryHisnulTitle75.
  ///
  /// In en, this message translates to:
  /// **'Thanking someone for a kindness'**
  String get libraryHisnulTitle75;

  /// No description provided for @libraryHisnulTitle76.
  ///
  /// In en, this message translates to:
  /// **'Responding to good news'**
  String get libraryHisnulTitle76;

  /// No description provided for @libraryHisnulTitle77.
  ///
  /// In en, this message translates to:
  /// **'Response to congratulations'**
  String get libraryHisnulTitle77;

  /// No description provided for @libraryHisnulTitle78.
  ///
  /// In en, this message translates to:
  /// **'Protection from harmful knowledge'**
  String get libraryHisnulTitle78;

  /// No description provided for @libraryHisnulTitle79.
  ///
  /// In en, this message translates to:
  /// **'Asking for beneficial knowledge and pure sustenance'**
  String get libraryHisnulTitle79;

  /// No description provided for @libraryHisnulTitle80.
  ///
  /// In en, this message translates to:
  /// **'Protection from the evil eye'**
  String get libraryHisnulTitle80;

  /// No description provided for @libraryHisnulTitle81.
  ///
  /// In en, this message translates to:
  /// **'Morning supplication for protection of the day'**
  String get libraryHisnulTitle81;

  /// No description provided for @libraryHisnulTitle82.
  ///
  /// In en, this message translates to:
  /// **'Seeking refuge from the punishment of the grave'**
  String get libraryHisnulTitle82;

  /// No description provided for @libraryHisnulTitle83.
  ///
  /// In en, this message translates to:
  /// **'Glorification with praise (x100)'**
  String get libraryHisnulTitle83;

  /// No description provided for @libraryHisnulTitle84.
  ///
  /// In en, this message translates to:
  /// **'The two phrases beloved to the Most Merciful'**
  String get libraryHisnulTitle84;

  /// No description provided for @libraryHisnulTitle85.
  ///
  /// In en, this message translates to:
  /// **'Tahlil – best of dhikr (x100)'**
  String get libraryHisnulTitle85;

  /// No description provided for @libraryHisnulTitle86.
  ///
  /// In en, this message translates to:
  /// **'Complete glorification phrase'**
  String get libraryHisnulTitle86;

  /// No description provided for @libraryHisnulTitle87.
  ///
  /// In en, this message translates to:
  /// **'Seeking forgiveness and acceptance of repentance'**
  String get libraryHisnulTitle87;

  /// No description provided for @libraryHisnulTitle88.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive dua for this world and the hereafter'**
  String get libraryHisnulTitle88;

  /// No description provided for @libraryHisnulTitle89.
  ///
  /// In en, this message translates to:
  /// **'Istighfar – seeking forgiveness throughout the day'**
  String get libraryHisnulTitle89;

  /// No description provided for @libraryHisnulTitle90.
  ///
  /// In en, this message translates to:
  /// **'Glorification in the closing of a gathering (Kaffaratul-Majlis)'**
  String get libraryHisnulTitle90;

  /// No description provided for @libraryContentLabel1.
  ///
  /// In en, this message translates to:
  /// **'Morning Remembrance'**
  String get libraryContentLabel1;

  /// No description provided for @libraryContentLabel2.
  ///
  /// In en, this message translates to:
  /// **'Evening Remembrance'**
  String get libraryContentLabel2;

  /// No description provided for @libraryContentLabel3.
  ///
  /// In en, this message translates to:
  /// **'Seeking Protection (Morning)'**
  String get libraryContentLabel3;

  /// No description provided for @libraryContentLabel4.
  ///
  /// In en, this message translates to:
  /// **'Seeking Refuge'**
  String get libraryContentLabel4;

  /// No description provided for @libraryContentLabel5.
  ///
  /// In en, this message translates to:
  /// **'Protection from Evil'**
  String get libraryContentLabel5;

  /// No description provided for @libraryContentLabel6.
  ///
  /// In en, this message translates to:
  /// **'Before Sleeping'**
  String get libraryContentLabel6;

  /// No description provided for @libraryContentLabel7.
  ///
  /// In en, this message translates to:
  /// **'Sleeping Dua'**
  String get libraryContentLabel7;

  /// No description provided for @libraryContentLabel8.
  ///
  /// In en, this message translates to:
  /// **'Upon Waking Up'**
  String get libraryContentLabel8;

  /// No description provided for @libraryContentLabel9.
  ///
  /// In en, this message translates to:
  /// **'Before Eating'**
  String get libraryContentLabel9;

  /// No description provided for @libraryContentLabel10.
  ///
  /// In en, this message translates to:
  /// **'After Eating'**
  String get libraryContentLabel10;

  /// No description provided for @libraryContentLabel11.
  ///
  /// In en, this message translates to:
  /// **'When Forgetting Bismillah'**
  String get libraryContentLabel11;

  /// No description provided for @libraryContentLabel12.
  ///
  /// In en, this message translates to:
  /// **'After Drinking Water'**
  String get libraryContentLabel12;

  /// No description provided for @libraryContentLabel13.
  ///
  /// In en, this message translates to:
  /// **'Starting a Journey'**
  String get libraryContentLabel13;

  /// No description provided for @libraryContentLabel14.
  ///
  /// In en, this message translates to:
  /// **'Returning from Travel'**
  String get libraryContentLabel14;

  /// No description provided for @libraryContentLabel15.
  ///
  /// In en, this message translates to:
  /// **'Entering a Town or City'**
  String get libraryContentLabel15;

  /// No description provided for @libraryContentLabel16.
  ///
  /// In en, this message translates to:
  /// **'Seeking Forgiveness (Sayyidul Istighfar)'**
  String get libraryContentLabel16;

  /// No description provided for @libraryContentLabel17.
  ///
  /// In en, this message translates to:
  /// **'Simple Istighfar'**
  String get libraryContentLabel17;

  /// No description provided for @libraryContentLabel18.
  ///
  /// In en, this message translates to:
  /// **'For Anxiety and Sorrow'**
  String get libraryContentLabel18;

  /// No description provided for @libraryContentLabel19.
  ///
  /// In en, this message translates to:
  /// **'In Times of Distress'**
  String get libraryContentLabel19;

  /// No description provided for @libraryContentLabel20.
  ///
  /// In en, this message translates to:
  /// **'For Guidance'**
  String get libraryContentLabel20;

  /// No description provided for @libraryContentLabel21.
  ///
  /// In en, this message translates to:
  /// **'Istikhara (Seeking Guidance)'**
  String get libraryContentLabel21;

  /// No description provided for @libraryContentLabel22.
  ///
  /// In en, this message translates to:
  /// **'Expressing Gratitude'**
  String get libraryContentLabel22;

  /// No description provided for @libraryContentLabel23.
  ///
  /// In en, this message translates to:
  /// **'When Seeing Someone in Trial'**
  String get libraryContentLabel23;

  /// No description provided for @libraryContentLabel24.
  ///
  /// In en, this message translates to:
  /// **'Upon Receiving Good News'**
  String get libraryContentLabel24;

  /// No description provided for @libraryContentLabel25.
  ///
  /// In en, this message translates to:
  /// **'For Good Health'**
  String get libraryContentLabel25;

  /// No description provided for @libraryContentLabel26.
  ///
  /// In en, this message translates to:
  /// **'For Healing'**
  String get libraryContentLabel26;

  /// No description provided for @libraryContentLabel27.
  ///
  /// In en, this message translates to:
  /// **'Visiting the Sick'**
  String get libraryContentLabel27;

  /// No description provided for @libraryContentLabel28.
  ///
  /// In en, this message translates to:
  /// **'Seeking Beneficial Knowledge'**
  String get libraryContentLabel28;

  /// No description provided for @libraryContentLabel29.
  ///
  /// In en, this message translates to:
  /// **'Increase in Knowledge'**
  String get libraryContentLabel29;

  /// No description provided for @libraryContentLabel30.
  ///
  /// In en, this message translates to:
  /// **'Before Studying'**
  String get libraryContentLabel30;

  /// No description provided for @libraryContentLabel31.
  ///
  /// In en, this message translates to:
  /// **'Dua for Suhoor'**
  String get libraryContentLabel31;

  /// No description provided for @libraryContentLabel32.
  ///
  /// In en, this message translates to:
  /// **'Dua for Breaking Fast (Iftar)'**
  String get libraryContentLabel32;

  /// No description provided for @libraryContentLabel33.
  ///
  /// In en, this message translates to:
  /// **'Short Iftar Dua'**
  String get libraryContentLabel33;

  /// No description provided for @libraryContentLabel34.
  ///
  /// In en, this message translates to:
  /// **'Before Breaking Fast'**
  String get libraryContentLabel34;

  /// No description provided for @libraryContentLabel35.
  ///
  /// In en, this message translates to:
  /// **'Laylatul Qadr - Best Dua'**
  String get libraryContentLabel35;

  /// No description provided for @libraryContentLabel36.
  ///
  /// In en, this message translates to:
  /// **'During Ramadan'**
  String get libraryContentLabel36;

  /// No description provided for @libraryContentLabel37.
  ///
  /// In en, this message translates to:
  /// **'For Accepted Fasting'**
  String get libraryContentLabel37;

  /// No description provided for @libraryContentLabel38.
  ///
  /// In en, this message translates to:
  /// **'After Taraweeh Prayer'**
  String get libraryContentLabel38;

  /// No description provided for @libraryContentLabel39.
  ///
  /// In en, this message translates to:
  /// **'Seeking Forgiveness in Ramadan'**
  String get libraryContentLabel39;

  /// No description provided for @libraryContentLabel40.
  ///
  /// In en, this message translates to:
  /// **'Last Ten Nights of Ramadan'**
  String get libraryContentLabel40;

  /// No description provided for @libraryContentLabel41.
  ///
  /// In en, this message translates to:
  /// **'For Parents'**
  String get libraryContentLabel41;

  /// No description provided for @libraryContentLabel42.
  ///
  /// In en, this message translates to:
  /// **'For Spouse and Children'**
  String get libraryContentLabel42;

  /// No description provided for @libraryContentLabel43.
  ///
  /// In en, this message translates to:
  /// **'For Righteous Offspring'**
  String get libraryContentLabel43;

  /// No description provided for @libraryContentLabel44.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive Dua'**
  String get libraryContentLabel44;

  /// No description provided for @libraryContentLabel45.
  ///
  /// In en, this message translates to:
  /// **'For All Good'**
  String get libraryContentLabel45;

  /// No description provided for @libraryContentLabel46.
  ///
  /// In en, this message translates to:
  /// **'For Steadfastness'**
  String get libraryContentLabel46;

  /// No description provided for @libraryContentLabel47.
  ///
  /// In en, this message translates to:
  /// **'Entering the Masjid'**
  String get libraryContentLabel47;

  /// No description provided for @libraryContentLabel48.
  ///
  /// In en, this message translates to:
  /// **'Leaving the Masjid'**
  String get libraryContentLabel48;

  /// No description provided for @libraryContentLabel49.
  ///
  /// In en, this message translates to:
  /// **'Takbir after Tasleem'**
  String get libraryContentLabel49;

  /// No description provided for @libraryContentLabel50.
  ///
  /// In en, this message translates to:
  /// **'Istighfar (3 times)'**
  String get libraryContentLabel50;

  /// No description provided for @libraryContentLabel51.
  ///
  /// In en, this message translates to:
  /// **'Peace and Glory'**
  String get libraryContentLabel51;

  /// No description provided for @libraryContentLabel52.
  ///
  /// In en, this message translates to:
  /// **'Tawheed Declaration'**
  String get libraryContentLabel52;

  /// No description provided for @libraryContentLabel53.
  ///
  /// In en, this message translates to:
  /// **'Nullifying Dua'**
  String get libraryContentLabel53;

  /// No description provided for @libraryContentLabel54.
  ///
  /// In en, this message translates to:
  /// **'Seeking Forgiveness and Help'**
  String get libraryContentLabel54;

  /// No description provided for @libraryContentLabel55.
  ///
  /// In en, this message translates to:
  /// **'Subhanallah (33 times)'**
  String get libraryContentLabel55;

  /// No description provided for @libraryContentLabel56.
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah (33 times)'**
  String get libraryContentLabel56;

  /// No description provided for @libraryContentLabel57.
  ///
  /// In en, this message translates to:
  /// **'Allahu Akbar (33 times)'**
  String get libraryContentLabel57;

  /// No description provided for @libraryContentLabel58.
  ///
  /// In en, this message translates to:
  /// **'Completing to 100'**
  String get libraryContentLabel58;

  /// No description provided for @libraryContentLabel59.
  ///
  /// In en, this message translates to:
  /// **'Ayatul Kursi'**
  String get libraryContentLabel59;

  /// No description provided for @libraryContentLabel60.
  ///
  /// In en, this message translates to:
  /// **'Darood Ibrahim'**
  String get libraryContentLabel60;

  /// No description provided for @libraryContentLabel61.
  ///
  /// In en, this message translates to:
  /// **'Simple Salawat'**
  String get libraryContentLabel61;

  /// No description provided for @libraryContentLabel62.
  ///
  /// In en, this message translates to:
  /// **'Darood Lakhi (100,000 rewards)'**
  String get libraryContentLabel62;

  /// No description provided for @libraryContentLabel63.
  ///
  /// In en, this message translates to:
  /// **'Durood Tunajjina (Dua of Safety)'**
  String get libraryContentLabel63;

  /// No description provided for @libraryContentLabel64.
  ///
  /// In en, this message translates to:
  /// **'Durood Nariya (Dua of Light)'**
  String get libraryContentLabel64;

  /// No description provided for @libraryContentLabel65.
  ///
  /// In en, this message translates to:
  /// **'Friday Special Darood'**
  String get libraryContentLabel65;

  /// No description provided for @libraryContentLabel66.
  ///
  /// In en, this message translates to:
  /// **'Morning & Evening Darood'**
  String get libraryContentLabel66;

  /// No description provided for @libraryContentLabel67.
  ///
  /// In en, this message translates to:
  /// **'Sahih al-Bukhari'**
  String get libraryContentLabel67;

  /// No description provided for @libraryContentLabel68.
  ///
  /// In en, this message translates to:
  /// **'Sahih Muslim'**
  String get libraryContentLabel68;

  /// No description provided for @libraryContentLabel69.
  ///
  /// In en, this message translates to:
  /// **'Sunan Abu Dawud'**
  String get libraryContentLabel69;

  /// No description provided for @libraryContentLabel70.
  ///
  /// In en, this message translates to:
  /// **'Jami at-Tirmidhi'**
  String get libraryContentLabel70;

  /// No description provided for @libraryContentLabel71.
  ///
  /// In en, this message translates to:
  /// **'Sunan an-Nasa\'i'**
  String get libraryContentLabel71;

  /// No description provided for @libraryContentLabel72.
  ///
  /// In en, this message translates to:
  /// **'Sunan Ibn Majah'**
  String get libraryContentLabel72;

  /// No description provided for @libraryContentLabel73.
  ///
  /// In en, this message translates to:
  /// **'Bukhari'**
  String get libraryContentLabel73;

  /// No description provided for @libraryContentLabel74.
  ///
  /// In en, this message translates to:
  /// **'Muslim'**
  String get libraryContentLabel74;

  /// No description provided for @libraryContentLabel75.
  ///
  /// In en, this message translates to:
  /// **'Abu Dawud'**
  String get libraryContentLabel75;

  /// No description provided for @libraryContentLabel76.
  ///
  /// In en, this message translates to:
  /// **'Tirmidhi'**
  String get libraryContentLabel76;

  /// No description provided for @libraryContentLabel77.
  ///
  /// In en, this message translates to:
  /// **'Nasa\'i'**
  String get libraryContentLabel77;

  /// No description provided for @libraryContentLabel78.
  ///
  /// In en, this message translates to:
  /// **'Ibn Majah'**
  String get libraryContentLabel78;

  /// No description provided for @libraryContentLabel79.
  ///
  /// In en, this message translates to:
  /// **'Da\'if'**
  String get libraryContentLabel79;

  /// No description provided for @libraryContentLabel80.
  ///
  /// In en, this message translates to:
  /// **'Ungraded'**
  String get libraryContentLabel80;

  /// No description provided for @libraryContentLabel81.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get libraryContentLabel81;

  /// No description provided for @libraryContentLabel82.
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get libraryContentLabel82;

  /// No description provided for @libraryContentLabel83.
  ///
  /// In en, this message translates to:
  /// **'Charity'**
  String get libraryContentLabel83;

  /// No description provided for @libraryContentLabel84.
  ///
  /// In en, this message translates to:
  /// **'Hajj'**
  String get libraryContentLabel84;

  /// No description provided for @libraryContentLabel85.
  ///
  /// In en, this message translates to:
  /// **'Character'**
  String get libraryContentLabel85;

  /// No description provided for @libraryContentLabel86.
  ///
  /// In en, this message translates to:
  /// **'Knowledge'**
  String get libraryContentLabel86;

  /// No description provided for @libraryContentLabel87.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get libraryContentLabel87;

  /// No description provided for @libraryContentLabel88.
  ///
  /// In en, this message translates to:
  /// **'Faith'**
  String get libraryContentLabel88;

  /// No description provided for @libraryContentLabel89.
  ///
  /// In en, this message translates to:
  /// **'Jihad'**
  String get libraryContentLabel89;

  /// No description provided for @libraryContentLabel90.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get libraryContentLabel90;

  /// No description provided for @libraryContentLabel91.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get libraryContentLabel91;

  /// No description provided for @libraryContentLabel92.
  ///
  /// In en, this message translates to:
  /// **'Marriage'**
  String get libraryContentLabel92;

  /// No description provided for @libraryContentLabel93.
  ///
  /// In en, this message translates to:
  /// **'Supplication'**
  String get libraryContentLabel93;

  /// No description provided for @libraryContentLabel94.
  ///
  /// In en, this message translates to:
  /// **'Manners'**
  String get libraryContentLabel94;

  /// No description provided for @libraryContentLabel95.
  ///
  /// In en, this message translates to:
  /// **'Prophethood'**
  String get libraryContentLabel95;

  /// No description provided for @libraryContentLabel96.
  ///
  /// In en, this message translates to:
  /// **'Follow your device setting'**
  String get libraryContentLabel96;

  /// No description provided for @libraryContentLabel97.
  ///
  /// In en, this message translates to:
  /// **'Always use light mode'**
  String get libraryContentLabel97;

  /// No description provided for @libraryContentLabel98.
  ///
  /// In en, this message translates to:
  /// **'Always use dark mode'**
  String get libraryContentLabel98;

  /// No description provided for @backupFileAccessError.
  ///
  /// In en, this message translates to:
  /// **'Could not access the file.'**
  String get backupFileAccessError;

  /// No description provided for @backupFileMissing.
  ///
  /// In en, this message translates to:
  /// **'File not found.'**
  String get backupFileMissing;

  /// No description provided for @backupInvalidFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid backup file format.'**
  String get backupInvalidFormat;

  /// No description provided for @backupInvalidApp.
  ///
  /// In en, this message translates to:
  /// **'This is not a valid Sukoon Launcher backup.'**
  String get backupInvalidApp;

  /// No description provided for @backupNewerVersion.
  ///
  /// In en, this message translates to:
  /// **'This backup is from a newer app version. Please update the app.'**
  String get backupNewerVersion;

  /// No description provided for @backupRestoreError.
  ///
  /// In en, this message translates to:
  /// **'Could not restore this backup. Please check the file and try again.'**
  String get backupRestoreError;

  /// No description provided for @backupUnknownDate.
  ///
  /// In en, this message translates to:
  /// **'Unknown date'**
  String get backupUnknownDate;

  /// No description provided for @backupPrayerRecords.
  ///
  /// In en, this message translates to:
  /// **'Prayer Records'**
  String get backupPrayerRecords;

  /// No description provided for @backupDhikrCount.
  ///
  /// In en, this message translates to:
  /// **'Total Dhikr Count'**
  String get backupDhikrCount;

  /// No description provided for @backupNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get backupNotes;

  /// No description provided for @backupTodos.
  ///
  /// In en, this message translates to:
  /// **'Todos'**
  String get backupTodos;

  /// No description provided for @backupEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get backupEvents;

  /// No description provided for @backupDoubts.
  ///
  /// In en, this message translates to:
  /// **'Academic Doubts'**
  String get backupDoubts;

  /// No description provided for @backupBlockRules.
  ///
  /// In en, this message translates to:
  /// **'Block Rules'**
  String get backupBlockRules;

  /// No description provided for @backupSavedVerses.
  ///
  /// In en, this message translates to:
  /// **'Saved Verses'**
  String get backupSavedVerses;

  /// No description provided for @backupCharityEntries.
  ///
  /// In en, this message translates to:
  /// **'Charity Entries'**
  String get backupCharityEntries;

  /// No description provided for @dhikrNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Dhikr Counter'**
  String get dhikrNotificationTitle;

  /// No description provided for @dhikrNotificationStart.
  ///
  /// In en, this message translates to:
  /// **'Tap to count SubhanAllah'**
  String get dhikrNotificationStart;

  /// No description provided for @dhikrNotificationTap.
  ///
  /// In en, this message translates to:
  /// **'Tap to start counting'**
  String get dhikrNotificationTap;

  /// No description provided for @dhikrNotificationSubhanComplete.
  ///
  /// In en, this message translates to:
  /// **'SubhanAllah complete! Continue for more'**
  String get dhikrNotificationSubhanComplete;

  /// No description provided for @dhikrNotificationComplete.
  ///
  /// In en, this message translates to:
  /// **'Tasbih Complete! MashaAllah ✨'**
  String get dhikrNotificationComplete;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored {categories} data categories and {settings} settings.\nBackup from: {date}'**
  String backupRestored(int categories, int settings, String date);

  /// No description provided for @dhikrNotificationRemaining.
  ///
  /// In en, this message translates to:
  /// **'{dhikr} • {count, plural, =1{1 remaining} other{{count} remaining}}'**
  String dhikrNotificationRemaining(String dhikr, int count);

  /// No description provided for @dhikrNotificationToday.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 counted today 🌟} other{{count} counted today 🌟}}'**
  String dhikrNotificationToday(int count);

  /// No description provided for @calendarHijriDate.
  ///
  /// In en, this message translates to:
  /// **'{date} AH'**
  String calendarHijriDate(String date);

  /// No description provided for @calendarSourceLanguageNotice.
  ///
  /// In en, this message translates to:
  /// **'Source content is shown in its original English.'**
  String get calendarSourceLanguageNotice;

  /// No description provided for @calendarCategoryWorship.
  ///
  /// In en, this message translates to:
  /// **'Worship'**
  String get calendarCategoryWorship;

  /// No description provided for @calendarCategoryBattle.
  ///
  /// In en, this message translates to:
  /// **'Battle'**
  String get calendarCategoryBattle;

  /// No description provided for @calendarCategoryHistorical.
  ///
  /// In en, this message translates to:
  /// **'Historical'**
  String get calendarCategoryHistorical;

  /// No description provided for @calendarCategoryProphet.
  ///
  /// In en, this message translates to:
  /// **'Prophet’s Life'**
  String get calendarCategoryProphet;

  /// No description provided for @calendarCategoryCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendarCategoryCalendar;

  /// No description provided for @libraryBookLanguageNotice.
  ///
  /// In en, this message translates to:
  /// **'Book language is independent of the app language. This book is available in English and Roman Urdu.'**
  String get libraryBookLanguageNotice;

  /// No description provided for @libraryHisnulTitle91.
  ///
  /// In en, this message translates to:
  /// **'Upon sighting the Ramadan crescent moon'**
  String get libraryHisnulTitle91;

  /// No description provided for @libraryHisnulTitle92.
  ///
  /// In en, this message translates to:
  /// **'Breaking the fast at Iftar'**
  String get libraryHisnulTitle92;

  /// No description provided for @libraryHisnulTitle93.
  ///
  /// In en, this message translates to:
  /// **'When someone abuses you while fasting'**
  String get libraryHisnulTitle93;

  /// No description provided for @libraryHisnulTitle94.
  ///
  /// In en, this message translates to:
  /// **'Seeking Laylatul Qadr in the last 10 nights'**
  String get libraryHisnulTitle94;

  /// No description provided for @libraryHisnulTitle95.
  ///
  /// In en, this message translates to:
  /// **'Eid Takbir'**
  String get libraryHisnulTitle95;

  /// No description provided for @libraryHisnulTitle96.
  ///
  /// In en, this message translates to:
  /// **'Eid greeting to a fellow Muslim'**
  String get libraryHisnulTitle96;

  /// No description provided for @libraryHisnulTitle97.
  ///
  /// In en, this message translates to:
  /// **'Witr Qunut — supplication in the last rak\'ah'**
  String get libraryHisnulTitle97;

  /// No description provided for @libraryHisnulTitle98.
  ///
  /// In en, this message translates to:
  /// **'Abundant istighfar in Ramadan'**
  String get libraryHisnulTitle98;

  /// No description provided for @libraryHisnulTitle99.
  ///
  /// In en, this message translates to:
  /// **'Tasbih of Ramadan nights — abundant in Tarawih'**
  String get libraryHisnulTitle99;

  /// No description provided for @libraryHisnulTitle100.
  ///
  /// In en, this message translates to:
  /// **'Supplication when hearing Fajr adhan in Ramadan'**
  String get libraryHisnulTitle100;

  /// No description provided for @libraryHisnulTitle101.
  ///
  /// In en, this message translates to:
  /// **'Dua for a fasting person who eats at your table'**
  String get libraryHisnulTitle101;

  /// No description provided for @libraryHisnulTitle102.
  ///
  /// In en, this message translates to:
  /// **'Dua at the completion of Ramadan'**
  String get libraryHisnulTitle102;

  /// No description provided for @libraryAfterlife.
  ///
  /// In en, this message translates to:
  /// **'Afterlife'**
  String get libraryAfterlife;

  /// No description provided for @libraryHadithBookNumber.
  ///
  /// In en, this message translates to:
  /// **'Book {number}'**
  String libraryHadithBookNumber(int number);

  /// No description provided for @librarySurahTitle.
  ///
  /// In en, this message translates to:
  /// **'Surah {name}'**
  String librarySurahTitle(String name);

  /// No description provided for @hijriMonth1.
  ///
  /// In en, this message translates to:
  /// **'Muharram'**
  String get hijriMonth1;

  /// No description provided for @hijriMonth2.
  ///
  /// In en, this message translates to:
  /// **'Safar'**
  String get hijriMonth2;

  /// No description provided for @hijriMonth3.
  ///
  /// In en, this message translates to:
  /// **'Rabi al-Awwal'**
  String get hijriMonth3;

  /// No description provided for @hijriMonth4.
  ///
  /// In en, this message translates to:
  /// **'Rabi al-Thani'**
  String get hijriMonth4;

  /// No description provided for @hijriMonth5.
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Ula'**
  String get hijriMonth5;

  /// No description provided for @hijriMonth6.
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Akhirah'**
  String get hijriMonth6;

  /// No description provided for @hijriMonth7.
  ///
  /// In en, this message translates to:
  /// **'Rajab'**
  String get hijriMonth7;

  /// No description provided for @hijriMonth8.
  ///
  /// In en, this message translates to:
  /// **'Sha\'ban'**
  String get hijriMonth8;

  /// No description provided for @hijriMonth9.
  ///
  /// In en, this message translates to:
  /// **'Ramadan'**
  String get hijriMonth9;

  /// No description provided for @hijriMonth10.
  ///
  /// In en, this message translates to:
  /// **'Shawwal'**
  String get hijriMonth10;

  /// No description provided for @hijriMonth11.
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Qadah'**
  String get hijriMonth11;

  /// No description provided for @hijriMonth12.
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Hijjah'**
  String get hijriMonth12;

  /// No description provided for @contentEnglishFallback.
  ///
  /// In en, this message translates to:
  /// **'Original English translation. A verified Indonesian translation is not available.'**
  String get contentEnglishFallback;

  /// Label for religious source content whose language is selected separately from the app language. Never translate the source text automatically.
  ///
  /// In en, this message translates to:
  /// **'Content language: {language}. The source language is independent of the app language.'**
  String contentLanguageNotice(String language);

  /// No description provided for @contentSourceLanguage.
  ///
  /// In en, this message translates to:
  /// **'Original source language'**
  String get contentSourceLanguage;

  /// No description provided for @clockWordHeader.
  ///
  /// In en, this message translates to:
  /// **'It is'**
  String get clockWordHeader;

  /// No description provided for @clockWordOnHour.
  ///
  /// In en, this message translates to:
  /// **'o’clock'**
  String get clockWordOnHour;

  /// No description provided for @clockWordMorning.
  ///
  /// In en, this message translates to:
  /// **'in the morning'**
  String get clockWordMorning;

  /// No description provided for @clockWordMidday.
  ///
  /// In en, this message translates to:
  /// **'in the afternoon'**
  String get clockWordMidday;

  /// No description provided for @clockWordAfternoon.
  ///
  /// In en, this message translates to:
  /// **'in the evening'**
  String get clockWordAfternoon;

  /// No description provided for @clockWordNight.
  ///
  /// In en, this message translates to:
  /// **'at night'**
  String get clockWordNight;

  /// No description provided for @clockNumberWords.
  ///
  /// In en, this message translates to:
  /// **'zero|one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|thirteen|fourteen|fifteen|sixteen|seventeen|eighteen|nineteen'**
  String get clockNumberWords;

  /// No description provided for @clockWordTens.
  ///
  /// In en, this message translates to:
  /// **'tens'**
  String get clockWordTens;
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
      <String>['ar', 'en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
