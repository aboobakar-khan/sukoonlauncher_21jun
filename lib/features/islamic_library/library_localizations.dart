import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import '../../l10n/app_localizations.dart';

/// Labels for legacy content/category identifiers. IDs and persisted values stay unchanged.
extension LibraryDomainLabels on AppLocalizations {
  String libraryLabel(String source) {
    switch (source) {
      case 'No verses available':
        return libraryNoVersesAvailable;
      case 'Copy verse':
        return libraryCopyVerse;
      case 'Tafseer':
        return libraryTafseer;
      case 'Jump to verse':
        return libraryJumpToVerse;
      case 'Play Recitation':
        return libraryPlayRecitation;
      case 'Audio not available for this surah':
        return libraryAudioNotAvailableForThisSurah;
      case 'Failed to load audio recitation':
        return libraryFailedToLoadAudioRecitation;
      case 'Reading goal: ':
        return libraryReadingGoal;
      case 'Classic':
        return libraryClassic;
      case 'Focus':
        return focusTitle;
      case 'Mushaf':
        return libraryMushaf;
      case 'App Theme':
        return libraryAppTheme;
      case 'Master Theme':
        return libraryMasterTheme;
      case 'Pick the visual personality':
        return libraryPickTheVisualPersonality;
      case 'Appearance Mode':
        return libraryAppearanceMode;
      case 'Choose how light/dark should apply':
        return libraryChooseHowLightDarkShouldApply;
      case 'Error loading Quran':
        return libraryErrorLoadingQuran;
      case 'All Surahs':
        return libraryAllSurahs;
      case 'Al-Quran':
        return libraryAlQuran;
      case 'Read History':
        return libraryReadHistory;
      case 'Frequently Read':
        return libraryFrequentlyRead;
      case 'Meccan':
        return libraryMeccan;
      case 'Medinan':
        return libraryMedinan;
      case 'Search':
        return commonSearch;
      case 'Try chapter name (Al-Kahf) or chapter:verse (2:188)':
        return libraryTryChapterNameAlKahfOrChapterVerse2188;
      case 'Search the Quran by name or verse':
        return librarySearchTheQuranByNameOrVerse;
      case 'Recent searches':
        return libraryRecentSearches;
      case 'Clear':
        return hubClear;
      case 'Verse':
        return libraryVerse;
      case 'Chapter name':
        return libraryChapterName;
      case 'No results':
        return libraryNoResults;
      case 'APPEARANCE':
        return settingsSectionAppearance;
      case 'TRANSLATION':
        return libraryTRANSLATION;
      case 'AUDIO RECITATION':
        return libraryAUDIORECITATION;
      case 'READING':
        return libraryREADING;
      case 'OFFLINE DOWNLOADS':
        return libraryOFFLINEDOWNLOADS;
      case 'Show Translation':
        return libraryShowTranslation;
      case 'Display verse translation below Arabic':
        return libraryDisplayVerseTranslationBelowArabic;
      case 'Quran Settings':
        return libraryQuranSettings;
      case 'Translation Language':
        return libraryTranslationLanguage;
      case 'Select the language for Quran translation':
        return librarySelectTheLanguageForQuranTranslation;
      case 'No languages available':
        return libraryNoLanguagesAvailable;
      case 'RTL':
        return libraryRTL;
      case 'Could not load languages':
        return libraryCouldNotLoadLanguages;
      case 'Audio Reciter':
        return libraryAudioReciter;
      case 'Choose your preferred Quran reciter':
        return libraryChooseYourPreferredQuranReciter;
      case 'Could not load reciters':
        return libraryCouldNotLoadReciters;
      case 'Arabic Font':
        return libraryArabicFont;
      case 'Choose your preferred Quran Arabic font':
        return libraryChooseYourPreferredQuranArabicFont;
      case 'Tafseer Edition':
        return libraryTafseerEdition;
      case 'Choose your preferred tafseer commentary':
        return libraryChooseYourPreferredTafseerCommentary;
      case 'Could not load editions':
        return libraryCouldNotLoadEditions;
      case 'Some surahs failed. Tap to retry.':
        return librarySomeSurahsFailedTapToRetry;
      case 'Download translations to read the Quran offline in any language.':
        return libraryDownloadTranslationsToReadTheQuranOfflineInAnyLanguage;
      case 'Active':
        return hubFilterActive;
      case 'This will remove the offline translation. You can re-download it later.':
        return libraryThisWillRemoveTheOfflineTranslationYouCanReDownloadItLater;
      case 'Cancel':
        return calTaskCancel;
      case 'Delete':
        return commonDelete;
      case 'Copied to clipboard':
        return libraryCopiedToClipboard;
      case 'Tafseer not available':
        return libraryTafseerNotAvailable;
      case 'Try selecting a different edition in Settings':
        return libraryTrySelectingADifferentEditionInSettings;
      case 'Could not load tafseer':
        return libraryCouldNotLoadTafseer;
      case 'Check your internet connection':
        return libraryCheckYourInternetConnection;
      case 'Choose Tafseer':
        return libraryChooseTafseer;
      case 'Search surah name or 2:188':
        return librarySearchSurahNameOr2188;
      case 'Duas & Adhkar':
        return libraryDuasAdhkar;
      case 'Supplications from Quran & Sunnah':
        return librarySupplicationsFromQuranSunnah;
      case 'Select a category':
        return librarySelectACategory;
      case 'Collections':
        return islamicHubHadithSubtitle;
      case 'TODAY':
        return prayerAnalyticsTodayUpper;
      case 'Sahih':
        return librarySahih;
      case 'Loading…':
        return commonLoading;
      case 'All':
        return commonAll;
      case 'Could not load chapters':
        return libraryCouldNotLoadChapters;
      case 'Retry':
        return commonRetry;
      case 'Loading chapters…':
        return libraryLoadingChapters;
      case 'Failed to load chapters':
        return libraryFailedToLoadChapters;
      case 'All Hadiths':
        return libraryAllHadiths;
      case 'Could not load hadiths':
        return libraryCouldNotLoadHadiths;
      case 'No hadiths found':
        return libraryNoHadithsFound;
      case 'Check your connection and try again':
        return libraryCheckYourConnectionAndTryAgain;
      case 'Try a different filter':
        return libraryTryADifferentFilter;
      case 'Retry loading more':
        return libraryRetryLoadingMore;
      case 'Load more':
        return libraryLoadMore;
      case 'Loading hadiths…':
        return libraryLoadingHadiths;
      case 'Failed to load hadiths':
        return libraryFailedToLoadHadiths;
      case 'Try Again':
        return libraryTryAgain;
      case 'Hadith':
        return islamicHubHadithTitle;
      case 'Dua':
        return islamicHubDuaTitle;
      case 'Adhkar':
        return islamicHubDuaSubtitle;
      case 'Transliteration':
        return libraryTransliteration;
      case 'Translation':
        return libraryTranslation;
      case 'Source: ':
        return librarySource;
      case 'Benefit & Reward':
        return libraryBenefitReward;
      case '← swipe for more →':
        return librarySwipeForMore;
      case 'No duas found':
        return libraryNoDuasFound;
      case 'Try another category':
        return libraryTryAnotherCategory;
      case 'Search hadith or dua...':
        return librarySearchHadithOrDua;
      case 'Copy':
        return libraryCopy;
      case 'Share':
        return libraryShare;
      case 'Loading hadiths...':
        return libraryLoadingHadithsAlt;
      case 'All Grades':
        return libraryAllGrades;
      case 'Hasan':
        return libraryHasan;
      case 'Type to search...':
        return libraryTypeToSearch;
      case 'Searching...':
        return librarySearching;
      case 'No results found':
        return libraryNoResultsFound;
      case 'Narrator':
        return libraryNarrator;
      case 'Arabic Text':
        return libraryArabicText;
      case 'Arabic text copied':
        return libraryArabicTextCopied;
      case 'Copy Arabic':
        return libraryCopyArabic;
      case 'Translation copied':
        return libraryTranslationCopied;
      case 'Copy Translation':
        return libraryCopyTranslation;
      case 'Copy All':
        return libraryCopyAll;
      case 'Arabic copied':
        return libraryArabicCopied;
      case 'Reference copied':
        return libraryReferenceCopied;
      case 'Copy Reference':
        return libraryCopyReference;
      case 'Save to Collection':
        return librarySaveToCollection;
      case 'Remove':
        return commonRemove;
      case 'Search...':
        return librarySearch;
      case 'Show Arabic':
        return libraryShowArabic;
      case 'Hide':
        return libraryHide;
      case 'Hide Reward':
        return libraryHideReward;
      case 'Show Reward':
        return libraryShowReward;
      case 'No bookmarks yet':
        return libraryNoBookmarksYet;
      case 'Error loading data':
        return libraryErrorLoadingData;
      case 'Search…':
        return librarySearchAlt;
      case 'No saved duas yet':
        return libraryNoSavedDuasYet;
      case 'No entries':
        return libraryNoEntries;
      case 'Copied ✓':
        return libraryCopied;
      case 'Reward & virtue':
        return libraryRewardVirtue;
      case 'Done':
        return hubFilterDone;
      case 'Failed to load data':
        return libraryFailedToLoadData;
      case 'Dua & Adhkar':
        return islamicHubDuaScreenTitle;
      case 'Hisnul Muslim — Fortress of the Muslim':
        return libraryHisnulMuslimFortressOfTheMuslim;
      case 'CATEGORIES':
        return libraryCATEGORIES;
      case 'My Saved Duas':
        return libraryMySavedDuas;
      case 'Chapters':
        return libraryChapters;
      case 'Content coming soon, stay tuned!':
        return libraryContentComingSoonStayTuned;
      case 'Theme':
        return libraryTheme;
      case 'Continue Reading':
        return libraryContinueReading;
      case 'No content available.':
        return libraryNoContentAvailable;
      case 'Contents':
        return libraryContents;
      case 'Content Coming Soon':
        return libraryContentComingSoon;
      case 'We are currently adding more chapters.\nCheck back soon.':
        return libraryWeAreCurrentlyAddingMoreChaptersCheckBackSoon;
      case 'Back to Chapters':
        return libraryBackToChapters;
      case 'TEST YOURSELF':
        return libraryTESTYOURSELF;
      case 'Excellent mastery!':
        return libraryExcellentMastery;
      case 'Good understanding!':
        return libraryGoodUnderstanding;
      case 'Keep studying, you\'ll get there!':
        return libraryKeepStudyingYouLlGetThere;
      case 'Retry Quiz':
        return libraryRetryQuiz;
      case 'Coming soon':
        return libraryComingSoon;
      case 'Release':
        return libraryRelease;
      case 'Pull up for next unit':
        return libraryPullUpForNextUnit;
      case 'Bookmark':
        return libraryBookmark;
      case 'SUMMARY':
        return librarySUMMARY;
      case 'KEY LEARNINGS':
        return libraryKEYLEARNINGS;
      case 'COMPREHENSION':
        return libraryCOMPREHENSION;
      case 'Good understanding.':
        return libraryGoodUnderstandingAlt;
      case 'Keep studying — you will get there.':
        return libraryKeepStudyingYouWillGetThere;
      case 'Reading Theme':
        return libraryReadingTheme;
      case 'Applies across the whole library':
        return libraryAppliesAcrossTheWholeLibrary;
      case 'Reading Settings':
        return libraryReadingSettings;
      case 'Language':
        return languageSettingTitle;
      case 'Font Size':
        return settingsFontSize;
      case 'Line Spacing':
        return libraryLineSpacing;
      case 'Compact':
        return clockStyleCompactName;
      case 'Comfortable':
        return libraryComfortable;
      case 'Relaxed':
        return libraryRelaxed;
      case 'English':
        return languageEnglish;
      case 'Original':
        return libraryOriginal;
      case 'Hinglish':
        return libraryHinglish;
      case 'Roman Urdu':
        return libraryRomanUrdu;
      case 'Reading Language':
        return libraryReadingLanguage;
      case 'Applies across the whole book':
        return libraryAppliesAcrossTheWholeBook;
      case 'Morning & Evening':
        return libraryMorningEvening;
      case 'Daily morning and evening remembrance':
        return libraryDailyMorningAndEveningRemembrance;
      case 'Protection':
        return libraryProtection;
      case 'Seeking Allah\'s protection':
        return librarySeekingAllahSProtection;
      case 'After Salah':
        return libraryAfterSalah;
      case 'Supplications after prayer':
        return librarySupplicationsAfterPrayer;
      case 'Ramadan':
        return libraryRamadan;
      case 'Fasting, Suhoor, Iftar, Laylatul Qadr':
        return libraryFastingSuhoorIftarLaylatulQadr;
      case 'Darood & Salawat':
        return libraryDaroodSalawat;
      case 'Blessings upon Prophet Muhammad ﷺ':
        return libraryBlessingsUponProphetMuhammad;
      case 'General':
        return hubSubjectGeneral;
      case 'Other beneficial supplications':
        return libraryOtherBeneficialSupplications;
      case 'Morning Adhkar':
        return libraryMorningAdhkar;
      case 'Evening Adhkar':
        return libraryEveningAdhkar;
      case 'After Salah Adhkar':
        return libraryAfterSalahAdhkar;
      case 'Waking Up & Sleeping':
        return libraryWakingUpSleeping;
      case 'Home & Family':
        return libraryHomeFamily;
      case 'General Praise & Repentance':
        return libraryGeneralPraiseRepentance;
      case 'Food & Drink':
        return libraryFoodDrink;
      case 'Traveling & Moving':
        return libraryTravelingMoving;
      case 'Hardship & Anxiety':
        return libraryHardshipAnxiety;
      case 'Illness & Death':
        return libraryIllnessDeath;
      case 'Knowledge & Protection':
        return libraryKnowledgeProtection;
      case 'Mosque & Prayer':
        return libraryMosquePrayer;
      case 'Social Interactions':
        return librarySocialInteractions;
      case 'Dress & Appearance':
        return libraryDressAppearance;
      case 'Toilet & Cleanliness':
        return libraryToiletCleanliness;
      case 'Paper':
        return libraryPaper;
      case 'Sepia':
        return librarySepia;
      case 'Night':
        return prayerPeriodNight;
      case 'Black':
        return libraryBlack;
      case 'Nord':
        return libraryNord;
      case 'Forest':
        return libraryForest;
      case 'Light':
        return themeModeLight;
      case 'Dark':
        return themeModeDark;
      case 'System':
        return fontSystemLabel;
      case 'Follow device settings':
        return libraryFollowDeviceSettings;
      case 'Always light':
        return libraryAlwaysLight;
      case 'Always dark':
        return libraryAlwaysDark;
      case 'Manuscript warmth, classic default':
        return libraryManuscriptWarmthClassicDefault;
      case 'Pastel modern tones, calm and clean':
        return libraryPastelModernTonesCalmAndClean;
      case 'Neon-night contrast, modern and focused':
        return libraryNeonNightContrastModernAndFocused;
      case 'Elegant and soft contrast palette':
        return libraryElegantAndSoftContrastPalette;
      case 'Earthy vintage contrast theme':
        return libraryEarthyVintageContrastTheme;
      case 'Developer favorite neutral palette':
        return libraryDeveloperFavoriteNeutralPalette;
      case 'The most authentic collection':
        return libraryTheMostAuthenticCollection;
      case 'Second most authentic collection':
        return librarySecondMostAuthenticCollection;
      case 'Focused on jurisprudence':
        return libraryFocusedOnJurisprudence;
      case 'Jurisprudence & commentary':
        return libraryJurisprudenceCommentary;
      case 'Strict authentication criteria':
        return libraryStrictAuthenticationCriteria;
      case 'Comprehensive legal traditions':
        return libraryComprehensiveLegalTraditions;
      case 'Opening morning remembrance':
        return libraryHisnulTitle1;
      case 'Morning tawhid and gratitude':
        return libraryHisnulTitle2;
      case 'Sayyid al-Istighfar – Master supplication for forgiveness':
        return libraryHisnulTitle3;
      case 'Morning testimony of faith (x4)':
        return libraryHisnulTitle4;
      case 'Morning gratitude for blessings':
        return libraryHisnulTitle5;
      case 'Morning surahs of protection (x3)':
        return libraryHisnulTitle6;
      case 'Contentment with Allah, Islam, and the Prophet':
        return libraryHisnulTitle7;
      case 'Opening evening remembrance':
        return libraryHisnulTitle8;
      case 'Evening tawhid and gratitude':
        return libraryHisnulTitle9;
      case 'Protection in the name of Allah (x3)':
        return libraryHisnulTitle10;
      case 'Evening testimony of faith (x4)':
        return libraryHisnulTitle11;
      case 'Seeking refuge from evil of creation (x3)':
        return libraryHisnulTitle12;
      case 'Evening Sayyid al-Istighfar':
        return libraryHisnulTitle13;
      case 'Evening surahs of protection (x3)':
        return libraryHisnulTitle14;
      case 'Seeking forgiveness and salutation of peace':
        return libraryHisnulTitle15;
      case 'Tahlil after salah':
        return libraryHisnulTitle16;
      case 'Post-salah tasbeeh, tahmid, and takbir':
        return libraryHisnulTitle17;
      case 'Ayat al-Kursi after every obligatory salah':
        return libraryHisnulTitle18;
      case 'Surahs after Fajr and Maghrib (x3)':
        return libraryHisnulTitle19;
      case 'Supplication for help in worship':
        return libraryHisnulTitle20;
      case 'Protection from cowardice, miserliness, and the grave':
        return libraryHisnulTitle21;
      case 'Upon waking from sleep':
        return libraryHisnulTitle22;
      case 'Before going to sleep':
        return libraryHisnulTitle23;
      case 'Protection from punishment before sleep (x3)':
        return libraryHisnulTitle24;
      case 'Tasbeeh, Tahmid, and Takbir before sleep':
        return libraryHisnulTitle25;
      case 'Three surahs before sleep (x3)':
        return libraryHisnulTitle26;
      case 'Ayat al-Kursi before sleeping':
        return libraryHisnulTitle27;
      case 'Glorification before sleep':
        return libraryHisnulTitle28;
      case 'Upon entering the home':
        return libraryHisnulTitle29;
      case 'Upon leaving the home':
        return libraryHisnulTitle30;
      case 'Protection of family and children':
        return libraryHisnulTitle31;
      case 'Before marital relations':
        return libraryHisnulTitle32;
      case 'Entering home greeting':
        return libraryHisnulTitle33;
      case 'Upon wearing new or any clothing':
        return libraryHisnulTitle34;
      case 'Congratulating someone on new clothing':
        return libraryHisnulTitle35;
      case 'Asking good from a new garment':
        return libraryHisnulTitle36;
      case 'Dua when looking in the mirror':
        return libraryHisnulTitle37;
      case 'Before entering the toilet':
        return libraryHisnulTitle38;
      case 'Upon exiting the toilet':
        return libraryHisnulTitle39;
      case 'Before performing wudu':
        return libraryHisnulTitle40;
      case 'Before eating':
        return libraryHisnulTitle41;
      case 'When forgetting to say Bismillah at the start':
        return libraryHisnulTitle42;
      case 'After eating':
        return libraryHisnulTitle43;
      case 'When breaking the fast':
        return libraryHisnulTitle44;
      case 'Supplication for the host who feeds you':
        return libraryHisnulTitle45;
      case 'Upon entering the mosque':
        return libraryHisnulTitle46;
      case 'Upon leaving the mosque':
        return libraryHisnulTitle47;
      case 'After hearing the adhan':
        return libraryHisnulTitle48;
      case 'Opening supplication of prayer (Istiftah)':
        return libraryHisnulTitle49;
      case 'Tasbeeh in ruku (x3)':
        return libraryHisnulTitle50;
      case 'Tasbeeh in sujud (x3)':
        return libraryHisnulTitle51;
      case 'The Tashahud':
        return libraryHisnulTitle52;
      case 'Upon riding a vehicle or starting a journey':
        return libraryHisnulTitle53;
      case 'Returning from a journey':
        return libraryHisnulTitle54;
      case 'Upon entering a new town or city':
        return libraryHisnulTitle55;
      case 'When stopping at a place during travel':
        return libraryHisnulTitle56;
      case 'Dua for protection during travel at night':
        return libraryHisnulTitle57;
      case 'Protection from being led astray':
        return libraryHisnulTitle58;
      case 'Protection from anxiety and grief':
        return libraryHisnulTitle59;
      case 'Dua of Yunus (as) in distress':
        return libraryHisnulTitle60;
      case 'Dua when afflicted by calamity':
        return libraryHisnulTitle61;
      case 'Reliance on Allah when overwhelmed':
        return libraryHisnulTitle62;
      case 'Comprehensive dua for removing sadness':
        return libraryHisnulTitle63;
      case 'Dua when facing a difficult matter':
        return libraryHisnulTitle64;
      case 'Ruqyah – seeking cure from Allah':
        return libraryHisnulTitle65;
      case 'Ruqyah using Allah\'s name and refuge from pain (x7)':
        return libraryHisnulTitle66;
      case 'Visiting the sick':
        return libraryHisnulTitle67;
      case 'Ruqyah by Jibril (as)':
        return libraryHisnulTitle68;
      case 'Supplication for the deceased in funeral prayer':
        return libraryHisnulTitle69;
      case 'Closing the eyes of the deceased':
        return libraryHisnulTitle70;
      case 'Islamic greeting':
        return libraryHisnulTitle71;
      case 'Response to the Islamic greeting':
        return libraryHisnulTitle72;
      case 'When sneezing':
        return libraryHisnulTitle73;
      case 'When becoming angry':
        return libraryHisnulTitle74;
      case 'Thanking someone for a kindness':
        return libraryHisnulTitle75;
      case 'Responding to good news':
        return libraryHisnulTitle76;
      case 'Response to congratulations':
        return libraryHisnulTitle77;
      case 'Protection from harmful knowledge':
        return libraryHisnulTitle78;
      case 'Asking for beneficial knowledge and pure sustenance':
        return libraryHisnulTitle79;
      case 'Protection from the evil eye':
        return libraryHisnulTitle80;
      case 'Morning supplication for protection of the day':
        return libraryHisnulTitle81;
      case 'Seeking refuge from the punishment of the grave':
        return libraryHisnulTitle82;
      case 'Glorification with praise (x100)':
        return libraryHisnulTitle83;
      case 'The two phrases beloved to the Most Merciful':
        return libraryHisnulTitle84;
      case 'Tahlil – best of dhikr (x100)':
        return libraryHisnulTitle85;
      case 'Complete glorification phrase':
        return libraryHisnulTitle86;
      case 'Seeking forgiveness and acceptance of repentance':
        return libraryHisnulTitle87;
      case 'Comprehensive dua for this world and the hereafter':
        return libraryHisnulTitle88;
      case 'Istighfar – seeking forgiveness throughout the day':
        return libraryHisnulTitle89;
      case 'Glorification in the closing of a gathering (Kaffaratul-Majlis)':
        return libraryHisnulTitle90;
      case 'Morning Remembrance':
        return libraryContentLabel1;
      case 'Evening Remembrance':
        return libraryContentLabel2;
      case 'Seeking Protection (Morning)':
        return libraryContentLabel3;
      case 'Seeking Refuge':
        return libraryContentLabel4;
      case 'Protection from Evil':
        return libraryContentLabel5;
      case 'Before Sleeping':
        return libraryContentLabel6;
      case 'Sleeping Dua':
        return libraryContentLabel7;
      case 'Upon Waking Up':
        return libraryContentLabel8;
      case 'Before Eating':
        return libraryContentLabel9;
      case 'After Eating':
        return libraryContentLabel10;
      case 'When Forgetting Bismillah':
        return libraryContentLabel11;
      case 'After Drinking Water':
        return libraryContentLabel12;
      case 'Starting a Journey':
        return libraryContentLabel13;
      case 'Returning from Travel':
        return libraryContentLabel14;
      case 'Entering a Town or City':
        return libraryContentLabel15;
      case 'Seeking Forgiveness (Sayyidul Istighfar)':
        return libraryContentLabel16;
      case 'Simple Istighfar':
        return libraryContentLabel17;
      case 'For Anxiety and Sorrow':
        return libraryContentLabel18;
      case 'In Times of Distress':
        return libraryContentLabel19;
      case 'For Guidance':
        return libraryContentLabel20;
      case 'Istikhara (Seeking Guidance)':
        return libraryContentLabel21;
      case 'Expressing Gratitude':
        return libraryContentLabel22;
      case 'When Seeing Someone in Trial':
        return libraryContentLabel23;
      case 'Upon Receiving Good News':
        return libraryContentLabel24;
      case 'For Good Health':
        return libraryContentLabel25;
      case 'For Healing':
        return libraryContentLabel26;
      case 'Visiting the Sick':
        return libraryContentLabel27;
      case 'Seeking Beneficial Knowledge':
        return libraryContentLabel28;
      case 'Increase in Knowledge':
        return libraryContentLabel29;
      case 'Before Studying':
        return libraryContentLabel30;
      case 'Dua for Suhoor':
        return libraryContentLabel31;
      case 'Dua for Breaking Fast (Iftar)':
        return libraryContentLabel32;
      case 'Short Iftar Dua':
        return libraryContentLabel33;
      case 'Before Breaking Fast':
        return libraryContentLabel34;
      case 'Laylatul Qadr - Best Dua':
        return libraryContentLabel35;
      case 'During Ramadan':
        return libraryContentLabel36;
      case 'For Accepted Fasting':
        return libraryContentLabel37;
      case 'After Taraweeh Prayer':
        return libraryContentLabel38;
      case 'Seeking Forgiveness in Ramadan':
        return libraryContentLabel39;
      case 'Last Ten Nights of Ramadan':
        return libraryContentLabel40;
      case 'For Parents':
        return libraryContentLabel41;
      case 'For Spouse and Children':
        return libraryContentLabel42;
      case 'For Righteous Offspring':
        return libraryContentLabel43;
      case 'Comprehensive Dua':
        return libraryContentLabel44;
      case 'For All Good':
        return libraryContentLabel45;
      case 'For Steadfastness':
        return libraryContentLabel46;
      case 'Entering the Masjid':
        return libraryContentLabel47;
      case 'Leaving the Masjid':
        return libraryContentLabel48;
      case 'Takbir after Tasleem':
        return libraryContentLabel49;
      case 'Istighfar (3 times)':
        return libraryContentLabel50;
      case 'Peace and Glory':
        return libraryContentLabel51;
      case 'Tawheed Declaration':
        return libraryContentLabel52;
      case 'Nullifying Dua':
        return libraryContentLabel53;
      case 'Seeking Forgiveness and Help':
        return libraryContentLabel54;
      case 'Subhanallah (33 times)':
        return libraryContentLabel55;
      case 'Alhamdulillah (33 times)':
        return libraryContentLabel56;
      case 'Allahu Akbar (33 times)':
        return libraryContentLabel57;
      case 'Completing to 100':
        return libraryContentLabel58;
      case 'Ayatul Kursi':
        return libraryContentLabel59;
      case 'Darood Ibrahim':
        return libraryContentLabel60;
      case 'Simple Salawat':
        return libraryContentLabel61;
      case 'Darood Lakhi (100,000 rewards)':
        return libraryContentLabel62;
      case 'Durood Tunajjina (Dua of Safety)':
        return libraryContentLabel63;
      case 'Durood Nariya (Dua of Light)':
        return libraryContentLabel64;
      case 'Friday Special Darood':
        return libraryContentLabel65;
      case 'Morning & Evening Darood':
        return libraryContentLabel66;
      case 'Sahih al-Bukhari':
        return libraryContentLabel67;
      case 'Sahih Muslim':
        return libraryContentLabel68;
      case 'Sunan Abu Dawud':
        return libraryContentLabel69;
      case 'Jami at-Tirmidhi':
        return libraryContentLabel70;
      case 'Sunan an-Nasa\'i':
        return libraryContentLabel71;
      case 'Sunan Ibn Majah':
        return libraryContentLabel72;
      case 'Bukhari':
        return libraryContentLabel73;
      case 'Muslim':
        return libraryContentLabel74;
      case 'Abu Dawud':
        return libraryContentLabel75;
      case 'Tirmidhi':
        return libraryContentLabel76;
      case 'Nasa\'i':
        return libraryContentLabel77;
      case 'Ibn Majah':
        return libraryContentLabel78;
      case 'Da\'if':
        return libraryContentLabel79;
      case 'Ungraded':
        return libraryContentLabel80;
      case 'Prayer':
        return libraryContentLabel81;
      case 'Fasting':
        return libraryContentLabel82;
      case 'Charity':
        return libraryContentLabel83;
      case 'Hajj':
        return libraryContentLabel84;
      case 'Character':
        return libraryContentLabel85;
      case 'Knowledge':
        return libraryContentLabel86;
      case 'Family':
        return libraryContentLabel87;
      case 'Faith':
        return libraryContentLabel88;
      case 'Jihad':
        return libraryContentLabel89;
      case 'Business':
        return libraryContentLabel90;
      case 'Health':
        return libraryContentLabel91;
      case 'Marriage':
        return libraryContentLabel92;
      case 'Supplication':
        return libraryContentLabel93;
      case 'Manners':
        return libraryContentLabel94;
      case 'Prophethood':
        return libraryContentLabel95;
      case 'Follow your device setting':
        return libraryContentLabel96;
      case 'Always use light mode':
        return libraryContentLabel97;
      case 'Always use dark mode':
        return libraryContentLabel98;
      case 'Upon sighting the Ramadan crescent moon':
        return libraryHisnulTitle91;
      case 'Breaking the fast at Iftar':
        return libraryHisnulTitle92;
      case 'When someone abuses you while fasting':
        return libraryHisnulTitle93;
      case 'Seeking Laylatul Qadr in the last 10 nights':
        return libraryHisnulTitle94;
      case 'Eid Takbir':
        return libraryHisnulTitle95;
      case 'Eid greeting to a fellow Muslim':
        return libraryHisnulTitle96;
      case 'Witr Qunut — supplication in the last rak\'ah':
        return libraryHisnulTitle97;
      case 'Abundant istighfar in Ramadan':
        return libraryHisnulTitle98;
      case 'Tasbih of Ramadan nights — abundant in Tarawih':
        return libraryHisnulTitle99;
      case 'Supplication when hearing Fajr adhan in Ramadan':
        return libraryHisnulTitle100;
      case 'Dua for a fasting person who eats at your table':
        return libraryHisnulTitle101;
      case 'Dua at the completion of Ramadan':
        return libraryHisnulTitle102;
      case 'Afterlife':
        return libraryAfterlife;
      default:
        return source;
    }
  }
}

/// Isolate independently directed names and references inside translated labels.
String libraryIsolate(String value) => '\u2068$value\u2069';

/// Keep Arabic UI shaping and metrics independent of a Latin display font.
TextStyle libraryUiStyle(BuildContext context, TextStyle style) =>
    Localizations.localeOf(context).languageCode == 'ar'
    ? style.copyWith(
        fontFamily: 'IBMPlexSansArabic',
        letterSpacing: 0,
        height: style.height == null || style.height! < 1.35
            ? 1.35
            : style.height,
      )
    : style;

String libraryNumber(BuildContext context, num value) =>
    NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    ).format(value);

String libraryHadithText(
  BuildContext context,
  String english,
  String? arabic,
) =>
    Localizations.localeOf(context).languageCode == 'ar' &&
        arabic != null &&
        arabic.isNotEmpty
    ? arabic
    : english;
