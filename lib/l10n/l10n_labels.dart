import 'app_localizations.dart';
import '../providers/clock_style_provider.dart';
import '../providers/double_tap_provider.dart';
import '../providers/font_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/swipe_gesture_provider.dart';
import '../providers/time_format_provider.dart';
import '../providers/wallpaper_provider.dart';

/// Centralized domain-to-ARB label mappings so persisted English/enum keys
/// remain backward-compatible in Hive/SharedPreferences while UI renders localized text.
extension AppLocalizationsDomainLabels on AppLocalizations {
  String localeModeLabel(AppLocaleMode mode) {
    switch (mode) {
      case AppLocaleMode.system:
        return languageSystemDefault;
      case AppLocaleMode.english:
        return languageEnglish;
      case AppLocaleMode.arabic:
        return languageArabic;
      case AppLocaleMode.indonesian:
        return 'Bahasa Indonesia';
    }
  }

  String themeColorName(String keyName) {
    switch (keyName) {
      case 'Sukoon':
        return themeNameSukoon;
      case 'White':
        return themeNameWhite;
      case 'Blue':
        return themeNameBlue;
      case 'Purple':
        return themeNamePurple;
      case 'Green':
        return themeNameGreen;
      case 'Orange':
        return themeNameOrange;
      case 'Pink':
        return themeNamePink;
      case 'Cyan':
        return themeNameCyan;
      case 'Amber':
        return themeNameAmber;
      case 'Rose':
        return themeNameRose;
      case 'Lavender':
        return themeNameLavender;
      case 'Teal':
        return themeNameTeal;
      case 'Coral':
        return themeNameCoral;
      case 'Sky Blue':
        return themeNameSkyBlue;
      case 'Emerald':
        return themeNameEmerald;
      case 'Crimson':
        return themeNameCrimson;
      case 'Mint':
        return themeNameMint;
      case 'Indigo':
        return themeNameIndigo;
      case 'Peach':
        return themeNamePeach;
      case 'Slate':
        return themeNameSlate;
      case 'Gold':
        return themeNameGold;
      case 'Lilac':
        return themeNameLilac;
      case 'Aqua':
        return themeNameAqua;
      case 'Warm Red':
        return themeNameWarmRed;
      case 'Sage':
        return themeNameSage;
      default:
        return keyName;
    }
  }

  String wallpaperName(WallpaperType type) {
    switch (type) {
      case WallpaperType.black:
        return wallpaperNameBlack;
      case WallpaperType.darkGradient:
        return wallpaperNameDarkGradient;
      case WallpaperType.desertGradient:
        return wallpaperNameDesertGradient;
      case WallpaperType.blueGradient:
        return wallpaperNameBlueGradient;
      case WallpaperType.purpleGradient:
        return wallpaperNamePurpleGradient;
      case WallpaperType.redGradient:
        return wallpaperNameRedGradient;
      case WallpaperType.greenGradient:
        return wallpaperNameGreenGradient;
      case WallpaperType.customImage:
        return wallpaperNameCustomImage;
      case WallpaperType.islamicNamazMat:
        return wallpaperNameIslamicNamazMat;
      case WallpaperType.islamicInshallah:
        return wallpaperNameIslamicInshallah;
      case WallpaperType.islamicFlag:
        return wallpaperNameIslamicFlag;
      case WallpaperType.islamicQuranDark:
        return wallpaperNameIslamicQuranDark;
      case WallpaperType.yearDots:
        return wallpaperNameYearDots;
      case WallpaperType.leafGreenGradient:
        return wallpaperNameLeafGreenGradient;
      case WallpaperType.beigeGradient:
        return wallpaperNameBeigeGradient;
      case WallpaperType.roseGoldGradient:
        return wallpaperNameRoseGoldGradient;
      case WallpaperType.lavenderGradient:
        return wallpaperNameLavenderGradient;
      case WallpaperType.oceanTealGradient:
        return wallpaperNameOceanTealGradient;
      case WallpaperType.sunsetPeachGradient:
        return wallpaperNameSunsetPeachGradient;
      case WallpaperType.mintGradient:
        return wallpaperNameMintGradient;
      case WallpaperType.dustyRoseGradient:
        return wallpaperNameDustyRoseGradient;
    }
  }

  String wallpaperDescription(WallpaperType type) {
    switch (type) {
      case WallpaperType.black:
        return wallpaperDescBlack;
      case WallpaperType.darkGradient:
        return wallpaperDescDarkGradient;
      case WallpaperType.desertGradient:
        return wallpaperDescDesertGradient;
      case WallpaperType.blueGradient:
        return wallpaperDescBlueGradient;
      case WallpaperType.purpleGradient:
        return wallpaperDescPurpleGradient;
      case WallpaperType.redGradient:
        return wallpaperDescRedGradient;
      case WallpaperType.greenGradient:
        return wallpaperDescGreenGradient;
      case WallpaperType.customImage:
        return wallpaperDescCustomImage;
      case WallpaperType.islamicNamazMat:
        return wallpaperDescIslamicNamazMat;
      case WallpaperType.islamicInshallah:
        return wallpaperDescIslamicInshallah;
      case WallpaperType.islamicFlag:
        return wallpaperDescIslamicFlag;
      case WallpaperType.islamicQuranDark:
        return wallpaperDescIslamicQuranDark;
      case WallpaperType.yearDots:
        return wallpaperDescYearDots;
      case WallpaperType.leafGreenGradient:
        return wallpaperDescLeafGreenGradient;
      case WallpaperType.beigeGradient:
        return wallpaperDescBeigeGradient;
      case WallpaperType.roseGoldGradient:
        return wallpaperDescRoseGoldGradient;
      case WallpaperType.lavenderGradient:
        return wallpaperDescLavenderGradient;
      case WallpaperType.oceanTealGradient:
        return wallpaperDescOceanTealGradient;
      case WallpaperType.sunsetPeachGradient:
        return wallpaperDescSunsetPeachGradient;
      case WallpaperType.mintGradient:
        return wallpaperDescMintGradient;
      case WallpaperType.dustyRoseGradient:
        return wallpaperDescDustyRoseGradient;
    }
  }

  String fontDisplayName(String storedName) {
    if (storedName == 'System Default') return fontSystemDefaultName;
    return storedName;
  }

  String fontCategoryLabel(FontCategory category) {
    switch (category) {
      case FontCategory.sansSerif:
        return fontCategorySansSerif;
      case FontCategory.serif:
        return fontCategorySerif;
      case FontCategory.display:
        return fontCategoryDisplay;
    }
  }

  String fontSizePresetLabel(double scale, String fallbackName) {
    if ((scale - 0.85).abs() < 0.01) return fontSizeSmall;
    if ((scale - 1.0).abs() < 0.01) return fontSizeNormal;
    if ((scale - 1.15).abs() < 0.01) return fontSizeMedium;
    if ((scale - 1.3).abs() < 0.01) return fontSizeLarge;
    return fallbackName;
  }

  String clockStyleName(ClockStyle style) {
    switch (style) {
      case ClockStyle.digital:
        return clockStyleDigitalName;
      case ClockStyle.analog:
        return clockStyleAnalogName;
      case ClockStyle.minimalist:
        return clockStyleMinimalistName;
      case ClockStyle.bold:
        return clockStyleBoldName;
      case ClockStyle.compact:
        return clockStyleCompactName;
      case ClockStyle.modern:
        return clockStyleModernName;
      case ClockStyle.retro:
        return clockStyleRetroName;
      case ClockStyle.elegant:
        return clockStyleElegantName;
      case ClockStyle.binary:
        return clockStyleBinaryName;
      case ClockStyle.progress:
        return clockStyleProgressName;
      case ClockStyle.vertical:
        return clockStyleVerticalName;
      case ClockStyle.word:
        return clockStyleWordName;
      case ClockStyle.dotMatrix:
        return clockStyleDotMatrixName;
      case ClockStyle.zen:
        return clockStyleZenName;
      case ClockStyle.typewriter:
        return clockStyleTypewriterName;
      case ClockStyle.arc:
        return clockStyleArcName;
    }
  }

  String clockStyleDescription(ClockStyle style) {
    switch (style) {
      case ClockStyle.digital:
        return clockStyleDigitalDesc;
      case ClockStyle.analog:
        return clockStyleAnalogDesc;
      case ClockStyle.minimalist:
        return clockStyleMinimalistDesc;
      case ClockStyle.bold:
        return clockStyleBoldDesc;
      case ClockStyle.compact:
        return clockStyleCompactDesc;
      case ClockStyle.modern:
        return clockStyleModernDesc;
      case ClockStyle.retro:
        return clockStyleRetroDesc;
      case ClockStyle.elegant:
        return clockStyleElegantDesc;
      case ClockStyle.binary:
        return clockStyleBinaryDesc;
      case ClockStyle.progress:
        return clockStyleProgressDesc;
      case ClockStyle.vertical:
        return clockStyleVerticalDesc;
      case ClockStyle.word:
        return clockStyleWordDesc;
      case ClockStyle.dotMatrix:
        return clockStyleDotMatrixDesc;
      case ClockStyle.zen:
        return clockStyleZenDesc;
      case ClockStyle.typewriter:
        return clockStyleTypewriterDesc;
      case ClockStyle.arc:
        return clockStyleArcDesc;
    }
  }

  String timeFormatName(TimeFormat format) {
    switch (format) {
      case TimeFormat.hour12:
        return timeFormat12Hour;
      case TimeFormat.hour24:
        return timeFormat24Hour;
    }
  }

  String timeFormatDescription(TimeFormat format) {
    switch (format) {
      case TimeFormat.hour12:
        return timeFormat12HourDesc;
      case TimeFormat.hour24:
        return timeFormat24HourDesc;
    }
  }

  String swipeActionLabel(SwipeAction action) {
    switch (action) {
      case SwipeAction.notifications:
        return swipeActionNotificationsLabel;
      case SwipeAction.quickAccess:
        return swipeActionQuickAccessLabel;
      case SwipeAction.openApp:
        return swipeActionOpenAppLabel;
      case SwipeAction.none:
        return swipeActionNoneLabel;
    }
  }

  String swipeActionDescription(SwipeAction action) {
    switch (action) {
      case SwipeAction.notifications:
        return swipeActionNotificationsDesc;
      case SwipeAction.quickAccess:
        return swipeActionQuickAccessDesc;
      case SwipeAction.openApp:
        return swipeActionOpenAppDesc;
      case SwipeAction.none:
        return swipeActionNoneDesc;
    }
  }

  String doubleTapLabel(DoubleTapAction action) {
    switch (action) {
      case DoubleTapAction.lockScreen:
        return doubleTapLockScreenLabel;
      case DoubleTapAction.flashlight:
        return doubleTapFlashlightLabel;
      case DoubleTapAction.openCamera:
        return doubleTapOpenCameraLabel;
      case DoubleTapAction.openApp:
        return doubleTapOpenAppLabel;
      case DoubleTapAction.expandNotifications:
        return doubleTapNotificationsLabel;
      case DoubleTapAction.quickAccess:
        return doubleTapQuickAccessLabel;
      case DoubleTapAction.none:
        return doubleTapNoneLabel;
    }
  }

  String doubleTapDescription(DoubleTapAction action) {
    switch (action) {
      case DoubleTapAction.lockScreen:
        return doubleTapLockScreenDesc;
      case DoubleTapAction.flashlight:
        return doubleTapFlashlightDesc;
      case DoubleTapAction.openCamera:
        return doubleTapOpenCameraDesc;
      case DoubleTapAction.openApp:
        return doubleTapOpenAppDesc;
      case DoubleTapAction.expandNotifications:
        return doubleTapNotificationsDesc;
      case DoubleTapAction.quickAccess:
        return doubleTapQuickAccessDesc;
      case DoubleTapAction.none:
        return doubleTapNoneDesc;
    }
  }

  String folderName(String rawName) {
    switch (rawName) {
      case 'Islamic':
        return folderIslamic;
      case 'Social':
        return folderSocial;
      case 'Media':
        return folderMedia;
      case 'AI':
        return folderAi;
      case 'Productivity':
        return folderProductivity;
      case 'Finance':
        return folderFinance;
      case 'Shopping':
        return folderShopping;
      case 'Health':
        return folderHealth;
      case 'Gaming':
        return folderGaming;
      case 'Tools':
        return folderTools;
      default:
        return rawName;
    }
  }

  String prayerName(String key) {
    switch (key) {
      case 'Fajr':
      case 'fajr':
        return prayerFajr;
      case 'Sunrise':
      case 'sunrise':
        return prayerSunrise;
      case 'Dhuhr':
      case 'dhuhr':
        return prayerDhuhr;
      case 'Asr':
      case 'asr':
        return prayerAsr;
      case 'Maghrib':
      case 'maghrib':
        return prayerMaghrib;
      case 'Isha':
      case 'isha':
        return prayerIsha;
      case 'Tahajjud':
      case 'tahajjud':
        return prayerNafilTahajjud;
      case 'Ishraq':
      case 'ishraq':
        return prayerNafilIshraq;
      case 'Chasht':
      case 'chasht':
        return prayerNafilChasht;
      case 'Awwabin':
      case 'awwabin':
        return prayerNafilAwwabin;
      case 'Suhoor':
      case 'suhoor':
        return fastingSuhoor;
      case 'Iftar':
      case 'iftar':
        return fastingIftar;
      case 'Prayer':
        return prayerGeneric;
      default:
        return key;
    }
  }

  String prayerAbbrev(String key) {
    switch (key) {
      case 'Fajr':
      case 'fajr':
        return prayerAbbrevFajr;
      case 'Dhuhr':
      case 'dhuhr':
        return prayerAbbrevDhuhr;
      case 'Asr':
      case 'asr':
        return prayerAbbrevAsr;
      case 'Maghrib':
      case 'maghrib':
        return prayerAbbrevMaghrib;
      case 'Isha':
      case 'isha':
        return prayerAbbrevIsha;
      default:
        return prayerName(key);
    }
  }

  String calculationMethodName(int id, {String? fallback}) {
    switch (id) {
      case 1:
        return calcMethod1;
      case 2:
        return calcMethod2;
      case 3:
        return calcMethod3;
      case 4:
        return calcMethod4;
      case 5:
        return calcMethod5;
      case 7:
        return calcMethod7;
      case 8:
        return calcMethod8;
      case 9:
        return calcMethod9;
      case 10:
        return calcMethod10;
      case 11:
        return calcMethod11;
      case 12:
        return calcMethod12;
      case 13:
        return calcMethod13;
      case 14:
        return calcMethod14;
      case 15:
        return calcMethod15;
      default:
        return fallback ?? salahSettingsDefaultMethod;
    }
  }

  String ambientSoundName(String id, {String? fallback}) {
    switch (id) {
      case 'rain':
        return zenSoundRain;
      case 'waterfall':
        return zenSoundWaterfall;
      case 'stream':
        return zenSoundStream;
      case 'gentle':
        return zenSoundGentleWater;
      default:
        return fallback ?? ambientSoundTitle;
    }
  }

  String achievementTierName(String tier) {
    switch (tier) {
      case 'Bronze':
        return prayerAchievementTierBronze;
      case 'Silver':
        return prayerAchievementTierSilver;
      case 'Gold':
        return prayerAchievementTierGold;
      case 'Platinum':
        return prayerAchievementTierPlatinum;
      default:
        return tier;
    }
  }

  String salahModeLabel(String mode) {
    switch (mode) {
      case 'off':
        return salahModeOff;
      case 'notify':
        return salahModeNotify;
      case 'adhan':
        return salahModeAdhan;
      default:
        return mode;
    }
  }
}
