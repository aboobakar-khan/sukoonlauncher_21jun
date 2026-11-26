// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get seerahHighlightsNotes => 'Highlights & Notes';

  @override
  String get seerahAnnotationsEmpty => 'Your saved passages will appear here.';

  @override
  String get seerahAnnotationNote => 'Personal note';

  @override
  String get seerahAddNote => 'Add note';

  @override
  String get seerahNoteHint => 'Write a personal note…';

  @override
  String get seerahRemoveNote => 'Delete note';

  @override
  String get seerahRemoveHighlight => 'Remove highlight';

  @override
  String get seerahDeleteAnnotation => 'Delete annotation';

  @override
  String get seerahAnnotationSaveError =>
      'Could not save your changes. Try again.';

  @override
  String get seerahAnnotationsLoadError =>
      'Could not load your saved passages.';

  @override
  String get seerahAnnotationPassageUnavailable =>
      'Original passage unavailable';

  @override
  String get seerahHighlighter => 'Highlighter';

  @override
  String get seerahYellow => 'Yellow';

  @override
  String get seerahGreen => 'Green';

  @override
  String get seerahBlue => 'Blue';

  @override
  String get seerahPink => 'Pink';

  @override
  String get seerahOrange => 'Orange';

  @override
  String get seerahAnnotationSaved => 'Passage saved';

  @override
  String get seerahIntroduction => 'Introduction';

  @override
  String get seerahIntroductionSubtitle =>
      'About Seerah, the book and its author';

  @override
  String get seerahIntroductionWhyStudy => 'The importance of studying Seerah';

  @override
  String get seerahIntroductionAboutBook => 'The Sealed Nectar and its author';

  @override
  String get seerahIntroductionAuthorPreface => 'The original author’s preface';

  @override
  String get seerahIntroductionPending => 'Published texts awaiting permission';

  @override
  String get seerahIntroductionPendingDetail =>
      'The introductory texts will appear here after their published sources and redistribution permissions have been verified.';

  @override
  String get seerahIntroductionLoadError => 'Could not load the introduction.';

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get appearanceLight => 'Light';

  @override
  String get appearanceDark => 'Dark';

  @override
  String get appearanceDescription => 'Choose a look for every screen.';

  @override
  String get seerahBeginReading => 'Begin reading';

  @override
  String get seerahYourPlace => 'Your place';

  @override
  String get seerahAvailable => 'Available';

  @override
  String get seerahAllChapters => 'All chapters';

  @override
  String get seerahSearchHint => 'Find a chapter or topic';

  @override
  String get seerahNoResults => 'No matching chapters or topics.';

  @override
  String seerahAvailableChapters(int available, int total) {
    return '$available of $total chapters available';
  }

  @override
  String seerahReadingProgress(int completed, int total) {
    return '$completed of $total sections read';
  }

  @override
  String get seerahStudyAids => 'Study aids';

  @override
  String get seerahNextSection => 'Next section';

  @override
  String get seerahPreviousSection => 'Previous section';

  @override
  String get seerahFinishReading => 'Finish reading';

  @override
  String get seerahReadingComplete => 'Reading complete';

  @override
  String get seerahReadingCompleteBody =>
      'You have reached the end of the available chapters. You can revisit any section from the contents.';

  @override
  String get seerahBackToLibrary => 'Back to Seerah';

  @override
  String get seerahCorrectAnswer => 'Correct';

  @override
  String get seerahIncorrectAnswer => 'Not quite';

  @override
  String get seerahNextQuestion => 'Next question';

  @override
  String get seerahQuizResults => 'Your result';

  @override
  String seerahSectionProgress(int current, int total) {
    return 'Section $current of $total';
  }

  @override
  String get appTitle => 'Sukoon Launcher';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonReset => 'Reset';

  @override
  String get commonDone => 'Done';

  @override
  String get commonTotal => 'Total';

  @override
  String get commonOk => 'OK';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonEnable => 'Enable';

  @override
  String get commonGrantAccess => 'Grant Access';

  @override
  String get commonLater => 'Later';

  @override
  String get commonSetNow => 'Set Now';

  @override
  String get commonClose => 'Close';

  @override
  String get commonBack => 'Back';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonSearchApps => 'Search apps…';

  @override
  String get commonClearAll => 'Clear all';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonCreate => 'Create';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonSkip => 'Skip';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get commonError => 'Error';

  @override
  String get commonOff => 'Off';

  @override
  String get commonOn => 'On';

  @override
  String get commonActive => 'Active';

  @override
  String get commonAll => 'All';

  @override
  String get commonNone => 'None';

  @override
  String get commonToday => 'Today';

  @override
  String get commonTomorrow => 'Tomorrow';

  @override
  String get commonYesterday => 'Yesterday';

  @override
  String commonMinutesShort(int count) {
    return '${count}m';
  }

  @override
  String commonMinutesLong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String commonHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get languageSettingTitle => 'Language';

  @override
  String get languageSettingSubtitle => 'Choose app language';

  @override
  String get languageSystemDefault => 'System default';

  @override
  String get languageSystemDefaultDesc => 'Follow your device language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle => 'Customize your experience';

  @override
  String get settingsSectionAppearance => 'APPEARANCE';

  @override
  String get settingsSectionGestures => 'GESTURES';

  @override
  String get settingsSectionWidgets => 'WIDGETS';

  @override
  String get settingsSectionDigitalWellbeing => 'DIGITAL WELLBEING';

  @override
  String get settingsSectionSystem => 'SYSTEM';

  @override
  String get settingsSectionSupport => 'SUPPORT';

  @override
  String get settingsSectionData => 'DATA';

  @override
  String get settingsSectionHadithOffline => 'HADITH OFFLINE';

  @override
  String get settingsSectionAbout => 'ABOUT';

  @override
  String get settingsThemeColor => 'Theme Color';

  @override
  String get settingsWallpaper => 'Wallpaper';

  @override
  String get settingsFontStyle => 'Font Style';

  @override
  String get settingsFontSize => 'Font Size';

  @override
  String get settingsClockStyle => 'Clock Style';

  @override
  String get settingsTimeFormat => 'Time Format';

  @override
  String get settingsPageIndicator => 'Page Indicator';

  @override
  String get settingsPageIndicatorOn => 'Dots visible on all pages';

  @override
  String get settingsPageIndicatorOff => 'Hidden';

  @override
  String get settingsStatusBar => 'Status Bar';

  @override
  String get settingsStatusBarOn => 'Visible on home screen';

  @override
  String get settingsStatusBarOff => 'Hidden for minimalism';

  @override
  String get settingsSwipeDown => 'Swipe Down';

  @override
  String get settingsSwipeUp => 'Swipe Up';

  @override
  String get settingsDoubleTap => 'Double Tap';

  @override
  String get settingsDoubleTapChooseHint =>
      'Choose what happens when you double-tap on the home screen';

  @override
  String get settingsAutoOpenKeyboard => 'Auto-Open Keyboard';

  @override
  String get settingsAutoOpenKeyboardOn => 'Opens when App List appears';

  @override
  String get settingsAutoOpenKeyboardOff => 'Tap search bar to type';

  @override
  String get settingsHiddenApps => 'Hidden apps';

  @override
  String get settingsHiddenAppsSubtitle => 'Choose which apps to show again';

  @override
  String get settingsNoHiddenApps => 'No hidden apps';

  @override
  String get settingsUnhide => 'Unhide';

  @override
  String get settingsManageFavorites => 'Manage Favorites';

  @override
  String get settingsManageFavoritesSubtitle => 'Choose up to 7 favorite apps';

  @override
  String get settingsInAppTimeReminder => 'In-app time reminder';

  @override
  String get settingsInAppTimeReminderSubtitle =>
      'Set in-app time reminders for apps';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsSubtitle => 'Filter & view app notifications';

  @override
  String get settingsChangeDefaultLauncher => 'Change Default Launcher';

  @override
  String get settingsChangeDefaultLauncherSubtitle => 'Set as default home app';

  @override
  String settingsLauncherSettingsError(String error) {
    return 'Could not open launcher settings: $error';
  }

  @override
  String get settingsAppFolders => 'App Folders';

  @override
  String get settingsAppFoldersSubtitle => 'Manage folder categorization';

  @override
  String get settingsWhatsAppCommunity => 'WhatsApp Community';

  @override
  String get settingsWhatsAppCommunitySubtitle => 'Join our WhatsApp Community';

  @override
  String get settingsWhatsAppNotInstalled =>
      'Could not open WhatsApp. Please install WhatsApp first.';

  @override
  String settingsErrorWithDetails(String error) {
    return 'Error: $error';
  }

  @override
  String get settingsExportAllData => 'Export All Data';

  @override
  String get settingsExportAllDataSubtitle =>
      'Save backup file to Downloads folder';

  @override
  String get settingsImportData => 'Import Data';

  @override
  String get settingsImportDataSubtitle => 'Restore from a backup file';

  @override
  String get settingsPreparingExport => 'Preparing Export...';

  @override
  String get settingsExportDataTitle => 'Export Data';

  @override
  String get settingsYourDataToExport => 'Your data to export:';

  @override
  String get settingsNoDataFoundYet => 'No data found yet.';

  @override
  String get settingsExportFooterNote =>
      'All settings, preferences, and history will be included.';

  @override
  String get settingsSavingBackup => 'Saving backup to Downloads...';

  @override
  String get settingsSavedToDownloads => 'Saved to Downloads folder';

  @override
  String get settingsSavedToAppStorage => 'Saved to app storage';

  @override
  String get settingsExportFailed => 'Export failed. Please try again.';

  @override
  String get settingsSaveToDownloads => 'Save to Downloads';

  @override
  String get settingsImportConfirmBody =>
      'This will replace ALL current data with the backup.\n\nYour existing data will be overwritten.\n\nThe app will need to be restarted after import.';

  @override
  String get settingsChooseFile => 'Choose File';

  @override
  String get settingsImportingData => 'Importing data...';

  @override
  String get settingsImportFailed => 'Import Failed';

  @override
  String get settingsImportComplete => 'Import Complete';

  @override
  String settingsImportRefreshed(String summary) {
    return '$summary\n\nAll data has been refreshed.';
  }

  @override
  String get settingsDownloadBooks => 'Download Books';

  @override
  String get settingsDownloadBooksSubtitle =>
      'Save complete collections for offline use';

  @override
  String get settingsClearOfflineHadiths => 'Clear Offline Hadiths';

  @override
  String settingsSavedOfflineCount(int count) {
    return '$count saved offline';
  }

  @override
  String get settingsOfflineHadithTitle => 'Offline Hadith';

  @override
  String get settingsDownloading => 'Downloading...';

  @override
  String get settingsSelectCollectionOffline =>
      'Select a collection to download for offline reading.';

  @override
  String settingsHadithsCount(int count) {
    return '$count hadiths';
  }

  @override
  String get settingsRunInBackground => 'Run in Background';

  @override
  String get settingsClearCacheTitle => 'Clear Cache?';

  @override
  String get settingsClearCacheBody =>
      'This will delete all offline hadith data from your device storage.';

  @override
  String get settingsOfflineHadithsCleared => 'Offline hadiths cleared';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsAppPermissions => 'App Permissions';

  @override
  String get settingsAppPermissionsSubtitle =>
      'See why each permission is used';

  @override
  String get settingsPrivacyPolicy => 'Privacy Policy';

  @override
  String get settingsPrivacyPolicySubtitle => 'How we handle your data';

  @override
  String get settingsCreditsLicenses => 'Credits & Licenses';

  @override
  String get settingsCreditsLicensesSubtitle =>
      'Qur\'an sources and attributions';

  @override
  String get settingsOpenSourceLicenses => 'Open-Source Licenses';

  @override
  String get settingsOpenSourceLicensesSubtitle =>
      'Third-party package licenses';

  @override
  String get settingsLegalese => '© 2026 Sukoon Launcher. All rights reserved.';

  @override
  String get settingsAboutBody =>
      'Sukoon Launcher - AI focus & Minimalist\nCreated by Sukoon Foundation.\n\nThank you for choosing simplicity.';

  @override
  String get settingsRateSukoon => 'Rate Sukoon';

  @override
  String get settingsRateSukoonSubtitle =>
      'Your review helps other Muslims find us';

  @override
  String get settingsSupportSukoon => 'Support Sukoon';

  @override
  String get settingsSupportSukoonSubtitle =>
      'All features free — donate as sadaqah jariyah';

  @override
  String get settingsChooseAppTitle => 'Choose App';

  @override
  String get settingsChooseAppDoubleTapSubtitle =>
      'Select which app to open on double-tap';

  @override
  String get settingsChooseAppSwipeSubtitle =>
      'Select which app to open on swipe';

  @override
  String get themeSectionBrand => 'BRAND';

  @override
  String get themeSectionNeutral => 'NEUTRAL';

  @override
  String get themeSectionWarm => 'WARM';

  @override
  String get themeSectionCool => 'COOL';

  @override
  String get themeSectionNature => 'NATURE';

  @override
  String themeColorsCount(int count) {
    return '$count beautiful colors';
  }

  @override
  String get themeNameSukoon => 'Sukoon';

  @override
  String get themeNameWhite => 'White';

  @override
  String get themeNameBlue => 'Blue';

  @override
  String get themeNamePurple => 'Purple';

  @override
  String get themeNameGreen => 'Green';

  @override
  String get themeNameOrange => 'Orange';

  @override
  String get themeNamePink => 'Pink';

  @override
  String get themeNameCyan => 'Cyan';

  @override
  String get themeNameAmber => 'Amber';

  @override
  String get themeNameRose => 'Rose';

  @override
  String get themeNameLavender => 'Lavender';

  @override
  String get themeNameTeal => 'Teal';

  @override
  String get themeNameCoral => 'Coral';

  @override
  String get themeNameSkyBlue => 'Sky Blue';

  @override
  String get themeNameEmerald => 'Emerald';

  @override
  String get themeNameCrimson => 'Crimson';

  @override
  String get themeNameMint => 'Mint';

  @override
  String get themeNameIndigo => 'Indigo';

  @override
  String get themeNamePeach => 'Peach';

  @override
  String get themeNameSlate => 'Slate';

  @override
  String get themeNameGold => 'Gold';

  @override
  String get themeNameLilac => 'Lilac';

  @override
  String get themeNameAqua => 'Aqua';

  @override
  String get themeNameWarmRed => 'Warm Red';

  @override
  String get themeNameSage => 'Sage';

  @override
  String get wallpaperHeader => 'WALLPAPER';

  @override
  String get wallpaperSectionDarkMinimal => 'DARK & MINIMAL';

  @override
  String get wallpaperSectionColorGradients => 'COLOR GRADIENTS';

  @override
  String get wallpaperSectionIslamicPro => 'ISLAMIC  ·  PRO';

  @override
  String get wallpaperSectionCustom => 'CUSTOM';

  @override
  String wallpaperPickFailed(String error) {
    return 'Failed to pick image: $error';
  }

  @override
  String get wallpaperNameBlack => 'Pure Black';

  @override
  String get wallpaperNameDarkGradient => 'Dark Gradient';

  @override
  String get wallpaperNameDesertGradient => 'Desert Gradient';

  @override
  String get wallpaperNameBlueGradient => 'Blue Gradient';

  @override
  String get wallpaperNamePurpleGradient => 'Purple Gradient';

  @override
  String get wallpaperNameRedGradient => 'Red Gradient';

  @override
  String get wallpaperNameGreenGradient => 'Green Gradient';

  @override
  String get wallpaperNameCustomImage => 'Custom Image';

  @override
  String get wallpaperNameIslamicNamazMat => 'Namaz Mat';

  @override
  String get wallpaperNameIslamicInshallah => 'Inshallah';

  @override
  String get wallpaperNameIslamicFlag => 'Islamic Flag';

  @override
  String get wallpaperNameIslamicQuranDark => 'Quran Dark';

  @override
  String get wallpaperNameYearDots => 'Year Dots';

  @override
  String get wallpaperNameLeafGreenGradient => 'Leaf Green';

  @override
  String get wallpaperNameBeigeGradient => 'Warm Beige';

  @override
  String get wallpaperNameRoseGoldGradient => 'Rose Gold';

  @override
  String get wallpaperNameLavenderGradient => 'Lavender Mist';

  @override
  String get wallpaperNameOceanTealGradient => 'Ocean Teal';

  @override
  String get wallpaperNameSunsetPeachGradient => 'Sunset Peach';

  @override
  String get wallpaperNameMintGradient => 'Cool Mint';

  @override
  String get wallpaperNameDustyRoseGradient => 'Dusty Rose';

  @override
  String get wallpaperDescBlack => 'Pure black wallpaper';

  @override
  String get wallpaperDescDarkGradient => 'Dark animated gradient';

  @override
  String get wallpaperDescDesertGradient => '🌙 Desert gradient';

  @override
  String get wallpaperDescBlueGradient => 'Blue animated gradient';

  @override
  String get wallpaperDescPurpleGradient => 'Purple animated gradient';

  @override
  String get wallpaperDescRedGradient => 'Red animated gradient';

  @override
  String get wallpaperDescGreenGradient => 'Green animated gradient';

  @override
  String get wallpaperDescCustomImage => 'Pick image from gallery';

  @override
  String get wallpaperDescIslamicNamazMat => '🕌 Premium · Namaz Mat';

  @override
  String get wallpaperDescIslamicInshallah => '🤲 Premium · Inshallah';

  @override
  String get wallpaperDescIslamicFlag => '☪ Premium · Islamic Flag';

  @override
  String get wallpaperDescIslamicQuranDark => '📖 Premium · Quran Dark';

  @override
  String get wallpaperDescYearDots => '365-dot year progress grid';

  @override
  String get wallpaperDescLeafGreenGradient => '🌿 Fresh leaf green';

  @override
  String get wallpaperDescBeigeGradient => '🏜️ Warm beige sand';

  @override
  String get wallpaperDescRoseGoldGradient => '✨ Rose gold shimmer';

  @override
  String get wallpaperDescLavenderGradient => '💜 Soft lavender mist';

  @override
  String get wallpaperDescOceanTealGradient => '🌊 Ocean teal breeze';

  @override
  String get wallpaperDescSunsetPeachGradient => '🌅 Sunset peach glow';

  @override
  String get wallpaperDescMintGradient => '🍃 Cool mint fresh';

  @override
  String get wallpaperDescDustyRoseGradient => '🌸 Dusty rose bloom';

  @override
  String get fontStyleChooseTypography => 'Choose your typography';

  @override
  String get fontSystemDefaultName => 'System Default';

  @override
  String get fontCategorySansSerif => 'Sans-Serif';

  @override
  String get fontCategorySerif => 'Serif';

  @override
  String get fontCategoryDisplay => 'Display Pairs';

  @override
  String get fontPreviewHeading => 'Heading Preview';

  @override
  String get fontPreviewBody => 'The quick brown fox jumps over the lazy dog';

  @override
  String get fontSystemLabel => 'System';

  @override
  String get fontSizeSmall => 'Small';

  @override
  String get fontSizeNormal => 'Normal (Default)';

  @override
  String get fontSizeMedium => 'Medium';

  @override
  String get fontSizeLarge => 'Large';

  @override
  String get clockStyleHeader => 'CLOCK STYLE';

  @override
  String get badgePro => 'PRO';

  @override
  String get clockStyleDigitalName => 'Digital';

  @override
  String get clockStyleAnalogName => 'Analog';

  @override
  String get clockStyleMinimalistName => 'Minimalist';

  @override
  String get clockStyleBoldName => 'Bold';

  @override
  String get clockStyleCompactName => 'Compact';

  @override
  String get clockStyleModernName => 'Modern';

  @override
  String get clockStyleRetroName => 'Retro';

  @override
  String get clockStyleElegantName => 'Elegant';

  @override
  String get clockStyleBinaryName => 'Binary';

  @override
  String get clockStyleProgressName => 'Progress';

  @override
  String get clockStyleVerticalName => 'Vertical';

  @override
  String get clockStyleWordName => 'Word';

  @override
  String get clockStyleDotMatrixName => 'Dot Matrix';

  @override
  String get clockStyleZenName => 'Zen';

  @override
  String get clockStyleTypewriterName => 'Typewriter';

  @override
  String get clockStyleArcName => 'Arc';

  @override
  String get clockStyleDigitalDesc => 'Classic digital clock';

  @override
  String get clockStyleAnalogDesc => 'Traditional analog clock';

  @override
  String get clockStyleMinimalistDesc => 'Simple and clean';

  @override
  String get clockStyleBoldDesc => 'Large and prominent';

  @override
  String get clockStyleCompactDesc => 'Space-saving layout';

  @override
  String get clockStyleModernDesc => 'Sleek contemporary style';

  @override
  String get clockStyleRetroDesc => 'Vintage flip-clock style';

  @override
  String get clockStyleElegantDesc => 'Refined and sophisticated';

  @override
  String get clockStyleBinaryDesc => 'Geek mode - binary time';

  @override
  String get clockStyleProgressDesc => 'Circular arc fills with time';

  @override
  String get clockStyleVerticalDesc => 'Stacked digits, editorial feel';

  @override
  String get clockStyleWordDesc => 'Time spoken in words';

  @override
  String get clockStyleDotMatrixDesc => 'LED dot-grid display';

  @override
  String get clockStyleZenDesc => 'Breathing minimal presence';

  @override
  String get clockStyleTypewriterDesc => 'Monospaced typed-out look';

  @override
  String get clockStyleArcDesc => 'Time curved along an arc';

  @override
  String get timeFormat12Hour => '12-Hour (AM/PM)';

  @override
  String get timeFormat24Hour => '24-Hour';

  @override
  String get timeFormat12HourDesc => 'Standard time (11:59 PM)';

  @override
  String get timeFormat24HourDesc => 'Military time (23:59)';

  @override
  String get swipeActionNotificationsLabel => 'Notification Panel';

  @override
  String get swipeActionNotificationsDesc => 'Pull down system notifications';

  @override
  String get swipeActionQuickAccessLabel => 'Quick Access';

  @override
  String get swipeActionQuickAccessDesc => 'Samsung-style search & app grid';

  @override
  String get swipeActionOpenAppLabel => 'Open App';

  @override
  String get swipeActionOpenAppDesc => 'Launch a specific app';

  @override
  String get swipeActionNoneLabel => 'Do Nothing';

  @override
  String get swipeActionNoneDesc => 'Disable this gesture';

  @override
  String swipeChooseActionSubtitle(String direction) {
    return 'Choose what happens on $direction on the home screen';
  }

  @override
  String get doubleTapLockScreenLabel => 'Lock Screen';

  @override
  String get doubleTapLockScreenDesc => 'Turn off the display instantly';

  @override
  String get doubleTapFlashlightLabel => 'Flashlight';

  @override
  String get doubleTapFlashlightDesc => 'Toggle the camera flashlight';

  @override
  String get doubleTapOpenCameraLabel => 'Open Camera';

  @override
  String get doubleTapOpenCameraDesc => 'Quick launch the camera';

  @override
  String get doubleTapOpenAppLabel => 'Open App';

  @override
  String get doubleTapOpenAppDesc => 'Launch a specific app';

  @override
  String get doubleTapNotificationsLabel => 'Notifications';

  @override
  String get doubleTapNotificationsDesc => 'Pull down the notification shade';

  @override
  String get doubleTapQuickAccessLabel => 'Quick Access';

  @override
  String get doubleTapQuickAccessDesc => 'Samsung-style search & app grid';

  @override
  String get doubleTapNoneLabel => 'Do Nothing';

  @override
  String get doubleTapNoneDesc => 'Disable double-tap action';

  @override
  String get favoritesSelectTitle => 'Select Favorites';

  @override
  String favoritesSelectedCount(int count) {
    return '$count / 7 selected';
  }

  @override
  String get favoritesMaxReached =>
      'All 7 favorites are filled — remove one first';

  @override
  String get foldersEnableTitle => 'Enable Folder Categorization';

  @override
  String get foldersEnableDesc =>
      'Group your apps into smart categories at the top of the app list.';

  @override
  String get foldersAutoCategorizeNote =>
      'Categories are automatically assigned, but you can create custom folders and manually move apps into them.';

  @override
  String get foldersYourFoldersHeader => 'YOUR FOLDERS';

  @override
  String get foldersNewButton => 'New';

  @override
  String get foldersDefaultCategory => 'Default Category';

  @override
  String get foldersNewFolderTitle => 'New Folder';

  @override
  String get foldersNameHint => 'Folder name...';

  @override
  String foldersCurrentlyIn(String folder) {
    return 'Currently in: $folder';
  }

  @override
  String get folderIslamic => 'Islamic';

  @override
  String get folderSocial => 'Social';

  @override
  String get folderMedia => 'Media';

  @override
  String get folderAi => 'AI';

  @override
  String get folderProductivity => 'Productivity';

  @override
  String get folderFinance => 'Finance';

  @override
  String get folderShopping => 'Shopping';

  @override
  String get folderHealth => 'Health';

  @override
  String get folderGaming => 'Gaming';

  @override
  String get folderTools => 'Tools';

  @override
  String get launcherDefaultTitle => 'Set as Default';

  @override
  String get launcherDefaultBody =>
      'Sukoon Launcher works best as your default home app. Set it now for the full experience.';

  @override
  String get islamicGreetingFajr => 'Fajr — the hour of the devoted';

  @override
  String get islamicGreetingMorning => 'Begin your day with His name';

  @override
  String get islamicGreetingDhuhr => 'Dhuhr — pause & pray';

  @override
  String get islamicGreetingAfternoon => 'Afternoon — stay connected';

  @override
  String get islamicGreetingAsr => 'Asr — the middle prayer';

  @override
  String get islamicGreetingMaghrib => 'Maghrib — sunset, gratitude';

  @override
  String get islamicGreetingIsha => 'Isha — close with prayer';

  @override
  String get islamicGreetingNight => 'Night — the hour of sincere dua';

  @override
  String get islamicHubLibraryThemeTooltip => 'Library theme';

  @override
  String get islamicHubSectionLibrary => 'LIBRARY';

  @override
  String get islamicHubQuranTitle => 'Quran';

  @override
  String get islamicHubQuranSubtitle => 'Read · Listen · Reflect · Tafseer';

  @override
  String get islamicHubDuaTitle => 'Dua';

  @override
  String get islamicHubDuaSubtitle => 'Adhkar';

  @override
  String get islamicHubDuaScreenTitle => 'Dua & Adhkar';

  @override
  String get islamicHubHadithTitle => 'Hadith';

  @override
  String get islamicHubHadithSubtitle => 'Collections';

  @override
  String get islamicHubSeerahTitle => 'Seerah';

  @override
  String get islamicHubSeerahSubtitle => 'Sealed Nectar';

  @override
  String get islamicThemeModalTitle => 'Library Theme';

  @override
  String get islamicThemeModalSubtitle =>
      'Customize colors and reading mode for the Islamic Library';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get wisdomHeader => 'TODAY\'S WISDOM';

  @override
  String get wisdomReload => 'Reload today\'s wisdom';

  @override
  String get wisdomRelatedAyah => 'Related Ayah';

  @override
  String get wisdomLesson => 'Lesson';

  @override
  String get wisdomContext => 'Context';

  @override
  String get wisdomDeedReward => 'Deed & Reward';

  @override
  String get wisdomAbout => 'About';

  @override
  String get wisdomAllahKnowsBest => 'Allah knows best';

  @override
  String get homeClockNotFound =>
      'Clock app not found. Long-press to change style.';

  @override
  String get homeLockScreenTitle => 'Enable Lock Screen';

  @override
  String get homeLockScreenBody =>
      'To lock the screen with a double-tap, Sukoon needs Device Admin permission.\n\nTap \"Enable\" and select Sukoon in the list.';

  @override
  String homeCannotOpenApp(String error) {
    return 'Cannot open app: $error';
  }

  @override
  String get homeChoosePhoneApp => 'Choose Phone App';

  @override
  String get homeChooseCameraApp => 'Choose Camera App';

  @override
  String get homeTapToInstallUpdate => 'Tap to install update';

  @override
  String get homeUpdateAvailable => 'Update available';

  @override
  String get homeAddFavoriteApps => 'Add favorite apps or folders';

  @override
  String get appListRenameTitle => 'Rename App';

  @override
  String appListOriginalName(String name) {
    return 'Original name: $name';
  }

  @override
  String appListOriginalShort(String name) {
    return 'Original: $name';
  }

  @override
  String get appListEnterNewName => 'Enter new name';

  @override
  String get appListRenameApp => 'Rename app';

  @override
  String get appListRemoveFromFavorites => 'Remove from Favorites';

  @override
  String get appListAddToFavorites => 'Add to Favorites';

  @override
  String get appListMax7Apps => 'Max 7 apps';

  @override
  String get appListMax7Reached => 'Max 7 favorites reached';

  @override
  String get appListHideApp => 'Hide app';

  @override
  String get appListHideAppSubtitle => 'Remove from app list';

  @override
  String appListHiddenToast(String name) {
    return '$name hidden — unhide in Settings';
  }

  @override
  String get appListMoveToFolder => 'Move to folder';

  @override
  String get appListUncategorized => 'Uncategorized';

  @override
  String get appListUninstallApp => 'Uninstall app';

  @override
  String get appListFooterCommunity => 'Community';

  @override
  String get appListFooterDonate => 'Donate';

  @override
  String get appListFooterRate => 'Rate';

  @override
  String get appListLoadingApps => 'Loading apps...';

  @override
  String get appListNoAppsFound => 'No apps found';

  @override
  String get appListRecentlyInstalled => 'Recently installed';

  @override
  String get appListRenameFolder => 'Rename folder';

  @override
  String get appListDeleteFolder => 'Delete folder';

  @override
  String get appListDeleteFolderSubtitle => 'Apps revert to auto-category';

  @override
  String get appListRenameFolderTitle => 'Rename Folder';

  @override
  String get appListFolderNameHint => 'Folder name';

  @override
  String appListMoveAppTo(String name) {
    return 'Move \"$name\" to…';
  }

  @override
  String get appListAutoNoOverride => 'Auto (no override)';

  @override
  String get appListNewFolderExampleHint => 'e.g. Work, Studies, Fun…';

  @override
  String get searchOnTitle => 'Search on';

  @override
  String get searchOnWeb => 'Web';

  @override
  String get searchOnContacts => 'Contacts';

  @override
  String get searchOnMap => 'Map';

  @override
  String get searchOnCall => 'Call';

  @override
  String get quickSearchNoRecentApps => 'No recent apps';

  @override
  String get quickSearchTheWeb => 'Search the web';

  @override
  String get quickSearchPlayStore => 'Search Play Store';

  @override
  String get quickSearchAsk => 'Ask';

  @override
  String get clockBinaryHeader => 'BINARY TIME';

  @override
  String get warmupBrand => 'Sukoon';

  @override
  String get warmupMsg1 => 'Personalising your experience…';

  @override
  String get warmupMsg2 => 'Loading your apps…';

  @override
  String get warmupMsg3 => 'Setting up prayer times…';

  @override
  String get warmupMsg4 => 'Preparing your space…';

  @override
  String get warmupMsg5 => 'Almost there…';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingGetStarted => 'Get Started';

  @override
  String get onboardingAssalamuAlaikum => 'Assalamu Alaikum';

  @override
  String get onboardingWelcomeSubtitle => 'Welcome to Sukoon';

  @override
  String get onboardingWelcomeTagline =>
      'Your phone should serve\nyour soul, not steal it.';

  @override
  String get onboardingTrustPrivate => 'Private';

  @override
  String get onboardingTrustAdFree => 'Ad-free';

  @override
  String get onboardingTrustFree => 'Free';

  @override
  String get onboardingProblemBadge => 'Average: 96 phone unlocks a day';

  @override
  String get onboardingProblemHeadline =>
      'What if your home screen\nbrought you closer to Allah\ninstead of further away?';

  @override
  String get onboardingProblemBody =>
      'Sukoon replaces the chaos with calm.\nBuilt around prayer, purpose and presence.';

  @override
  String get onboardingContrastBefore1 => 'Endless notifications';

  @override
  String get onboardingContrastAfter1 => 'Filtered calm';

  @override
  String get onboardingContrastBefore2 => 'App clutter';

  @override
  String get onboardingContrastAfter2 => 'Quick search';

  @override
  String get onboardingContrastBefore3 => 'Mindless scrolling';

  @override
  String get onboardingContrastAfter3 => 'Intentional use';

  @override
  String get onboardingFeaturesOverline => 'BUILT FOR YOUR DEEN';

  @override
  String get onboardingFeaturesHeadline =>
      'Everything you need.\nNothing you don\'t.';

  @override
  String get onboardingFeaturePrayerTitle => 'Prayer & Ramadan';

  @override
  String get onboardingFeaturePrayerDesc =>
      'GPS adhan alarms for all 5 prayers. Suhoor & Iftar countdowns, Islamic calendar.';

  @override
  String get onboardingFeatureLibraryTitle => 'Quran, Hadith & Dhikr';

  @override
  String get onboardingFeatureLibraryDesc =>
      'Full Quran with tafseer, 9 hadith collections, dhikr counter with streak tracking.';

  @override
  String get onboardingFeatureWellnessTitle => 'Digital Wellness';

  @override
  String get onboardingFeatureWellnessDesc =>
      'Kahf Mode, Pomodoro timer, app time limits, app timer tracking.';

  @override
  String get onboardingFeatureCustomTitle => 'Fully Customisable';

  @override
  String get onboardingFeatureCustomDesc =>
      '6 clock styles, wallpapers, themes, charity log, and more.';

  @override
  String get onboardingPrayerHeadline => 'Never Miss a Prayer';

  @override
  String get onboardingPrayerBody =>
      'Sukoon calculates accurate salah times\nfor your exact city — automatically.';

  @override
  String get onboardingPrayerItem1Title => 'Adhan Alarms';

  @override
  String get onboardingPrayerItem1Sub =>
      'Individual on/off for each of the 5 prayers';

  @override
  String get onboardingPrayerItem2Title => 'Ramadan Mode';

  @override
  String get onboardingPrayerItem2Sub =>
      'Suhoor & Iftar countdowns on your home screen';

  @override
  String get onboardingPrayerItem3Title => 'Islamic Calendar';

  @override
  String get onboardingPrayerItem3Sub =>
      'Hijri date always visible. Key dates highlighted.';

  @override
  String get onboardingPrayerItem4Title => 'Prayer History';

  @override
  String get onboardingPrayerItem4Sub =>
      'Track your consistency with weekly reports';

  @override
  String get onboardingFocusHeadline => 'Focus on What Matters';

  @override
  String get onboardingFocusBody =>
      'Sukoon gives you the tools to cut\ndistractions and protect your time.';

  @override
  String get onboardingFocusItem1Title => 'Pomodoro Timer';

  @override
  String get onboardingFocusItem1Sub =>
      'Work sessions with built-in breaks. Stay deep.';

  @override
  String get onboardingFocusItem2Title => 'App Blocker';

  @override
  String get onboardingFocusItem2Sub =>
      'Block social media during salah or study time';

  @override
  String get onboardingFocusItem3Title => 'App Timer Tracking';

  @override
  String get onboardingFocusItem3Sub =>
      'See exactly where your hours go each day';

  @override
  String get onboardingFocusItem4Title => 'Kahf Mode';

  @override
  String get onboardingFocusItem4Sub =>
      'One tap to silence everything — total presence';

  @override
  String get onboardingPersonaliseHeadline => 'Make It Yours';

  @override
  String get onboardingPersonaliseBody =>
      'A launcher that adapts to your taste,\nnot the other way around.';

  @override
  String get onboardingPersonaliseItem1Title => '6 Clock Styles';

  @override
  String get onboardingPersonaliseItem1Sub =>
      'From minimalist digits to elegant Arabic numerals';

  @override
  String get onboardingPersonaliseItem2Title => 'Light & Dark Themes';

  @override
  String get onboardingPersonaliseItem2Sub =>
      'Choose the appearance that suits you';

  @override
  String get onboardingPersonaliseItem3Title => 'Charity Log';

  @override
  String get onboardingPersonaliseItem3Sub =>
      'Track your Sadaqah. Set daily giving goals.';

  @override
  String get onboardingPersonaliseItem4Title => 'Favourite Apps';

  @override
  String get onboardingPersonaliseItem4Sub =>
      'Pin up to 7 apps on your home screen — instant access';

  @override
  String get onboardingActivateHeadline => 'One Last Step';

  @override
  String get onboardingActivateBody =>
      'Set Sukoon as your default launcher\nso it becomes your home screen.';

  @override
  String get onboardingActivateStep1 => 'Tap \"Set as Default Launcher\"';

  @override
  String get onboardingActivateStep2 => 'Select Sukoon from the list';

  @override
  String get onboardingActivateStep3 => 'Choose \"Always\"';

  @override
  String get onboardingActivateButton => 'Set as Default Launcher';

  @override
  String get onboardingActivateFootnote =>
      'You can change this anytime in Android Settings.';

  @override
  String get onboardingIntroTitle => 'A quieter home for your day';

  @override
  String get onboardingIntroBody =>
      'Prayer, reflection and mindful app use, gathered in one calm place.';

  @override
  String get onboardingFocusQuestion =>
      'How long feels right for one focus session?';

  @override
  String get onboardingFocusHint =>
      'This sets your starting Pomodoro length. You can adjust it anytime.';

  @override
  String get onboardingHomeTitle => 'Make Sukoon your home';

  @override
  String get onboardingHomeBody =>
      'Bring prayer times, favourite apps and quiet tools to one place. Setting Sukoon as your home app is optional.';

  @override
  String get onboardingHomeAction => 'Choose Sukoon as home app';

  @override
  String get onboardingLanguageTitle => 'Which language feels most natural?';

  @override
  String get onboardingLanguageBody =>
      'Choose a language for Sukoon. You can change it later in Settings.';

  @override
  String get permissionsSubtitle => 'Transparency · You are in control';

  @override
  String get permissionsEssentialHeader => 'ESSENTIAL';

  @override
  String get permissionsOptionalHeader => 'OPTIONAL';

  @override
  String get permissionsOptionalBadge => 'Enhances features';

  @override
  String get permissionsAllGrantedTitle => 'All essential permissions granted';

  @override
  String permissionsMissingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count essential permissions missing',
      one: '1 essential permission missing',
    );
    return '$_temp0';
  }

  @override
  String get permissionsAllGrantedSub =>
      'Sukoon is working at full capability.';

  @override
  String get permissionsMissingSub =>
      'Some features like prayer alarms may not work.';

  @override
  String get permissionsStatusTapToCheck => 'Tap to check';

  @override
  String get permissionsStatusOn => 'ON';

  @override
  String get permissionsStatusBlocked => 'Blocked';

  @override
  String get permissionsStatusOff => 'OFF';

  @override
  String get permissionsBadgeEssential => '🔴 Essential';

  @override
  String get permissionsBadgeOptional => '🟡 Optional';

  @override
  String get permissionsTurnOffSettings => 'Turn Off  (opens Android Settings)';

  @override
  String get permissionsTurnOnSettings => 'Turn On  (opens Android Settings)';

  @override
  String get permissionsTurnOn => 'Turn On';

  @override
  String get permissionsBatteryNoteTitle => 'About battery & background use';

  @override
  String get permissionsBatteryNoteBody =>
      'Sukoon does not run constant background sync, track your location continuously, or upload any data. The background service only wakes at scheduled alarm times.\n\nBasic system permissions (VIBRATE, INTERNET, BOOT) are auto-granted by Android and have zero user impact — they are not shown here.';

  @override
  String get permLocationName => 'Location';

  @override
  String get permLocationSub => 'GPS · Prayer Times';

  @override
  String get permLocationPurpose =>
      'Auto-detects your city to calculate accurate Fajr, Dhuhr, Asr, Maghrib and Isha times. Without it you must enter your city manually every time.';

  @override
  String get permLocationFeature => '🕌 Prayer Times';

  @override
  String get permNotificationName => 'Notifications';

  @override
  String get permNotificationSub => 'Alerts · Prayer Reminders';

  @override
  String get permNotificationPurpose =>
      'Delivers Adhan reminders at exact prayer times, app-blocker warnings, and Zen Mode alerts. Disabling this silences all Sukoon notifications.';

  @override
  String get permNotificationFeature => '🔔 Prayer Alarms & Alerts';

  @override
  String get permExactAlarmName => 'Exact Alarms';

  @override
  String get permExactAlarmSub => 'Precise scheduling';

  @override
  String get permExactAlarmPurpose =>
      'Fires prayer alarms at the exact second of Adhan, even in low-power mode. Without this, alarms may be delayed by several minutes.';

  @override
  String get permExactAlarmFeature => '⏰ Prayer Alarms';

  @override
  String get permOverlayName => 'Draw Over Other Apps';

  @override
  String get permOverlaySub => 'Overlay · Zen / App Blocker';

  @override
  String get permOverlayPurpose =>
      'Shows Zen Lock Screen and App Blocker focus overlay on top of other apps. Only visible when you manually activate Zen Mode or a block rule triggers.';

  @override
  String get permOverlayFeature => '🔒 Zen Mode / App Blocker';

  @override
  String get permOverlayConcern =>
      '⚡ No battery impact — only active when Zen Mode is on.';

  @override
  String get permUsageName => 'Usage Access';

  @override
  String get permUsageSub => 'App Timer · App Stats';

  @override
  String get permUsagePurpose =>
      'Reads how long you spend in each app to show daily screen-time stats and enforce app-blocking time limits. Data stays on-device — never uploaded.';

  @override
  String get permUsageFeature => '📊 App Timer Analytics';

  @override
  String get permUsageConcern =>
      '⚡ Minimal battery use — only reads counters Android already tracks.';

  @override
  String get permDndName => 'Do Not Disturb';

  @override
  String get permDndSub => 'Silence during Zen Mode';

  @override
  String get permDndPurpose =>
      'Mutes all sounds and notifications while a Zen focus session is active. Has zero effect outside of Zen Mode.';

  @override
  String get permDndFeature => '🔕 Zen Mode DND';

  @override
  String get permBatteryName => 'Ignore Battery Optimisation';

  @override
  String get permBatterySub => 'Background service reliability';

  @override
  String get permBatteryPurpose =>
      'Prevents Android from killing Sukoon\'s background service so prayer alarms and screen-time tracking stay reliable all day — especially on Samsung/Xiaomi where aggressive battery management can miss alarms.';

  @override
  String get permBatteryFeature => '🔋 Reliable Alarms';

  @override
  String get permBatteryConcern =>
      '💡 Sukoon has no background sync or location polling. The service only wakes at scheduled alarm times — real-world battery impact is negligible.';

  @override
  String get permAudioName => 'Audio Files';

  @override
  String get permAudioSub => 'Custom Adhan ringtone';

  @override
  String get permAudioPurpose =>
      'Lets you pick an audio file from storage as your prayer-time Adhan sound. Only accessed when you tap \"Choose Audio\" in prayer settings.';

  @override
  String get permAudioFeature => '🔊 Custom Adhan Sound';

  @override
  String get commonGoBack => 'Go Back';

  @override
  String get commonAllDays => 'Every day';

  @override
  String get commonWeekdays => 'Weekdays';

  @override
  String get commonWeekends => 'Weekends';

  @override
  String commonHoursShort(int count) {
    return '${count}h';
  }

  @override
  String commonHoursMinutesSpace(int hours, int minutes) {
    return '${hours}h ${minutes}min';
  }

  @override
  String commonMinutesWord(int count) {
    return '${count}min';
  }

  @override
  String commonMinutesSpaced(int count) {
    return '$count min';
  }

  @override
  String commonHoursMinutesCompact(int hours, int minutes) {
    return '${hours}h$minutes';
  }

  @override
  String get weekdayMonShort => 'Mon';

  @override
  String get weekdayTueShort => 'Tue';

  @override
  String get weekdayWedShort => 'Wed';

  @override
  String get weekdayThuShort => 'Thu';

  @override
  String get weekdayFriShort => 'Fri';

  @override
  String get weekdaySatShort => 'Sat';

  @override
  String get weekdaySunShort => 'Sun';

  @override
  String get weekdayMonNarrow => 'M';

  @override
  String get weekdayTueNarrow => 'T';

  @override
  String get weekdayWedNarrow => 'W';

  @override
  String get weekdayThuNarrow => 'T';

  @override
  String get weekdayFriNarrow => 'F';

  @override
  String get weekdaySatNarrow => 'S';

  @override
  String get weekdaySunNarrow => 'S';

  @override
  String get blockerBadge => 'BLOCKED';

  @override
  String get blockerMotivation1 =>
      'This urge will pass.\nYour discipline won\'t.';

  @override
  String get blockerMotivation2 =>
      'Every second of resistance\nrewires your brain.';

  @override
  String get blockerMotivation3 =>
      'You chose to block this.\nTrust your better self.';

  @override
  String get blockerMotivation4 =>
      'The discomfort is temporary.\nThe growth is permanent.';

  @override
  String get blockerMotivation5 =>
      'Stay the course.\nYour future self thanks you.';

  @override
  String get blockerMotivation6 =>
      'Distraction steals time\nyou can never get back.';

  @override
  String get mindfulBreatheIn => 'Breathe in...';

  @override
  String mindfulOpeningIn(String appName, int seconds) {
    return 'Opening $appName in $seconds...';
  }

  @override
  String get mindfulChangedMind => 'I changed my mind';

  @override
  String get zenModeTitle => 'Kahf Mode';

  @override
  String zenCardRemaining(String time) {
    return '$time remaining';
  }

  @override
  String get zenCardSubtitle => 'Block everything. Be present.';

  @override
  String get zenCardStart => 'Start →';

  @override
  String get zenCustomDuration => 'Custom duration';

  @override
  String get zenEnterMinutesError => 'Enter 5–775 minutes';

  @override
  String get zenMinutesLabel => 'Minutes';

  @override
  String get zenMinutesHelper => '5–775 minutes';

  @override
  String get zenSetDuration => 'Set duration';

  @override
  String get zenEntryHeadline => 'Lock your phone to Kahf';

  @override
  String zenEntryDesc(int minutes) {
    return 'For the next $minutes minutes, you can’t use other apps or open the camera. Returning home brings you back to this timer. You can’t end the session early in Kahf.';
  }

  @override
  String get zenEntryNote =>
      'Calls can ring. Notifications stay quiet. You can listen to rain or water sounds during your session.';

  @override
  String get zenSessionLength => 'Session length';

  @override
  String get zenCustomChip => 'Custom';

  @override
  String zenCustomMinEdit(int minutes) {
    return '$minutes min · Edit';
  }

  @override
  String zenReviewSessionBtn(int minutes) {
    return 'Review $minutes-minute session';
  }

  @override
  String get zenPermUsageName => 'Usage access';

  @override
  String get zenPermUsageWhy =>
      'Recognises the open app so Kahf can block distractions.';

  @override
  String get zenPermOverlayName => 'Display over other apps';

  @override
  String get zenPermOverlayWhy =>
      'Covers the notification shade and navigation gestures during focus.';

  @override
  String get zenPermDndName => 'Do Not Disturb';

  @override
  String get zenPermDndWhy =>
      'Quiets notifications while allowing incoming calls.';

  @override
  String get zenPermContinueError =>
      'Couldn’t continue. Check Sukoon’s access in Android Settings and try again.';

  @override
  String get zenPermCheckingAccess => 'Checking access…';

  @override
  String get zenPermCheckAgain => 'Check again';

  @override
  String zenPermOpenSettings(String name) {
    return 'Open $name settings';
  }

  @override
  String zenPermStartSession(int minutes) {
    return 'Start $minutes-minute session';
  }

  @override
  String get zenPermTitle => 'Session permissions';

  @override
  String get zenPermSubtitle =>
      'You control these permissions in Android Settings.';

  @override
  String get zenPermStatusChecking => 'Checking…';

  @override
  String get zenPermStatusEnabled => 'Enabled';

  @override
  String get zenPermStatusNeeded => 'Access needed';

  @override
  String get zenPermStatusFailed => 'Couldn’t check';

  @override
  String get zenPermPrivacyNote =>
      'Kahf checks which app is open on your device. These permissions do not give it access to your messages or call audio.';

  @override
  String get zenSoundGentleWater => 'Gentle Water';

  @override
  String get zenSoundRain => 'Rain';

  @override
  String get zenSoundStream => 'Stream';

  @override
  String get zenSoundWaterfall => 'Waterfall';

  @override
  String get zenSoundError => 'Couldn’t play the sound. Try again.';

  @override
  String get zenAmbientSound => 'Ambient sound';

  @override
  String get zenAmbientSoundOff => 'Ambient sound · Off';

  @override
  String get zenQuote1 => 'The dunya can wait.';

  @override
  String get zenQuote2 => 'Less noise, more dhikr.';

  @override
  String get zenQuote3 => 'Renew your niyyah.';

  @override
  String get zenQuote4 => 'Seek barakah, not busyness.';

  @override
  String get zenQuote5 => 'Let your heart find sukoon.';

  @override
  String get zenQuote6 => 'Return to your Creator, not your feed.';

  @override
  String get zenQuote7 => 'Guard your precious time.';

  @override
  String get zenQuote8 => 'Let go, and trust Allah.';

  @override
  String get zenQuote9 => 'Make room for remembrance.';

  @override
  String get zenQuote10 => 'Make time for your akhirah.';

  @override
  String get zenQuote11 => 'May this moment bring you closer to Allah.';

  @override
  String get zenQuote12 => 'Begin again, with a sincere heart.';

  @override
  String get zenQuote13 => 'Take a breath. Remember Allah.';

  @override
  String get zenQuote14 => 'A quiet moment for your soul.';

  @override
  String get zenQuote15 => 'Let gratitude soften your heart.';

  @override
  String get zenQuote16 => 'Trust Allah with what lies ahead.';

  @override
  String get zenQuote17 => 'Choose what nourishes your soul.';

  @override
  String get zenQuote18 => 'A little sabr, a little stillness.';

  @override
  String get zenQuote19 => 'Your heart deserves a gentle pause.';

  @override
  String get zenQuote20 => 'Carry your intention with care.';

  @override
  String get zenQuote21 => 'Save a little space for dua.';

  @override
  String get zenQuote22 => 'Notice the blessings around you.';

  @override
  String get zenQuote23 => 'Choose presence over scrolling.';

  @override
  String get zenQuote24 => 'Give your heart a moment of dhikr.';

  @override
  String get zenQuote25 => 'Take the next step with tawakkul.';

  @override
  String get zenQuote26 => 'Let this pause renew your purpose.';

  @override
  String get zenQuote27 => 'Simple moments can hold sincere intentions.';

  @override
  String get zenQuote28 => 'Keep what brings you nearer to Allah.';

  @override
  String get zenQuote29 => 'Be gentle with your journey.';

  @override
  String get zenQuote30 => 'Remember what truly lasts.';

  @override
  String get zenQuote31 => 'Notice Allah’s blessings in the ordinary.';

  @override
  String get zenQuote32 => 'Begin with gratitude.';

  @override
  String get zenQuote33 => 'Care for the time entrusted to you.';

  @override
  String get zenQuote34 => 'Rest from the feed. Return to what matters.';

  @override
  String get zenQuote35 => 'A small pause can hold a sincere dua.';

  @override
  String get zenQuote36 => 'Set your worries down for a moment.';

  @override
  String get zenQuote37 => 'Meet this moment with sabr.';

  @override
  String get zenQuote38 =>
      'Choose a little less, with a little more intention.';

  @override
  String get zenQuote39 => 'Leave room for what is lasting.';

  @override
  String get zenQuote40 => 'Let your intention lead your time.';

  @override
  String get zenQuote41 => 'A moment of stillness, a heart turned to Allah.';

  @override
  String get zenQuote42 => 'Offer this moment a better intention.';

  @override
  String get zenQuote43 => 'Take a little time for your soul.';

  @override
  String get zenQuote44 => 'Let shukr shape your day.';

  @override
  String get zenQuote45 => 'Quiet the screen. Reconnect with your purpose.';

  @override
  String get zenQuote46 => 'Let the akhirah give today its meaning.';

  @override
  String get zenQuote47 => 'Keep your hope in Allah.';

  @override
  String get zenQuote48 => 'Breathe, and make a little dhikr.';

  @override
  String get zenQuote49 => 'May your time be filled with barakah.';

  @override
  String get zenQuote50 => 'Bismillah. Begin with purpose.';

  @override
  String sessionTimerHowLong(String appName) {
    return 'How long on $appName?';
  }

  @override
  String get sessionTimerCloseApp => 'Close app';

  @override
  String get favoritesAppsTab => 'Apps';

  @override
  String get favoritesFoldersTab => 'Folders';

  @override
  String get favoritesSearchHint => 'Search apps or folders…';

  @override
  String get favoritesEmptyFolder => 'No apps in this folder yet';

  @override
  String favoritesFolderAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
    );
    return '$_temp0';
  }

  @override
  String get favoritesNoFolders => 'No folders found';

  @override
  String get sessionTimerIntention =>
      'Your time is precious.\nTake only what you need.';

  @override
  String sessionTimerAlreadyToday(String time) {
    return 'Already $time on this today';
  }

  @override
  String sessionTimerTimesUp(String appName) {
    return 'Your time on $appName is complete.';
  }

  @override
  String get sessionTimerQuranQuote =>
      '\"Indeed, in the remembrance of Allah do hearts find rest.\"\n— Surah Ar-Ra\'d (13:28)';

  @override
  String get sessionTimerSpentToday => 'Spent today';

  @override
  String get sessionTimerLast7Days => 'Last 7 days';

  @override
  String get sessionTimerTakeMeOut => 'TAKE ME OUT OF HERE';

  @override
  String get sessionTimerMoreTime => 'A little more time';

  @override
  String sessionTimerAddMinutes(int minutes) {
    return '+${minutes}m';
  }

  @override
  String sessionTimerExtendedWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You\'ve extended $count times.',
      one: 'You\'ve extended 1 time.',
    );
    return '$_temp0\n\"And do not waste, for Allah does not love the wasteful.\" — Al-An\'am (6:141)';
  }

  @override
  String get focusTitle => 'Focus';

  @override
  String get focusSessionSaved => 'Focus session saved';

  @override
  String get focusHistoryError => 'Unable to open focus history.';

  @override
  String get focusDurationLabel => 'Focus duration';

  @override
  String get focusStatePaused => 'Paused';

  @override
  String get focusStateFocusing => 'Focusing';

  @override
  String get focusStartButton => 'Start focus';

  @override
  String get focusResumeButton => 'Resume';

  @override
  String get focusPauseButton => 'Pause';

  @override
  String get focusFinishSession => 'Finish session';

  @override
  String focusTodaySummary(int minutes, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
    );
    return 'Today · $minutes min · $_temp0';
  }

  @override
  String get focusHistoryButton => 'History';

  @override
  String get focusHistoryTitle => 'Focus history';

  @override
  String get focusChooseDayTooltip => 'Choose day';

  @override
  String get focusHistoryReadError => 'Unable to read history.';

  @override
  String get focusHistoryEmpty => 'No focus sessions this day';

  @override
  String get notifFilterTitle => 'Notification Filter';

  @override
  String get notifTabFiltered => 'Filtered';

  @override
  String get notifTabSettings => 'Settings';

  @override
  String get notifEmptyFiltered =>
      'Filtered notifications from apps that are not allowed will appear here.';

  @override
  String get notifTimeNow => 'now';

  @override
  String notifTimeMinutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String notifTimeHoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String notifTimeDaysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String get notifFilterDistractions => 'Filter distractions';

  @override
  String get notifOngoingVisible => 'Ongoing notifications stay visible.';

  @override
  String get notifGrantAccess => 'Grant notification access';

  @override
  String get notifAllowFrom => 'Allow notifications from';

  @override
  String get notifClearAllConfirmTitle => 'Clear all notifications?';

  @override
  String notifClearAllConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count held notifications will be removed.',
      one: '1 held notification will be removed.',
    );
    return '$_temp0';
  }

  @override
  String get notifRemoveOneTitle => 'Remove notification?';

  @override
  String notifRemoveOneBody(String title) {
    return '\"$title\" will be removed from your feed.';
  }

  @override
  String get notifFilterOffTitle => 'Filter is off';

  @override
  String get notifFilterOffSubtitle =>
      'Turn on the notification filter in Settings to hold distracting alerts quietly.';

  @override
  String get notifOpenSettings => 'Open Settings';

  @override
  String get notifAccessNeededTitle => 'Notification access needed';

  @override
  String get notifAccessNeededSubtitle =>
      'Grant notification access so Sukoon can hold selected apps on your device.';

  @override
  String get notifAllQuietTitle => 'All quiet here';

  @override
  String get notifAllQuietSubtitle =>
      'Held notifications from non-allowed apps will appear here.';

  @override
  String notifHeldCount(int count) {
    return '$count held';
  }

  @override
  String get notifOngoingAlwaysVisible =>
      'Ongoing notifications always stay visible.';

  @override
  String get notifFilterTurnedOffTitle => 'Filter is turned off';

  @override
  String get notifFilterTurnedOffSub =>
      'Turn on the switch above to choose which apps may notify you.';

  @override
  String get notifAccessDesc =>
      'Allow Sukoon to intercept and hold notifications from apps you do not whitelist.';

  @override
  String get notifAccessPrivacy =>
      'Notifications are processed only on your device and never leave your phone.';

  @override
  String get notifOpenAccessSettings => 'Open notification access settings';

  @override
  String get notifPassThroughRule =>
      'On = passes through · Off = held in your feed';

  @override
  String get notifCloseSearch => 'Close search';

  @override
  String get notifSearchApps => 'Search apps';

  @override
  String notifNoAppsMatch(String query) {
    return 'No apps match \"$query\"';
  }

  @override
  String notifYesterdayTime(String time) {
    return 'Yesterday $time';
  }

  @override
  String get appTimerTitle => 'App Timer';

  @override
  String get appTimerRefreshTooltip => 'Refresh usage';

  @override
  String get appTimerOnboardingTitle => 'Mindful screen time';

  @override
  String get appTimerOnboardingSub =>
      'See where your time goes and set gentle limits on the apps that pull you in.';

  @override
  String get appTimerPermUsageTitle => 'Usage access';

  @override
  String get appTimerPermUsageSub =>
      'Required · See which apps you use and for how long.';

  @override
  String get appTimerPermOverlayTitle => 'Appear on top';

  @override
  String get appTimerPermOverlaySub =>
      'Optional · Show your gentle reminder over the app you’re in.';

  @override
  String get appTimerPermNotifSub =>
      'Optional · Keep the timer alive quietly in the background.';

  @override
  String get appTimerPrivacyNote =>
      '100% on your device. Sukoon never collects, stores, or sends your usage anywhere.';

  @override
  String get appTimerOpenUsageSettings => 'Open Usage access settings';

  @override
  String get appTimerPermNeeded => 'Access needed';

  @override
  String get appTimerTabUsage => 'Usage';

  @override
  String get appTimerTabLimits => 'Limits';

  @override
  String get appTimerLoadingUsage => 'Loading usage…';

  @override
  String get appTimerNoUsageToday => 'No usage yet today';

  @override
  String get appTimerNoUsageTodaySub =>
      'Come back after using a few apps — your day will appear here.';

  @override
  String get appTimerTodayApps => 'Today · Apps';

  @override
  String appTimerDayApps(String day) {
    return '$day · Apps';
  }

  @override
  String get appTimerOnDeviceOnly =>
      'On-device only · nothing is collected or shared';

  @override
  String appTimerDeltaVsYesterday(int pct) {
    return '$pct% vs yesterday';
  }

  @override
  String get appTimerMostUsed => 'Most used';

  @override
  String get appTimerNoDataYet => 'No data yet';

  @override
  String get appTimerNoAppUsage => 'No app usage recorded';

  @override
  String appTimerPctOfTotal(int pct) {
    return '$pct% of total';
  }

  @override
  String get appTimerGentleReminders => 'Gentle reminders';

  @override
  String get appTimerGentleRemindersSub =>
      'A calm nudge when you reach a limit.';

  @override
  String get appTimerEnableOverlayNudge =>
      'Enable Appear-on-top for reliable nudges';

  @override
  String get appTimerFix => 'Fix';

  @override
  String get appTimerMonitoredApps => 'Monitored apps';

  @override
  String get appTimerAddApp => 'Add app';

  @override
  String get appTimerNoAppsYet => 'No apps yet';

  @override
  String get appTimerNoAppsYetSub => 'Add an app to set a gentle time limit.';

  @override
  String get appTimerLimitsHint =>
      'Tap a limit to change it · swipe a row to remove';

  @override
  String get appTimerAskEachTime => 'Ask each time';

  @override
  String get appTimerAddAppsTitle => 'Add apps to monitor';

  @override
  String appTimerLimitForApp(String appName) {
    return 'Limit for $appName';
  }

  @override
  String get appTimerAskMeEachTime => 'Ask me each time';

  @override
  String get appTimerDailyLimit => 'Daily limit';

  @override
  String scheduleAutoFocusName(String start, String end) {
    return 'Focus $start – $end';
  }

  @override
  String get scheduleStartTimeTitle => 'Start time';

  @override
  String get scheduleEndTimeTitle => 'End time';

  @override
  String get scheduleSaveError => 'Could not save schedule';

  @override
  String get scheduleEditTitle => 'Edit schedule';

  @override
  String get scheduleNewTitle => 'New schedule';

  @override
  String get scheduleNameLabel => 'Name';

  @override
  String get scheduleNameHint => 'e.g. Mindful morning';

  @override
  String get scheduleRepeatLabel => 'Repeat';

  @override
  String get scheduleStartLabel => 'START';

  @override
  String get scheduleEndLabel => 'END';

  @override
  String get scheduleTapToSet => 'Tap to set';

  @override
  String get scheduleChooseApps => 'Choose apps';

  @override
  String get scheduleScreenTime7d => 'Screen time · last 7 days';

  @override
  String scheduleSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get scheduleNoUsageData => 'No usage data yet';

  @override
  String get scheduleNoUsageDataSub =>
      'Grant usage access so your most-used\napps appear here, sorted by time.';

  @override
  String get hubGreetingLateNight => 'Late night';

  @override
  String get hubGreetingMorning => 'Good morning';

  @override
  String get hubGreetingAfternoon => 'Good afternoon';

  @override
  String get hubGreetingEvening => 'Good evening';

  @override
  String get hubGreetingWindDown => 'Wind down';

  @override
  String get hubSubLateNight => 'Rest is productive too';

  @override
  String get hubSubMorning => 'Start with intention';

  @override
  String get hubSubAfternoon => 'Stay in the flow';

  @override
  String get hubSubEvening => 'Finish strong';

  @override
  String get hubSubWindDown => 'Reflect on your progress';

  @override
  String hubStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count day streak',
      one: '1 day streak',
    );
    return '$_temp0';
  }

  @override
  String hubFocusedStat(String time) {
    return '$time focused';
  }

  @override
  String hubDoneStat(int count) {
    return '$count done';
  }

  @override
  String get hubDeepFocus => 'Deep Focus';

  @override
  String get hubShortBreak => 'Short Break';

  @override
  String get hubLongBreak => 'Long Break';

  @override
  String hubSessionToday(int number, String time) {
    return 'Session $number · $time today';
  }

  @override
  String get hubTapToStartFocusing => 'Tap to start focusing';

  @override
  String hubNotifQueued(int count) {
    return '$count queued';
  }

  @override
  String get hubAppBlockerTitle => 'App Blocker';

  @override
  String hubBlockedCount(int count) {
    return '$count blocked';
  }

  @override
  String get hubYourToDo => 'Your To Do';

  @override
  String get hubAddNewTask => 'Add new task';

  @override
  String hubMoreCount(int count) {
    return '+$count more';
  }

  @override
  String get hubTasksTitle => 'Tasks';

  @override
  String get hubSpaceClear => 'Your space is clear. Relax.';

  @override
  String hubPendingTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks pending',
      one: '1 task pending',
    );
    return '$_temp0';
  }

  @override
  String get hubFilterActive => 'Active';

  @override
  String get hubFilterDone => 'Done';

  @override
  String get hubNoCompletedTasks => 'No completed tasks';

  @override
  String get hubEmptyTasksBismillah =>
      'A productive day starts with intention.\nAdd your first task — Bismillah.';

  @override
  String get hubTodaysEvents => 'Today\'s Events';

  @override
  String get hubUpcoming => 'Upcoming';

  @override
  String get hubAddTask => 'Add Task';

  @override
  String get hubEventLabel => 'Event';

  @override
  String get hubAllDay => 'All day';

  @override
  String get hubCreateTodoFromEvent => 'Create Todo from Event';

  @override
  String get hubBlockAppsDuringEvent => 'Block apps during event';

  @override
  String hubEventBlockRuleName(String title) {
    return '$title block';
  }

  @override
  String get hubNewTask => 'New Task';

  @override
  String get hubTaskHint => 'What needs to be done?';

  @override
  String get hubPriority => 'Priority:';

  @override
  String get hubPriorityLow => 'Low';

  @override
  String get hubPriorityMed => 'Med';

  @override
  String get hubPriorityHigh => 'High';

  @override
  String get hubLinkedToDoubt => 'Linked to doubt ✓';

  @override
  String get hubLinkToDoubt => 'Link to academic doubt';

  @override
  String get hubNewEvent => 'New Event';

  @override
  String get hubEventTitleHint => 'Event title';

  @override
  String get hubEventDescHint => 'Description (optional)';

  @override
  String get hubSetTime => 'Set time';

  @override
  String get hubStart => 'Start';

  @override
  String get hubEndOptional => 'End (optional)';

  @override
  String get hubEnd => 'End';

  @override
  String get hubOptionalTag => '(optional)';

  @override
  String get hubSet => 'Set';

  @override
  String get hubColor => 'Color';

  @override
  String get hubCreateEvent => 'Create Event';

  @override
  String get hubDateLabel => 'Date';

  @override
  String get hubAddSpecificTime => 'Add specific time';

  @override
  String hubUnresolvedCount(int count) {
    return '$count unresolved';
  }

  @override
  String hubTotalCount(int count) {
    return '$count total';
  }

  @override
  String get hubNoDoubtsYet => 'No doubts yet';

  @override
  String get hubNoteDoubts => 'Note down academic questions';

  @override
  String get hubAddDoubt => 'Add Doubt';

  @override
  String get hubAnswerResolution => 'Answer / Resolution';

  @override
  String get hubAnswerHint => 'Type your answer or resolution...';

  @override
  String get hubUpdate => 'Update';

  @override
  String get hubMarkResolved => 'Mark Resolved';

  @override
  String hubResolvePrefix(String question) {
    return 'Resolve: $question';
  }

  @override
  String get hubTodoCreatedToast => 'Todo created ✓';

  @override
  String get hubNewDoubt => 'New Doubt';

  @override
  String get hubSubjectHint => 'Subject (e.g. Math, Physics)';

  @override
  String get hubDescribeDoubtHint => 'Describe your doubt...';

  @override
  String get hubTagsHint => 'Tags (comma separated)';

  @override
  String get hubUrgency => 'Urgency:';

  @override
  String get hubUrgencyMedium => 'Medium';

  @override
  String get hubUrgencyUrgent => 'Urgent';

  @override
  String get hubSubjectGeneral => 'General';

  @override
  String get hubNoEvents => 'No events';

  @override
  String get hubAddEvent => 'Add Event';

  @override
  String get hubSelectAppsToBlock => 'Select Apps to Block';

  @override
  String hubBlockRulePrefix(String name) {
    return 'Block rule: $name';
  }

  @override
  String hubAppsWillBlockEvent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps will be blocked during event',
      one: '1 app will be blocked during event',
    );
    return '$_temp0';
  }

  @override
  String get hubPresetFajr => 'Fajr Focus';

  @override
  String get hubPresetWork => 'Work Focus';

  @override
  String get hubPresetEvening => 'Evening Wind-down';

  @override
  String hubBlockerActiveNow(int count) {
    return '$count active now';
  }

  @override
  String get hubBlockerUntilTimerEnds => 'Until timer ends';

  @override
  String get hubBlockerAlwaysOn => 'Always on';

  @override
  String get hubBlockerPausedTomorrow => 'Paused — turns back on tomorrow';

  @override
  String get hubBlockerTurnOffPerm => 'Turn off permanently';

  @override
  String get hubBlockerDhikrPauseTitle => 'Pause the blocker?';

  @override
  String get hubBlockerDhikrDeleteTitle => 'Delete this block rule?';

  @override
  String get hubBlockerDhikrPrompt =>
      'Recite SubhanAllah 100 times to continue.';

  @override
  String hubBlockerDhikrProgress(int count) {
    return '$count / 100';
  }

  @override
  String get hubBlockerDhikrTap => 'Tap once for each recitation';

  @override
  String get hubBlockerDhikrPauseAction => 'Pause until tomorrow';

  @override
  String get hubBlockerDhikrDeleteAction => 'Delete rule';

  @override
  String get hubBlockerBlocksDistractions => 'Blocks common distractions';

  @override
  String hubBlockerAppsBlockedEdit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps blocked  ·  tap to edit',
      one: '1 app blocked  ·  tap to edit',
    );
    return '$_temp0';
  }

  @override
  String get hubDeleteScheduleTitle => 'Delete schedule?';

  @override
  String hubDeleteScheduleBody(String name) {
    return '\"$name\" will be removed.';
  }

  @override
  String get hubScheduleCreated => 'Schedule created';

  @override
  String get hubSelectAppsTitle => 'Select Apps';

  @override
  String hubAppsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps selected',
      one: '1 app selected',
    );
    return '$_temp0';
  }

  @override
  String get hubSelectAll => 'Select All';

  @override
  String get hubClear => 'Clear';

  @override
  String get hubSetupBlockerTitle => 'Setup App Blocker';

  @override
  String get hubSetupBlockerSub =>
      'To block apps from all entry points —\nnotifications, recent apps & more';

  @override
  String hubPermissionsGrantedProgress(int count) {
    return '$count / 2 permissions granted';
  }

  @override
  String get hubPermUsageDesc =>
      'Required to detect which app is in the foreground.\nThis is how the blocker knows when a blocked app opens.';

  @override
  String get hubPermNotifDesc =>
      'Required to keep the blocker running in the background.\nShows a small \"Focus Mode Active\" notification.';

  @override
  String get hubPleaseGrantAll => 'Please grant all permissions to continue';

  @override
  String get hubContinueCreateRule => 'Continue to Create Rule';

  @override
  String get hubGrantAllToContinue => 'Grant All Permissions to Continue';

  @override
  String get hubPermGrantedBadge => 'GRANTED';

  @override
  String get hubPermGrantBadge => 'GRANT';

  @override
  String commonSecondsShort(int count) {
    return '${count}s';
  }

  @override
  String get ambientSoundTitle => 'Ambient Sound';

  @override
  String get ambientSoundsSheetTitle => 'Ambient Sounds';

  @override
  String get ambientSoundsSheetSub => 'Play soothing background sounds';

  @override
  String get ambientStopSound => 'Stop Sound';

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerSunrise => 'Sunrise';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get prayerGeneric => 'Prayer';

  @override
  String get prayerAbbrevFajr => 'FAJ';

  @override
  String get prayerAbbrevDhuhr => 'DHU';

  @override
  String get prayerAbbrevAsr => 'ASR';

  @override
  String get prayerAbbrevMaghrib => 'MAG';

  @override
  String get prayerAbbrevIsha => 'ISH';

  @override
  String get prayerNafilTahajjud => 'Tahajjud';

  @override
  String get prayerNafilIshraq => 'Ishraq';

  @override
  String get prayerNafilChasht => 'Chasht';

  @override
  String get prayerNafilChashtDuha => 'Chasht (Duha)';

  @override
  String get prayerNafilAwwabin => 'Awwabin';

  @override
  String get fastingSuhoor => 'Suhoor';

  @override
  String get fastingIftar => 'Iftar';

  @override
  String get fastingSuhoorUpper => 'SUHOOR';

  @override
  String get fastingIftarUpper => 'IFTAR';

  @override
  String get calcMethod1 => 'University of Islamic Sciences, Karachi';

  @override
  String get calcMethod2 => 'Islamic Society of North America (ISNA)';

  @override
  String get calcMethod3 => 'Muslim World League (MWL)';

  @override
  String get calcMethod4 => 'Umm Al-Qura University, Makkah';

  @override
  String get calcMethod5 => 'Egyptian General Authority of Survey';

  @override
  String get calcMethod7 => 'Institute of Geophysics, Tehran';

  @override
  String get calcMethod8 => 'Gulf Region';

  @override
  String get calcMethod9 => 'Kuwait';

  @override
  String get calcMethod10 => 'Qatar';

  @override
  String get calcMethod11 => 'Majlis Ugama Islam Singapura';

  @override
  String get calcMethod12 => 'UOIF (France)';

  @override
  String get calcMethod13 => 'Diyanet İşleri Başkanlığı (Turkey)';

  @override
  String get calcMethod14 => 'Spiritual Administration of Muslims of Russia';

  @override
  String get calcMethod15 => 'Moonsighting Committee Worldwide';

  @override
  String get asrSchoolShafii => 'Shafi\'i';

  @override
  String get asrSchoolStandard => 'Standard';

  @override
  String get asrSchoolHanafi => 'Hanafi';

  @override
  String get asrSchoolIndoPak => 'Indo-Pak';

  @override
  String get locationGpsDisabled =>
      'Location services are disabled. Please enable GPS.';

  @override
  String get locationPermDenied => 'Location permission denied.';

  @override
  String get locationPermPermanent =>
      'Location permission permanently denied. Please enable in Settings.';

  @override
  String locationLatLngFallback(String lat, String lng) {
    return 'Lat: $lat, Lng: $lng';
  }

  @override
  String get notifChannelPrayerReminderName => 'Prayer Reminders';

  @override
  String get notifChannelPrayerReminderDesc =>
      'Banner with system sound — Notify mode';

  @override
  String get notifChannelPrayerAdhanName => 'Prayer Adhan';

  @override
  String get notifChannelPrayerAdhanDesc =>
      'Notification with Adhan sound — Adhan mode';

  @override
  String get notifChannelPrayerPreviewName => 'Prayer Alarm Preview';

  @override
  String get notifChannelPrayerPreviewDesc => 'Example alarm notifications';

  @override
  String notifPrayerTimeTitle(String prayer) {
    return '🕌 $prayer TIME';
  }

  @override
  String get notifTapToDismiss => 'Tap to dismiss';

  @override
  String notifPrayerPreviewTitle(String prayer) {
    return '🕌 $prayer — Example Preview';
  }

  @override
  String get notifPrayerMsgFajr =>
      'Rise before the sun — the most beloved prayer to Allah ☀️';

  @override
  String get notifPrayerMsgDhuhr =>
      'Pause your day, reconnect with your Lord 🫶';

  @override
  String get notifPrayerMsgAsr =>
      'Don\'t let this prayer slip away — the angels are witnessing 🌤️';

  @override
  String get notifPrayerMsgMaghrib =>
      'The sun has set — rush to meet your Lord 🌅';

  @override
  String get notifPrayerMsgIsha =>
      'Close your day with peace and forgiveness 🌙';

  @override
  String notifPrayerMsgGeneric(String prayer) {
    return 'It\'s time for $prayer prayer';
  }

  @override
  String get salahWakeTitle => 'Salah Wake';

  @override
  String get salahWakeSetLocation => 'Set your location to see Salah times';

  @override
  String get salahWakeCardSub => 'Tap to configure prayer alarms';

  @override
  String get salahStartingIn => 'starting in ';

  @override
  String salahInPrefix(String duration) {
    return 'in $duration';
  }

  @override
  String salahDurationHrsMins(int hours, int minutes) {
    return '$hours hrs, $minutes mins';
  }

  @override
  String salahDurationMinsSecs(int minutes, int seconds) {
    return '$minutes mins, $seconds secs';
  }

  @override
  String salahDurationSecs(int seconds) {
    return '$seconds secs';
  }

  @override
  String get salahModeOff => 'Off';

  @override
  String get salahModeNotify => 'Notify';

  @override
  String get salahModeAdhan => 'Adhan';

  @override
  String get salahModeOffDescLong => 'No alarm or notification';

  @override
  String get salahModeNotifyDescLong => 'Silent banner notification';

  @override
  String get salahModeAdhanDescLong => 'Notification with Adhan audio';

  @override
  String get salahModeOffDescSunrise => 'No notification';

  @override
  String get salahModeOffDescShort => 'No alarm';

  @override
  String get salahModeNotifyDescShort => 'Silent notification';

  @override
  String get salahModeAdhanDescShort => 'Notification with Adhan';

  @override
  String get salahAlarmModeSheetTitle => 'Alarm Mode';

  @override
  String get salahTapToSelect => 'Tap to select';

  @override
  String salahPrayerAlarmTitle(String prayer) {
    return '$prayer Alarm';
  }

  @override
  String get salahNextBadge => 'NEXT';

  @override
  String get salahAdjOnTime => 'On time';

  @override
  String salahAdjEarly(int minutes) {
    return '${minutes}m early';
  }

  @override
  String salahAdjAfter(int minutes) {
    return '${minutes}m after';
  }

  @override
  String get salahPermNeededTitle => 'Permission Needed';

  @override
  String get salahPermNotifHelp =>
      'Notification access is needed to alert you at prayer times.';

  @override
  String get salahPermNotifRequiredMsg =>
      'Notification permission is required. Please enable it in Settings.';

  @override
  String get salahPermOpenSettings => 'Open Settings';

  @override
  String get salahPermIveEnabled => 'I\'ve enabled it';

  @override
  String get salahPermHeaderTitle => 'Alarm Permissions';

  @override
  String get salahPermHeaderSub =>
      'These ensure your prayer alarms fire reliably.';

  @override
  String get salahPermNotificationsTitle => 'Notifications';

  @override
  String get salahPermNotificationsDesc => 'Show alerts at prayer times';

  @override
  String get salahPermExactAlarmsTitle => 'Exact Alarms';

  @override
  String get salahPermExactAlarmsDesc => 'Fire at the precise prayer time';

  @override
  String salahPermContinueProgress(int granted) {
    return 'CONTINUE  ($granted/2 granted)';
  }

  @override
  String get salahPermGrantBtn => 'GRANT PERMISSIONS';

  @override
  String get salahPermSkipForNow => 'Skip for now';

  @override
  String get salahPermBadgeDone => 'DONE';

  @override
  String get salahPermBadgeRequired => 'REQUIRED';

  @override
  String get salahPermBadgeOptional => 'OPTIONAL';

  @override
  String get salahOnboardingWhereTitle => 'Where do you pray?';

  @override
  String get salahOnboardingWhereSub =>
      'Choose your location for prayer times. On the next screen, choose which prayers should ring.';

  @override
  String get salahOnboardingUseLocation => 'Use my location';

  @override
  String get salahOnboardingCityLabel => 'City or town';

  @override
  String get salahOnboardingCityHint => 'Search without location access';

  @override
  String get salahOnboardingSearchCitiesTip => 'Search cities';

  @override
  String get salahOnboardingEnter2Chars =>
      'Enter at least two letters of your city or town.';

  @override
  String get salahOnboardingNoMatches =>
      'No matches. Try a nearby town or check your connection.';

  @override
  String get salahOnboardingLocError =>
      'Couldn’t get your location. Search for your city instead.';

  @override
  String get salahOnboardingSaveError =>
      'Couldn’t save your location. Please try again.';

  @override
  String get salahOnboardingCalcTitle => 'Calculation settings';

  @override
  String get salahOnboardingCalcSub => 'Match your local mosque';

  @override
  String get salahOnboardingCalcMethodLabel => 'Calculation method';

  @override
  String get salahOnboardingAsrLabel => 'Asr calculation';

  @override
  String get salahOnboardingSaving => 'Saving…';

  @override
  String get salahOnboardingChooseAlerts => 'Choose prayer alerts';

  @override
  String get salahSettingsSubtitle => 'Prayer times & alarms';

  @override
  String get salahSettingsSetLocation => 'Set location';

  @override
  String get salahSettingsChipLocation => 'LOCATION';

  @override
  String get salahSettingsChipMethod => 'METHOD';

  @override
  String get salahSettingsChipMadhab => 'MADHAB';

  @override
  String get salahSettingsTimesUnavailableRetry => 'Times unavailable · Retry';

  @override
  String salahSettingsModeNeedsPerms(String mode) {
    return '\"$mode\" needs permissions';
  }

  @override
  String get salahSettingsAlarmRequires => 'This alarm type requires:';

  @override
  String get salahSettingsLoadingTimes => 'Loading prayer times…';

  @override
  String get salahSettingsTimesUnavailable => 'Prayer times unavailable';

  @override
  String get salahSettingsCheckConnRetry =>
      'Check your connection and tap to retry';

  @override
  String get salahSettingsSetYourLocation => 'Set your location';

  @override
  String get salahSettingsAutoDetectOrSearch =>
      'Auto-detect or search a city to load prayer times';

  @override
  String get salahSettingsNoUpcomingToday => 'No upcoming time today';

  @override
  String get salahSettingsViewTomorrow =>
      'View tomorrow for the next prayer times';

  @override
  String get salahSettingsNextPrayerUpper => 'NEXT PRAYER';

  @override
  String get salahSettingsInWord => 'in';

  @override
  String get salahSettingsDetectingLocation => 'Detecting your location…';

  @override
  String salahSettingsAutoDetected(String city) {
    return 'Auto-detected: $city';
  }

  @override
  String get salahSettingsSearchCityHint => 'Search city...';

  @override
  String get salahSettingsAutoDetectTooltip => 'Auto-detect location';

  @override
  String get salahSettingsCalcMethodUpper => 'CALCULATION METHOD';

  @override
  String get salahSettingsAsrSchoolTitle => 'Asr Calculation School';

  @override
  String get salahSettingsDefaultMethod => 'Default';

  @override
  String get salahSettingsLocPermPermanent =>
      'Location permission is permanently denied. Enable it in Settings.';

  @override
  String get salahSettingsOpenSettingsAction => 'OPEN SETTINGS';

  @override
  String get salahSettingsCouldNotDetectLoc => 'Could not detect location.';

  @override
  String salahSettingsAlarmTurnedOff(String label) {
    return '$label alarm turned off';
  }

  @override
  String salahSettingsTimeUnavailableErr(String label) {
    return '$label time is unavailable';
  }

  @override
  String salahSettingsAlarmSetFor(String label, String time) {
    return '$label alarm set for $time';
  }

  @override
  String salahSettingsCouldNotSetAlarm(String error) {
    return 'Could not set alarm: $error';
  }

  @override
  String get salahSettingsSectionDisplay => 'DISPLAY';

  @override
  String get salahSettingsHomeWidget => 'Home Screen Widget';

  @override
  String get salahSettingsHomeWidgetSub => 'Display next prayer card on home';

  @override
  String get salahSettingsWidgetStyle => 'Widget Style';

  @override
  String get salahSettingsWidgetStandard => 'Standard';

  @override
  String get prayerPeriodMorning => 'Morning';

  @override
  String get prayerPeriodAfternoon => 'Afternoon';

  @override
  String get prayerPeriodEvening => 'Evening';

  @override
  String get prayerPeriodNight => 'Night';

  @override
  String ramadanDayBadge(int day) {
    return 'RAMADAN · DAY $day';
  }

  @override
  String get fastingSetLocInSettings => 'Set location in Settings';

  @override
  String get fastingTapToRetry => 'Tap to retry';

  @override
  String get salahTrackerHeader => 'SALAH TRACKER';

  @override
  String get salahTrackerAllDone => 'All prayers completed! ✨';

  @override
  String salahTrackerRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prayers remaining',
      one: '1 prayer remaining',
    );
    return '$_temp0';
  }

  @override
  String salahTrackerNafilCount(int count) {
    return 'NAFIL · $count/4';
  }

  @override
  String get salahTrackerNafilUpper => 'NAFIL PRAYERS';

  @override
  String get celebrationBadge => 'MASHAALLAH · 5 / 5';

  @override
  String get celebrationTitle => 'All 5 Salah Complete';

  @override
  String get celebrationSubtitle => 'May Allah accept it from us and from you';

  @override
  String get celebrationTapContinue => 'Tap anywhere to continue';

  @override
  String get prayerWeeklyActivity => 'WEEKLY ACTIVITY';

  @override
  String get prayerAnalyticsTitle => 'Prayer Analytics';

  @override
  String get prayerAnalyticsPaywallSub =>
      'Track your spiritual journey with detailed\ninsights and progress metrics';

  @override
  String get prayerAnalyticsUpgrade => 'Upgrade to Premium';

  @override
  String get prayerAnalyticsHeaderSub => 'Your spiritual journey';

  @override
  String get prayerAnalyticsTabOverview => 'Overview';

  @override
  String get prayerAnalyticsTabQadha => 'Qadha';

  @override
  String get prayerAnalyticsTabCalendar => 'Calendar';

  @override
  String get prayerAnalyticsTabAchievements => 'Achievements';

  @override
  String get prayerAnalyticsRecentPrayers => 'RECENT PRAYERS';

  @override
  String get prayerAnalyticsTotalPrayers => 'TOTAL PRAYERS';

  @override
  String get prayerAnalyticsTodayUpper => 'TODAY';

  @override
  String get prayerAnalyticsThisMonth => 'THIS MONTH';

  @override
  String get prayerAnalyticsTotalNafil => 'TOTAL NAFIL';

  @override
  String get prayerAnalyticsDayStreakUpper => 'DAY STREAK';

  @override
  String get prayerAnalyticsSaveStreakHint =>
      'Complete 3 prayers to save streak';

  @override
  String get prayerAnalyticsDailyGoalDone => 'DAILY GOAL COMPLETED';

  @override
  String get prayerAnalyticsDailyGoal => 'DAILY GOAL';

  @override
  String prayerAnalyticsRemainingToday(int count) {
    return '$count remaining today';
  }

  @override
  String get prayerAnalyticsPerfectBadge => '✓ PERFECT';

  @override
  String prayerAnalyticsTotalBadge(int count) {
    return '$count total';
  }

  @override
  String get prayerNafilGuideTitle => 'Nafl Prayers Guide';

  @override
  String get prayerNafilTahajjudTime => 'Late night (last third of the night)';

  @override
  String get prayerNafilTahajjudDesc =>
      'The most virtuous prayer after the obligatory prayers. It illuminates the heart and brings one closer to Allah.';

  @override
  String get prayerNafilIshraqTime => '15-20 mins after sunrise';

  @override
  String get prayerNafilIshraqDesc =>
      'Offering 2-4 rakats brings the reward of a complete Hajj and Umrah (Tirmidhi).';

  @override
  String get prayerNafilChashtTime => 'Mid-morning to before Dhuhr';

  @override
  String get prayerNafilChashtDesc =>
      'Charity for every joint in the body. Known as the prayer of the oft-returning (Awwabin) to Allah.';

  @override
  String get prayerNafilAwwabinTime => 'Between Maghrib and Isha';

  @override
  String get prayerNafilAwwabinDesc =>
      '6 or more rakats for forgiveness of sins. \"Whoever prays 6 rakats after Maghrib... it equals 12 years of worship.\"';

  @override
  String prayerCalendarNamazSubtitle(int year) {
    return 'Namaz • $year';
  }

  @override
  String prayerAchievementsUnlockedOf(int unlocked, int total) {
    return '$unlocked of $total';
  }

  @override
  String get prayerAchievementsUnlockedLabel => 'Achievements unlocked';

  @override
  String get prayerMilestonesUpper => 'MILESTONES';

  @override
  String get prayerAchievementUnlocked => 'Unlocked';

  @override
  String get prayerAchievementLocked => 'Locked';

  @override
  String get prayerAchievementTierBronze => 'Bronze';

  @override
  String get prayerAchievementTierSilver => 'Silver';

  @override
  String get prayerAchievementTierGold => 'Gold';

  @override
  String get prayerAchievementTierPlatinum => 'Platinum';

  @override
  String get prayerAchFirstOrd => '1st';

  @override
  String get prayerAchSubPrayer => 'PRAYER';

  @override
  String get prayerAchDescFirstPrayer => 'Complete your first prayer';

  @override
  String get prayerAchSubPerfectDay => 'PERFECT DAY';

  @override
  String get prayerAchDescFirstPerfect => 'Complete all 5 prayers in a day';

  @override
  String get prayerAchSubDayStreak => 'DAY STREAK';

  @override
  String get prayerAchDescStreak7 => 'Maintain a 7-day streak';

  @override
  String get prayerAchSubPrayers => 'PRAYERS';

  @override
  String get prayerAchDesc100Prayers => 'Complete 100 prayers';

  @override
  String get prayerAchDescStreak30 => 'Maintain a 30-day streak';

  @override
  String get prayerAchSubPerfectDays => 'PERFECT DAYS';

  @override
  String get prayerAchDesc10Perfect => 'Achieve 10 perfect days';

  @override
  String get prayerAchSubFajr => 'FAJR';

  @override
  String get prayerAchDesc30Fajr => 'Pray Fajr 30 times';

  @override
  String get prayerAchDesc500Prayers => 'Complete 500 prayers';

  @override
  String get prayerAchDescStreak100 => 'Maintain a 100-day streak';

  @override
  String get qadhaTrackerTitle => 'Qadha Tracker';

  @override
  String get qadhaIntroDesc =>
      'Track and make up your missed prayers.\nStart with an estimate or enter manually.';

  @override
  String get qadhaEstimateBtn => 'Estimate My Qadha';

  @override
  String get qadhaEnterManuallyBtn => 'Enter Manually';

  @override
  String get qadhaIntentionQuote =>
      'Your intention to make up prayers\nis itself a beautiful act of worship';

  @override
  String get qadhaCompleteLabel => 'Complete!';

  @override
  String get qadhaStatPrayed => 'Prayed';

  @override
  String get qadhaStatRemaining => 'Remaining';

  @override
  String get qadhaStatTotal => 'Total';

  @override
  String get qadhaPlusFullDay => '+1 Full Day (all 5 prayers)';

  @override
  String get qadhaBreakdownUpper => 'PRAYER BREAKDOWN';

  @override
  String get qadhaAutoAddedNotice =>
      'Missed prayers from your main Salah Tracker are tracked and added here automatically.';

  @override
  String qadhaCountRemaining(int count) {
    return '$count remaining';
  }

  @override
  String get qadhaIPrayedBtn => 'I Prayed';

  @override
  String get qadhaReestimateBtn => 'Re-estimate';

  @override
  String get qadhaEncouragementNote =>
      'Every prayer made up is a step closer to Allah';

  @override
  String get qadhaManualTitle => 'Enter Missed Prayers';

  @override
  String get qadhaManualSub => 'Enter your best estimate per prayer type';

  @override
  String get qadhaLockStartBtn => 'Lock & Start Tracking';

  @override
  String get qadhaResetDialogTitle => 'Reset Qadha Tracker?';

  @override
  String get qadhaResetDialogBody =>
      'This will clear all your Qadha data.\nYou\'ll need to set up again.';

  @override
  String get interruptPauseReflect => 'Pause & Reflect';

  @override
  String interruptOpeningApp(String appName) {
    return 'Opening $appName';
  }

  @override
  String get interruptGentleMsg =>
      'Take a moment to reflect before you scroll.';

  @override
  String interruptModerateMsg(int count) {
    return 'This is your ${count}th time today.\nLet\'s do some dhikr first.';
  }

  @override
  String interruptFirmMsg(int count) {
    return 'You\'ve been here $count times today.\nYour time is precious.';
  }

  @override
  String interruptStrongMsg(int count) {
    return '$count interrupts today.\nConsider if this aligns with your goals.';
  }

  @override
  String get interruptTimeBalance => 'Today\'s Time Balance';

  @override
  String get interruptIslamicLabel => 'Islamic';

  @override
  String get interruptSocialLabel => 'Social';

  @override
  String interruptAheadOnDeen(int minutes) {
    return '+${minutes}m ahead on deen';
  }

  @override
  String interruptBehindOnDeen(int minutes) {
    return '${minutes}m behind on deen';
  }

  @override
  String get interruptDhikrToUnlock => 'Dhikr to Unlock';

  @override
  String get interruptTapSubhanAllah => 'Tap to count SubhanAllah';

  @override
  String get interruptTapLabel => 'TAP';

  @override
  String get interruptMashaAllahProceed => 'MashaAllah! You may proceed.';

  @override
  String get interruptBreathingTitle => 'Breathing Exercise';

  @override
  String get interruptBreatheIn => 'Breathe In';

  @override
  String get interruptBreatheOut => 'Breathe Out';

  @override
  String interruptCycleProgress(int current, int total) {
    return 'Cycle $current of $total';
  }

  @override
  String get interruptCompleteCheck => 'Complete ✓';

  @override
  String get interruptStartBreathing => 'Start Breathing';

  @override
  String interruptContinueToApp(String appName) {
    return 'Continue to $appName';
  }

  @override
  String get interruptCompleteDhikrFirst => 'Complete dhikr to proceed';

  @override
  String get interruptMashaAllahExclaim => 'MashaAllah!';

  @override
  String interruptCompletedDhikrCount(int count) {
    return 'You completed $count dhikr';
  }

  @override
  String get interruptEarnedMindfully => 'You earned your access mindfully.';

  @override
  String get dhikrSectionTitle => 'DHIKR';

  @override
  String get dhikrSetTarget => 'Set Target';

  @override
  String get dhikrHowManyPerRound => 'How many times per round?';

  @override
  String get dhikrTapToCount => 'Tap to count';

  @override
  String get dhikrAnalyticsTitle => 'Dhikr Analytics';

  @override
  String dhikrAnalyticsSub(String total, int streak) {
    return '$total total · $streak day streak';
  }

  @override
  String get calTaskToday => 'Today';

  @override
  String get calTaskAdd => 'Add Task';

  @override
  String get calTaskEdit => 'Edit Task';

  @override
  String get calTaskDelete => 'Delete Task';

  @override
  String get calTaskSave => 'Save';

  @override
  String get calTaskCancel => 'Cancel';

  @override
  String get weeklyBarakahTitle => 'Weekly Barakah Report';

  @override
  String get weeklyBarakahShare => 'Share Your Progress';

  @override
  String get yearDotsSwipeToExit => 'Swipe down to exit';

  @override
  String yearDotsDay(int n) {
    return 'Day $n';
  }

  @override
  String get yearDotsToday => 'today';

  @override
  String get yearDotsColor => 'COLOR';

  @override
  String get donationUpiTitle => 'Give by UPI';

  @override
  String get donationUpiInstructions =>
      'Use this ID in your preferred UPI app to support Abu Bakar.';

  @override
  String get donationUpiCopied => 'UPI ID copied';

  @override
  String get donationCopyUpi => 'Copy UPI ID';

  @override
  String get donationKofiError => 'Couldn’t open Ko-fi. Please try again.';

  @override
  String get donationSupportTitle => 'Support Sukoon';

  @override
  String get donationHeading => 'Help me keep Sukoon growing';

  @override
  String get donationDeveloperMessage =>
      'I built Sukoon to bring the Quran, prayer tools and a quieter home screen into one place. If it’s helped you, a gift of any size helps me fix bugs and keep the app up to date.';

  @override
  String get donationDeveloperSignature => '— Abu Bakar, developer of Sukoon';

  @override
  String get donationGiveUpi => 'Give with UPI';

  @override
  String get donationGiveKofi => 'Support on Ko-fi';

  @override
  String get donationVoluntaryNotice =>
      'Choose your own amount. Gifts are voluntary and non-refundable.';

  @override
  String get donationReadFullVerse => 'Read full verse on Quran.com';

  @override
  String get donationVerseTitle => 'Al-Baqarah 2:195';

  @override
  String get donationVerseBrowserError =>
      'Couldn’t open Quran.com. Check your connection.';

  @override
  String get donationOpenVerseBrowser => 'Open verse in browser';

  @override
  String get usagePermissionNeeded => 'Permission Needed';

  @override
  String get usagePermissionExplanation =>
      'App Timer (Precision Mode) needs \"Usage Access\" to detect which app is open and enforce your time limits.\n\nTap \"Grant Access\" → find Sukoon → turn it on.';

  @override
  String get updateAvailableTitle => 'Update Available';

  @override
  String get updateAvailableBody =>
      'A new version of Sukoon Launcher is available.';

  @override
  String get updateBackgroundBody =>
      'The update will download in the background while you continue using the app.';

  @override
  String get updateAction => 'Update';

  @override
  String get updateReadyTitle => 'Update Ready';

  @override
  String get updateDownloadedBody => 'Update downloaded successfully.';

  @override
  String get updateRestartBody => 'Restart the app to apply the update.';

  @override
  String get updateRestartAction => 'Restart Now';

  @override
  String get permissionsDetail1 => 'GPS · Prayer Times';

  @override
  String get permissionsDetail2 => 'Alerts · Prayer Reminders';

  @override
  String get permissionsDetail3 => 'Precise scheduling';

  @override
  String get permissionsDetail4 => 'Overlay · Zen / App Blocker';

  @override
  String get permissionsDetail5 => 'App Timer · App Stats';

  @override
  String get permissionsDetail6 => 'Silence during Zen Mode';

  @override
  String get permissionsDetail7 => 'Background service reliability';

  @override
  String get permissionsDetail8 => 'Custom Adhan ringtone';

  @override
  String get eventNew => 'New Event';

  @override
  String get eventTitleHint => 'Event title';

  @override
  String get eventDescriptionHint => 'Description (optional)';

  @override
  String get eventDate => 'Date';

  @override
  String get eventAllDay => 'All day';

  @override
  String get eventAddTime => 'Add specific time';

  @override
  String get eventStart => 'Start';

  @override
  String get eventEnd => 'End';

  @override
  String get eventOptional => '(optional)';

  @override
  String get eventColor => 'Color';

  @override
  String get eventCreate => 'Create Event';

  @override
  String get dhikrAnalyticsLabel => 'Analytics';

  @override
  String dhikrDayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '🔥 $count day streak',
      one: '🔥 1 day streak',
      zero: 'No streak yet',
    );
    return '$_temp0';
  }

  @override
  String get calendarAddDayTask => 'Add a task for this day';

  @override
  String get calendarFridaySunnahs => 'Friday Sunnahs';

  @override
  String get calendarTask => 'Task';

  @override
  String get calendarTaskHint => 'E.g., Read Quran, Call parents...';

  @override
  String get bismillahTransliteration => 'Bismillah';

  @override
  String get bismillahMeaning => 'In the name of Allah';

  @override
  String get dashboardDeenMode => 'Deen Mode';

  @override
  String get dashboardDeenDndAccess => 'Do Not Disturb Access';

  @override
  String get dashboardDeenDndExplanation =>
      'Deen Mode needs Do Not Disturb access to silence all notifications.\n\nPlease find \"Sukoon\" and enable it.';

  @override
  String get dashboardGrantPermission => 'Grant Permission';

  @override
  String get dashboardDeenAlreadyLeaving => 'Already leaving?';

  @override
  String get dashboardDeenStay => 'Stay in Deen Mode';

  @override
  String get dashboardKeepGoing => 'Keep Going';

  @override
  String get dashboardBeautifulSession => 'Beautiful session!';

  @override
  String get dashboardStayMore => 'Stay a bit more';

  @override
  String get dashboardDeenFocus => 'Distraction-free · Pure focus';

  @override
  String get dashboardVerseMoment => 'Verse of the Moment';

  @override
  String get dashboardTafseer => 'Tafseer';

  @override
  String get dashboardDhikrCounter => 'Dhikr Counter';

  @override
  String get dashboardTarget => 'Target';

  @override
  String get dashboardIslamicHub => 'Islamic Hub';

  @override
  String get dashboardPhoneCall => 'Phone Call';

  @override
  String get dashboardCallsAvailable =>
      'Make or receive calls — always accessible';

  @override
  String get dashboardDial => 'Dial';

  @override
  String get dashboardLeaveDeen => 'Leave Deen Mode';

  @override
  String get dashboardRead => 'Read';

  @override
  String get dashboardDhikrAnalyticsIntro =>
      'Track your dhikr journey with detailed\ninsights and achievements';

  @override
  String get dashboardRememberAllah => 'Remember Allah always';

  @override
  String get dashboardWeeklyActivity => 'Weekly Activity';

  @override
  String get dashboardDhikrBreakdown => 'Dhikr Breakdown';

  @override
  String get dashboardNextMilestone => 'Next Milestone';

  @override
  String get dashboardTotalDhikrUpper => 'TOTAL DHIKR';

  @override
  String get dashboardGoalsMet => 'GOALS MET';

  @override
  String get dashboardDhikrSaveStreak =>
      'Count dhikr today to save your streak';

  @override
  String get dashboardWeeklyEstimate => 'WEEKLY EST';

  @override
  String get dashboardDailyAverage => 'DAILY AVG';

  @override
  String get dashboardAllMilestones => 'ALL MILESTONES COMPLETED';

  @override
  String get dashboardNextMilestoneUpper => 'NEXT MILESTONE';

  @override
  String get dashboardYearStats => 'Year Stats';

  @override
  String get dashboardActiveDays => 'Active Days';

  @override
  String get dashboardYearTotal => 'Year Total';

  @override
  String get dashboardBestDay => 'Best Day';

  @override
  String get dashboardDhikrYearHint =>
      'Brighter dot = more dhikr that day. Count daily to fill your year.';

  @override
  String get dashboardNames99 => '99 Names';

  @override
  String get dashboardDuas => 'Duas';

  @override
  String get dashboardMorningAdhkar => 'Morning Adhkar';

  @override
  String get dashboardEveningAdhkar => 'Evening Adhkar';

  @override
  String get dashboardTapIncrement => 'Tap +1';

  @override
  String get dashboardAsmaHusna => 'Asma ul Husna';

  @override
  String get dashboardPropheticDuas => 'Prophetic Duas';

  @override
  String get dashboardAuthenticSupplications => 'Authentic supplications';

  @override
  String get dashboardMilestone => 'MILESTONE';

  @override
  String get dashboardFirstStep => 'First Step';

  @override
  String get dashboardFirstDhikr => 'Complete your first dhikr';

  @override
  String get dashboardCenturyClub => 'Century Club';

  @override
  String get dashboardReach100 => 'Reach 100 total dhikr';

  @override
  String get dashboardWeekWarrior => 'Week Warrior';

  @override
  String get dashboardGoalGetter => 'Goal Getter';

  @override
  String get dashboardComplete10Targets => 'Complete daily target 10 times';

  @override
  String get dashboardDevoted => 'Devoted';

  @override
  String get dashboardReach1000 => 'Reach 1,000 total dhikr';

  @override
  String get dashboardMonthMaster => 'Month Master';

  @override
  String get dashboardRisingStar => 'Rising Star';

  @override
  String get dashboardReach10000 => 'Reach 10,000 total dhikr';

  @override
  String get dashboardDhikrMaster => 'Dhikr Master';

  @override
  String get dashboardReach100000 => 'Reach 100,000 total dhikr';

  @override
  String get dashboardFortyDuas => '40 Duas';

  @override
  String get dashboardEssentialSupplications => 'Essential supplications';

  @override
  String get dashboardDuaCopied => 'Dua copied';

  @override
  String get dashboardCopy => 'Copy';

  @override
  String get dashboardTapRead => 'tap to read';

  @override
  String get dashboardFortyHadiths => '40 Hadiths';

  @override
  String get dashboardPropheticWisdom => 'Prophetic wisdom';

  @override
  String get dashboardHadithCopied => 'Hadith copied';

  @override
  String get dashboardShare => 'Share';

  @override
  String get dashboardTapTranslation => 'tap to read translation';

  @override
  String get dashboardQadhaEstimation => 'Qadha Estimation';

  @override
  String get dashboardAlwaysPrayed => 'Always prayed';

  @override
  String get dashboardLastYear => 'Last 1 year';

  @override
  String get dashboardStartedRecently => 'Started recently';

  @override
  String get dashboardLast3Years => 'Last 2–3 years';

  @override
  String get dashboardFewYearsAgo => 'A few years ago';

  @override
  String get dashboardLast5Years => 'Last 5 years';

  @override
  String get dashboardHalfDecade => 'Half a decade';

  @override
  String get dashboardMore5Years => 'More than 5 years';

  @override
  String get dashboardLongTime => 'A long time';

  @override
  String get dashboardEnterExactYears => 'Enter exact years';

  @override
  String get dashboardQadhaWhen => 'When did you start\npraying regularly?';

  @override
  String get dashboardQadhaWhenHint =>
      'Think about when you became consistent with 5 daily prayers.';

  @override
  String get dashboardQadhaNone => 'MashaAllah! No qadha needed.';

  @override
  String get dashboardYearsNotPraying => 'Years not praying';

  @override
  String get dashboardRarely => 'Rarely';

  @override
  String get dashboardMissedFew => 'Missed a few here and there';

  @override
  String get dashboardSometimes => 'Sometimes';

  @override
  String get dashboardMissedRegular => 'Missed regularly but not daily';

  @override
  String get dashboardOften => 'Often';

  @override
  String get dashboardMissedMost => 'Missed most prayers';

  @override
  String get dashboardAlmostAll => 'Almost all';

  @override
  String get dashboardRarelyPrayed => 'Rarely prayed during that time';

  @override
  String get dashboardQadhaFrequency =>
      'Before that, how often\ndid you miss salah?';

  @override
  String get dashboardQadhaHonesty =>
      'Be honest with yourself. There\'s no judgment here.';

  @override
  String get dashboardConservative => 'Conservative';

  @override
  String get dashboardLowerEstimate => 'Lower estimate — start lighter';

  @override
  String get dashboardBalanced => 'Balanced';

  @override
  String get dashboardMiddleEstimate => 'Recommended — middle ground';

  @override
  String get dashboardStrict => 'Strict';

  @override
  String get dashboardHigherEstimate => 'Higher estimate — be thorough';

  @override
  String get dashboardQadhaChooseStyle => 'Choose your\nestimation style';

  @override
  String get dashboardQadhaStyleHint =>
      'This adjusts how many prayers are estimated. You can always change it later.';

  @override
  String get dashboardRecommended => 'Recommended';

  @override
  String get dashboardPrayersLower => 'prayers';

  @override
  String get dashboardEstimatedQadha => 'Estimated Qadha';

  @override
  String get dashboardYears => 'Years';

  @override
  String get dashboardFrequency => 'Frequency';

  @override
  String get dashboardStyle => 'Style';

  @override
  String get dashboardQadhaEstimateNotice =>
      'This is only an estimate.\nYour sincere intention matters most.';

  @override
  String get dashboardAcceptEstimate => 'Accept Estimate';

  @override
  String get dashboardEditManually => 'Edit Manually';

  @override
  String get dashboardSavedVerses => 'Saved Verses';

  @override
  String get dashboardNoSavedVerses => 'No saved verses yet';

  @override
  String get dashboardBookmarkHint =>
      'Tap the bookmark icon on\n\"Verse of the Moment\" to save';

  @override
  String get dashboardWidgets => 'Widgets';

  @override
  String get dashboardDeenSummary => 'Quran · Dhikr · Calls only';

  @override
  String get dashboardSaved => 'Saved';

  @override
  String get dashboardEditWidgets => 'Edit Widgets';

  @override
  String get dashboardWidgetsHint =>
      'Toggle widgets to show or hide them on your dashboard';

  @override
  String get dashboardCharityLog => 'CHARITY LOG';

  @override
  String get dashboardTotalCharity => 'Total Charity';

  @override
  String get dashboardEntries => 'Entries';

  @override
  String get dashboardCharityHint => 'Tap + to record your sadaqah';

  @override
  String get dashboardLogCharity => 'Log Charity';

  @override
  String get dashboardCharityDescriptionHint =>
      'What did you give? (e.g. Masjid donation)';

  @override
  String get dashboardAmount => 'Amount';

  @override
  String get dashboardCategoryUpper => 'CATEGORY';

  @override
  String get dashboardSupportSukoonCharity =>
      'Support Sukoon — donate as sadaqah jariyah';

  @override
  String get dashboardSaveEntry => 'Save Entry';

  @override
  String get dashboardAllCharityEntries => 'All Charity Entries';

  @override
  String get dashboardDuaUpper => 'DUA';

  @override
  String get dashboardArabicUpper => 'ARABIC';

  @override
  String get dashboardTapSeeTranslation => 'Tap to see translation';

  @override
  String get dashboardTranslationUpper => 'TRANSLATION';

  @override
  String get dashboardTapSeeArabic => 'Tap to see Arabic';

  @override
  String get dashboardFastingTimes => 'FASTING TIMES';

  @override
  String get dashboardUnavailable => 'Unavailable';

  @override
  String get dashboardFetchingTimes => 'Fetching times…';

  @override
  String get dashboardFastingDone => 'done';

  @override
  String get dashboardLoadingFasting => 'Loading fasting times…';

  @override
  String get dashboardQuickNote => 'Quick Note';

  @override
  String get dashboardWriteNote => 'Write something...';

  @override
  String get dashboardPreparingOffline => 'Preparing offline content...';

  @override
  String get dashboardOfflinePending => 'Offline content pending';

  @override
  String get dashboardOfflineContent => 'Offline Content';

  @override
  String get dashboardHadiths => 'Hadiths';

  @override
  String get dashboardDownloaded => 'Downloaded';

  @override
  String get dashboardPending => 'Pending';

  @override
  String get dashboardPreparing => 'Preparing...';

  @override
  String get dashboardStartDownload => 'Start Download';

  @override
  String get dashboardRedownloadAll => 'Re-download All';

  @override
  String get dashboardJustNow => 'Just now';

  @override
  String get dashboardAllSurahs => 'All 114 surahs';

  @override
  String get dashboardNotDownloaded => 'Not downloaded';

  @override
  String get dashboardDownload => 'Download';

  @override
  String get dashboardThanksSukoon => 'JazakAllah for using Sukoon';

  @override
  String get dashboardRatingExplanation =>
      'Your rating helps other Muslims discover this app. We read every review and improve based on your feedback.';

  @override
  String get dashboardConstantlyImproving => 'We\'re constantly improving';

  @override
  String get dashboardImproveQuranSeerah => 'Richer Quran & Seerah experience';

  @override
  String get dashboardImproveFocus => 'Smarter app timer & focus tools';

  @override
  String get dashboardImproveDhikrDua => 'Dhikr, Dua & Islamic content growing';

  @override
  String get dashboardImproveBugs => 'Bugs fixed in every single update';

  @override
  String get dashboardImproveFeedback =>
      'Your feedback directly shapes the app';

  @override
  String get dashboardFeedbackFirst =>
      'Facing an issue? Share feedback first — we fix things fast, insha\'Allah.';

  @override
  String get dashboardShareFeedback => 'Share Feedback Instead';

  @override
  String get reviewFeedbackUnavailable =>
      'Couldn’t open the feedback link. Please try again later.';

  @override
  String get dashboardMaybeLater => 'Maybe later';

  @override
  String get dashboardUpgrade => 'Upgrade';

  @override
  String get dashboardPremiumActive => 'Premium Active';

  @override
  String get dashboardThanksSupport => 'Thank you for your support!';

  @override
  String get dashboardPlan => 'Plan';

  @override
  String get dashboardLifetimeFree => 'Lifetime — Free';

  @override
  String get dashboardStatus => 'Status';

  @override
  String get dashboardAllUnlocked => 'All features unlocked';

  @override
  String get dashboardAllUnlockedCheck => 'All features unlocked ✓';

  @override
  String get dashboardUnlockAll => 'Unlock all features & themes';

  @override
  String get dashboardPremiumActiveCheck => 'Premium Active ✓';

  @override
  String get dashboardAllUnlockedFree => 'All features unlocked — Free forever';

  @override
  String get dashboardPremiumFeature => 'Premium Feature';

  @override
  String get dashboardTapUnlock => 'Tap to unlock';

  @override
  String get dashboardQadhaUpper => 'QADHA NAMAZ';

  @override
  String get dashboardQadhaEnterEstimate =>
      'Enter your estimated missed prayers';

  @override
  String get dashboardQadhaSetupHint =>
      'Estimate how many prayers you missed since becoming baligh. Once locked, track your progress.';

  @override
  String get dashboardQadhaAtLeastOne => 'Enter at least one prayer count';

  @override
  String get dashboardQadhaResetHint =>
      'You can reset this later from settings if needed.';

  @override
  String get dashboardLock => 'Lock';

  @override
  String get dashboardQadhaAllComplete => 'All qadha prayers completed! ✨';

  @override
  String get dashboardQadhaClearWarning =>
      'This will clear all your Qadha data. You\'ll need to set up again.';

  @override
  String get dashboardRamadanMubarak => 'Ramadan Mubarak';

  @override
  String get dashboardTaraweeh => 'Taraweeh';

  @override
  String get dashboardPrayedCheck => 'Prayed ✓';

  @override
  String get dashboardTapMark => 'Tap to mark';

  @override
  String get dashboardFasting => 'Fasting';

  @override
  String get dashboardKeptCheck => 'Kept ✓';

  @override
  String get dashboardPossibleQadr => 'Possible Laylatul Qadr!';

  @override
  String get dashboardQadr => 'Laylatul Qadr';

  @override
  String get dashboardOpenDeen => 'Open Deen Mode →';

  @override
  String get dashboardSeekOddNights => 'Seek in odd nights';

  @override
  String get dashboardFast => 'Fast';

  @override
  String get dashboardGuardian => 'Guardian';

  @override
  String get dashboardSeeker => 'Seeker';

  @override
  String get dashboardMindful => 'Mindful';

  @override
  String get dashboardBeginner => 'Beginner';

  @override
  String get dashboardDhikr => 'Dhikr';

  @override
  String get dashboardPrayers => 'Prayers';

  @override
  String get dashboardIslamicTime => 'Islamic Time';

  @override
  String get dashboardTimeSaved => 'Time Saved';

  @override
  String get dashboardCalculatingBarakah => 'Calculating your Barakah...';

  @override
  String get dashboardWeeklyBarakah => 'Weekly Barakah';

  @override
  String get dashboardKeepItGoing => 'Keep it going!';

  @override
  String get libraryNoVersesAvailable => 'No verses available';

  @override
  String get libraryCopyVerse => 'Copy verse';

  @override
  String get libraryTafseer => 'Tafseer';

  @override
  String get libraryJumpToVerse => 'Jump to verse';

  @override
  String get libraryPlayRecitation => 'Play Recitation';

  @override
  String get libraryAudioNotAvailableForThisSurah =>
      'Audio not available for this surah';

  @override
  String get libraryFailedToLoadAudioRecitation =>
      'Failed to load audio recitation';

  @override
  String get libraryReadingGoal => 'Reading goal: ';

  @override
  String get libraryClassic => 'Classic';

  @override
  String get libraryMushaf => 'Mushaf';

  @override
  String get libraryAppTheme => 'App Theme';

  @override
  String get libraryMasterTheme => 'Master Theme';

  @override
  String get libraryPickTheVisualPersonality => 'Pick the visual personality';

  @override
  String get libraryAppearanceMode => 'Appearance Mode';

  @override
  String get libraryChooseHowLightDarkShouldApply =>
      'Choose how light/dark should apply';

  @override
  String get libraryErrorLoadingQuran => 'Error loading Quran';

  @override
  String get libraryAllSurahs => 'All Surahs';

  @override
  String get libraryAlQuran => 'Al-Quran';

  @override
  String get libraryReadHistory => 'Read History';

  @override
  String get libraryFrequentlyRead => 'Frequently Read';

  @override
  String get libraryMeccan => 'Meccan';

  @override
  String get libraryMedinan => 'Medinan';

  @override
  String get libraryTryChapterNameAlKahfOrChapterVerse2188 =>
      'Try chapter name (Al-Kahf) or chapter:verse (2:188)';

  @override
  String get librarySearchTheQuranByNameOrVerse =>
      'Search the Quran by name or verse';

  @override
  String get libraryRecentSearches => 'Recent searches';

  @override
  String get libraryVerse => 'Verse';

  @override
  String get libraryChapterName => 'Chapter name';

  @override
  String get libraryNoResults => 'No results';

  @override
  String get libraryTRANSLATION => 'TRANSLATION';

  @override
  String get libraryAUDIORECITATION => 'AUDIO RECITATION';

  @override
  String get libraryREADING => 'READING';

  @override
  String get libraryOFFLINEDOWNLOADS => 'OFFLINE DOWNLOADS';

  @override
  String get libraryShowTranslation => 'Show Translation';

  @override
  String get libraryDisplayVerseTranslationBelowArabic =>
      'Display verse translation below Arabic';

  @override
  String get libraryQuranSettings => 'Quran Settings';

  @override
  String get libraryTranslationLanguage => 'Translation Language';

  @override
  String get librarySelectTheLanguageForQuranTranslation =>
      'Select the language for Quran translation';

  @override
  String get libraryNoLanguagesAvailable => 'No languages available';

  @override
  String get libraryRTL => 'RTL';

  @override
  String get libraryCouldNotLoadLanguages => 'Could not load languages';

  @override
  String get libraryAudioReciter => 'Audio Reciter';

  @override
  String get libraryChooseYourPreferredQuranReciter =>
      'Choose your preferred Quran reciter';

  @override
  String get libraryCouldNotLoadReciters => 'Could not load reciters';

  @override
  String get libraryArabicFont => 'Arabic Font';

  @override
  String get libraryChooseYourPreferredQuranArabicFont =>
      'Choose your preferred Quran Arabic font';

  @override
  String get libraryTafseerEdition => 'Tafseer Edition';

  @override
  String get libraryChooseYourPreferredTafseerCommentary =>
      'Choose your preferred tafseer commentary';

  @override
  String get libraryCouldNotLoadEditions => 'Could not load editions';

  @override
  String get librarySomeSurahsFailedTapToRetry =>
      'Some surahs failed. Tap to retry.';

  @override
  String get libraryDownloadTranslationsToReadTheQuranOfflineInAnyLanguage =>
      'Download translations to read the Quran offline in any language.';

  @override
  String
  get libraryThisWillRemoveTheOfflineTranslationYouCanReDownloadItLater =>
      'This will remove the offline translation. You can re-download it later.';

  @override
  String get libraryCopiedToClipboard => 'Copied to clipboard';

  @override
  String get libraryTafseerNotAvailable => 'Tafseer not available';

  @override
  String get libraryTrySelectingADifferentEditionInSettings =>
      'Try selecting a different edition in Settings';

  @override
  String get libraryCouldNotLoadTafseer => 'Could not load tafseer';

  @override
  String get libraryCheckYourInternetConnection =>
      'Check your internet connection';

  @override
  String get libraryChooseTafseer => 'Choose Tafseer';

  @override
  String get librarySearchSurahNameOr2188 => 'Search surah name or 2:188';

  @override
  String get libraryDuasAdhkar => 'Duas & Adhkar';

  @override
  String get librarySupplicationsFromQuranSunnah =>
      'Supplications from Quran & Sunnah';

  @override
  String get librarySelectACategory => 'Select a category';

  @override
  String get librarySahih => 'Sahih';

  @override
  String get libraryCouldNotLoadChapters => 'Could not load chapters';

  @override
  String get libraryLoadingChapters => 'Loading chapters…';

  @override
  String get libraryFailedToLoadChapters => 'Failed to load chapters';

  @override
  String get libraryAllHadiths => 'All Hadiths';

  @override
  String get libraryCouldNotLoadHadiths => 'Could not load hadiths';

  @override
  String get libraryNoHadithsFound => 'No hadiths found';

  @override
  String get libraryCheckYourConnectionAndTryAgain =>
      'Check your connection and try again';

  @override
  String get libraryTryADifferentFilter => 'Try a different filter';

  @override
  String get libraryRetryLoadingMore => 'Retry loading more';

  @override
  String get libraryLoadMore => 'Load more';

  @override
  String get libraryLoadingHadiths => 'Loading hadiths…';

  @override
  String get libraryFailedToLoadHadiths => 'Failed to load hadiths';

  @override
  String get libraryTryAgain => 'Try Again';

  @override
  String get libraryTransliteration => 'Transliteration';

  @override
  String get libraryTranslation => 'Translation';

  @override
  String get librarySource => 'Source: ';

  @override
  String get libraryBenefitReward => 'Benefit & Reward';

  @override
  String get librarySwipeForMore => '← swipe for more →';

  @override
  String get libraryNoDuasFound => 'No duas found';

  @override
  String get libraryTryAnotherCategory => 'Try another category';

  @override
  String get librarySearchHadithOrDua => 'Search hadith or dua...';

  @override
  String get libraryCopy => 'Copy';

  @override
  String get libraryShare => 'Share';

  @override
  String get libraryLoadingHadithsAlt => 'Loading hadiths...';

  @override
  String get libraryAllGrades => 'All Grades';

  @override
  String get libraryHasan => 'Hasan';

  @override
  String get libraryTypeToSearch => 'Type to search...';

  @override
  String get librarySearching => 'Searching...';

  @override
  String get libraryNoResultsFound => 'No results found';

  @override
  String get libraryNarrator => 'Narrator';

  @override
  String get libraryArabicText => 'Arabic Text';

  @override
  String get libraryArabicTextCopied => 'Arabic text copied';

  @override
  String get libraryCopyArabic => 'Copy Arabic';

  @override
  String get libraryTranslationCopied => 'Translation copied';

  @override
  String get libraryCopyTranslation => 'Copy Translation';

  @override
  String get libraryCopyAll => 'Copy All';

  @override
  String get libraryArabicCopied => 'Arabic copied';

  @override
  String get libraryReferenceCopied => 'Reference copied';

  @override
  String get libraryCopyReference => 'Copy Reference';

  @override
  String get librarySaveToCollection => 'Save to Collection';

  @override
  String get librarySearch => 'Search...';

  @override
  String get libraryShowArabic => 'Show Arabic';

  @override
  String get libraryHide => 'Hide';

  @override
  String get libraryHideReward => 'Hide Reward';

  @override
  String get libraryShowReward => 'Show Reward';

  @override
  String get libraryNoBookmarksYet => 'No bookmarks yet';

  @override
  String get libraryErrorLoadingData => 'Error loading data';

  @override
  String get librarySearchAlt => 'Search…';

  @override
  String get libraryNoSavedDuasYet => 'No saved duas yet';

  @override
  String get libraryNoEntries => 'No entries';

  @override
  String get libraryCopied => 'Copied ✓';

  @override
  String get libraryRewardVirtue => 'Reward & virtue';

  @override
  String get libraryFailedToLoadData => 'Failed to load data';

  @override
  String get libraryHisnulMuslimFortressOfTheMuslim =>
      'Hisnul Muslim — Fortress of the Muslim';

  @override
  String get libraryCATEGORIES => 'CATEGORIES';

  @override
  String get libraryMySavedDuas => 'My Saved Duas';

  @override
  String get libraryChapters => 'Chapters';

  @override
  String get libraryContentComingSoonStayTuned =>
      'Content coming soon, stay tuned!';

  @override
  String get libraryTheme => 'Theme';

  @override
  String get libraryContinueReading => 'Continue Reading';

  @override
  String get libraryNoContentAvailable => 'No content available.';

  @override
  String get libraryContents => 'Contents';

  @override
  String get libraryContentComingSoon => 'Content Coming Soon';

  @override
  String get libraryWeAreCurrentlyAddingMoreChaptersCheckBackSoon =>
      'We are currently adding more chapters.\nCheck back soon.';

  @override
  String get libraryBackToChapters => 'Back to Chapters';

  @override
  String get libraryTESTYOURSELF => 'TEST YOURSELF';

  @override
  String get libraryExcellentMastery => 'Excellent mastery!';

  @override
  String get libraryGoodUnderstanding => 'Good understanding!';

  @override
  String get libraryKeepStudyingYouLlGetThere =>
      'Keep studying, you\'ll get there!';

  @override
  String get libraryRetryQuiz => 'Retry Quiz';

  @override
  String get libraryComingSoon => 'Coming soon';

  @override
  String get libraryRelease => 'Release';

  @override
  String get libraryPullUpForNextUnit => 'Pull up for next unit';

  @override
  String get libraryBookmark => 'Bookmark';

  @override
  String get librarySUMMARY => 'SUMMARY';

  @override
  String get libraryKEYLEARNINGS => 'KEY LEARNINGS';

  @override
  String get libraryCOMPREHENSION => 'COMPREHENSION';

  @override
  String get libraryGoodUnderstandingAlt => 'Good understanding.';

  @override
  String get libraryKeepStudyingYouWillGetThere =>
      'Keep studying — you will get there.';

  @override
  String get libraryReadingTheme => 'Reading Theme';

  @override
  String get libraryAppliesAcrossTheWholeLibrary =>
      'Applies across the whole library';

  @override
  String get libraryReadingSettings => 'Reading Settings';

  @override
  String get libraryLineSpacing => 'Line Spacing';

  @override
  String get libraryComfortable => 'Comfortable';

  @override
  String get libraryRelaxed => 'Relaxed';

  @override
  String get libraryOriginal => 'Original';

  @override
  String get libraryHinglish => 'Hinglish';

  @override
  String get libraryRomanUrdu => 'Roman Urdu';

  @override
  String get libraryReadingLanguage => 'Reading Language';

  @override
  String get libraryAppliesAcrossTheWholeBook =>
      'Applies across the whole book';

  @override
  String get libraryMorningEvening => 'Morning & Evening';

  @override
  String get libraryDailyMorningAndEveningRemembrance =>
      'Daily morning and evening remembrance';

  @override
  String get libraryProtection => 'Protection';

  @override
  String get librarySeekingAllahSProtection => 'Seeking Allah\'s protection';

  @override
  String get libraryAfterSalah => 'After Salah';

  @override
  String get librarySupplicationsAfterPrayer => 'Supplications after prayer';

  @override
  String get libraryRamadan => 'Ramadan';

  @override
  String get libraryFastingSuhoorIftarLaylatulQadr =>
      'Fasting, Suhoor, Iftar, Laylatul Qadr';

  @override
  String get libraryDaroodSalawat => 'Darood & Salawat';

  @override
  String get libraryBlessingsUponProphetMuhammad =>
      'Blessings upon Prophet Muhammad ﷺ';

  @override
  String get libraryOtherBeneficialSupplications =>
      'Other beneficial supplications';

  @override
  String get libraryMorningAdhkar => 'Morning Adhkar';

  @override
  String get libraryEveningAdhkar => 'Evening Adhkar';

  @override
  String get libraryAfterSalahAdhkar => 'After Salah Adhkar';

  @override
  String get libraryWakingUpSleeping => 'Waking Up & Sleeping';

  @override
  String get libraryHomeFamily => 'Home & Family';

  @override
  String get libraryGeneralPraiseRepentance => 'General Praise & Repentance';

  @override
  String get libraryFoodDrink => 'Food & Drink';

  @override
  String get libraryTravelingMoving => 'Traveling & Moving';

  @override
  String get libraryHardshipAnxiety => 'Hardship & Anxiety';

  @override
  String get libraryIllnessDeath => 'Illness & Death';

  @override
  String get libraryKnowledgeProtection => 'Knowledge & Protection';

  @override
  String get libraryMosquePrayer => 'Mosque & Prayer';

  @override
  String get librarySocialInteractions => 'Social Interactions';

  @override
  String get libraryDressAppearance => 'Dress & Appearance';

  @override
  String get libraryToiletCleanliness => 'Toilet & Cleanliness';

  @override
  String get libraryPaper => 'Paper';

  @override
  String get librarySepia => 'Sepia';

  @override
  String get libraryBlack => 'Black';

  @override
  String get libraryNord => 'Nord';

  @override
  String get libraryForest => 'Forest';

  @override
  String get libraryFollowDeviceSettings => 'Follow device settings';

  @override
  String get libraryAlwaysLight => 'Always light';

  @override
  String get libraryAlwaysDark => 'Always dark';

  @override
  String get libraryManuscriptWarmthClassicDefault =>
      'Manuscript warmth, classic default';

  @override
  String get libraryPastelModernTonesCalmAndClean =>
      'Pastel modern tones, calm and clean';

  @override
  String get libraryNeonNightContrastModernAndFocused =>
      'Neon-night contrast, modern and focused';

  @override
  String get libraryElegantAndSoftContrastPalette =>
      'Elegant and soft contrast palette';

  @override
  String get libraryEarthyVintageContrastTheme =>
      'Earthy vintage contrast theme';

  @override
  String get libraryDeveloperFavoriteNeutralPalette =>
      'Developer favorite neutral palette';

  @override
  String get libraryTheMostAuthenticCollection =>
      'The most authentic collection';

  @override
  String get librarySecondMostAuthenticCollection =>
      'Second most authentic collection';

  @override
  String get libraryFocusedOnJurisprudence => 'Focused on jurisprudence';

  @override
  String get libraryJurisprudenceCommentary => 'Jurisprudence & commentary';

  @override
  String get libraryStrictAuthenticationCriteria =>
      'Strict authentication criteria';

  @override
  String get libraryComprehensiveLegalTraditions =>
      'Comprehensive legal traditions';

  @override
  String get creditsText0 => 'Credits & Licenses';

  @override
  String get creditsText1 => '📖 Qur\'an Text & Translation';

  @override
  String get creditsText2 =>
      'This application includes Qur\'an text and translations for reading and reflection.';

  @override
  String get creditsText3 => 'Arabic Qur\'an Text';

  @override
  String get creditsText4 =>
      'The Arabic Qur\'an text is sourced from public domain datasets based on the Uthmanic script.';

  @override
  String get creditsText5 => 'English Translation';

  @override
  String get creditsText6 =>
      'English translation of the Qur\'an meanings provided by public domain sources.\n\nThe translation is used for educational and spiritual purposes.\n\nNote: This is a translation of the meanings and is not a substitute for the original Arabic text.';

  @override
  String get creditsText7 => 'Qur\'an Data Source';

  @override
  String get creditsText8 =>
      'Qur\'an data structure and organization inspired by open-source Islamic resources.\n\nWe acknowledge the contributions of the global Muslim open-source community in making Qur\'an data accessible.';

  @override
  String get creditsText9 => '🕌 Prayer Times';

  @override
  String get creditsText10 =>
      'Accurate prayer time calculation is powered by an external API service.';

  @override
  String get creditsText11 => 'Aladhan Prayer Times API';

  @override
  String get creditsText12 =>
      'Prayer times are fetched from the Aladhan API (api.aladhan.com).\n\nThis free public API provides prayer times based on multiple calculation methods (ISNA, MWL, Egyptian, Umm Al-Qura, etc.).';

  @override
  String get creditsText13 => '🔊 Audio & Sounds';

  @override
  String get creditsText14 => 'Ambient sounds and audio used in the app:';

  @override
  String get creditsText15 => 'Ambient Sounds';

  @override
  String get creditsText16 =>
      'Waterfall and nature ambient sounds sourced from Chosic.com and other royalty-free sound libraries.\n\nUsed for Kahf Mode and Pomodoro focus sessions.';

  @override
  String get creditsText17 => '🎨 Design & Icons';

  @override
  String get creditsText18 =>
      'This application uses carefully selected resources:';

  @override
  String get creditsText19 => 'Material Design Icons';

  @override
  String get creditsText20 => 'Icons provided by Google\'s Material Design.';

  @override
  String get creditsText22 =>
      'Typography powered by Google Fonts — fonts are downloaded on-demand and cached locally.';

  @override
  String get creditsText23 => 'Lottie Animations';

  @override
  String get creditsText24 => 'Animated backgrounds using Lottie by Airbnb.';

  @override
  String get creditsText25 => 'Voluntary Support';

  @override
  String get creditsText26 =>
      'All features are free. Optional donations open your UPI app or Ko-fi outside Sukoon Launcher. Your chosen provider handles payment under its own terms.';

  @override
  String get creditsText29 => '📦 Open-Source Packages';

  @override
  String get creditsText30 =>
      'This app is built with Flutter and relies on the following open-source packages:';

  @override
  String get creditsText32 => 'Cross-platform UI toolkit by Google.';

  @override
  String get creditsText34 => 'Reactive state management for Flutter.';

  @override
  String get creditsText36 =>
      'Lightweight, fast key-value database for local storage.';

  @override
  String get creditsText38 =>
      'GPS location access for prayer time calculation.';

  @override
  String get creditsText40 =>
      'Local notification scheduling for prayer alarms.';

  @override
  String get creditsText42 =>
      'Background alarm scheduling for precise prayer times.';

  @override
  String get creditsText44 =>
      'Audio playback for ambient sounds and alarm tones.';

  @override
  String get creditsText45 => 'Other packages';

  @override
  String get creditsText47 => 'View All Open-Source Licenses';

  @override
  String get creditsText48 => '💙 Acknowledgments';

  @override
  String get creditsText49 =>
      'We are deeply grateful to:\n\n• The global Muslim community for preserving and sharing the Qur\'an\n\n• Open-source contributors who make Islamic resources accessible\n\n• The Flutter community for building amazing tools\n\n• Aladhan.com for providing free prayer time data\n\n• All users who support this project through donations';

  @override
  String get creditsText51 => 'Important Note';

  @override
  String get creditsText52 =>
      'While we strive for accuracy, the English translation is a translation of meanings and should not replace reading the original Arabic Qur\'an.\n\nFor religious study, please consult qualified scholars and authentic sources.';

  @override
  String get privacyText0 => 'Privacy Policy';

  @override
  String get privacyText1 => 'Last updated: 2 April 2026';

  @override
  String get privacyText2 =>
      'Sukoon Launcher (\"we\", \"our\", or \"the app\") is a peaceful Islamic launcher application designed for a focused, mindful digital life. Your privacy is very important to us. This Privacy Policy explains how we handle information when you use our application.\n\nBy using this app, you agree to the practices described in this policy.';

  @override
  String get privacyText3 => '1. Information We Collect';

  @override
  String get privacyText4 =>
      '• We do not collect, store, or sell any personal data.\n\n• All user preferences — including wallpaper selection, favorites, hidden apps, prayer records, dhikr counts, Pomodoro history, app block rules, fasting logs, charity logs, Calm Watch saved videos, and settings — are stored locally on your device only using Hive local storage.\n\n• We do not require you to create an account.\n\n• No analytics, tracking, or telemetry data is collected or transmitted.';

  @override
  String get privacyText5 => '2. Location Access';

  @override
  String get privacyText6 =>
      '• The app requests location permission (GPS and network) solely to calculate accurate prayer times (Salah times) and Qibla direction based on your geographic coordinates.\n\n• Location data is processed on-device only and is never transmitted, stored on any server, or shared with third parties.\n\n• Granting location permission is optional — you can manually set your location in settings if preferred.';

  @override
  String get privacyText7 => '3. App Usage Access Permission';

  @override
  String get privacyText8 =>
      '• If you enable the App Timer or App Blocker features, the app may request Usage Access permission.\n\n• Usage data is processed only on your device to show you how long you spend in each app and to enforce time limits you set.\n\n• We do not collect, store, or transmit app usage information to any server.\n\n• Granting this permission is entirely optional.';

  @override
  String get privacyText9 => '4. Notification Access';

  @override
  String get privacyText10 =>
      '• If you enable the Notification Filter feature, the app requests Notification Listener permission to capture and display your notifications inside the launcher.\n\n• Notification data is cached locally on your device and never transmitted externally.\n\n• This feature allows you to manage, filter, and dismiss notifications without leaving the launcher.\n\n• Granting this permission is entirely optional.';

  @override
  String get privacyText11 => '5. Installed Apps Information';

  @override
  String get privacyText12 =>
      '• As a launcher application, Sukoon reads the list of installed applications that have a launcher activity, in order to display, search, and launch apps on your home screen and app drawer.\n\n• This information is processed entirely on your device and is never transmitted, uploaded, or shared with any server or third party.';

  @override
  String get privacyText13 => '6. Alarms, Notifications & Background Services';

  @override
  String get privacyText14 =>
      '• The app uses exact alarm scheduling (SCHEDULE_EXACT_ALARM) to deliver Prayer Alarms (Salah Wake) at precise prayer times.\n\n• The app uses a foreground service for the App Blocker feature to monitor and enforce app time limits you configure.\n\n• The app may show notifications for prayer reminders, Pomodoro timer completion, and app time-limit alerts.\n\n• Wake Lock permission is used to ensure alarm sounds play reliably even when the screen is off.\n\n• Boot Completed permission is used to restart the App Blocker service after device reboot.\n\n• All alarm and notification data is stored and processed locally.';

  @override
  String get privacyText15 => '7. Overlay & Do Not Disturb';

  @override
  String get privacyText16 =>
      '• The app uses System Alert Window (overlay) permission for the Kahf Mode feature, which displays a full-screen focus overlay and blocks notification bar pull-down during focus sessions.\n\n• Do Not Disturb (DND) access is requested to silence notifications during Kahf Mode sessions.\n\n• These permissions are only used when you actively start a Kahf Mode session.\n\n• Granting these permissions is entirely optional.';

  @override
  String get privacyText17 => '8. Device Admin';

  @override
  String get privacyText18 =>
      '• The app optionally requests Device Admin privilege solely for the double-tap-to-lock-screen feature.\n\n• This permission is never used to control, wipe, or modify your device in any other way.\n\n• You can revoke Device Admin at any time in Android Settings.';

  @override
  String get privacyText19 => '9. Qur\'an & Islamic Content';

  @override
  String get privacyText20 =>
      '• The app displays Qur\'an verses, Hadith, Duas, and Adhkar for inspiration and reading purposes.\n\n• All Islamic content is stored locally for offline use.\n\n• Translation sources are credited in the app\'s Credits section.\n\n• We do not track or collect reading activity.';

  @override
  String get privacyText21 => '10. Voluntary Donations & Payment Processing';

  @override
  String get privacyText22 =>
      '• The app offers optional voluntary donations to support development. Donating does not unlock or restrict any features — the entire app is free.\n\n• Donation links open a UPI app or the Ko-fi website outside Sukoon Launcher. Your chosen provider handles payment under its own terms and privacy policy.\n\n• Sukoon Launcher does not collect payment card details, payer bank information, or transaction confirmations. It does not verify donations or purchases to grant access to features.';

  @override
  String get privacyText23 => '11. Refund & Cancellation Policy';

  @override
  String get privacyText24 =>
      '• All donations made through the app are voluntary contributions (sadaqah) to support the development and maintenance of Sukoon Launcher.\n\n• Since donations are not payments for goods or services, they are generally non-refundable.\n\n• However, if a transaction was made in error (e.g., duplicate payment, unauthorized transaction, or technical glitch), you may request a refund by contacting us within 7 days of the transaction.\n\n• To request a refund, please email us at mewatxpro2@gmail.com with your transaction ID, payment method, date of transaction, and reason for the refund request.\n\n• Refund requests will be reviewed within 5–7 business days. If approved, the refund will be processed to the original payment method within 7–10 business days.\n\n• Cancellation: Since donations are one-time voluntary payments (not subscriptions), there is no recurring billing to cancel. Each donation is a single, standalone transaction.';

  @override
  String get privacyText25 => '12. Terms of Service';

  @override
  String get privacyText26 =>
      '• By using Sukoon Launcher, you agree to the following terms:\n\n• License: You are granted a non-exclusive, non-transferable license to use the app on your personal Android device.\n\n• Free to Use: All features of the app are provided free of charge. No purchases are required to access any functionality.\n\n• Voluntary Donations: Any donations you make are entirely voluntary and are used to support development, server infrastructure, and community growth. Donations do not constitute a purchase and do not entitle you to any additional features or services beyond what is already freely available.\n\n• Content Accuracy: While we strive to provide accurate Islamic content (prayer times, Qur\'an text, Hadith, Duas), we do not guarantee absolute accuracy. Users should verify with qualified scholars for religious rulings.\n\n• No Warranty: The app is provided \"as is\" without warranties of any kind, express or implied.\n\n• Limitation of Liability: We shall not be liable for any direct, indirect, incidental, or consequential damages arising from the use of this app.\n\n• Modifications: We reserve the right to modify, update, or discontinue any feature of the app at any time.\n\n• Governing Law: These terms shall be governed by and construed in accordance with the laws of India.';

  @override
  String get privacyText27 => '13. Internet Access';

  @override
  String get privacyText28 =>
      '• Internet permission is used for:\n\n  – Fetching prayer times from the Aladhan API.\n\n  – Downloading Hadith content for offline access from hadithapi.com.\n\n  – Fetching video titles from YouTube\'s public oEmbed API when you save a link to Calm Watch.\n\n• Calm Watch uses the YouTube IFrame Player API (YouTube\'s official embedding method) to play videos inside the app. No personal data is sent to YouTube.\n\n• No other personal data is ever transmitted over the network.';

  @override
  String get privacyText29 => '14. Storage & Media Access';

  @override
  String get privacyText30 =>
      '• The app may request storage/media access to let you select custom alarm sounds from your device.\n\n• Files are read locally and never uploaded or transmitted.';

  @override
  String get privacyText31 => '15. Third-Party Services';

  @override
  String get privacyText32 =>
      'The app uses trusted third-party services including:\n\n• Aladhan API (for prayer time calculation)\n\n• UPI apps and Ko-fi (opened externally for optional donations — ko-fi.com/privacy)\n\n• hadithapi.com (for Hadith content)\n\n• YouTube IFrame Player API (for Calm Watch in-app video playback)\n\n• YouTube oEmbed API (for fetching video titles in Calm Watch)\n\nThese services operate under their own privacy policies. Donation payment details are handled by the external provider you choose, not by Sukoon Launcher.';

  @override
  String get privacyText33 => '16. Children\'s Privacy';

  @override
  String get privacyText34 =>
      'This app does not knowingly collect any personal information from children under the age of 13.';

  @override
  String get privacyText35 => '17. Data Security';

  @override
  String get privacyText36 =>
      'All user data and settings are stored locally on the device using encrypted local storage. No data is transmitted to external servers. We take reasonable steps to protect the app from unauthorized access.';

  @override
  String get privacyText37 => '18. Changes to This Policy';

  @override
  String get privacyText38 =>
      'We may update this Privacy Policy from time to time. Any changes will be reflected on this page with an updated date.';

  @override
  String get privacyText39 => '19. Merchant / Developer Information';

  @override
  String get privacyText40 =>
      'App Name: Sukoon Launcher\n\nDeveloper: Abu Bakar (Sukoon Foundation)\n\nRegistered Address: India\n\nEmail: mewatxpro2@gmail.com\n\nWebsite: https://sukoon-launcher.web.app (if applicable)';

  @override
  String get privacyText41 => '20. Contact Us';

  @override
  String get privacyText42 =>
      'If you have any questions, concerns, or refund requests regarding this Privacy Policy, you may contact us at:\n\n📧 mewatxpro2@gmail.com\n\n💬 WhatsApp: +91 81711 14186\n\nWe aim to respond to all inquiries within 48 hours.';

  @override
  String creditsLicenseLabel(String license) {
    return 'License: $license';
  }

  @override
  String get dashboardPrayerTimes => 'Prayer Times';

  @override
  String get dashboardPrayerTracker => 'Prayer Tracker';

  @override
  String get dashboardQadhaNamaz => 'Qadha Namaz';

  @override
  String get dashboardSadaqah => 'Sadaqah';

  @override
  String get dashboardZakat => 'Zakat';

  @override
  String get dashboardKaffarah => 'Kaffarah';

  @override
  String get dashboardFidyah => 'Fidyah';

  @override
  String get dashboardLillah => 'Lillah';

  @override
  String get dashboardHadithGift => 'Hadith Gift';

  @override
  String get dashboardOther => 'Other';

  @override
  String get dashboardCategoryAll => 'All';

  @override
  String get dashboardCategoryFaith => 'Faith';

  @override
  String get dashboardCategoryCharacter => 'Character';

  @override
  String get dashboardCategoryWorship => 'Worship';

  @override
  String get dashboardCategorySocial => 'Social';

  @override
  String get dashboardCategoryWisdom => 'Wisdom';

  @override
  String get dashboardCategoryParadise => 'Paradise';

  @override
  String get dashboardCategoryMorning => 'Morning';

  @override
  String get dashboardCategoryEvening => 'Evening';

  @override
  String get dashboardCategoryProtection => 'Protection';

  @override
  String get dashboardCategoryWaking => 'Waking';

  @override
  String get dashboardCategorySleeping => 'Sleeping';

  @override
  String get dashboardCategoryBeforeEating => 'Before Eating';

  @override
  String get dashboardCategoryAfterEating => 'After Eating';

  @override
  String get dashboardCategoryEnteringMosque => 'Entering Mosque';

  @override
  String get dashboardCategoryLeavingMosque => 'Leaving Mosque';

  @override
  String get dashboardCategoryBeforePrayer => 'Before Prayer';

  @override
  String get dashboardCategoryAfterPrayer => 'After Prayer';

  @override
  String get dashboardCategoryTravel => 'Travel';

  @override
  String get dashboardCategoryReturning => 'Returning';

  @override
  String get dashboardCategoryEnteringHome => 'Entering Home';

  @override
  String get dashboardCategoryLeavingHome => 'Leaving Home';

  @override
  String get dashboardCategoryEnteringBathroom => 'Entering Bathroom';

  @override
  String get dashboardCategoryLeavingBathroom => 'Leaving Bathroom';

  @override
  String get dashboardCategoryDistress => 'Distress';

  @override
  String get dashboardCategoryAnxiety => 'Anxiety';

  @override
  String get dashboardCategoryDifficulty => 'Difficulty';

  @override
  String get dashboardCategoryRelief => 'Relief';

  @override
  String get dashboardCategoryForgiveness => 'Forgiveness';

  @override
  String get dashboardCategoryMasterIstighfar => 'Sayyidul Istighfar';

  @override
  String get dashboardCategoryGuidance => 'Guidance';

  @override
  String get dashboardCategoryIstikhara => 'Istikhara';

  @override
  String get dashboardCategoryVisitingSick => 'Visiting Sick';

  @override
  String get dashboardCategoryHealing => 'Healing';

  @override
  String get dashboardCategoryGratitude => 'Gratitude';

  @override
  String get dashboardCategoryBlessing => 'Blessing';

  @override
  String get dashboardCategoryEvilEye => 'Evil Eye';

  @override
  String get dashboardCategoryParents => 'Parents';

  @override
  String get dashboardCategoryFamily => 'Family';

  @override
  String get dashboardCategoryDeceased => 'Deceased';

  @override
  String get dashboardCategoryPatience => 'Patience';

  @override
  String get dashboardDuaQadr => 'Laylat-al-Qadr';

  @override
  String get dashboardDuaIftar => 'Iftar Dua';

  @override
  String get dashboardDuaSuhoor => 'Suhoor Dua';

  @override
  String get dashboardDuaBothWorlds => 'Best of Both Worlds';

  @override
  String get dashboardDuaRamadan => 'Approaching Ramadan';

  @override
  String get dashboardDuaGuidance => 'Guidance';

  @override
  String get dashboardDuaDirection => 'Direction';

  @override
  String get dashboardDuaDeceased => 'For the Deceased';

  @override
  String get dashboardDuaSteadfast => 'Steadfast in Prayer';

  @override
  String get dashboardDuaGratitude => 'Remembrance & Gratitude';

  @override
  String get dashboardDuaCrescent => 'Seeing Crescent Moon';

  @override
  String get dashboardDuaAnger => 'Anger while Fasting';

  @override
  String get dashboardReminderBismillah => 'Begin with Bismillah';

  @override
  String get dashboardReminderHamd => 'Say Alhamdulillah';

  @override
  String get dashboardReminderSubhan => 'Remember SubhanAllah';

  @override
  String get dashboardReminderIstighfar => 'Seek Istighfar';

  @override
  String get dashboardReminderTawhid => 'La ilaha illallah';

  @override
  String get dashboardReminderTakbir => 'Allah is Greatest';

  @override
  String get dashboardReminderDua => 'Make Dua for goodness';

  @override
  String get dashboardReminderSalawat => 'Send salawat upon the Prophet ﷺ';

  @override
  String get dashboardLessMinute => 'less than a minute';

  @override
  String get dashboardNotificationsSilent =>
      '🔕 Notifications silenced · Pure focus';

  @override
  String get dashboardAlhamdulillah => 'AlHamdulillah';

  @override
  String dashboardDeenElapsedTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'MashaAllah, $countString minutes!';
  }

  @override
  String dashboardDeenLeaveDelay(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Leave ($countString s)';
  }

  @override
  String dashboardDeenLeaveBody(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'You’ve spent $countString minutes in Deen Mode — MashaAllah!\n\nMay Allah accept your efforts and grant you tranquility.\n\nAre you sure you want to leave?';
  }

  @override
  String dashboardDeenEarlyBefore(String duration) {
    return 'You’ve only been here $duration.';
  }

  @override
  String get dashboardDeenEarlyAfter =>
      'Stay a little longer — your soul deserves this peace.';

  @override
  String get dashboardDeenMidBefore => 'You’re building a beautiful habit.';

  @override
  String get dashboardDeenMidAfter =>
      'Continue your journey — every second counts.';

  @override
  String get dashboardSurahs114 => '114 Surahs';

  @override
  String get dashboardBooks9 => '9 Books';

  @override
  String dashboardDhikrFallback(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Dhikr $countString';
  }

  @override
  String dashboardDhikrYear(int year) {
    final intl.NumberFormat yearNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String yearString = yearNumberFormat.format(year);

    return 'Dhikr • $yearString';
  }

  @override
  String dashboardSavedVersesCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString verses saved',
      one: '1 verse saved',
      zero: 'No verses saved',
    );
    return '$_temp0';
  }

  @override
  String dashboardCharityMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+ $countString more entries',
      one: '+ 1 more entry',
    );
    return '$_temp0';
  }

  @override
  String dashboardTotalCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString total';
  }

  @override
  String dashboardDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String dashboardMinutesAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String dashboardHoursAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNow => 'now';

  @override
  String dashboardInMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'in ${countString}m';
  }

  @override
  String dashboardInHoursMinutes(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'in ${hoursString}h ${minutesString}m';
  }

  @override
  String dashboardInHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'in ${countString}h';
  }

  @override
  String dashboardLastUpdated(String time) {
    return 'Last updated: $time';
  }

  @override
  String dashboardSurahsDownloaded(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString/114 surahs';
  }

  @override
  String dashboardLockQadhaTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Lock $countString Qadha Prayers?';
  }

  @override
  String dashboardQadhaSummary(
    int fajr,
    int dhuhr,
    int asr,
    int maghrib,
    int isha,
  ) {
    final intl.NumberFormat fajrNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String fajrString = fajrNumberFormat.format(fajr);
    final intl.NumberFormat dhuhrNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String dhuhrString = dhuhrNumberFormat.format(dhuhr);
    final intl.NumberFormat asrNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String asrString = asrNumberFormat.format(asr);
    final intl.NumberFormat maghribNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maghribString = maghribNumberFormat.format(maghrib);
    final intl.NumberFormat ishaNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String ishaString = ishaNumberFormat.format(isha);

    return 'Fajr: $fajrString · Dhuhr: $dhuhrString · Asr: $asrString\nMaghrib: $maghribString · Isha: $ishaString';
  }

  @override
  String dashboardQadhaRemainingOf(int remaining, int total) {
    final intl.NumberFormat remainingNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String remainingString = remainingNumberFormat.format(remaining);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$remainingString remaining of $totalString';
  }

  @override
  String dashboardQadhaPrayedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString prayed';
  }

  @override
  String dashboardRamadanNight(int night) {
    final intl.NumberFormat nightNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String nightString = nightNumberFormat.format(night);

    return 'Night $nightString of 30';
  }

  @override
  String dashboardPercentComplete(int percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return '$percentString% complete';
  }

  @override
  String dashboardNightsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nights left',
      one: '1 night left',
      zero: 'No nights left',
    );
    return '$_temp0';
  }

  @override
  String dashboardHideWeek(int week) {
    final intl.NumberFormat weekNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String weekString = weekNumberFormat.format(week);

    return 'Hide Week $weekString History';
  }

  @override
  String dashboardSeeWeek(int week) {
    final intl.NumberFormat weekNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String weekString = weekNumberFormat.format(week);

    return 'See Week $weekString History';
  }

  @override
  String dashboardNextOddNight(int night) {
    final intl.NumberFormat nightNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String nightString = nightNumberFormat.format(night);

    return 'Next odd: Night $nightString';
  }

  @override
  String dashboardWeekShort(int week) {
    final intl.NumberFormat weekNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String weekString = weekNumberFormat.format(week);

    return 'Wk $weekString';
  }

  @override
  String dashboardWeekNights(int week, int start, int end) {
    final intl.NumberFormat weekNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String weekString = weekNumberFormat.format(week);
    final intl.NumberFormat startNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String endString = endNumberFormat.format(end);

    return 'Week $weekString  ·  Nights $startString–$endString';
  }

  @override
  String dashboardNightShort(int night) {
    final intl.NumberFormat nightNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String nightString = nightNumberFormat.format(night);

    return 'N$nightString';
  }

  @override
  String dashboardDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString day streak!',
      one: '1 day streak!',
    );
    return '$_temp0';
  }

  @override
  String dashboardBarakahScore(int score) {
    final intl.NumberFormat scoreNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String scoreString = scoreNumberFormat.format(score);

    return 'Barakah $scoreString%';
  }

  @override
  String dashboardWeeklyShare(
    int score,
    String level,
    int dhikr,
    String worshipTime,
    String savedTime,
    int streak,
  ) {
    final intl.NumberFormat scoreNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String scoreString = scoreNumberFormat.format(score);
    final intl.NumberFormat dhikrNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String dhikrString = dhikrNumberFormat.format(dhikr);
    final intl.NumberFormat streakNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String streakString = streakNumberFormat.format(streak);

    return '📿 My Weekly Barakah Report\n\n✨ Spiritual Score: $scoreString/100\n🏆 Level: $level\n\n📊 This Week:\n• $dhikrString dhikr completed\n• $worshipTime of Islamic time\n• $savedTime saved from distractions\n• $streakString day streak 🔥\n\nMay Allah bless our efforts. 🤲\n\n#Barakah #IslamicProductivity #SukoonLauncher';
  }

  @override
  String libraryVerseCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString verses',
      one: '1 verse',
    );
    return '$_temp0';
  }

  @override
  String libraryChapterCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString chapters',
      one: '1 chapter',
    );
    return '$_temp0';
  }

  @override
  String libraryHadithCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hadiths',
      one: '1 hadith',
    );
    return '$_temp0';
  }

  @override
  String libraryDuaCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString supplications',
      one: '1 supplication',
    );
    return '$_temp0';
  }

  @override
  String libraryUnitCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString units',
      one: '1 unit',
    );
    return '$_temp0';
  }

  @override
  String libraryReciteTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Recite $countString times',
      one: 'Recite once',
    );
    return '$_temp0';
  }

  @override
  String libraryReadCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString read';
  }

  @override
  String libraryLoadedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString loaded';
  }

  @override
  String libraryRemainingCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Load more · $countString remaining';
  }

  @override
  String libraryQuestionProgress(int current, int total) {
    final intl.NumberFormat currentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String currentString = currentNumberFormat.format(current);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Question $currentString of $totalString';
  }

  @override
  String libraryCorrectScore(int score, int total) {
    final intl.NumberFormat scoreNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String scoreString = scoreNumberFormat.format(score);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$scoreString/$totalString Correct';
  }

  @override
  String libraryUnitProgress(int current, int total) {
    final intl.NumberFormat currentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String currentString = currentNumberFormat.format(current);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Unit $currentString / $totalString';
  }

  @override
  String libraryChapterNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Chapter $numberString';
  }

  @override
  String libraryHadithChapterNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Chapter $numberString';
  }

  @override
  String libraryReadMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString min read';
  }

  @override
  String librarySurahVerse(String surah, int verse) {
    final intl.NumberFormat verseNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String verseString = verseNumberFormat.format(verse);

    return '$surah · verse $verseString';
  }

  @override
  String libraryGoToVerse(String reference) {
    return 'Go to $reference';
  }

  @override
  String librarySurahNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Surah $numberString';
  }

  @override
  String libraryDownloadProgress(int completed, int total) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Downloading… $completedString/$totalString';
  }

  @override
  String libraryTafseerDownloaded(String edition) {
    return '$edition – Tafseer downloaded!';
  }

  @override
  String libraryDeleteTranslation(String language) {
    return 'Delete $language Translation?';
  }

  @override
  String librarySavedToCollection(String collection) {
    return 'Saved to $collection';
  }

  @override
  String libraryNarratorChain(String chain) {
    return 'Chain: $chain';
  }

  @override
  String get libraryBookLoadError => 'Could not load book';

  @override
  String get libraryStudyAidDisclaimer =>
      'The summary, key learnings and quiz below are AI-generated study aids — not from the book — and may contain mistakes. Please verify against the text above and authentic sources.';

  @override
  String get libraryHisnulTitle1 => 'Opening morning remembrance';

  @override
  String get libraryHisnulTitle2 => 'Morning tawhid and gratitude';

  @override
  String get libraryHisnulTitle3 =>
      'Sayyid al-Istighfar – Master supplication for forgiveness';

  @override
  String get libraryHisnulTitle4 => 'Morning testimony of faith (x4)';

  @override
  String get libraryHisnulTitle5 => 'Morning gratitude for blessings';

  @override
  String get libraryHisnulTitle6 => 'Morning surahs of protection (x3)';

  @override
  String get libraryHisnulTitle7 =>
      'Contentment with Allah, Islam, and the Prophet';

  @override
  String get libraryHisnulTitle8 => 'Opening evening remembrance';

  @override
  String get libraryHisnulTitle9 => 'Evening tawhid and gratitude';

  @override
  String get libraryHisnulTitle10 => 'Protection in the name of Allah (x3)';

  @override
  String get libraryHisnulTitle11 => 'Evening testimony of faith (x4)';

  @override
  String get libraryHisnulTitle12 =>
      'Seeking refuge from evil of creation (x3)';

  @override
  String get libraryHisnulTitle13 => 'Evening Sayyid al-Istighfar';

  @override
  String get libraryHisnulTitle14 => 'Evening surahs of protection (x3)';

  @override
  String get libraryHisnulTitle15 =>
      'Seeking forgiveness and salutation of peace';

  @override
  String get libraryHisnulTitle16 => 'Tahlil after salah';

  @override
  String get libraryHisnulTitle17 => 'Post-salah tasbeeh, tahmid, and takbir';

  @override
  String get libraryHisnulTitle18 =>
      'Ayat al-Kursi after every obligatory salah';

  @override
  String get libraryHisnulTitle19 => 'Surahs after Fajr and Maghrib (x3)';

  @override
  String get libraryHisnulTitle20 => 'Supplication for help in worship';

  @override
  String get libraryHisnulTitle21 =>
      'Protection from cowardice, miserliness, and the grave';

  @override
  String get libraryHisnulTitle22 => 'Upon waking from sleep';

  @override
  String get libraryHisnulTitle23 => 'Before going to sleep';

  @override
  String get libraryHisnulTitle24 =>
      'Protection from punishment before sleep (x3)';

  @override
  String get libraryHisnulTitle25 => 'Tasbeeh, Tahmid, and Takbir before sleep';

  @override
  String get libraryHisnulTitle26 => 'Three surahs before sleep (x3)';

  @override
  String get libraryHisnulTitle27 => 'Ayat al-Kursi before sleeping';

  @override
  String get libraryHisnulTitle28 => 'Glorification before sleep';

  @override
  String get libraryHisnulTitle29 => 'Upon entering the home';

  @override
  String get libraryHisnulTitle30 => 'Upon leaving the home';

  @override
  String get libraryHisnulTitle31 => 'Protection of family and children';

  @override
  String get libraryHisnulTitle32 => 'Before marital relations';

  @override
  String get libraryHisnulTitle33 => 'Entering home greeting';

  @override
  String get libraryHisnulTitle34 => 'Upon wearing new or any clothing';

  @override
  String get libraryHisnulTitle35 => 'Congratulating someone on new clothing';

  @override
  String get libraryHisnulTitle36 => 'Asking good from a new garment';

  @override
  String get libraryHisnulTitle37 => 'Dua when looking in the mirror';

  @override
  String get libraryHisnulTitle38 => 'Before entering the toilet';

  @override
  String get libraryHisnulTitle39 => 'Upon exiting the toilet';

  @override
  String get libraryHisnulTitle40 => 'Before performing wudu';

  @override
  String get libraryHisnulTitle41 => 'Before eating';

  @override
  String get libraryHisnulTitle42 =>
      'When forgetting to say Bismillah at the start';

  @override
  String get libraryHisnulTitle43 => 'After eating';

  @override
  String get libraryHisnulTitle44 => 'When breaking the fast';

  @override
  String get libraryHisnulTitle45 => 'Supplication for the host who feeds you';

  @override
  String get libraryHisnulTitle46 => 'Upon entering the mosque';

  @override
  String get libraryHisnulTitle47 => 'Upon leaving the mosque';

  @override
  String get libraryHisnulTitle48 => 'After hearing the adhan';

  @override
  String get libraryHisnulTitle49 =>
      'Opening supplication of prayer (Istiftah)';

  @override
  String get libraryHisnulTitle50 => 'Tasbeeh in ruku (x3)';

  @override
  String get libraryHisnulTitle51 => 'Tasbeeh in sujud (x3)';

  @override
  String get libraryHisnulTitle52 => 'The Tashahud';

  @override
  String get libraryHisnulTitle53 =>
      'Upon riding a vehicle or starting a journey';

  @override
  String get libraryHisnulTitle54 => 'Returning from a journey';

  @override
  String get libraryHisnulTitle55 => 'Upon entering a new town or city';

  @override
  String get libraryHisnulTitle56 => 'When stopping at a place during travel';

  @override
  String get libraryHisnulTitle57 =>
      'Dua for protection during travel at night';

  @override
  String get libraryHisnulTitle58 => 'Protection from being led astray';

  @override
  String get libraryHisnulTitle59 => 'Protection from anxiety and grief';

  @override
  String get libraryHisnulTitle60 => 'Dua of Yunus (as) in distress';

  @override
  String get libraryHisnulTitle61 => 'Dua when afflicted by calamity';

  @override
  String get libraryHisnulTitle62 => 'Reliance on Allah when overwhelmed';

  @override
  String get libraryHisnulTitle63 => 'Comprehensive dua for removing sadness';

  @override
  String get libraryHisnulTitle64 => 'Dua when facing a difficult matter';

  @override
  String get libraryHisnulTitle65 => 'Ruqyah – seeking cure from Allah';

  @override
  String get libraryHisnulTitle66 =>
      'Ruqyah using Allah\'s name and refuge from pain (x7)';

  @override
  String get libraryHisnulTitle67 => 'Visiting the sick';

  @override
  String get libraryHisnulTitle68 => 'Ruqyah by Jibril (as)';

  @override
  String get libraryHisnulTitle69 =>
      'Supplication for the deceased in funeral prayer';

  @override
  String get libraryHisnulTitle70 => 'Closing the eyes of the deceased';

  @override
  String get libraryHisnulTitle71 => 'Islamic greeting';

  @override
  String get libraryHisnulTitle72 => 'Response to the Islamic greeting';

  @override
  String get libraryHisnulTitle73 => 'When sneezing';

  @override
  String get libraryHisnulTitle74 => 'When becoming angry';

  @override
  String get libraryHisnulTitle75 => 'Thanking someone for a kindness';

  @override
  String get libraryHisnulTitle76 => 'Responding to good news';

  @override
  String get libraryHisnulTitle77 => 'Response to congratulations';

  @override
  String get libraryHisnulTitle78 => 'Protection from harmful knowledge';

  @override
  String get libraryHisnulTitle79 =>
      'Asking for beneficial knowledge and pure sustenance';

  @override
  String get libraryHisnulTitle80 => 'Protection from the evil eye';

  @override
  String get libraryHisnulTitle81 =>
      'Morning supplication for protection of the day';

  @override
  String get libraryHisnulTitle82 =>
      'Seeking refuge from the punishment of the grave';

  @override
  String get libraryHisnulTitle83 => 'Glorification with praise (x100)';

  @override
  String get libraryHisnulTitle84 =>
      'The two phrases beloved to the Most Merciful';

  @override
  String get libraryHisnulTitle85 => 'Tahlil – best of dhikr (x100)';

  @override
  String get libraryHisnulTitle86 => 'Complete glorification phrase';

  @override
  String get libraryHisnulTitle87 =>
      'Seeking forgiveness and acceptance of repentance';

  @override
  String get libraryHisnulTitle88 =>
      'Comprehensive dua for this world and the hereafter';

  @override
  String get libraryHisnulTitle89 =>
      'Istighfar – seeking forgiveness throughout the day';

  @override
  String get libraryHisnulTitle90 =>
      'Glorification in the closing of a gathering (Kaffaratul-Majlis)';

  @override
  String get libraryContentLabel1 => 'Morning Remembrance';

  @override
  String get libraryContentLabel2 => 'Evening Remembrance';

  @override
  String get libraryContentLabel3 => 'Seeking Protection (Morning)';

  @override
  String get libraryContentLabel4 => 'Seeking Refuge';

  @override
  String get libraryContentLabel5 => 'Protection from Evil';

  @override
  String get libraryContentLabel6 => 'Before Sleeping';

  @override
  String get libraryContentLabel7 => 'Sleeping Dua';

  @override
  String get libraryContentLabel8 => 'Upon Waking Up';

  @override
  String get libraryContentLabel9 => 'Before Eating';

  @override
  String get libraryContentLabel10 => 'After Eating';

  @override
  String get libraryContentLabel11 => 'When Forgetting Bismillah';

  @override
  String get libraryContentLabel12 => 'After Drinking Water';

  @override
  String get libraryContentLabel13 => 'Starting a Journey';

  @override
  String get libraryContentLabel14 => 'Returning from Travel';

  @override
  String get libraryContentLabel15 => 'Entering a Town or City';

  @override
  String get libraryContentLabel16 =>
      'Seeking Forgiveness (Sayyidul Istighfar)';

  @override
  String get libraryContentLabel17 => 'Simple Istighfar';

  @override
  String get libraryContentLabel18 => 'For Anxiety and Sorrow';

  @override
  String get libraryContentLabel19 => 'In Times of Distress';

  @override
  String get libraryContentLabel20 => 'For Guidance';

  @override
  String get libraryContentLabel21 => 'Istikhara (Seeking Guidance)';

  @override
  String get libraryContentLabel22 => 'Expressing Gratitude';

  @override
  String get libraryContentLabel23 => 'When Seeing Someone in Trial';

  @override
  String get libraryContentLabel24 => 'Upon Receiving Good News';

  @override
  String get libraryContentLabel25 => 'For Good Health';

  @override
  String get libraryContentLabel26 => 'For Healing';

  @override
  String get libraryContentLabel27 => 'Visiting the Sick';

  @override
  String get libraryContentLabel28 => 'Seeking Beneficial Knowledge';

  @override
  String get libraryContentLabel29 => 'Increase in Knowledge';

  @override
  String get libraryContentLabel30 => 'Before Studying';

  @override
  String get libraryContentLabel31 => 'Dua for Suhoor';

  @override
  String get libraryContentLabel32 => 'Dua for Breaking Fast (Iftar)';

  @override
  String get libraryContentLabel33 => 'Short Iftar Dua';

  @override
  String get libraryContentLabel34 => 'Before Breaking Fast';

  @override
  String get libraryContentLabel35 => 'Laylatul Qadr - Best Dua';

  @override
  String get libraryContentLabel36 => 'During Ramadan';

  @override
  String get libraryContentLabel37 => 'For Accepted Fasting';

  @override
  String get libraryContentLabel38 => 'After Taraweeh Prayer';

  @override
  String get libraryContentLabel39 => 'Seeking Forgiveness in Ramadan';

  @override
  String get libraryContentLabel40 => 'Last Ten Nights of Ramadan';

  @override
  String get libraryContentLabel41 => 'For Parents';

  @override
  String get libraryContentLabel42 => 'For Spouse and Children';

  @override
  String get libraryContentLabel43 => 'For Righteous Offspring';

  @override
  String get libraryContentLabel44 => 'Comprehensive Dua';

  @override
  String get libraryContentLabel45 => 'For All Good';

  @override
  String get libraryContentLabel46 => 'For Steadfastness';

  @override
  String get libraryContentLabel47 => 'Entering the Masjid';

  @override
  String get libraryContentLabel48 => 'Leaving the Masjid';

  @override
  String get libraryContentLabel49 => 'Takbir after Tasleem';

  @override
  String get libraryContentLabel50 => 'Istighfar (3 times)';

  @override
  String get libraryContentLabel51 => 'Peace and Glory';

  @override
  String get libraryContentLabel52 => 'Tawheed Declaration';

  @override
  String get libraryContentLabel53 => 'Nullifying Dua';

  @override
  String get libraryContentLabel54 => 'Seeking Forgiveness and Help';

  @override
  String get libraryContentLabel55 => 'Subhanallah (33 times)';

  @override
  String get libraryContentLabel56 => 'Alhamdulillah (33 times)';

  @override
  String get libraryContentLabel57 => 'Allahu Akbar (33 times)';

  @override
  String get libraryContentLabel58 => 'Completing to 100';

  @override
  String get libraryContentLabel59 => 'Ayatul Kursi';

  @override
  String get libraryContentLabel60 => 'Darood Ibrahim';

  @override
  String get libraryContentLabel61 => 'Simple Salawat';

  @override
  String get libraryContentLabel62 => 'Darood Lakhi (100,000 rewards)';

  @override
  String get libraryContentLabel63 => 'Durood Tunajjina (Dua of Safety)';

  @override
  String get libraryContentLabel64 => 'Durood Nariya (Dua of Light)';

  @override
  String get libraryContentLabel65 => 'Friday Special Darood';

  @override
  String get libraryContentLabel66 => 'Morning & Evening Darood';

  @override
  String get libraryContentLabel67 => 'Sahih al-Bukhari';

  @override
  String get libraryContentLabel68 => 'Sahih Muslim';

  @override
  String get libraryContentLabel69 => 'Sunan Abu Dawud';

  @override
  String get libraryContentLabel70 => 'Jami at-Tirmidhi';

  @override
  String get libraryContentLabel71 => 'Sunan an-Nasa\'i';

  @override
  String get libraryContentLabel72 => 'Sunan Ibn Majah';

  @override
  String get libraryContentLabel73 => 'Bukhari';

  @override
  String get libraryContentLabel74 => 'Muslim';

  @override
  String get libraryContentLabel75 => 'Abu Dawud';

  @override
  String get libraryContentLabel76 => 'Tirmidhi';

  @override
  String get libraryContentLabel77 => 'Nasa\'i';

  @override
  String get libraryContentLabel78 => 'Ibn Majah';

  @override
  String get libraryContentLabel79 => 'Da\'if';

  @override
  String get libraryContentLabel80 => 'Ungraded';

  @override
  String get libraryContentLabel81 => 'Prayer';

  @override
  String get libraryContentLabel82 => 'Fasting';

  @override
  String get libraryContentLabel83 => 'Charity';

  @override
  String get libraryContentLabel84 => 'Hajj';

  @override
  String get libraryContentLabel85 => 'Character';

  @override
  String get libraryContentLabel86 => 'Knowledge';

  @override
  String get libraryContentLabel87 => 'Family';

  @override
  String get libraryContentLabel88 => 'Faith';

  @override
  String get libraryContentLabel89 => 'Jihad';

  @override
  String get libraryContentLabel90 => 'Business';

  @override
  String get libraryContentLabel91 => 'Health';

  @override
  String get libraryContentLabel92 => 'Marriage';

  @override
  String get libraryContentLabel93 => 'Supplication';

  @override
  String get libraryContentLabel94 => 'Manners';

  @override
  String get libraryContentLabel95 => 'Prophethood';

  @override
  String get libraryContentLabel96 => 'Follow your device setting';

  @override
  String get libraryContentLabel97 => 'Always use light mode';

  @override
  String get libraryContentLabel98 => 'Always use dark mode';

  @override
  String get backupFileAccessError => 'Could not access the file.';

  @override
  String get backupFileMissing => 'File not found.';

  @override
  String get backupInvalidFormat => 'Invalid backup file format.';

  @override
  String get backupInvalidApp => 'This is not a valid Sukoon Launcher backup.';

  @override
  String get backupNewerVersion =>
      'This backup is from a newer app version. Please update the app.';

  @override
  String get backupRestoreError =>
      'Could not restore this backup. Please check the file and try again.';

  @override
  String get backupUnknownDate => 'Unknown date';

  @override
  String get backupPrayerRecords => 'Prayer Records';

  @override
  String get backupDhikrCount => 'Total Dhikr Count';

  @override
  String get backupNotes => 'Notes';

  @override
  String get backupTodos => 'Todos';

  @override
  String get backupEvents => 'Events';

  @override
  String get backupDoubts => 'Academic Doubts';

  @override
  String get backupBlockRules => 'Block Rules';

  @override
  String get backupSavedVerses => 'Saved Verses';

  @override
  String get backupCharityEntries => 'Charity Entries';

  @override
  String get dhikrNotificationTitle => 'Dhikr Counter';

  @override
  String get dhikrNotificationStart => 'Tap to count SubhanAllah';

  @override
  String get dhikrNotificationTap => 'Tap to start counting';

  @override
  String get dhikrNotificationSubhanComplete =>
      'SubhanAllah complete! Continue for more';

  @override
  String get dhikrNotificationComplete => 'Tasbih Complete! MashaAllah ✨';

  @override
  String backupRestored(int categories, int settings, String date) {
    return 'Restored $categories data categories and $settings settings.\nBackup from: $date';
  }

  @override
  String dhikrNotificationRemaining(String dhikr, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count remaining',
      one: '1 remaining',
    );
    return '$dhikr • $_temp0';
  }

  @override
  String dhikrNotificationToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count counted today 🌟',
      one: '1 counted today 🌟',
    );
    return '$_temp0';
  }

  @override
  String calendarHijriDate(String date) {
    return '$date AH';
  }

  @override
  String get calendarSourceLanguageNotice =>
      'Source content is shown in its original English.';

  @override
  String get calendarCategoryWorship => 'Worship';

  @override
  String get calendarCategoryBattle => 'Battle';

  @override
  String get calendarCategoryHistorical => 'Historical';

  @override
  String get calendarCategoryProphet => 'Prophet’s Life';

  @override
  String get calendarCategoryCalendar => 'Calendar';

  @override
  String get libraryBookLanguageNotice =>
      'Book language is independent of the app language. This book is available in English and Roman Urdu.';

  @override
  String get libraryHisnulTitle91 => 'Upon sighting the Ramadan crescent moon';

  @override
  String get libraryHisnulTitle92 => 'Breaking the fast at Iftar';

  @override
  String get libraryHisnulTitle93 => 'When someone abuses you while fasting';

  @override
  String get libraryHisnulTitle94 =>
      'Seeking Laylatul Qadr in the last 10 nights';

  @override
  String get libraryHisnulTitle95 => 'Eid Takbir';

  @override
  String get libraryHisnulTitle96 => 'Eid greeting to a fellow Muslim';

  @override
  String get libraryHisnulTitle97 =>
      'Witr Qunut — supplication in the last rak\'ah';

  @override
  String get libraryHisnulTitle98 => 'Abundant istighfar in Ramadan';

  @override
  String get libraryHisnulTitle99 =>
      'Tasbih of Ramadan nights — abundant in Tarawih';

  @override
  String get libraryHisnulTitle100 =>
      'Supplication when hearing Fajr adhan in Ramadan';

  @override
  String get libraryHisnulTitle101 =>
      'Dua for a fasting person who eats at your table';

  @override
  String get libraryHisnulTitle102 => 'Dua at the completion of Ramadan';

  @override
  String get libraryAfterlife => 'Afterlife';

  @override
  String libraryHadithBookNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Book $numberString';
  }

  @override
  String librarySurahTitle(String name) {
    return 'Surah $name';
  }

  @override
  String get hijriMonth1 => 'Muharram';

  @override
  String get hijriMonth2 => 'Safar';

  @override
  String get hijriMonth3 => 'Rabi al-Awwal';

  @override
  String get hijriMonth4 => 'Rabi al-Thani';

  @override
  String get hijriMonth5 => 'Jumada al-Ula';

  @override
  String get hijriMonth6 => 'Jumada al-Akhirah';

  @override
  String get hijriMonth7 => 'Rajab';

  @override
  String get hijriMonth8 => 'Sha\'ban';

  @override
  String get hijriMonth9 => 'Ramadan';

  @override
  String get hijriMonth10 => 'Shawwal';

  @override
  String get hijriMonth11 => 'Dhu al-Qadah';

  @override
  String get hijriMonth12 => 'Dhu al-Hijjah';

  @override
  String get contentEnglishFallback =>
      'Original English translation. A verified Indonesian translation is not available.';

  @override
  String contentLanguageNotice(String language) {
    return 'Content language: $language. The source language is independent of the app language.';
  }

  @override
  String get contentSourceLanguage => 'Original source language';

  @override
  String get clockWordHeader => 'It is';

  @override
  String get clockWordOnHour => 'o’clock';

  @override
  String get clockWordMorning => 'in the morning';

  @override
  String get clockWordMidday => 'in the afternoon';

  @override
  String get clockWordAfternoon => 'in the evening';

  @override
  String get clockWordNight => 'at night';

  @override
  String get clockNumberWords =>
      'zero|one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|thirteen|fourteen|fifteen|sixteen|seventeen|eighteen|nineteen';

  @override
  String get clockWordTens => 'tens';
}
