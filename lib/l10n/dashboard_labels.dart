import 'l10n.dart';
export 'l10n.dart';

/// Localizes stable labels in existing dashboard records without changing saved data.
extension DashboardDomainLabels on AppLocalizations {
  String dashboardLabel(String source) {
    switch (source) {
      case "Deen Mode":
        return dashboardDeenMode;
      case "Do Not Disturb Access":
        return dashboardDeenDndAccess;
      case "Deen Mode needs Do Not Disturb access to silence all notifications.\n\nPlease find \"Sukoon\" and enable it.":
        return dashboardDeenDndExplanation;
      case "Grant Permission":
        return dashboardGrantPermission;
      case "Already leaving?":
        return dashboardDeenAlreadyLeaving;
      case "Stay in Deen Mode":
        return dashboardDeenStay;
      case "Keep Going":
        return dashboardKeepGoing;
      case "Beautiful session!":
        return dashboardBeautifulSession;
      case "Stay a bit more":
        return dashboardStayMore;
      case "Distraction-free · Pure focus":
        return dashboardDeenFocus;
      case "Dark":
        return themeModeDark;
      case "Light":
        return themeModeLight;
      case "Verse of the Moment":
        return dashboardVerseMoment;
      case "Tafseer":
        return dashboardTafseer;
      case "Dhikr Counter":
        return dashboardDhikrCounter;
      case "Target":
        return dashboardTarget;
      case "Next":
        return onboardingNext;
      case "Islamic Hub":
        return dashboardIslamicHub;
      case "Quran":
        return islamicHubQuranTitle;
      case "Phone Call":
        return dashboardPhoneCall;
      case "Make or receive calls — always accessible":
        return dashboardCallsAvailable;
      case "Dial":
        return dashboardDial;
      case "Leave Deen Mode":
        return dashboardLeaveDeen;
      case "Read":
        return dashboardRead;
      case "Track your dhikr journey with detailed\ninsights and achievements":
        return dashboardDhikrAnalyticsIntro;
      case "Remember Allah always":
        return dashboardRememberAllah;
      case "PRO":
        return badgePro;
      case "Adhkar":
        return islamicHubDuaSubtitle;
      case "Weekly Activity":
        return dashboardWeeklyActivity;
      case "Dhikr Breakdown":
        return dashboardDhikrBreakdown;
      case "Next Milestone":
        return dashboardNextMilestone;
      case "TOTAL DHIKR":
        return dashboardTotalDhikrUpper;
      case "GOALS MET":
        return dashboardGoalsMet;
      case "Count dhikr today to save your streak":
        return dashboardDhikrSaveStreak;
      case "WEEKLY EST":
        return dashboardWeeklyEstimate;
      case "DAILY AVG":
        return dashboardDailyAverage;
      case "ALL MILESTONES COMPLETED":
        return dashboardAllMilestones;
      case "NEXT MILESTONE":
        return dashboardNextMilestoneUpper;
      case "Year Stats":
        return dashboardYearStats;
      case "Active Days":
        return dashboardActiveDays;
      case "Year Total":
        return dashboardYearTotal;
      case "Best Day":
        return dashboardBestDay;
      case "Brighter dot = more dhikr that day. Count daily to fill your year.":
        return dashboardDhikrYearHint;
      case "99 Names":
        return dashboardNames99;
      case "Duas":
        return dashboardDuas;
      case "Morning Adhkar":
        return dashboardMorningAdhkar;
      case "Evening Adhkar":
        return dashboardEveningAdhkar;
      case "Tap +1":
        return dashboardTapIncrement;
      case "Asma ul Husna":
        return dashboardAsmaHusna;
      case "Prophetic Duas":
        return dashboardPropheticDuas;
      case "Authentic supplications":
        return dashboardAuthenticSupplications;
      case "MILESTONE":
        return dashboardMilestone;
      case "First Step":
        return dashboardFirstStep;
      case "Complete your first dhikr":
        return dashboardFirstDhikr;
      case "Century Club":
        return dashboardCenturyClub;
      case "Reach 100 total dhikr":
        return dashboardReach100;
      case "Week Warrior":
        return dashboardWeekWarrior;
      case "Goal Getter":
        return dashboardGoalGetter;
      case "Complete daily target 10 times":
        return dashboardComplete10Targets;
      case "Devoted":
        return dashboardDevoted;
      case "Reach 1,000 total dhikr":
        return dashboardReach1000;
      case "Month Master":
        return dashboardMonthMaster;
      case "Rising Star":
        return dashboardRisingStar;
      case "Reach 10,000 total dhikr":
        return dashboardReach10000;
      case "Dhikr Master":
        return dashboardDhikrMaster;
      case "Reach 100,000 total dhikr":
        return dashboardReach100000;
      case "40 Duas":
        return dashboardFortyDuas;
      case "Essential supplications":
        return dashboardEssentialSupplications;
      case "Dua copied":
        return dashboardDuaCopied;
      case "Copy":
        return dashboardCopy;
      case "tap to read":
        return dashboardTapRead;
      case "40 Hadiths":
        return dashboardFortyHadiths;
      case "Prophetic wisdom":
        return dashboardPropheticWisdom;
      case "Hadith copied":
        return dashboardHadithCopied;
      case "Share":
        return dashboardShare;
      case "tap to read translation":
        return dashboardTapTranslation;
      case "Qadha Estimation":
        return dashboardQadhaEstimation;
      case "Always prayed":
        return dashboardAlwaysPrayed;
      case "Last 1 year":
        return dashboardLastYear;
      case "Started recently":
        return dashboardStartedRecently;
      case "Last 2–3 years":
        return dashboardLast3Years;
      case "A few years ago":
        return dashboardFewYearsAgo;
      case "Last 5 years":
        return dashboardLast5Years;
      case "Half a decade":
        return dashboardHalfDecade;
      case "More than 5 years":
        return dashboardMore5Years;
      case "A long time":
        return dashboardLongTime;
      case "Custom":
        return zenCustomChip;
      case "Enter exact years":
        return dashboardEnterExactYears;
      case "When did you start\npraying regularly?":
        return dashboardQadhaWhen;
      case "Think about when you became consistent with 5 daily prayers.":
        return dashboardQadhaWhenHint;
      case "MashaAllah! No qadha needed.":
        return dashboardQadhaNone;
      case "Years not praying":
        return dashboardYearsNotPraying;
      case "Rarely":
        return dashboardRarely;
      case "Missed a few here and there":
        return dashboardMissedFew;
      case "Sometimes":
        return dashboardSometimes;
      case "Missed regularly but not daily":
        return dashboardMissedRegular;
      case "Often":
        return dashboardOften;
      case "Missed most prayers":
        return dashboardMissedMost;
      case "Almost all":
        return dashboardAlmostAll;
      case "Rarely prayed during that time":
        return dashboardRarelyPrayed;
      case "Before that, how often\ndid you miss salah?":
        return dashboardQadhaFrequency;
      case "Be honest with yourself. There's no judgment here.":
        return dashboardQadhaHonesty;
      case "Conservative":
        return dashboardConservative;
      case "Lower estimate — start lighter":
        return dashboardLowerEstimate;
      case "Balanced":
        return dashboardBalanced;
      case "Recommended — middle ground":
        return dashboardMiddleEstimate;
      case "Strict":
        return dashboardStrict;
      case "Higher estimate — be thorough":
        return dashboardHigherEstimate;
      case "Choose your\nestimation style":
        return dashboardQadhaChooseStyle;
      case "This adjusts how many prayers are estimated. You can always change it later.":
        return dashboardQadhaStyleHint;
      case "Recommended":
        return dashboardRecommended;
      case "prayers":
        return dashboardPrayersLower;
      case "Estimated Qadha":
        return dashboardEstimatedQadha;
      case "Years":
        return dashboardYears;
      case "Frequency":
        return dashboardFrequency;
      case "Style":
        return dashboardStyle;
      case "This is only an estimate.\nYour sincere intention matters most.":
        return dashboardQadhaEstimateNotice;
      case "Accept Estimate":
        return dashboardAcceptEstimate;
      case "Edit Manually":
        return dashboardEditManually;
      case "Saved Verses":
        return dashboardSavedVerses;
      case "No saved verses yet":
        return dashboardNoSavedVerses;
      case "Tap the bookmark icon on\n\"Verse of the Moment\" to save":
        return dashboardBookmarkHint;
      case "Widgets":
        return dashboardWidgets;
      case "Donate":
        return appListFooterDonate;
      case "Rate":
        return appListFooterRate;
      case "Quran · Dhikr · Calls only":
        return dashboardDeenSummary;
      case "Saved":
        return dashboardSaved;
      case "Edit Widgets":
        return dashboardEditWidgets;
      case "Toggle widgets to show or hide them on your dashboard":
        return dashboardWidgetsHint;
      case "CHARITY LOG":
        return dashboardCharityLog;
      case "Total Charity":
        return dashboardTotalCharity;
      case "Entries":
        return dashboardEntries;
      case "Tap + to record your sadaqah":
        return dashboardCharityHint;
      case "Log Charity":
        return dashboardLogCharity;
      case "What did you give? (e.g. Masjid donation)":
        return dashboardCharityDescriptionHint;
      case "Amount":
        return dashboardAmount;
      case "CATEGORY":
        return dashboardCategoryUpper;
      case "Support Sukoon — donate as sadaqah jariyah":
        return dashboardSupportSukoonCharity;
      case "Save Entry":
        return dashboardSaveEntry;
      case "All Charity Entries":
        return dashboardAllCharityEntries;
      case "DUA":
        return dashboardDuaUpper;
      case "ARABIC":
        return dashboardArabicUpper;
      case "Tap to see translation":
        return dashboardTapSeeTranslation;
      case "TRANSLATION":
        return dashboardTranslationUpper;
      case "Tap to see Arabic":
        return dashboardTapSeeArabic;
      case "FASTING TIMES":
        return dashboardFastingTimes;
      case "Unavailable":
        return dashboardUnavailable;
      case "Fetching times…":
        return dashboardFetchingTimes;
      case "NEXT":
        return salahNextBadge;
      case "done":
        return dashboardFastingDone;
      case "Loading fasting times…":
        return dashboardLoadingFasting;
      case "Quick Note":
        return dashboardQuickNote;
      case "Write something...":
        return dashboardWriteNote;
      case "Preparing offline content...":
        return dashboardPreparingOffline;
      case "Offline content pending":
        return dashboardOfflinePending;
      case "Offline Content":
        return dashboardOfflineContent;
      case "Hadiths":
        return dashboardHadiths;
      case "Downloaded":
        return dashboardDownloaded;
      case "Pending":
        return dashboardPending;
      case "Downloading...":
        return settingsDownloading;
      case "Preparing...":
        return dashboardPreparing;
      case "Pause":
        return focusPauseButton;
      case "Start Download":
        return dashboardStartDownload;
      case "Re-download All":
        return dashboardRedownloadAll;
      case "Just now":
        return dashboardJustNow;
      case "All 114 surahs":
        return dashboardAllSurahs;
      case "Not downloaded":
        return dashboardNotDownloaded;
      case "Download":
        return dashboardDownload;
      case "JazakAllah for using Sukoon":
        return dashboardThanksSukoon;
      case "Your rating helps other Muslims discover this app. We read every review and improve based on your feedback.":
        return dashboardRatingExplanation;
      case "We're constantly improving":
        return dashboardConstantlyImproving;
      case "Richer Quran & Seerah experience":
        return dashboardImproveQuranSeerah;
      case "Smarter app timer & focus tools":
        return dashboardImproveFocus;
      case "Dhikr, Dua & Islamic content growing":
        return dashboardImproveDhikrDua;
      case "Bugs fixed in every single update":
        return dashboardImproveBugs;
      case "Your feedback directly shapes the app":
        return dashboardImproveFeedback;
      case "Facing an issue? Share feedback first — we fix things fast, insha'Allah.":
        return dashboardFeedbackFirst;
      case "Rate Sukoon":
        return settingsRateSukoon;
      case "Share Feedback Instead":
        return dashboardShareFeedback;
      case "Maybe later":
        return dashboardMaybeLater;
      case "Upgrade":
        return dashboardUpgrade;
      case "Premium Active":
        return dashboardPremiumActive;
      case "Thank you for your support!":
        return dashboardThanksSupport;
      case "Plan":
        return dashboardPlan;
      case "Lifetime — Free":
        return dashboardLifetimeFree;
      case "Status":
        return dashboardStatus;
      case "All features unlocked":
        return dashboardAllUnlocked;
      case "All features unlocked ✓":
        return dashboardAllUnlockedCheck;
      case "Unlock all features & themes":
        return dashboardUnlockAll;
      case "Premium Active ✓":
        return dashboardPremiumActiveCheck;
      case "All features unlocked — Free forever":
        return dashboardAllUnlockedFree;
      case "Premium Feature":
        return dashboardPremiumFeature;
      case "Tap to unlock":
        return dashboardTapUnlock;
      case "QADHA NAMAZ":
        return dashboardQadhaUpper;
      case "Enter your estimated missed prayers":
        return dashboardQadhaEnterEstimate;
      case "Estimate how many prayers you missed since becoming baligh. Once locked, track your progress.":
        return dashboardQadhaSetupHint;
      case "Enter at least one prayer count":
        return dashboardQadhaAtLeastOne;
      case "You can reset this later from settings if needed.":
        return dashboardQadhaResetHint;
      case "Lock":
        return dashboardLock;
      case "All qadha prayers completed! ✨":
        return dashboardQadhaAllComplete;
      case "This will clear all your Qadha data. You'll need to set up again.":
        return dashboardQadhaClearWarning;
      case "Ramadan Mubarak":
        return dashboardRamadanMubarak;
      case "Taraweeh":
        return dashboardTaraweeh;
      case "Prayed ✓":
        return dashboardPrayedCheck;
      case "Tap to mark":
        return dashboardTapMark;
      case "Fasting":
        return dashboardFasting;
      case "Kept ✓":
        return dashboardKeptCheck;
      case "Possible Laylatul Qadr!":
        return dashboardPossibleQadr;
      case "Laylatul Qadr":
        return dashboardQadr;
      case "Open Deen Mode →":
        return dashboardOpenDeen;
      case "Seek in odd nights":
        return dashboardSeekOddNights;
      case "Fast":
        return dashboardFast;
      case "Guardian":
        return dashboardGuardian;
      case "Seeker":
        return dashboardSeeker;
      case "Mindful":
        return dashboardMindful;
      case "Beginner":
        return dashboardBeginner;
      case "Dhikr":
        return dashboardDhikr;
      case "Prayers":
        return dashboardPrayers;
      case "Islamic Time":
        return dashboardIslamicTime;
      case "Time Saved":
        return dashboardTimeSaved;
      case "Calculating your Barakah...":
        return dashboardCalculatingBarakah;
      case "Weekly Barakah":
        return dashboardWeeklyBarakah;
      case "Keep it going!":
        return dashboardKeepItGoing;
      case "Share Your Progress":
        return weeklyBarakahShare;
      case "Prayer Times":
        return dashboardPrayerTimes;
      case "Prayer Tracker":
        return dashboardPrayerTracker;
      case "Qadha Namaz":
        return dashboardQadhaNamaz;
      case "Charity Log":
        return onboardingPersonaliseItem3Title;
      case "Sadaqah":
        return dashboardSadaqah;
      case "Zakat":
        return dashboardZakat;
      case "Kaffarah":
        return dashboardKaffarah;
      case "Fidyah":
        return dashboardFidyah;
      case "Lillah":
        return dashboardLillah;
      case "Hadith Gift":
        return dashboardHadithGift;
      case "Other":
        return dashboardOther;
      case "all":
        return dashboardCategoryAll;
      case "faith":
        return dashboardCategoryFaith;
      case "character":
        return dashboardCategoryCharacter;
      case "worship":
        return dashboardCategoryWorship;
      case "social":
        return dashboardCategorySocial;
      case "wisdom":
        return dashboardCategoryWisdom;
      case "paradise":
        return dashboardCategoryParadise;
      case "morning":
        return dashboardCategoryMorning;
      case "evening":
        return dashboardCategoryEvening;
      case "protection":
        return dashboardCategoryProtection;
      case "waking":
        return dashboardCategoryWaking;
      case "sleeping":
        return dashboardCategorySleeping;
      case "before eating":
        return dashboardCategoryBeforeEating;
      case "after eating":
        return dashboardCategoryAfterEating;
      case "entering mosque":
        return dashboardCategoryEnteringMosque;
      case "leaving mosque":
        return dashboardCategoryLeavingMosque;
      case "before prayer":
        return dashboardCategoryBeforePrayer;
      case "after prayer":
        return dashboardCategoryAfterPrayer;
      case "travel":
        return dashboardCategoryTravel;
      case "returning":
        return dashboardCategoryReturning;
      case "entering home":
        return dashboardCategoryEnteringHome;
      case "leaving home":
        return dashboardCategoryLeavingHome;
      case "entering bathroom":
        return dashboardCategoryEnteringBathroom;
      case "leaving bathroom":
        return dashboardCategoryLeavingBathroom;
      case "distress":
        return dashboardCategoryDistress;
      case "anxiety":
        return dashboardCategoryAnxiety;
      case "difficulty":
        return dashboardCategoryDifficulty;
      case "relief":
        return dashboardCategoryRelief;
      case "forgiveness":
        return dashboardCategoryForgiveness;
      case "sayyidul istighfar":
        return dashboardCategoryMasterIstighfar;
      case "guidance":
        return dashboardCategoryGuidance;
      case "istikhara":
        return dashboardCategoryIstikhara;
      case "visiting sick":
        return dashboardCategoryVisitingSick;
      case "healing":
        return dashboardCategoryHealing;
      case "gratitude":
        return dashboardCategoryGratitude;
      case "blessing":
        return dashboardCategoryBlessing;
      case "evil eye":
        return dashboardCategoryEvilEye;
      case "parents":
        return dashboardCategoryParents;
      case "family":
        return dashboardCategoryFamily;
      case "deceased":
        return dashboardCategoryDeceased;
      case "patience":
        return dashboardCategoryPatience;
      case "Laylat-al-Qadr":
        return dashboardDuaQadr;
      case "Iftar Dua":
        return dashboardDuaIftar;
      case "Suhoor Dua":
        return dashboardDuaSuhoor;
      case "Best of Both Worlds":
        return dashboardDuaBothWorlds;
      case "Approaching Ramadan":
        return dashboardDuaRamadan;
      case "Protection":
        return libraryProtection;
      case "Guidance":
        return dashboardDuaGuidance;
      case "Direction":
        return dashboardDuaDirection;
      case "For the Deceased":
        return dashboardDuaDeceased;
      case "Steadfast in Prayer":
        return dashboardDuaSteadfast;
      case "Remembrance & Gratitude":
        return dashboardDuaGratitude;
      case "Seeing Crescent Moon":
        return dashboardDuaCrescent;
      case "Anger while Fasting":
        return dashboardDuaAnger;
      case "Begin with Bismillah":
        return dashboardReminderBismillah;
      case "Say Alhamdulillah":
        return dashboardReminderHamd;
      case "Remember SubhanAllah":
        return dashboardReminderSubhan;
      case "Seek Istighfar":
        return dashboardReminderIstighfar;
      case "La ilaha illallah":
        return dashboardReminderTawhid;
      case "Allah is Greatest":
        return dashboardReminderTakbir;
      case "Make Dua for goodness":
        return dashboardReminderDua;
      case "Send salawat upon the Prophet ﷺ":
        return dashboardReminderSalawat;
      case "less than a minute":
        return dashboardLessMinute;
      case "🔕 Notifications silenced · Pure focus":
        return dashboardNotificationsSilent;
      case "Morning":
        return prayerPeriodMorning;
      case "Afternoon":
        return prayerPeriodAfternoon;
      case "Evening":
        return prayerPeriodEvening;
      case "Night":
        return prayerPeriodNight;
      case "Today":
        return calTaskToday;
      case "Yesterday":
        return commonYesterday;
      case "Reset":
        return commonReset;
      case "Cancel":
        return calTaskCancel;
      case "Save":
        return calTaskSave;
      case "Lock & Start Tracking":
        return qadhaLockStartBtn;
      case "Reset Qadha Tracker?":
        return qadhaResetDialogTitle;
      case "Bronze":
        return prayerAchievementTierBronze;
      case "Silver":
        return prayerAchievementTierSilver;
      case "Gold":
        return prayerAchievementTierGold;
      case "Platinum":
        return prayerAchievementTierPlatinum;
      case "Achievements unlocked":
        return prayerAchievementsUnlockedLabel;
      case "MILESTONES":
        return prayerMilestonesUpper;
      case "Unlocked":
        return prayerAchievementUnlocked;
      case "Locked":
        return prayerAchievementLocked;
      case "Calendar":
        return prayerAnalyticsTabCalendar;
      case "Overview":
        return prayerAnalyticsTabOverview;
      case "Maintain a 7-day streak":
        return prayerAchDescStreak7;
      case "Maintain a 30-day streak":
        return prayerAchDescStreak30;
      case "Dhikr Analytics":
        return dhikrAnalyticsTitle;
      case "Hadith":
        return islamicHubHadithTitle;
      case "Dua":
        return islamicHubDuaTitle;
      case "Dua & Adhkar":
        return islamicHubDuaScreenTitle;
      case "AlHamdulillah":
        return dashboardAlhamdulillah;
      default:
        return source;
    }
  }
}
