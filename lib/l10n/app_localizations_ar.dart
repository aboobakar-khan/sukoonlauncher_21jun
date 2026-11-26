// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get seerahHighlightsNotes => 'التظليلات والملاحظات';

  @override
  String get seerahAnnotationsEmpty => 'ستظهر المقاطع المحفوظة هنا.';

  @override
  String get seerahAnnotationNote => 'ملاحظة شخصية';

  @override
  String get seerahAddNote => 'إضافة ملاحظة';

  @override
  String get seerahNoteHint => 'اكتب ملاحظة شخصية…';

  @override
  String get seerahRemoveNote => 'حذف الملاحظة';

  @override
  String get seerahRemoveHighlight => 'إزالة التظليل';

  @override
  String get seerahDeleteAnnotation => 'حذف التعليق';

  @override
  String get seerahAnnotationSaveError => 'تعذّر حفظ التغييرات. حاول مرة أخرى.';

  @override
  String get seerahAnnotationsLoadError => 'تعذّر تحميل المقاطع المحفوظة.';

  @override
  String get seerahAnnotationPassageUnavailable => 'المقطع الأصلي غير متاح';

  @override
  String get seerahHighlighter => 'تظليل';

  @override
  String get seerahYellow => 'أصفر';

  @override
  String get seerahGreen => 'أخضر';

  @override
  String get seerahBlue => 'أزرق';

  @override
  String get seerahPink => 'وردي';

  @override
  String get seerahOrange => 'برتقالي';

  @override
  String get seerahAnnotationSaved => 'تم حفظ المقطع';

  @override
  String get seerahIntroduction => 'المقدمة';

  @override
  String get seerahIntroductionSubtitle => 'عن السيرة والكتاب ومؤلفه';

  @override
  String get seerahIntroductionWhyStudy => 'أهمية دراسة السيرة';

  @override
  String get seerahIntroductionAboutBook => 'الرحيق المختوم ومؤلفه';

  @override
  String get seerahIntroductionAuthorPreface => 'مقدمة المؤلف الأصلية';

  @override
  String get seerahIntroductionPending => 'نصوص منشورة بانتظار الإذن';

  @override
  String get seerahIntroductionPendingDetail =>
      'ستظهر النصوص التمهيدية هنا بعد التحقق من مصادرها المنشورة وأذونات إعادة توزيعها.';

  @override
  String get seerahIntroductionLoadError => 'تعذّر تحميل المقدمة.';

  @override
  String get appearanceTitle => 'المظهر';

  @override
  String get appearanceLight => 'فاتح';

  @override
  String get appearanceDark => 'داكن';

  @override
  String get appearanceDescription => 'اختر مظهراً لجميع الشاشات.';

  @override
  String get seerahBeginReading => 'ابدأ القراءة';

  @override
  String get seerahYourPlace => 'موضع قراءتك';

  @override
  String get seerahAvailable => 'المتاح';

  @override
  String get seerahAllChapters => 'جميع الفصول';

  @override
  String get seerahSearchHint => 'ابحث عن فصل أو موضوع';

  @override
  String get seerahNoResults => 'لا توجد فصول أو موضوعات مطابقة.';

  @override
  String seerahAvailableChapters(int available, int total) {
    return '$available من أصل $total فصلاً متاحاً';
  }

  @override
  String seerahReadingProgress(int completed, int total) {
    return 'قرأت $completed من أصل $total مقطعاً';
  }

  @override
  String get seerahStudyAids => 'وسائل المراجعة';

  @override
  String get seerahNextSection => 'المقطع التالي';

  @override
  String get seerahPreviousSection => 'المقطع السابق';

  @override
  String get seerahFinishReading => 'إنهاء القراءة';

  @override
  String get seerahReadingComplete => 'اكتملت القراءة';

  @override
  String get seerahReadingCompleteBody =>
      'وصلت إلى نهاية الفصول المتاحة. يمكنك العودة إلى أي مقطع من المحتويات.';

  @override
  String get seerahBackToLibrary => 'العودة إلى السيرة';

  @override
  String get seerahCorrectAnswer => 'إجابة صحيحة';

  @override
  String get seerahIncorrectAnswer => 'إجابة غير صحيحة';

  @override
  String get seerahNextQuestion => 'السؤال التالي';

  @override
  String get seerahQuizResults => 'نتيجتك';

  @override
  String seerahSectionProgress(int current, int total) {
    return 'المقطع $current من $total';
  }

  @override
  String get appTitle => 'مُشغِّل سكون';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonRemove => 'إزالة';

  @override
  String get commonReset => 'إعادة تعيين';

  @override
  String get commonDone => 'تم';

  @override
  String get commonTotal => 'الإجمالي';

  @override
  String get commonOk => 'حسناً';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get commonEnable => 'تفعيل';

  @override
  String get commonGrantAccess => 'منح الإذن';

  @override
  String get commonLater => 'لاحقاً';

  @override
  String get commonSetNow => 'تعيين الآن';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonSearch => 'بحث';

  @override
  String get commonSearchApps => 'ابحث عن التطبيقات…';

  @override
  String get commonClearAll => 'مسح الكل';

  @override
  String get commonContinue => 'متابعة';

  @override
  String get commonEdit => 'تعديل';

  @override
  String get commonCreate => 'إنشاء';

  @override
  String get commonAdd => 'إضافة';

  @override
  String get commonSkip => 'تخطي';

  @override
  String get commonConfirm => 'تأكيد';

  @override
  String get commonLoading => 'جارٍ التحميل…';

  @override
  String get commonError => 'حدث خطأ';

  @override
  String get commonOff => 'متوقف';

  @override
  String get commonOn => 'مُفعَّل';

  @override
  String get commonActive => 'نشط';

  @override
  String get commonAll => 'الكل';

  @override
  String get commonNone => 'بلا';

  @override
  String get commonToday => 'اليوم';

  @override
  String get commonTomorrow => 'غداً';

  @override
  String get commonYesterday => 'أمس';

  @override
  String commonMinutesShort(int count) {
    return '$count د';
  }

  @override
  String commonMinutesLong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: '٠ دقائق',
    );
    return '$_temp0';
  }

  @override
  String commonHoursMinutes(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get languageSettingTitle => 'اللغة';

  @override
  String get languageSettingSubtitle => 'اختر لغة التطبيق';

  @override
  String get languageSystemDefault => 'لغة النظام الافتراضية';

  @override
  String get languageSystemDefaultDesc => 'اتّباع لغة جهازك تلقائياً';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsSubtitle => 'خصّص تجربتك';

  @override
  String get settingsSectionAppearance => 'المظهر';

  @override
  String get settingsSectionGestures => 'الإيماءات';

  @override
  String get settingsSectionWidgets => 'الأدوات والاختصارات';

  @override
  String get settingsSectionDigitalWellbeing => 'الرفاهية الرقمية';

  @override
  String get settingsSectionSystem => 'النظام';

  @override
  String get settingsSectionSupport => 'الدعم';

  @override
  String get settingsSectionData => 'البيانات';

  @override
  String get settingsSectionHadithOffline => 'الأحاديث دون إنترنت';

  @override
  String get settingsSectionAbout => 'حول التطبيق';

  @override
  String get settingsThemeColor => 'لون السمة';

  @override
  String get settingsWallpaper => 'الخلفية';

  @override
  String get settingsFontStyle => 'نوع الخط';

  @override
  String get settingsFontSize => 'حجم الخط';

  @override
  String get settingsClockStyle => 'نمط الساعة';

  @override
  String get settingsTimeFormat => 'تنسيق الوقت';

  @override
  String get settingsPageIndicator => 'مؤشر الصفحات';

  @override
  String get settingsPageIndicatorOn => 'النقاط ظاهرة في جميع الصفحات';

  @override
  String get settingsPageIndicatorOff => 'مخفي';

  @override
  String get settingsStatusBar => 'شريط الحالة';

  @override
  String get settingsStatusBarOn => 'ظاهر في الشاشة الرئيسية';

  @override
  String get settingsStatusBarOff => 'مخفي لمظهر أكثر بساطة';

  @override
  String get settingsSwipeDown => 'السحب للأسفل';

  @override
  String get settingsSwipeUp => 'السحب للأعلى';

  @override
  String get settingsDoubleTap => 'النقر المزدوج';

  @override
  String get settingsDoubleTapChooseHint =>
      'اختر الإجراء عند النقر المزدوج على الشاشة الرئيسية';

  @override
  String get settingsAutoOpenKeyboard => 'فتح لوحة المفاتيح تلقائياً';

  @override
  String get settingsAutoOpenKeyboardOn => 'تُفتح عند ظهور قائمة التطبيقات';

  @override
  String get settingsAutoOpenKeyboardOff => 'انقر على شريط البحث للكتابة';

  @override
  String get settingsHiddenApps => 'التطبيقات المخفية';

  @override
  String get settingsHiddenAppsSubtitle =>
      'اختر التطبيقات التي تريد إظهارها مجدداً';

  @override
  String get settingsNoHiddenApps => 'لا توجد تطبيقات مخفية';

  @override
  String get settingsUnhide => 'إظهار';

  @override
  String get settingsManageFavorites => 'إدارة المفضّلة';

  @override
  String get settingsManageFavoritesSubtitle =>
      'اختر ما يصل إلى ٧ تطبيقات مفضّلة';

  @override
  String get settingsInAppTimeReminder => 'تذكير وقت الاستخدام';

  @override
  String get settingsInAppTimeReminderSubtitle =>
      'تحديد تنبيهات لمدة استخدام التطبيقات';

  @override
  String get settingsNotifications => 'الإشعارات';

  @override
  String get settingsNotificationsSubtitle => 'تصفية وعرض إشعارات التطبيقات';

  @override
  String get settingsChangeDefaultLauncher => 'تغيير المُشغِّل الافتراضي';

  @override
  String get settingsChangeDefaultLauncherSubtitle =>
      'تعيين سكون كتطبيق الشاشة الرئيسية الافتراضي';

  @override
  String settingsLauncherSettingsError(String error) {
    return 'تعذّر فتح إعدادات المُشغِّل: $error';
  }

  @override
  String get settingsAppFolders => 'مجلدات التطبيقات';

  @override
  String get settingsAppFoldersSubtitle => 'إدارة تصنيف التطبيقات في مجلدات';

  @override
  String get settingsWhatsAppCommunity => 'مجتمع واتساب';

  @override
  String get settingsWhatsAppCommunitySubtitle => 'انضم إلى مجتمعنا على واتساب';

  @override
  String get settingsWhatsAppNotInstalled =>
      'تعذّر فتح واتساب. يُرجى تثبيته أولاً.';

  @override
  String settingsErrorWithDetails(String error) {
    return 'خطأ: $error';
  }

  @override
  String get settingsExportAllData => 'تصدير جميع البيانات';

  @override
  String get settingsExportAllDataSubtitle =>
      'حفظ ملف النسخة الاحتياطية في مجلد التنزيلات';

  @override
  String get settingsImportData => 'استيراد البيانات';

  @override
  String get settingsImportDataSubtitle => 'الاستعادة من ملف نسخة احتياطية';

  @override
  String get settingsPreparingExport => 'جارٍ تجهيز التصدير…';

  @override
  String get settingsExportDataTitle => 'تصدير البيانات';

  @override
  String get settingsYourDataToExport => 'البيانات التي سيتم تصديرها:';

  @override
  String get settingsNoDataFoundYet => 'لا توجد بيانات محفوظة بعد.';

  @override
  String get settingsExportFooterNote =>
      'سيتم تضمين جميع الإعدادات والتفضيلات والسجل.';

  @override
  String get settingsSavingBackup => 'جارٍ حفظ النسخة الاحتياطية في التنزيلات…';

  @override
  String get settingsSavedToDownloads => 'تم الحفظ في مجلد التنزيلات';

  @override
  String get settingsSavedToAppStorage => 'تم الحفظ في مساحة تخزين التطبيق';

  @override
  String get settingsExportFailed => 'فشل التصدير. يُرجى المحاولة مجدداً.';

  @override
  String get settingsSaveToDownloads => 'حفظ في التنزيلات';

  @override
  String get settingsImportConfirmBody =>
      'سيؤدي هذا إلى استبدال جميع البيانات الحالية بالنسخة الاحتياطية.\n\nستتم الكتابة فوق بياناتك الحالية.\n\nقد يلزم إعادة تشغيل التطبيق بعد الاستيراد.';

  @override
  String get settingsChooseFile => 'اختيار ملف';

  @override
  String get settingsImportingData => 'جارٍ استيراد البيانات…';

  @override
  String get settingsImportFailed => 'فشل الاستيراد';

  @override
  String get settingsImportComplete => 'اكتمل الاستيراد';

  @override
  String settingsImportRefreshed(String summary) {
    return '$summary\n\nتم تحديث جميع البيانات.';
  }

  @override
  String get settingsDownloadBooks => 'تنزيل كتب الحديث';

  @override
  String get settingsDownloadBooksSubtitle =>
      'حفظ المجموعات الكاملة للقراءة دون إنترنت';

  @override
  String get settingsClearOfflineHadiths => 'مسح الأحاديث المحفوظة';

  @override
  String settingsSavedOfflineCount(int count) {
    return '$count محفوظة دون إنترنت';
  }

  @override
  String get settingsOfflineHadithTitle => 'الأحاديث دون إنترنت';

  @override
  String get settingsDownloading => 'جارٍ التنزيل…';

  @override
  String get settingsSelectCollectionOffline =>
      'اختر مجموعة حديثية لتنزيلها والقراءة دون اتصال.';

  @override
  String settingsHadithsCount(int count) {
    return '$count حديثاً';
  }

  @override
  String get settingsRunInBackground => 'التشغيل في الخلفية';

  @override
  String get settingsClearCacheTitle => 'مسح ذاكرة التخزين المؤقت؟';

  @override
  String get settingsClearCacheBody =>
      'سيؤدي هذا إلى حذف جميع بيانات الأحاديث المحفوظة دون إنترنت من جهازك.';

  @override
  String get settingsOfflineHadithsCleared => 'تم مسح الأحاديث المحفوظة';

  @override
  String get settingsVersion => 'الإصدار';

  @override
  String get settingsAppPermissions => 'أذونات التطبيق';

  @override
  String get settingsAppPermissionsSubtitle => 'تعرّف على سبب طلب كل إذن';

  @override
  String get settingsPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get settingsPrivacyPolicySubtitle => 'كيف نتعامل مع بياناتك';

  @override
  String get settingsCreditsLicenses => 'المصادر والتراخيص';

  @override
  String get settingsCreditsLicensesSubtitle =>
      'مصادر القرآن الكريم وجهات الإسناد';

  @override
  String get settingsOpenSourceLicenses => 'تراخيص المصادر المفتوحة';

  @override
  String get settingsOpenSourceLicensesSubtitle =>
      'تراخيص الحزم البرمجية الخارجية';

  @override
  String get settingsLegalese => '© ٢٠٢٦ مُشغِّل سكون. جميع الحقوق محفوظة.';

  @override
  String get settingsAboutBody =>
      'مُشغِّل سكون - تركيز وبساطة\nمن تطوير مؤسسة سكون.\n\nشكراً لاختيارك السكينة والبساطة.';

  @override
  String get settingsRateSukoon => 'قيّم سكون';

  @override
  String get settingsRateSukoonSubtitle =>
      'تقييمك يساعد غيرك من المسلمين على الوصول إلينا';

  @override
  String get settingsSupportSukoon => 'ادعم سكون';

  @override
  String get settingsSupportSukoonSubtitle =>
      'جميع المزايا مجانية — تبرّع كصدقة جارية';

  @override
  String get settingsChooseAppTitle => 'اختر تطبيقاً';

  @override
  String get settingsChooseAppDoubleTapSubtitle =>
      'حدد التطبيق الذي يُفتح عند النقر المزدوج';

  @override
  String get settingsChooseAppSwipeSubtitle =>
      'حدد التطبيق الذي يُفتح عند السحب';

  @override
  String get themeSectionBrand => 'الهوية';

  @override
  String get themeSectionNeutral => 'محايدة';

  @override
  String get themeSectionWarm => 'دافئة';

  @override
  String get themeSectionCool => 'هادئة وباردة';

  @override
  String get themeSectionNature => 'ألوان الطبيعة';

  @override
  String themeColorsCount(int count) {
    return '$count لوناً مميزاً';
  }

  @override
  String get themeNameSukoon => 'سكون';

  @override
  String get themeNameWhite => 'أبيض';

  @override
  String get themeNameBlue => 'أزرق';

  @override
  String get themeNamePurple => 'بنفسجي';

  @override
  String get themeNameGreen => 'أخضر';

  @override
  String get themeNameOrange => 'برتقالي';

  @override
  String get themeNamePink => 'وردي';

  @override
  String get themeNameCyan => 'سماوي داكن';

  @override
  String get themeNameAmber => 'كهرماني';

  @override
  String get themeNameRose => 'زهري';

  @override
  String get themeNameLavender => 'خزامي';

  @override
  String get themeNameTeal => 'تركوازي';

  @override
  String get themeNameCoral => 'مرجاني';

  @override
  String get themeNameSkyBlue => 'أزرق سماوي';

  @override
  String get themeNameEmerald => 'زمردي';

  @override
  String get themeNameCrimson => 'قرمزي';

  @override
  String get themeNameMint => 'نعناعي';

  @override
  String get themeNameIndigo => 'نيلي';

  @override
  String get themeNamePeach => 'خوخي';

  @override
  String get themeNameSlate => 'رمادي صخري';

  @override
  String get themeNameGold => 'ذهبي';

  @override
  String get themeNameLilac => 'ليلكي';

  @override
  String get themeNameAqua => 'مائي';

  @override
  String get themeNameWarmRed => 'أحمر دافئ';

  @override
  String get themeNameSage => 'مريمية';

  @override
  String get wallpaperHeader => 'الخلفيات';

  @override
  String get wallpaperSectionDarkMinimal => 'داكنة وبسيطة';

  @override
  String get wallpaperSectionColorGradients => 'تدرجات لونية';

  @override
  String get wallpaperSectionIslamicPro => 'إسلامية · برو';

  @override
  String get wallpaperSectionCustom => 'مخصّصة';

  @override
  String wallpaperPickFailed(String error) {
    return 'تعذّر اختيار الصورة: $error';
  }

  @override
  String get wallpaperNameBlack => 'أسود خالص';

  @override
  String get wallpaperNameDarkGradient => 'تدرج داكن';

  @override
  String get wallpaperNameDesertGradient => 'تدرج صحراوي';

  @override
  String get wallpaperNameBlueGradient => 'تدرج أزرق';

  @override
  String get wallpaperNamePurpleGradient => 'تدرج بنفسجي';

  @override
  String get wallpaperNameRedGradient => 'تدرج أحمر';

  @override
  String get wallpaperNameGreenGradient => 'تدرج أخضر';

  @override
  String get wallpaperNameCustomImage => 'صورة مخصّصة';

  @override
  String get wallpaperNameIslamicNamazMat => 'سجادة صلاة';

  @override
  String get wallpaperNameIslamicInshallah => 'إن شاء الله';

  @override
  String get wallpaperNameIslamicFlag => 'الراية الإسلامية';

  @override
  String get wallpaperNameIslamicQuranDark => 'مصحف داكن';

  @override
  String get wallpaperNameYearDots => 'نقاط السنة';

  @override
  String get wallpaperNameLeafGreenGradient => 'خضرة الأوراق';

  @override
  String get wallpaperNameBeigeGradient => 'رمال دافئة';

  @override
  String get wallpaperNameRoseGoldGradient => 'ذهب وردي';

  @override
  String get wallpaperNameLavenderGradient => 'ضباب الخزامى';

  @override
  String get wallpaperNameOceanTealGradient => 'نسيم المحيط';

  @override
  String get wallpaperNameSunsetPeachGradient => 'شفق الغروب';

  @override
  String get wallpaperNameMintGradient => 'نعناع هادئ';

  @override
  String get wallpaperNameDustyRoseGradient => 'ورد هادئ';

  @override
  String get wallpaperDescBlack => 'خلفية سوداء خالصة';

  @override
  String get wallpaperDescDarkGradient => 'تدرج داكن متحرك';

  @override
  String get wallpaperDescDesertGradient => '🌙 تدرج صحراوي هادئ';

  @override
  String get wallpaperDescBlueGradient => 'تدرج أزرق متحرك';

  @override
  String get wallpaperDescPurpleGradient => 'تدرج بنفسجي متحرك';

  @override
  String get wallpaperDescRedGradient => 'تدرج أحمر متحرك';

  @override
  String get wallpaperDescGreenGradient => 'تدرج أخضر متحرك';

  @override
  String get wallpaperDescCustomImage => 'اختر صورة من المعرض';

  @override
  String get wallpaperDescIslamicNamazMat => '🕌 مميزة · سجادة صلاة';

  @override
  String get wallpaperDescIslamicInshallah => '🤲 مميزة · إن شاء الله';

  @override
  String get wallpaperDescIslamicFlag => '☪ مميزة · الراية الإسلامية';

  @override
  String get wallpaperDescIslamicQuranDark => '📖 مميزة · المصحف الداكن';

  @override
  String get wallpaperDescYearDots => 'شبكة ٣٦٥ نقطة لتقدّم السنة';

  @override
  String get wallpaperDescLeafGreenGradient => '🌿 أخضر أوراق نضر';

  @override
  String get wallpaperDescBeigeGradient => '🏜️ رمال بيج دافئة';

  @override
  String get wallpaperDescRoseGoldGradient => '✨ لمعان الذهب الوردي';

  @override
  String get wallpaperDescLavenderGradient => '💜 ضباب الخزامى الناعم';

  @override
  String get wallpaperDescOceanTealGradient => '🌊 نسيم البحر الفيروزي';

  @override
  String get wallpaperDescSunsetPeachGradient => '🌅 توهّج شفق الغروب';

  @override
  String get wallpaperDescMintGradient => '🍃 نعناع منعش هادئ';

  @override
  String get wallpaperDescDustyRoseGradient => '🌸 وردي هادئ ناعم';

  @override
  String get fontStyleChooseTypography => 'اختر أسلوب الخطوط';

  @override
  String get fontSystemDefaultName => 'خط النظام الافتراضي';

  @override
  String get fontCategorySansSerif => 'خطوط حديثة (Sans-Serif)';

  @override
  String get fontCategorySerif => 'خطوط كلاسيكية (Serif)';

  @override
  String get fontCategoryDisplay => 'تناسق العناوين';

  @override
  String get fontPreviewHeading => 'معاينة عنوان الواجهة';

  @override
  String get fontPreviewBody =>
      'أبجد هوز حطي كلمن — نص تجريبي لعرض وضوح القراءة وتناسق الحروف';

  @override
  String get fontSystemLabel => 'النظام';

  @override
  String get fontSizeSmall => 'صغير';

  @override
  String get fontSizeNormal => 'عادي (الافتراضي)';

  @override
  String get fontSizeMedium => 'متوسط';

  @override
  String get fontSizeLarge => 'كبير';

  @override
  String get clockStyleHeader => 'نمط الساعة';

  @override
  String get badgePro => 'برو';

  @override
  String get clockStyleDigitalName => 'رقمية';

  @override
  String get clockStyleAnalogName => 'عقارب';

  @override
  String get clockStyleMinimalistName => 'بسيطة';

  @override
  String get clockStyleBoldName => 'عريضة';

  @override
  String get clockStyleCompactName => 'مضغوطة';

  @override
  String get clockStyleModernName => 'عصرية';

  @override
  String get clockStyleRetroName => 'كلاسيكية';

  @override
  String get clockStyleElegantName => 'أنيقة';

  @override
  String get clockStyleBinaryName => 'ثنائية';

  @override
  String get clockStyleProgressName => 'تقدّمية';

  @override
  String get clockStyleVerticalName => 'عمودية';

  @override
  String get clockStyleWordName => 'نصية';

  @override
  String get clockStyleDotMatrixName => 'نقطية';

  @override
  String get clockStyleZenName => 'سكون';

  @override
  String get clockStyleTypewriterName => 'آلة كاتبة';

  @override
  String get clockStyleArcName => 'قوسية';

  @override
  String get clockStyleDigitalDesc => 'ساعة رقمية كلاسيكية';

  @override
  String get clockStyleAnalogDesc => 'ساعة تقليدية بالعقارب';

  @override
  String get clockStyleMinimalistDesc => 'بسيطة وصافية المظهر';

  @override
  String get clockStyleBoldDesc => 'أرقام كبيرة وبارزة';

  @override
  String get clockStyleCompactDesc => 'تصميم موفّر للمساحة';

  @override
  String get clockStyleModernDesc => 'طابع عصري أنيق';

  @override
  String get clockStyleRetroDesc => 'ساعة تقليب بطابع قديم';

  @override
  String get clockStyleElegantDesc => 'مظهر راقٍ ومتقن';

  @override
  String get clockStyleBinaryDesc => 'الوضع التقني - التوقيت الثنائي';

  @override
  String get clockStyleProgressDesc => 'قوس دائري يمتلئ مع مرور الوقت';

  @override
  String get clockStyleVerticalDesc => 'أرقام متراصّة عمودياً بأسلوب تحريري';

  @override
  String get clockStyleWordDesc => 'عرض الوقت بالكلمات';

  @override
  String get clockStyleDotMatrixDesc => 'شاشة نقاط ضوئية LED';

  @override
  String get clockStyleZenDesc => 'حضور هادئ يتنفس ببساطة';

  @override
  String get clockStyleTypewriterDesc => 'مظهر الطباعة أحادية المسافة';

  @override
  String get clockStyleArcDesc => 'الوقت منحنٍ على امتداد قوس';

  @override
  String get timeFormat12Hour => '١٢ ساعة (ص/م)';

  @override
  String get timeFormat24Hour => '٢٤ ساعة';

  @override
  String get timeFormat12HourDesc => 'التوقيت القياسي (11:59 م)';

  @override
  String get timeFormat24HourDesc => 'التوقيت العسكري (23:59)';

  @override
  String get swipeActionNotificationsLabel => 'لوحة الإشعارات';

  @override
  String get swipeActionNotificationsDesc => 'سحب شريط إشعارات النظام للأسفل';

  @override
  String get swipeActionQuickAccessLabel => 'الوصول السريع';

  @override
  String get swipeActionQuickAccessDesc => 'بحث وشبكة تطبيقات سريعة';

  @override
  String get swipeActionOpenAppLabel => 'فتح تطبيق';

  @override
  String get swipeActionOpenAppDesc => 'تشغيل تطبيق محدد مباشرة';

  @override
  String get swipeActionNoneLabel => 'بدون إجراء';

  @override
  String get swipeActionNoneDesc => 'تعطيل هذا الإيماء';

  @override
  String swipeChooseActionSubtitle(String direction) {
    return 'اختر الإجراء عند $direction على الشاشة الرئيسية';
  }

  @override
  String get doubleTapLockScreenLabel => 'قفل الشاشة';

  @override
  String get doubleTapLockScreenDesc => 'إطفاء الشاشة فوراً';

  @override
  String get doubleTapFlashlightLabel => 'المصباح';

  @override
  String get doubleTapFlashlightDesc => 'تشغيل أو إطفاء مصباح الكاميرا';

  @override
  String get doubleTapOpenCameraLabel => 'فتح الكاميرا';

  @override
  String get doubleTapOpenCameraDesc => 'تشغيل سريع للكاميرا';

  @override
  String get doubleTapOpenAppLabel => 'فتح تطبيق';

  @override
  String get doubleTapOpenAppDesc => 'تشغيل تطبيق محدد';

  @override
  String get doubleTapNotificationsLabel => 'الإشعارات';

  @override
  String get doubleTapNotificationsDesc => 'سحب لوحة الإشعارات للأسفل';

  @override
  String get doubleTapQuickAccessLabel => 'الوصول السريع';

  @override
  String get doubleTapQuickAccessDesc => 'بحث وشبكة تطبيقات سريعة';

  @override
  String get doubleTapNoneLabel => 'بدون إجراء';

  @override
  String get doubleTapNoneDesc => 'تعطيل النقر المزدوج';

  @override
  String get favoritesSelectTitle => 'اختر المفضّلة';

  @override
  String favoritesSelectedCount(int count) {
    return 'تم اختيار $count / ٧';
  }

  @override
  String get favoritesMaxReached =>
      'اكتملت خانات المفضّلة السبع — أزل عنصرًا أولًا';

  @override
  String get foldersEnableTitle => 'تفعيل تصنيف المجلدات';

  @override
  String get foldersEnableDesc =>
      'جمّع تطبيقاتك في فئات ذكية أعلى قائمة التطبيقات.';

  @override
  String get foldersAutoCategorizeNote =>
      'تُصنَّف التطبيقات تلقائياً، ويمكنك إنشاء مجلدات مخصّصة ونقل التطبيقات إليها يدوياً.';

  @override
  String get foldersYourFoldersHeader => 'مجلداتك';

  @override
  String get foldersNewButton => 'جديد';

  @override
  String get foldersDefaultCategory => 'فئة افتراضية';

  @override
  String get foldersNewFolderTitle => 'مجلد جديد';

  @override
  String get foldersNameHint => 'اسم المجلد…';

  @override
  String foldersCurrentlyIn(String folder) {
    return 'موجود حالياً في: $folder';
  }

  @override
  String get folderIslamic => 'إسلامية';

  @override
  String get folderSocial => 'التواصل';

  @override
  String get folderMedia => 'الوسائط';

  @override
  String get folderAi => 'الذكاء الاصطناعي';

  @override
  String get folderProductivity => 'الإنتاجية';

  @override
  String get folderFinance => 'المالية';

  @override
  String get folderShopping => 'التسوق';

  @override
  String get folderHealth => 'الصحة';

  @override
  String get folderGaming => 'الألعاب';

  @override
  String get folderTools => 'الأدوات';

  @override
  String get launcherDefaultTitle => 'تعيين كمُشغِّل افتراضي';

  @override
  String get launcherDefaultBody =>
      'يعمل مُشغِّل سكون بأفضل صورة عندما يكون تطبيق الشاشة الرئيسية الافتراضي. عيّنه الآن لتجربة متكاملة.';

  @override
  String get islamicGreetingFajr => 'الفجر — ساعة القانتين';

  @override
  String get islamicGreetingMorning => 'ابدأ يومك باسم الله وذكره';

  @override
  String get islamicGreetingDhuhr => 'الظهر — وقفة صلاة وطمأنينة';

  @override
  String get islamicGreetingAfternoon =>
      'بعد الظهيرة — أبقِ قلبك موصولاً بالله';

  @override
  String get islamicGreetingAsr => 'العصر — الصلاة الوسطى';

  @override
  String get islamicGreetingMaghrib => 'المغرب — غروب وشكر وحمد';

  @override
  String get islamicGreetingIsha => 'العشاء — اختم يومك بالصلاة';

  @override
  String get islamicGreetingNight => 'الليل — ساعة الدعاء الصادق والمناجاة';

  @override
  String get islamicHubLibraryThemeTooltip => 'مظهر المكتبة';

  @override
  String get islamicHubSectionLibrary => 'المكتبة الإسلامية';

  @override
  String get islamicHubQuranTitle => 'القرآن الكريم';

  @override
  String get islamicHubQuranSubtitle => 'تلاوة · استماع · تدبّر · تفسير';

  @override
  String get islamicHubDuaTitle => 'الأدعية';

  @override
  String get islamicHubDuaSubtitle => 'والأذكار';

  @override
  String get islamicHubDuaScreenTitle => 'الأدعية والأذكار';

  @override
  String get islamicHubHadithTitle => 'الحديث الشريف';

  @override
  String get islamicHubHadithSubtitle => 'الدواوين والسنن';

  @override
  String get islamicHubSeerahTitle => 'السيرة النبوية';

  @override
  String get islamicHubSeerahSubtitle => 'الرحيق المختوم';

  @override
  String get islamicThemeModalTitle => 'مظهر المكتبة الإسلامية';

  @override
  String get islamicThemeModalSubtitle =>
      'خصّص الألوان ووضع القراءة للمكتبة الإسلامية';

  @override
  String get themeModeLight => 'نهاري';

  @override
  String get themeModeDark => 'ليلي';

  @override
  String get wisdomHeader => 'حكمة اليوم';

  @override
  String get wisdomReload => 'إعادة تحميل حكمة اليوم';

  @override
  String get wisdomRelatedAyah => 'آية ذات صلة';

  @override
  String get wisdomLesson => 'الدرس والعبرة';

  @override
  String get wisdomContext => 'السياق';

  @override
  String get wisdomDeedReward => 'العمل والأجر';

  @override
  String get wisdomAbout => 'نبذة';

  @override
  String get wisdomAllahKnowsBest => 'والله تعالى أعلم';

  @override
  String get homeClockNotFound =>
      'تعذّر العثور على تطبيق الساعة. اضغط مطوّلاً لتغيير النمط.';

  @override
  String get homeLockScreenTitle => 'تفعيل قفل الشاشة';

  @override
  String get homeLockScreenBody =>
      'لقفل الشاشة بالنقر المزدوج، يحتاج سكون إلى إذن مسؤول الجهاز.\n\nانقر على \"تفعيل\" ثم اختر سكون من القائمة.';

  @override
  String homeCannotOpenApp(String error) {
    return 'تعذّر فتح التطبيق: $error';
  }

  @override
  String get homeChoosePhoneApp => 'اختر تطبيق الهاتف';

  @override
  String get homeChooseCameraApp => 'اختر تطبيق الكاميرا';

  @override
  String get homeTapToInstallUpdate => 'انقر لتثبيت التحديث';

  @override
  String get homeUpdateAvailable => 'يتوفر تحديث جديد';

  @override
  String get homeAddFavoriteApps => 'أضف تطبيقات أو مجلدات إلى المفضّلة';

  @override
  String get appListRenameTitle => 'إعادة تسمية التطبيق';

  @override
  String appListOriginalName(String name) {
    return 'الاسم الأصلي: $name';
  }

  @override
  String appListOriginalShort(String name) {
    return 'الأصلي: $name';
  }

  @override
  String get appListEnterNewName => 'أدخل الاسم الجديد';

  @override
  String get appListRenameApp => 'إعادة تسمية التطبيق';

  @override
  String get appListRemoveFromFavorites => 'إزالة من المفضّلة';

  @override
  String get appListAddToFavorites => 'إضافة إلى المفضّلة';

  @override
  String get appListMax7Apps => 'الحد الأقصى ٧ تطبيقات';

  @override
  String get appListMax7Reached => 'تم بلوغ الحد الأقصى (٧ تطبيقات مفضّلة)';

  @override
  String get appListHideApp => 'إخفاء التطبيق';

  @override
  String get appListHideAppSubtitle => 'إزالة من قائمة التطبيقات';

  @override
  String appListHiddenToast(String name) {
    return 'تم إخفاء $name — يمكنك إظهاره من الإعدادات';
  }

  @override
  String get appListMoveToFolder => 'نقل إلى مجلد';

  @override
  String get appListUncategorized => 'غير مصنّف';

  @override
  String get appListUninstallApp => 'إلغاء تثبيت التطبيق';

  @override
  String get appListFooterCommunity => 'المجتمع';

  @override
  String get appListFooterDonate => 'ادعم سكون';

  @override
  String get appListFooterRate => 'تقييم التطبيق';

  @override
  String get appListLoadingApps => 'جارٍ تحميل التطبيقات…';

  @override
  String get appListNoAppsFound => 'لم يُعثر على تطبيقات';

  @override
  String get appListRecentlyInstalled => 'مُثبَّت حديثاً';

  @override
  String get appListRenameFolder => 'إعادة تسمية المجلد';

  @override
  String get appListDeleteFolder => 'حذف المجلد';

  @override
  String get appListDeleteFolderSubtitle =>
      'تعود التطبيقات إلى التصنيف التلقائي';

  @override
  String get appListRenameFolderTitle => 'إعادة تسمية المجلد';

  @override
  String get appListFolderNameHint => 'اسم المجلد';

  @override
  String appListMoveAppTo(String name) {
    return 'نقل \"$name\" إلى…';
  }

  @override
  String get appListAutoNoOverride => 'تلقائي (دون تخصيص)';

  @override
  String get appListNewFolderExampleHint => 'مثلاً: العمل، الدراسة، القراءة…';

  @override
  String get searchOnTitle => 'ابحث عبر';

  @override
  String get searchOnWeb => 'الويب';

  @override
  String get searchOnContacts => 'جهات الاتصال';

  @override
  String get searchOnMap => 'الخرائط';

  @override
  String get searchOnCall => 'اتصال';

  @override
  String get quickSearchNoRecentApps => 'لا توجد تطبيقات أخيرة';

  @override
  String get quickSearchTheWeb => 'ابحث في الويب';

  @override
  String get quickSearchPlayStore => 'ابحث في متجر Play';

  @override
  String get quickSearchAsk => 'اسأل';

  @override
  String get clockBinaryHeader => 'الساعة الثنائية';

  @override
  String get warmupBrand => 'سكون';

  @override
  String get warmupMsg1 => 'جارٍ تخصيص تجربتك…';

  @override
  String get warmupMsg2 => 'جارٍ تحميل تطبيقاتك…';

  @override
  String get warmupMsg3 => 'جارٍ إعداد أوقات الصلاة…';

  @override
  String get warmupMsg4 => 'جارٍ تجهيز مساحتك الهادئة…';

  @override
  String get warmupMsg5 => 'اقتربنا من الانتهاء…';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingGetStarted => 'ابدأ الآن';

  @override
  String get onboardingAssalamuAlaikum => 'السلام عليكم';

  @override
  String get onboardingWelcomeSubtitle => 'أهلاً بك في سكون';

  @override
  String get onboardingWelcomeTagline =>
      'ينبغي لهاتفك أن يعين قلبك\nلا أن يسرق وقتك.';

  @override
  String get onboardingTrustPrivate => 'خصوصية تامة';

  @override
  String get onboardingTrustAdFree => 'بلا إعلانات';

  @override
  String get onboardingTrustFree => 'مجاني بالكامل';

  @override
  String get onboardingProblemBadge => 'المتوسط: ٩٦ فتحاً للهاتف يومياً';

  @override
  String get onboardingProblemHeadline =>
      'ماذا لو كانت شاشتك الرئيسية\nتقرّبك إلى الله\nبدلاً من أن تلهيك عنه؟';

  @override
  String get onboardingProblemBody =>
      'يستبدل سكون الضجيج بالسكينة.\nمصمم حول الصلاة والغاية وحضور القلب.';

  @override
  String get onboardingContrastBefore1 => 'إشعارات لا تتوقف';

  @override
  String get onboardingContrastAfter1 => 'صفاء وتصفية ذكية';

  @override
  String get onboardingContrastBefore2 => 'فوضى التطبيقات';

  @override
  String get onboardingContrastAfter2 => 'بحث سريع ومباشر';

  @override
  String get onboardingContrastBefore3 => 'تصفح بلا هدف';

  @override
  String get onboardingContrastAfter3 => 'استخدام واعٍ';

  @override
  String get onboardingFeaturesOverline => 'صُمِّم ليعينك على دينك';

  @override
  String get onboardingFeaturesHeadline => 'كل ما تحتاج إليه.\nدون أي مشتتات.';

  @override
  String get onboardingFeaturePrayerTitle => 'الصلاة ورمضان';

  @override
  String get onboardingFeaturePrayerDesc =>
      'منبّهات الأذان عبر GPS للصلوات الخمس، عدّاد السحور والإفطار، والتقويم الهجري.';

  @override
  String get onboardingFeatureLibraryTitle => 'القرآن والحديث والذكر';

  @override
  String get onboardingFeatureLibraryDesc =>
      'المصحف كاملاً مع التفسير، ٩ دواوين حديثية، ومسبحة أذكار مع تتبع الاستمرارية.';

  @override
  String get onboardingFeatureWellnessTitle => 'الرفاهية الرقمية';

  @override
  String get onboardingFeatureWellnessDesc =>
      'وضع الكهف، مؤقت بومودورو، حدود استخدام التطبيقات، وتتبّع الوقت.';

  @override
  String get onboardingFeatureCustomTitle => 'تخصيص كامل';

  @override
  String get onboardingFeatureCustomDesc =>
      'أنماط متعددة للساعة، خلفيات إسلامية، سمات لونية، سجل الصدقات والمزيد.';

  @override
  String get onboardingPrayerHeadline => 'لا تفوّت صلاةً بعد اليوم';

  @override
  String get onboardingPrayerBody =>
      'يحسب سكون مواقيت الصلاة بدقة\nلمدينتك الحالية تلقائياً.';

  @override
  String get onboardingPrayerItem1Title => 'منبّهات الأذان';

  @override
  String get onboardingPrayerItem1Sub =>
      'تشغيل وإيقاف مستقل لكل صلاة من الصلوات الخمس';

  @override
  String get onboardingPrayerItem2Title => 'وضع رمضان';

  @override
  String get onboardingPrayerItem2Sub =>
      'عدّاد للسحور والإفطار على شاشتك الرئيسية';

  @override
  String get onboardingPrayerItem3Title => 'التقويم الهجري';

  @override
  String get onboardingPrayerItem3Sub =>
      'التاريخ الهجري حاضر دائماً مع إبراز المناسبات';

  @override
  String get onboardingPrayerItem4Title => 'سجل الصلوات';

  @override
  String get onboardingPrayerItem4Sub =>
      'تابع التزامك عبر تقارير أسبوعية دقيقة';

  @override
  String get onboardingFocusHeadline => 'ركّز على ما يهم حقاً';

  @override
  String get onboardingFocusBody =>
      'يمنحك سكون الأدوات العملية لتقليل المشتتات\nوحماية وقتك الثمين.';

  @override
  String get onboardingFocusItem1Title => 'مؤقت التركيز (بومودورو)';

  @override
  String get onboardingFocusItem1Sub => 'جلسات عمل مركّز مع استراحات مدمجة';

  @override
  String get onboardingFocusItem2Title => 'حاجب التطبيقات';

  @override
  String get onboardingFocusItem2Sub =>
      'احجب تطبيقات التواصل أثناء وقت الصلاة أو المذاكرة';

  @override
  String get onboardingFocusItem3Title => 'مؤقت استخدام التطبيقات';

  @override
  String get onboardingFocusItem3Sub => 'اعرف بالضبط أين تذهب ساعات يومك';

  @override
  String get onboardingFocusItem4Title => 'وضع الكهف';

  @override
  String get onboardingFocusItem4Sub =>
      'لمسة واحدة لإسكات المشتتات وحضور القلب';

  @override
  String get onboardingPersonaliseHeadline => 'صمّمه على ذوقك';

  @override
  String get onboardingPersonaliseBody =>
      'مُشغِّل يتكيّف مع ذوقك واحتياجك\nبهدوء وبساطة.';

  @override
  String get onboardingPersonaliseItem1Title => 'أنماط ساعة متنوّعة';

  @override
  String get onboardingPersonaliseItem1Sub =>
      'من الأرقام البسيطة إلى الخطوط الأنيقة';

  @override
  String get onboardingPersonaliseItem2Title => 'المظهر الفاتح والداكن';

  @override
  String get onboardingPersonaliseItem2Sub => 'اختر المظهر المناسب لك';

  @override
  String get onboardingPersonaliseItem3Title => 'سجل الصدقات';

  @override
  String get onboardingPersonaliseItem3Sub =>
      'تابع صدقاتك وحدد أهدافاً يومية للعطاء';

  @override
  String get onboardingPersonaliseItem4Title => 'التطبيقات المفضّلة';

  @override
  String get onboardingPersonaliseItem4Sub =>
      'ثبّت حتى ٧ تطبيقات على الشاشة الرئيسية للوصول السريع';

  @override
  String get onboardingActivateHeadline => 'خطوة أخيرة';

  @override
  String get onboardingActivateBody =>
      'عيّن سكون كمُشغِّل الشاشة الرئيسية الافتراضي\nليكون واجهتك اليومية الهادئة.';

  @override
  String get onboardingActivateStep1 => 'انقر على \"تعيين كمُشغِّل افتراضي\"';

  @override
  String get onboardingActivateStep2 => 'اختر سكون من القائمة';

  @override
  String get onboardingActivateStep3 => 'اختر \"دوماً\"';

  @override
  String get onboardingActivateButton => 'تعيين كمُشغِّل افتراضي';

  @override
  String get onboardingActivateFootnote =>
      'يمكنك تغيير هذا الخيار في أي وقت من إعدادات النظام.';

  @override
  String get onboardingIntroTitle => 'مساحة أهدأ ليومك';

  @override
  String get onboardingIntroBody =>
      'الصلاة والتأمل والاستخدام الواعي للتطبيقات، في مكان واحد أكثر سكينة.';

  @override
  String get onboardingFocusQuestion => 'ما المدة المناسبة لجلسة تركيز واحدة؟';

  @override
  String get onboardingFocusHint =>
      'ستصبح هذه المدة الافتراضية لمؤقّت بومودورو، ويمكنك تغييرها لاحقًا.';

  @override
  String get onboardingHomeTitle => 'اجعل سكون شاشتك الرئيسية';

  @override
  String get onboardingHomeBody =>
      'اجمع أوقات الصلاة وتطبيقاتك المفضلة وأدوات الهدوء في مكان واحد. تعيين سكون كتطبيق الشاشة الرئيسية اختياري.';

  @override
  String get onboardingHomeAction => 'اختيار سكون للشاشة الرئيسية';

  @override
  String get onboardingLanguageTitle => 'ما اللغة الأنسب لك؟';

  @override
  String get onboardingLanguageBody =>
      'اختر لغة سكون. يمكنك تغييرها لاحقًا من الإعدادات.';

  @override
  String get permissionsSubtitle => 'شفافية كاملة · التحكم بيدك';

  @override
  String get permissionsEssentialHeader => 'أذونات أساسية';

  @override
  String get permissionsOptionalHeader => 'أذونات اختيارية';

  @override
  String get permissionsOptionalBadge => 'تعزّز المزايا';

  @override
  String get permissionsAllGrantedTitle => 'تم منح جميع الأذونات الأساسية';

  @override
  String permissionsMissingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ينقص $count إذن أساسي',
      many: 'ينقص $count إذناً أساسياً',
      few: 'تنقص $count أذونات أساسية',
      two: 'ينقص إذنان أساسيان',
      one: 'ينقص إذن أساسي واحد',
      zero: 'لا توجد أذونات ناقصة',
    );
    return '$_temp0';
  }

  @override
  String get permissionsAllGrantedSub => 'يعمل سكون بكامل كفاءته.';

  @override
  String get permissionsMissingSub =>
      'قد لا تعمل بعض المزايا مثل منبّهات الصلاة.';

  @override
  String get permissionsStatusTapToCheck => 'انقر للتحقق';

  @override
  String get permissionsStatusOn => 'مُفعَّل';

  @override
  String get permissionsStatusBlocked => 'محظور';

  @override
  String get permissionsStatusOff => 'معطّل';

  @override
  String get permissionsBadgeEssential => '🔴 أساسي';

  @override
  String get permissionsBadgeOptional => '🟡 اختياري';

  @override
  String get permissionsTurnOffSettings => 'إيقاف (يفتح إعدادات النظام)';

  @override
  String get permissionsTurnOnSettings => 'تفعيل (يفتح إعدادات النظام)';

  @override
  String get permissionsTurnOn => 'تفعيل';

  @override
  String get permissionsBatteryNoteTitle => 'حول البطارية والعمل في الخلفية';

  @override
  String get permissionsBatteryNoteBody =>
      'لا يقوم سكون بمزامنة مستمرة في الخلفية، ولا يتتبّع موقعك بشكل دائم، ولا يرفع أي بيانات. تستيقظ خدمة الخلفية فقط عند مواعيد التنبيه المجدولة.\n\nأذونات النظام الأساسية (الاهتزاز، الإنترنت، بدء التشغيل) تُمنح تلقائياً من أندرويد دون أي أثر يُذكر.';

  @override
  String get permLocationName => 'الموقع الجغرافي';

  @override
  String get permLocationSub => 'GPS · أوقات الصلاة';

  @override
  String get permLocationPurpose =>
      'يحدّد مدينتك تلقائياً لحساب مواقيت الفجر والظهر والعصر والمغرب والعشاء بدقة. بدونه يلزمك إدخال مدينتك يدوياً.';

  @override
  String get permLocationFeature => '🕌 أوقات الصلاة';

  @override
  String get permNotificationName => 'الإشعارات';

  @override
  String get permNotificationSub => 'التنبيهات · تذكيرات الصلاة';

  @override
  String get permNotificationPurpose =>
      'يُرسل تنبيهات الأذان عند دخول وقت الصلاة، وتنبيهات حاجب التطبيقات، وإشعارات وضع الكهف. تعطيله يكتم جميع إشعارات سكون.';

  @override
  String get permNotificationFeature => '🔔 منبّهات الصلاة والتنبيهات';

  @override
  String get permExactAlarmName => 'المنبّهات الدقيقة';

  @override
  String get permExactAlarmSub => 'جدولة دقيقة بالثانية';

  @override
  String get permExactAlarmPurpose =>
      'يُطلق منبّهات الصلاة في اللحظة الدقيقة للأذان حتى في وضع توفير الطاقة. بدونه قد تتأخر المنبّهات عدة دقائق.';

  @override
  String get permExactAlarmFeature => '⏰ منبّهات الصلاة';

  @override
  String get permOverlayName => 'الظهور فوق التطبيقات الأخرى';

  @override
  String get permOverlaySub => 'واجهة الحظر · وضع الكهف وحاجب التطبيقات';

  @override
  String get permOverlayPurpose =>
      'يعرض شاشة قفل وضع الكهف ورسالة التركيز فوق التطبيقات الأخرى. لا يظهر إلا عند تفعيل وضع الكهف يدوياً أو تحقق قاعدة حظر.';

  @override
  String get permOverlayFeature => '🔒 وضع الكهف / حاجب التطبيقات';

  @override
  String get permOverlayConcern =>
      '⚡ لا أثر على البطارية — يعمل فقط أثناء تفعيل وضع الكهف.';

  @override
  String get permUsageName => 'الوصول إلى بيانات الاستخدام';

  @override
  String get permUsageSub => 'مؤقت التطبيقات · إحصاءات الاستخدام';

  @override
  String get permUsagePurpose =>
      'يقرأ مدة استخدامك لكل تطبيق لعرض إحصاءات الوقت اليومية وتطبيق حدود الاستخدام. تبقى بياناتك على جهازك ولا تُرفع مطلقاً.';

  @override
  String get permUsageFeature => '📊 إحصاءات مؤقت التطبيقات';

  @override
  String get permUsageConcern =>
      '⚡ استهلاك ضئيل للغاية للبطارية — يقرأ عدّادات يتتبعها نظام أندرويد بالفعل.';

  @override
  String get permDndName => 'عدم الإزعاج';

  @override
  String get permDndSub => 'كتم الإشعارات أثناء وضع الكهف';

  @override
  String get permDndPurpose =>
      'يكتم جميع الأصوات والإشعارات أثناء نشاط جلسة التركيز في وضع الكهف، ولا تأثير له خارجها.';

  @override
  String get permDndFeature => '🔕 عدم الإزعاج لوضع الكهف';

  @override
  String get permBatteryName => 'تجاهل تحسين البطارية';

  @override
  String get permBatterySub => 'موثوقية خدمة الخلفية';

  @override
  String get permBatteryPurpose =>
      'يمنع نظام أندرويد من إيقاف خدمة سكون في الخلفية كي تبقى منبّهات الصلاة ومؤقت التطبيقات موثوقة طوال اليوم، خصوصاً على أجهزة سامسونج وشاومي.';

  @override
  String get permBatteryFeature => '🔋 منبّهات موثوقة';

  @override
  String get permBatteryConcern =>
      '💡 لا يجري سكون مزامنة أو تتبّعاً مستمراً في الخلفية؛ تستيقظ الخدمة فقط عند أوقات التنبيه المجدولة.';

  @override
  String get permAudioName => 'ملفات الصوت';

  @override
  String get permAudioSub => 'نغمة أذان مخصّصة';

  @override
  String get permAudioPurpose =>
      'يتيح لك اختيار ملف صوتي من جهازك ليكون صوت الأذان، ولا يتم الوصول إليه إلا عند النقر على \"اختيار صوت\" في إعدادات الصلاة.';

  @override
  String get permAudioFeature => '🔊 صوت أذان مخصّص';

  @override
  String get commonGoBack => 'رجوع';

  @override
  String get commonAllDays => 'كل يوم';

  @override
  String get commonWeekdays => 'أيام العمل';

  @override
  String get commonWeekends => 'عطلة نهاية الأسبوع';

  @override
  String commonHoursShort(int count) {
    return '$count س';
  }

  @override
  String commonHoursMinutesSpace(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String commonMinutesWord(int count) {
    return '$count د';
  }

  @override
  String commonMinutesSpaced(int count) {
    return '$count د';
  }

  @override
  String commonHoursMinutesCompact(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get weekdayMonShort => 'الإثنين';

  @override
  String get weekdayTueShort => 'الثلاثاء';

  @override
  String get weekdayWedShort => 'الأربعاء';

  @override
  String get weekdayThuShort => 'الخميس';

  @override
  String get weekdayFriShort => 'الجمعة';

  @override
  String get weekdaySatShort => 'السبت';

  @override
  String get weekdaySunShort => 'الأحد';

  @override
  String get weekdayMonNarrow => 'إث';

  @override
  String get weekdayTueNarrow => 'ثل';

  @override
  String get weekdayWedNarrow => 'أر';

  @override
  String get weekdayThuNarrow => 'خم';

  @override
  String get weekdayFriNarrow => 'جم';

  @override
  String get weekdaySatNarrow => 'سب';

  @override
  String get weekdaySunNarrow => 'أح';

  @override
  String get blockerBadge => 'محظور';

  @override
  String get blockerMotivation1 => 'ستزول هذه الرغبة،\nأما انضباطك فيبقى.';

  @override
  String get blockerMotivation2 =>
      'كلّ ثانية من المقاومة\nتُقوّي إرادتك وعزيمتك.';

  @override
  String get blockerMotivation3 =>
      'أنت من اخترت حجب هذا،\nفثِقْ بنسختك الأفضل.';

  @override
  String get blockerMotivation4 => 'الضيق عابر،\nوالنضج والنموّ دائمان.';

  @override
  String get blockerMotivation5 => 'اثبت على طريقك،\nفنفسك غداً ستشكرك.';

  @override
  String get blockerMotivation6 => 'التشتّت يسرق وقتاً\nلن يعود أبداً.';

  @override
  String get mindfulBreatheIn => 'تنفّس بعمق...';

  @override
  String mindfulOpeningIn(String appName, int seconds) {
    return 'سيُفتح $appName خلال $seconds...';
  }

  @override
  String get mindfulChangedMind => 'عدلتُ عن قراري';

  @override
  String get zenModeTitle => 'وضع الكهف';

  @override
  String zenCardRemaining(String time) {
    return 'متبقٍ $time';
  }

  @override
  String get zenCardSubtitle => 'احجب المشتّتات، وكن حاضراً بقلبك.';

  @override
  String get zenCardStart => 'ابدأ ←';

  @override
  String get zenCustomDuration => 'مدّة مخصّصة';

  @override
  String get zenEnterMinutesError => 'أدخل مدّة بين ٥ و٧٧٥ دقيقة';

  @override
  String get zenMinutesLabel => 'الدقائق';

  @override
  String get zenMinutesHelper => '٥–٧٧٥ دقيقة';

  @override
  String get zenSetDuration => 'تعيين المدّة';

  @override
  String get zenEntryHeadline => 'اقفل هاتفك على وضع الكهف';

  @override
  String zenEntryDesc(int minutes) {
    return 'خلال الـ $minutes دقيقة القادمة، لن تتمكن من استخدام التطبيقات الأخرى أو فتح الكاميرا. العودة للشاشة الرئيسية تعيدك إلى هذا المؤقّت، ولا يمكن إنهاء الجلسة مبكراً في وضع الكهف.';
  }

  @override
  String get zenEntryNote =>
      'المكالمات الواردة ترنّ كالمعتاد، والإشعارات تبقى صامتة. يمكنك الاستماع لأصوات المطر أو الماء أثناء جلستك.';

  @override
  String get zenSessionLength => 'مدّة الجلسة';

  @override
  String get zenCustomChip => 'مخصّص';

  @override
  String zenCustomMinEdit(int minutes) {
    return '$minutes د · تعديل';
  }

  @override
  String zenReviewSessionBtn(int minutes) {
    return 'مراجعة جلسة $minutes دقيقة';
  }

  @override
  String get zenPermUsageName => 'الوصول إلى بيانات الاستخدام';

  @override
  String get zenPermUsageWhy =>
      'يتعرّف على التطبيق المفتوح ليتمكّن وضع الكهف من حجب المشتّتات.';

  @override
  String get zenPermOverlayName => 'الظهور فوق التطبيقات الأخرى';

  @override
  String get zenPermOverlayWhy =>
      'يُغطّي شريط الإشعارات وإيماءات التنقّل أثناء جلسة التركيز.';

  @override
  String get zenPermDndName => 'عدم الإزعاج';

  @override
  String get zenPermDndWhy => 'يكتم الإشعارات مع السماح بالمكالمات الواردة.';

  @override
  String get zenPermContinueError =>
      'تعذّر المتابعة. تحقّق من صلاحيات سكون في إعدادات أندرويد وحاول مجدداً.';

  @override
  String get zenPermCheckingAccess => 'جارٍ التحقّق من الصلاحيات…';

  @override
  String get zenPermCheckAgain => 'إعادة الفحص';

  @override
  String zenPermOpenSettings(String name) {
    return 'فتح إعدادات $name';
  }

  @override
  String zenPermStartSession(int minutes) {
    return 'ابدأ جلسة $minutes دقيقة';
  }

  @override
  String get zenPermTitle => 'أذونات الجلسة';

  @override
  String get zenPermSubtitle =>
      'يمكنك التحكّم في هذه الأذونات من إعدادات أندرويد.';

  @override
  String get zenPermStatusChecking => 'جارٍ الفحص…';

  @override
  String get zenPermStatusEnabled => 'مفعّل';

  @override
  String get zenPermStatusNeeded => 'مطلوب السماح';

  @override
  String get zenPermStatusFailed => 'تعذّر الفحص';

  @override
  String get zenPermPrivacyNote =>
      'يتحقّق وضع الكهف فقط من التطبيق المفتوح على جهازك، ولا تمنحه هذه الأذونات أي وصول إلى رسائلك أو صوت مكالماتك.';

  @override
  String get zenSoundGentleWater => 'خرير الماء';

  @override
  String get zenSoundRain => 'المطر';

  @override
  String get zenSoundStream => 'جدول ماء';

  @override
  String get zenSoundWaterfall => 'شلال';

  @override
  String get zenSoundError => 'تعذّر تشغيل الصوت، حاول مجدداً.';

  @override
  String get zenAmbientSound => 'الصوت المحيطي';

  @override
  String get zenAmbientSoundOff => 'الصوت المحيطي · متوقّف';

  @override
  String get zenQuote1 => 'الدنيا تنتظر.';

  @override
  String get zenQuote2 => 'ضجيج أقل، وذكر أكثر.';

  @override
  String get zenQuote3 => 'جدّد نيّتك.';

  @override
  String get zenQuote4 => 'اطلب البركة، لا كثرة الانشغال.';

  @override
  String get zenQuote5 => 'امنح قلبك بعض السكينة.';

  @override
  String get zenQuote6 => 'عُد إلى خالقك، بعيدًا عن دوّامة التصفّح.';

  @override
  String get zenQuote7 => 'صُن وقتك الثمين.';

  @override
  String get zenQuote8 => 'دع القلق، وتوكّل على الله.';

  @override
  String get zenQuote9 => 'أفسح مجالًا للذّكر.';

  @override
  String get zenQuote10 => 'اجعل لآخرتك نصيبًا من وقتك.';

  @override
  String get zenQuote11 => 'قرّبك الله إليه في هذه اللحظة.';

  @override
  String get zenQuote12 => 'ابدأ من جديد، بقلب صادق.';

  @override
  String get zenQuote13 => 'خذ نفسًا، واذكر الله.';

  @override
  String get zenQuote14 => 'لحظة هادئة لروحك.';

  @override
  String get zenQuote15 => 'دع الشكر يليّن قلبك.';

  @override
  String get zenQuote16 => 'توكّل على الله فيما هو آتٍ.';

  @override
  String get zenQuote17 => 'اختر ما يغذّي روحك.';

  @override
  String get zenQuote18 => 'قليل من الصبر، وقليل من السكينة.';

  @override
  String get zenQuote19 => 'يستحق قلبك وقفة رفيقة.';

  @override
  String get zenQuote20 => 'اعتنِ بنيّتك.';

  @override
  String get zenQuote21 => 'اترك فسحة للدعاء.';

  @override
  String get zenQuote22 => 'تأمّل النعم من حولك.';

  @override
  String get zenQuote23 => 'كن حاضرًا، بعيدًا عن التصفّح.';

  @override
  String get zenQuote24 => 'امنح قلبك لحظة ذكر.';

  @override
  String get zenQuote25 => 'خذ خطوتك القادمة متوكّلًا على الله.';

  @override
  String get zenQuote26 => 'دع هذه الوقفة تجدّد وجهتك.';

  @override
  String get zenQuote27 => 'قد تحمل اللحظات البسيطة نيّات صادقة.';

  @override
  String get zenQuote28 => 'احتفظ بما يقرّبك من الله.';

  @override
  String get zenQuote29 => 'ترفّق بنفسك في الطريق.';

  @override
  String get zenQuote30 => 'تذكّر ما يبقى حقًّا.';

  @override
  String get zenQuote31 => 'تأمّل نعم الله في تفاصيل يومك.';

  @override
  String get zenQuote32 => 'ابدأ بالشكر.';

  @override
  String get zenQuote33 => 'ارعَ أمانة وقتك.';

  @override
  String get zenQuote34 => 'استرح من التصفّح، وعُد إلى ما يعنيك.';

  @override
  String get zenQuote35 => 'في وقفة قصيرة متّسع لدعاء صادق.';

  @override
  String get zenQuote36 => 'ضع همومك جانبًا للحظة.';

  @override
  String get zenQuote37 => 'استقبل هذه اللحظة بالصبر.';

  @override
  String get zenQuote38 => 'اختر أقلّ، بنيّة أصفى.';

  @override
  String get zenQuote39 => 'اترك مكانًا لما يدوم.';

  @override
  String get zenQuote40 => 'اجعل نيّتك دليل وقتك.';

  @override
  String get zenQuote41 => 'لحظة سكون، وقلب يتوجّه إلى الله.';

  @override
  String get zenQuote42 => 'جدّد لهذه اللحظة نيّة طيّبة.';

  @override
  String get zenQuote43 => 'امنح روحك قليلًا من الوقت.';

  @override
  String get zenQuote44 => 'ليكن الشكر رفيق يومك.';

  @override
  String get zenQuote45 => 'أهدئ شاشتك، وعُد إلى غايتك.';

  @override
  String get zenQuote46 => 'اجعل للآخرة أثرًا في يومك.';

  @override
  String get zenQuote47 => 'علّق رجاءك بالله.';

  @override
  String get zenQuote48 => 'تنفّس بهدوء، واستأنس بذكر الله.';

  @override
  String get zenQuote49 => 'بارك الله في وقتك.';

  @override
  String get zenQuote50 => 'بسم الله، ابدأ بنيّة طيّبة.';

  @override
  String sessionTimerHowLong(String appName) {
    return 'كم من الوقت تريد قضاءه في $appName؟';
  }

  @override
  String get sessionTimerCloseApp => 'إغلاق التطبيق';

  @override
  String get favoritesAppsTab => 'التطبيقات';

  @override
  String get favoritesFoldersTab => 'المجلدات';

  @override
  String get favoritesSearchHint => 'ابحث عن تطبيقات أو مجلدات…';

  @override
  String get favoritesEmptyFolder => 'لا توجد تطبيقات في هذا المجلد بعد';

  @override
  String favoritesFolderAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تطبيق',
      many: '$count تطبيقًا',
      few: '$count تطبيقات',
      two: 'تطبيقان',
      one: 'تطبيق واحد',
      zero: 'لا تطبيقات',
    );
    return '$_temp0';
  }

  @override
  String get favoritesNoFolders => 'لم يتم العثور على مجلدات';

  @override
  String get sessionTimerIntention => 'وقتك ثمين.\nاختر وقتًا بقدر حاجتك.';

  @override
  String sessionTimerAlreadyToday(String time) {
    return 'قضيتَ فيه اليوم $time بالفعل';
  }

  @override
  String sessionTimerTimesUp(String appName) {
    return 'انتهى وقتك المخصّص لـ $appName.';
  }

  @override
  String get sessionTimerQuranQuote =>
      '﴿أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ﴾\n— سورة الرعد (٢٨)';

  @override
  String get sessionTimerSpentToday => 'استخدام اليوم';

  @override
  String get sessionTimerLast7Days => 'آخر ٧ أيام';

  @override
  String get sessionTimerTakeMeOut => 'أخرجني من هنا';

  @override
  String get sessionTimerMoreTime => 'تمديد بسيط للوقت';

  @override
  String sessionTimerAddMinutes(int minutes) {
    return '+$minutes د';
  }

  @override
  String sessionTimerExtendedWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لقد مدّدت الوقت $count مرّة.',
      few: 'لقد مدّدت الوقت $count مرّات.',
      two: 'لقد مدّدت الوقت مرّتين.',
      one: 'لقد مدّدت الوقت مرّة واحدة.',
    );
    return '$_temp0\n﴿وَلَا تُسْرِفُوا إِنَّهُ لَا يُحِبُّ الْمُسْرِفِينَ﴾ — سورة الأنعام (١٤١)';
  }

  @override
  String get focusTitle => 'التركيز';

  @override
  String get focusSessionSaved => 'تم حفظ جلسة التركيز';

  @override
  String get focusHistoryError => 'تعذّر فتح سجلّ التركيز.';

  @override
  String get focusDurationLabel => 'مدّة التركيز';

  @override
  String get focusStatePaused => 'متوقّف مؤقتاً';

  @override
  String get focusStateFocusing => 'في حالة تركيز';

  @override
  String get focusStartButton => 'بدء التركيز';

  @override
  String get focusResumeButton => 'استئناف';

  @override
  String get focusPauseButton => 'إيقاف مؤقت';

  @override
  String get focusFinishSession => 'إنهاء الجلسة';

  @override
  String focusTodaySummary(int minutes, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جلسة',
      few: '$count جلسات',
      two: 'جلستان',
      one: 'جلسة واحدة',
    );
    return 'اليوم · $minutes د · $_temp0';
  }

  @override
  String get focusHistoryButton => 'السجلّ';

  @override
  String get focusHistoryTitle => 'سجلّ التركيز';

  @override
  String get focusChooseDayTooltip => 'اختيار يوم';

  @override
  String get focusHistoryReadError => 'تعذّر قراءة السجلّ.';

  @override
  String get focusHistoryEmpty => 'لا توجد جلسات تركيز في هذا اليوم';

  @override
  String get notifFilterTitle => 'فلتر الإشعارات';

  @override
  String get notifTabFiltered => 'المُفلترة';

  @override
  String get notifTabSettings => 'الإعدادات';

  @override
  String get notifEmptyFiltered =>
      'ستظهر هنا الإشعارات المحتجزة من التطبيقات غير المسموح لها.';

  @override
  String get notifTimeNow => 'الآن';

  @override
  String notifTimeMinutesAgo(int count) {
    return 'منذ $count د';
  }

  @override
  String notifTimeHoursAgo(int count) {
    return 'منذ $count س';
  }

  @override
  String notifTimeDaysAgo(int count) {
    return 'منذ $count ي';
  }

  @override
  String get notifFilterDistractions => 'حجب الإشعارات المشتّتة';

  @override
  String get notifOngoingVisible => 'الإشعارات المستمرّة تبقى ظاهرة دائماً.';

  @override
  String get notifGrantAccess => 'منح إذن الوصول للإشعارات';

  @override
  String get notifAllowFrom => 'السماح بالإشعارات من';

  @override
  String get notifClearAllConfirmTitle => 'مسح جميع الإشعارات؟';

  @override
  String notifClearAllConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سيتم حذف جميع الإشعارات المحتجزة ($count).',
      few: 'سيتم حذف جميع الإشعارات المحتجزة ($count).',
      two: 'سيتم حذف إشعارين محتجزين.',
      one: 'سيتم حذف إشعار واحد محتجز.',
    );
    return '$_temp0';
  }

  @override
  String get notifRemoveOneTitle => 'إزالة الإشعار؟';

  @override
  String notifRemoveOneBody(String title) {
    return 'سيتم إزالة \"$title\" من قائمتك.';
  }

  @override
  String get notifFilterOffTitle => 'الفلتر متوقّف';

  @override
  String get notifFilterOffSubtitle =>
      'فعّل فلتر الإشعارات من الإعدادات لاحتجاز التنبيهات المشتّتة بهدوء.';

  @override
  String get notifOpenSettings => 'فتح الإعدادات';

  @override
  String get notifAccessNeededTitle => 'مطلوب إذن الإشعارات';

  @override
  String get notifAccessNeededSubtitle =>
      'امنح إذن الوصول للإشعارات ليتمكّن سكون من احتجاز تنبيهات التطبيقات المختارة على جهازك.';

  @override
  String get notifAllQuietTitle => 'لا توجد إشعارات الآن';

  @override
  String get notifAllQuietSubtitle =>
      'الإشعارات المحتجزة من التطبيقات غير المسموح لها ستظهر هنا.';

  @override
  String notifHeldCount(int count) {
    return '$count محتجز';
  }

  @override
  String get notifOngoingAlwaysVisible =>
      'الإشعارات المستمرّة تبقى ظاهرة دائماً.';

  @override
  String get notifFilterTurnedOffTitle => 'تم إيقاف الفلتر';

  @override
  String get notifFilterTurnedOffSub =>
      'فعّل المفتاح أعلاه لاختيار التطبيقات المسموح لها بإرسال الإشعارات.';

  @override
  String get notifAccessDesc =>
      'اسمح لتطبيق سكون باعتراض الإشعارات واحتجازها من التطبيقات غير المدرجة في القائمة المسموحة.';

  @override
  String get notifAccessPrivacy =>
      'تُعالج الإشعارات محلياً على جهازك فقط ولا تغادر هاتفك مطلقاً.';

  @override
  String get notifOpenAccessSettings => 'فتح إعدادات الوصول للإشعارات';

  @override
  String get notifPassThroughRule =>
      'تشغيل = يمرّ مباشرة · إيقاف = يُحتجز في قائمتك';

  @override
  String get notifCloseSearch => 'إغلاق البحث';

  @override
  String get notifSearchApps => 'البحث في التطبيقات';

  @override
  String notifNoAppsMatch(String query) {
    return 'لا توجد تطبيقات تطابق \"$query\"';
  }

  @override
  String notifYesterdayTime(String time) {
    return 'أمس $time';
  }

  @override
  String get appTimerTitle => 'مؤقّت التطبيقات';

  @override
  String get appTimerRefreshTooltip => 'تحديث بيانات الاستخدام';

  @override
  String get appTimerOnboardingTitle => 'استخدام واعٍ للشاشة';

  @override
  String get appTimerOnboardingSub =>
      'تعرّف على أين يذهب وقتك وضع حدوداً لطيفة للتطبيقات التي تسرق تركيزك.';

  @override
  String get appTimerPermUsageTitle => 'الوصول إلى بيانات الاستخدام';

  @override
  String get appTimerPermUsageSub =>
      'مطلوب · لمعرفة التطبيقات التي تستخدمها ومدّة استخدامها.';

  @override
  String get appTimerPermOverlayTitle => 'الظهور فوق التطبيقات';

  @override
  String get appTimerPermOverlaySub =>
      'اختياري · لإظهار التذكير اللطيف فوق التطبيق الذي تستخدمه.';

  @override
  String get appTimerPermNotifSub =>
      'اختياري · لإبقاء المؤقّت يعمل بهدوء في الخلفية.';

  @override
  String get appTimerPrivacyNote =>
      '١٠٠٪ على جهازك فقط. لا يجمع سكون بيانات استخدامك ولا يخزّنها ولا يرسلها لأي جهة.';

  @override
  String get appTimerOpenUsageSettings => 'فتح إعدادات الوصول للاستخدام';

  @override
  String get appTimerPermNeeded => 'مطلوب السماح';

  @override
  String get appTimerTabUsage => 'الاستخدام';

  @override
  String get appTimerTabLimits => 'الحدود';

  @override
  String get appTimerLoadingUsage => 'جارٍ تحميل بيانات الاستخدام…';

  @override
  String get appTimerNoUsageToday => 'لا يوجد استخدام مسجّل اليوم';

  @override
  String get appTimerNoUsageTodaySub =>
      'عُد لاحقاً بعد استخدام بعض التطبيقات ليظهر سجلّ يومك هنا.';

  @override
  String get appTimerTodayApps => 'اليوم · التطبيقات';

  @override
  String appTimerDayApps(String day) {
    return '$day · التطبيقات';
  }

  @override
  String get appTimerOnDeviceOnly =>
      'على جهازك فقط · لا يتم جمع أو مشاركة أي شيء';

  @override
  String appTimerDeltaVsYesterday(int pct) {
    return '$pct٪ مقارنةً بالأمس';
  }

  @override
  String get appTimerMostUsed => 'الأكثر استخداماً';

  @override
  String get appTimerNoDataYet => 'لا توجد بيانات بعد';

  @override
  String get appTimerNoAppUsage => 'لم يُسجّل استخدام لتطبيقات';

  @override
  String appTimerPctOfTotal(int pct) {
    return '$pct٪ من الإجمالي';
  }

  @override
  String get appTimerGentleReminders => 'تذكيرات لطيفة';

  @override
  String get appTimerGentleRemindersSub => 'تنبيه هادئ عند بلوغ الحدّ الزمني.';

  @override
  String get appTimerEnableOverlayNudge =>
      'فعّل الظهور فوق التطبيقات لضمان عمل التذكيرات';

  @override
  String get appTimerFix => 'إصلاح';

  @override
  String get appTimerMonitoredApps => 'التطبيقات المراقَبة';

  @override
  String get appTimerAddApp => 'إضافة تطبيق';

  @override
  String get appTimerNoAppsYet => 'لا توجد تطبيقات بعد';

  @override
  String get appTimerNoAppsYetSub => 'أضف تطبيقاً لتعيين حدّ زمني لطيف له.';

  @override
  String get appTimerLimitsHint => 'انقر على الحدّ لتغييره · اسحب الصف لإزالته';

  @override
  String get appTimerAskEachTime => 'اسألني في كل مرّة';

  @override
  String get appTimerAddAppsTitle => 'إضافة تطبيقات للمراقبة';

  @override
  String appTimerLimitForApp(String appName) {
    return 'الحدّ الزمني لـ $appName';
  }

  @override
  String get appTimerAskMeEachTime => 'اسألني في كل مرّة';

  @override
  String get appTimerDailyLimit => 'الحدّ اليومي';

  @override
  String scheduleAutoFocusName(String start, String end) {
    return 'تركيز $start – $end';
  }

  @override
  String get scheduleStartTimeTitle => 'وقت البدء';

  @override
  String get scheduleEndTimeTitle => 'وقت الانتهاء';

  @override
  String get scheduleSaveError => 'تعذّر حفظ الجدول';

  @override
  String get scheduleEditTitle => 'تعديل الجدول';

  @override
  String get scheduleNewTitle => 'جدول جديد';

  @override
  String get scheduleNameLabel => 'الاسم';

  @override
  String get scheduleNameHint => 'مثال: صباح هادئ';

  @override
  String get scheduleRepeatLabel => 'التكرار';

  @override
  String get scheduleStartLabel => 'البدء';

  @override
  String get scheduleEndLabel => 'الانتهاء';

  @override
  String get scheduleTapToSet => 'انقر للتحديد';

  @override
  String get scheduleChooseApps => 'اختر التطبيقات';

  @override
  String get scheduleScreenTime7d => 'وقت الشاشة · آخر ٧ أيام';

  @override
  String scheduleSelectedCount(int count) {
    return 'تم تحديد $count';
  }

  @override
  String get scheduleNoUsageData => 'لا توجد بيانات استخدام بعد';

  @override
  String get scheduleNoUsageDataSub =>
      'امنح إذن الوصول للاستخدام لتظهر أكثر تطبيقاتك\nاستخداماً هنا مرتّبةً حسب الوقت.';

  @override
  String get hubGreetingLateNight => 'آخر الليل';

  @override
  String get hubGreetingMorning => 'صباح الخير';

  @override
  String get hubGreetingAfternoon => 'طاب مساؤك';

  @override
  String get hubGreetingEvening => 'مساء الخير';

  @override
  String get hubGreetingWindDown => 'وقت السكينة';

  @override
  String get hubSubLateNight => 'الراحة جزءٌ من الإنجاز أيضاً';

  @override
  String get hubSubMorning => 'ابدأ يومك بنيّة صالحة';

  @override
  String get hubSubAfternoon => 'حافظ على تدفّق تركيزك';

  @override
  String get hubSubEvening => 'اختم يومك بإنجاز';

  @override
  String get hubSubWindDown => 'تأمّل فيما أنجزته اليوم';

  @override
  String hubStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سلسلة $count يوماً',
      few: 'سلسلة $count أيام',
      two: 'سلسلة يومين',
      one: 'سلسلة يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String hubFocusedStat(String time) {
    return 'تركيز $time';
  }

  @override
  String hubDoneStat(int count) {
    return '$count منجزة';
  }

  @override
  String get hubDeepFocus => 'تركيز عميق';

  @override
  String get hubShortBreak => 'استراحة قصيرة';

  @override
  String get hubLongBreak => 'استراحة طويلة';

  @override
  String hubSessionToday(int number, String time) {
    return 'الجلسة $number · $time اليوم';
  }

  @override
  String get hubTapToStartFocusing => 'انقر لبدء جلسة التركيز';

  @override
  String hubNotifQueued(int count) {
    return '$count محتجز';
  }

  @override
  String get hubAppBlockerTitle => 'حاجب التطبيقات';

  @override
  String hubBlockedCount(int count) {
    return '$count محجوب';
  }

  @override
  String get hubYourToDo => 'مهامك';

  @override
  String get hubAddNewTask => 'إضافة مهمّة جديدة';

  @override
  String hubMoreCount(int count) {
    return '+$count إضافية';
  }

  @override
  String get hubTasksTitle => 'المهام';

  @override
  String get hubSpaceClear => 'قائمتك خالية، استرح قليلاً.';

  @override
  String hubPendingTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمّة قيد الانتظار',
      few: '$count مهام قيد الانتظار',
      two: 'مهمّتان قيد الانتظار',
      one: 'مهمّة واحدة قيد الانتظار',
    );
    return '$_temp0';
  }

  @override
  String get hubFilterActive => 'النشطة';

  @override
  String get hubFilterDone => 'المنجزة';

  @override
  String get hubNoCompletedTasks => 'لا توجد مهام مكتملة';

  @override
  String get hubEmptyTasksBismillah =>
      'اليوم المثمر يبدأ بنيّة صالحة.\nأضف مهمّتك الأولى — بسم الله.';

  @override
  String get hubTodaysEvents => 'أحداث اليوم';

  @override
  String get hubUpcoming => 'القادمة';

  @override
  String get hubAddTask => 'إضافة مهمّة';

  @override
  String get hubEventLabel => 'موعد';

  @override
  String get hubAllDay => 'طوال اليوم';

  @override
  String get hubCreateTodoFromEvent => 'إنشاء مهمّة من الموعد';

  @override
  String get hubBlockAppsDuringEvent => 'حجب التطبيقات أثناء الموعد';

  @override
  String hubEventBlockRuleName(String title) {
    return 'حجب: $title';
  }

  @override
  String get hubNewTask => 'مهمّة جديدة';

  @override
  String get hubTaskHint => 'ما الذي يجب إنجازه؟';

  @override
  String get hubPriority => 'الأولوية:';

  @override
  String get hubPriorityLow => 'منخفضة';

  @override
  String get hubPriorityMed => 'متوسّطة';

  @override
  String get hubPriorityHigh => 'عالية';

  @override
  String get hubLinkedToDoubt => 'مرتبط بسؤال ✓';

  @override
  String get hubLinkToDoubt => 'ربط بسؤال دراسي';

  @override
  String get hubNewEvent => 'موعد جديد';

  @override
  String get hubEventTitleHint => 'عنوان الموعد';

  @override
  String get hubEventDescHint => 'الوصف (اختياري)';

  @override
  String get hubSetTime => 'تحديد الوقت';

  @override
  String get hubStart => 'البداية';

  @override
  String get hubEndOptional => 'النهاية (اختياري)';

  @override
  String get hubEnd => 'النهاية';

  @override
  String get hubOptionalTag => '(اختياري)';

  @override
  String get hubSet => 'تحديد';

  @override
  String get hubColor => 'اللون';

  @override
  String get hubCreateEvent => 'إنشاء الموعد';

  @override
  String get hubDateLabel => 'التاريخ';

  @override
  String get hubAddSpecificTime => 'إضافة وقت محدّد';

  @override
  String hubUnresolvedCount(int count) {
    return '$count غير محلولة';
  }

  @override
  String hubTotalCount(int count) {
    return '$count إجمالاً';
  }

  @override
  String get hubNoDoubtsYet => 'لا توجد أسئلة بعد';

  @override
  String get hubNoteDoubts => 'دوّن أسئلتك الدراسية هنا';

  @override
  String get hubAddDoubt => 'إضافة سؤال';

  @override
  String get hubAnswerResolution => 'الإجابة / الحلّ';

  @override
  String get hubAnswerHint => 'اكتب الإجابة أو الحلّ هنا...';

  @override
  String get hubUpdate => 'تحديث';

  @override
  String get hubMarkResolved => 'وضع علامة محلول';

  @override
  String hubResolvePrefix(String question) {
    return 'حلّ: $question';
  }

  @override
  String get hubTodoCreatedToast => 'تم إنشاء المهمّة ✓';

  @override
  String get hubNewDoubt => 'سؤال جديد';

  @override
  String get hubSubjectHint => 'المادّة (مثل: الرياضيات، الفيزياء)';

  @override
  String get hubDescribeDoubtHint => 'اشرح سؤالك أو ما استشكل عليك...';

  @override
  String get hubTagsHint => 'الوسوم (مفصولة بفاصلة)';

  @override
  String get hubUrgency => 'الأهمية:';

  @override
  String get hubUrgencyMedium => 'متوسّطة';

  @override
  String get hubUrgencyUrgent => 'عاجلة';

  @override
  String get hubSubjectGeneral => 'عام';

  @override
  String get hubNoEvents => 'لا توجد مواعيد';

  @override
  String get hubAddEvent => 'إضافة موعد';

  @override
  String get hubSelectAppsToBlock => 'اختر التطبيقات للحجب';

  @override
  String hubBlockRulePrefix(String name) {
    return 'قاعدة الحجب: $name';
  }

  @override
  String hubAppsWillBlockEvent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سيتم حجب $count تطبيقاً أثناء الموعد',
      few: 'سيتم حجب $count تطبيقات أثناء الموعد',
      two: 'سيتم حجب تطبيقين أثناء الموعد',
      one: 'سيتم حجب تطبيق واحد أثناء الموعد',
    );
    return '$_temp0';
  }

  @override
  String get hubPresetFajr => 'تركيز الفجر';

  @override
  String get hubPresetWork => 'تركيز العمل';

  @override
  String get hubPresetEvening => 'سكينة المساء';

  @override
  String hubBlockerActiveNow(int count) {
    return '$count نشط الآن';
  }

  @override
  String get hubBlockerUntilTimerEnds => 'حتى انتهاء المؤقّت';

  @override
  String get hubBlockerAlwaysOn => 'مفعّل دائماً';

  @override
  String get hubBlockerPausedTomorrow => 'موقوف مؤقتاً — يعود للعمل غداً';

  @override
  String get hubBlockerTurnOffPerm => 'إيقاف نهائياً';

  @override
  String get hubBlockerDhikrPauseTitle => 'إيقاف الحجب مؤقتاً؟';

  @override
  String get hubBlockerDhikrDeleteTitle => 'حذف قاعدة الحجب؟';

  @override
  String get hubBlockerDhikrPrompt => 'ردّد سبحان الله ١٠٠ مرة للمتابعة.';

  @override
  String hubBlockerDhikrProgress(int count) {
    return '$count / ١٠٠';
  }

  @override
  String get hubBlockerDhikrTap => 'انقر مرة بعد كل تسبيحة';

  @override
  String get hubBlockerDhikrPauseAction => 'إيقاف حتى الغد';

  @override
  String get hubBlockerDhikrDeleteAction => 'حذف القاعدة';

  @override
  String get hubBlockerBlocksDistractions => 'يحجب المشتّتات الشائعة';

  @override
  String hubBlockerAppsBlockedEdit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تطبيقاً محجوباً  ·  انقر للتعديل',
      few: '$count تطبيقات محجوبة  ·  انقر للتعديل',
      two: 'تطبيقان محجوبان  ·  انقر للتعديل',
      one: 'تطبيق واحد محجوب  ·  انقر للتعديل',
      zero: '٠ تطبيقات محجوبة  ·  انقر للتعديل',
    );
    return '$_temp0';
  }

  @override
  String get hubDeleteScheduleTitle => 'حذف الجدول؟';

  @override
  String hubDeleteScheduleBody(String name) {
    return 'سيتم حذف \"$name\".';
  }

  @override
  String get hubScheduleCreated => 'تم إنشاء الجدول';

  @override
  String get hubSelectAppsTitle => 'اختيار التطبيقات';

  @override
  String hubAppsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تطبيقاً مختاراً',
      few: '$count تطبيقات مختارة',
      two: 'تطبيقان مختاران',
      one: 'تطبيق واحد مختار',
      zero: '٠ تطبيقات مختارة',
    );
    return '$_temp0';
  }

  @override
  String get hubSelectAll => 'تحديد الكل';

  @override
  String get hubClear => 'مسح';

  @override
  String get hubSetupBlockerTitle => 'إعداد حاجب التطبيقات';

  @override
  String get hubSetupBlockerSub =>
      'لحجب التطبيقات من جميع المداخل —\nالإشعارات، التطبيقات الحديثة وغيرها';

  @override
  String hubPermissionsGrantedProgress(int count) {
    return 'تم منح $count / ٢ من الأذونات';
  }

  @override
  String get hubPermUsageDesc =>
      'مطلوب للتعرّف على التطبيق المفتوح في المقدّمة.\nوبذلك يعرف الحاجب متى يُفتح تطبيق محجوب.';

  @override
  String get hubPermNotifDesc =>
      'مطلوب لإبقاء الحاجب يعمل في الخلفية.\nيعرض إشعاراً صغيراً بأن وضع التركيز نشط.';

  @override
  String get hubPleaseGrantAll => 'يرجى منح جميع الأذونات للمتابعة';

  @override
  String get hubContinueCreateRule => 'المتابعة لإنشاء القاعدة';

  @override
  String get hubGrantAllToContinue => 'امنح جميع الأذونات للمتابعة';

  @override
  String get hubPermGrantedBadge => 'ممنوح';

  @override
  String get hubPermGrantBadge => 'منح';

  @override
  String commonSecondsShort(int count) {
    return '$count ث';
  }

  @override
  String get ambientSoundTitle => 'أصوات محيطية';

  @override
  String get ambientSoundsSheetTitle => 'الأصوات المحيطية';

  @override
  String get ambientSoundsSheetSub => 'تشغيل أصوات خلفية مريحة وهادئة';

  @override
  String get ambientStopSound => 'إيقاف الصوت';

  @override
  String get prayerFajr => 'الفجر';

  @override
  String get prayerSunrise => 'الشروق';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String get prayerGeneric => 'الصلاة';

  @override
  String get prayerAbbrevFajr => 'فجر';

  @override
  String get prayerAbbrevDhuhr => 'ظهر';

  @override
  String get prayerAbbrevAsr => 'عصر';

  @override
  String get prayerAbbrevMaghrib => 'مغرب';

  @override
  String get prayerAbbrevIsha => 'عشاء';

  @override
  String get prayerNafilTahajjud => 'التهجّد';

  @override
  String get prayerNafilIshraq => 'الإشراق';

  @override
  String get prayerNafilChasht => 'الضحى';

  @override
  String get prayerNafilChashtDuha => 'صلاة الضحى';

  @override
  String get prayerNafilAwwabin => 'الأوّابين';

  @override
  String get fastingSuhoor => 'السحور';

  @override
  String get fastingIftar => 'الإفطار';

  @override
  String get fastingSuhoorUpper => 'السحور';

  @override
  String get fastingIftarUpper => 'الإفطار';

  @override
  String get calcMethod1 => 'جامعة العلوم الإسلامية، كراتشي';

  @override
  String get calcMethod2 => 'الجمعية الإسلامية لأمريكا الشمالية (ISNA)';

  @override
  String get calcMethod3 => 'رابطة العالم الإسلامي';

  @override
  String get calcMethod4 => 'جامعة أم القرى، مكة المكرمة';

  @override
  String get calcMethod5 => 'الهيئة المصرية العامة للمساحة';

  @override
  String get calcMethod7 => 'معهد الجيوفيزياء، طهران';

  @override
  String get calcMethod8 => 'منطقة الخليج';

  @override
  String get calcMethod9 => 'الكويت';

  @override
  String get calcMethod10 => 'قطر';

  @override
  String get calcMethod11 => 'المجلس الإسلامي السنغافوري (MUIS)';

  @override
  String get calcMethod12 => 'اتحاد المنظمات الإسلامية في فرنسا (UOIF)';

  @override
  String get calcMethod13 => 'رئاسة الشؤون الدينية التركية (ديانت)';

  @override
  String get calcMethod14 => 'الإدارة الدينية لمسلمي روسيا';

  @override
  String get calcMethod15 => 'لجنة تحري الهلال العالمية';

  @override
  String get asrSchoolShafii => 'الشافعي';

  @override
  String get asrSchoolStandard => 'الجمهور';

  @override
  String get asrSchoolHanafi => 'الحنفي';

  @override
  String get asrSchoolIndoPak => 'المذهب الحنفي';

  @override
  String get locationGpsDisabled => 'خدمات الموقع معطّلة. يُرجى تفعيل GPS.';

  @override
  String get locationPermDenied => 'تم رفض إذن الموقع.';

  @override
  String get locationPermPermanent =>
      'تم رفض إذن الموقع بشكل دائم. يُرجى تفعيله من الإعدادات.';

  @override
  String locationLatLngFallback(String lat, String lng) {
    return 'خط العرض: $lat، خط الطول: $lng';
  }

  @override
  String get notifChannelPrayerReminderName => 'تذكيرات الصلاة';

  @override
  String get notifChannelPrayerReminderDesc =>
      'إشعار بصوت النظام — وضع التنبيه';

  @override
  String get notifChannelPrayerAdhanName => 'أذان الصلاة';

  @override
  String get notifChannelPrayerAdhanDesc => 'إشعار بصوت الأذان — وضع الأذان';

  @override
  String get notifChannelPrayerPreviewName => 'معاينة منبّه الصلاة';

  @override
  String get notifChannelPrayerPreviewDesc => 'أمثلة لإشعارات تنبيه الصلاة';

  @override
  String notifPrayerTimeTitle(String prayer) {
    return '🕌 حان وقت $prayer';
  }

  @override
  String get notifTapToDismiss => 'اضغط للإغلاق';

  @override
  String notifPrayerPreviewTitle(String prayer) {
    return '🕌 $prayer — معاينة تجريبية';
  }

  @override
  String get notifPrayerMsgFajr => 'انهض قبل الشروق — أحبّ الصلاة إلى الله ☀️';

  @override
  String get notifPrayerMsgDhuhr =>
      'أرح قلبك في منتصف اليوم واقف بين يدي ربّك 🫶';

  @override
  String get notifPrayerMsgAsr =>
      'لا تُفوّت صلاة العصر — فإن الملائكة تشهدها 🌤️';

  @override
  String get notifPrayerMsgMaghrib => 'غربت الشمس — بادر إلى لقاء ربّك 🌅';

  @override
  String get notifPrayerMsgIsha => 'اختم يومك بطمأنينة ومغفرة من الله 🌙';

  @override
  String notifPrayerMsgGeneric(String prayer) {
    return 'حان الآن وقت صلاة $prayer';
  }

  @override
  String get salahWakeTitle => 'منبّه الصلاة';

  @override
  String get salahWakeSetLocation => 'حدّد موقعك لعرض مواقيت الصلاة';

  @override
  String get salahWakeCardSub => 'اضغط لضبط تنبيهات ومواقيت الصلاة';

  @override
  String get salahStartingIn => 'يبدأ خلال ';

  @override
  String salahInPrefix(String duration) {
    return 'بعد $duration';
  }

  @override
  String salahDurationHrsMins(int hours, int minutes) {
    return '$hours س، $minutes د';
  }

  @override
  String salahDurationMinsSecs(int minutes, int seconds) {
    return '$minutes د، $seconds ث';
  }

  @override
  String salahDurationSecs(int seconds) {
    return '$seconds ث';
  }

  @override
  String get salahModeOff => 'إيقاف';

  @override
  String get salahModeNotify => 'إشعار';

  @override
  String get salahModeAdhan => 'أذان';

  @override
  String get salahModeOffDescLong => 'بدون منبّه أو إشعار';

  @override
  String get salahModeNotifyDescLong => 'إشعار نصّي هادئ';

  @override
  String get salahModeAdhanDescLong => 'إشعار مع صوت الأذان';

  @override
  String get salahModeOffDescSunrise => 'بدون إشعار';

  @override
  String get salahModeOffDescShort => 'بدون منبّه';

  @override
  String get salahModeNotifyDescShort => 'إشعار صامت';

  @override
  String get salahModeAdhanDescShort => 'إشعار بالأذان';

  @override
  String get salahAlarmModeSheetTitle => 'وضع التنبيه';

  @override
  String get salahTapToSelect => 'اضغط للاختيار';

  @override
  String salahPrayerAlarmTitle(String prayer) {
    return 'تنبيه $prayer';
  }

  @override
  String get salahNextBadge => 'التالية';

  @override
  String get salahAdjOnTime => 'في الموعد';

  @override
  String salahAdjEarly(int minutes) {
    return 'قبل الموعد بـ $minutes د';
  }

  @override
  String salahAdjAfter(int minutes) {
    return 'بعد الموعد بـ $minutes د';
  }

  @override
  String get salahPermNeededTitle => 'يلزم منح الإذن';

  @override
  String get salahPermNotifHelp =>
      'يلزم إذن الإشعارات لتنبيهك عند دخول وقت الصلاة.';

  @override
  String get salahPermNotifRequiredMsg =>
      'إذن الإشعارات مطلوب. يُرجى تفعيله من الإعدادات.';

  @override
  String get salahPermOpenSettings => 'فتح الإعدادات';

  @override
  String get salahPermIveEnabled => 'لقد قمتُ بتفعيله';

  @override
  String get salahPermHeaderTitle => 'أذونات المنبّه';

  @override
  String get salahPermHeaderSub =>
      'تضمن هذه الأذونات عمل تنبيهات الصلاة في وقتها بدقة.';

  @override
  String get salahPermNotificationsTitle => 'الإشعارات';

  @override
  String get salahPermNotificationsDesc => 'عرض التنبيهات عند مواقيت الصلاة';

  @override
  String get salahPermExactAlarmsTitle => 'المنبّهات الدقيقة';

  @override
  String get salahPermExactAlarmsDesc => 'إطلاق التنبيه في وقت الصلاة بالضبط';

  @override
  String salahPermContinueProgress(int granted) {
    return 'متابعة  (تم منح $granted/2)';
  }

  @override
  String get salahPermGrantBtn => 'منح الأذونات';

  @override
  String get salahPermSkipForNow => 'تخطّي الآن';

  @override
  String get salahPermBadgeDone => 'مكتمل';

  @override
  String get salahPermBadgeRequired => 'مطلوب';

  @override
  String get salahPermBadgeOptional => 'اختياري';

  @override
  String get salahOnboardingWhereTitle => 'أين تقيم حاليًا؟';

  @override
  String get salahOnboardingWhereSub =>
      'اختر موقعك لحساب مواقيت الصلاة. وفي الشاشة التالية حدّد الصلوات التي ترغب بتفعيل تنبيهها.';

  @override
  String get salahOnboardingUseLocation => 'استخدام موقعي الحالي';

  @override
  String get salahOnboardingCityLabel => 'المدينة أو البلدة';

  @override
  String get salahOnboardingCityHint => 'ابحث بدون إذن الموقع';

  @override
  String get salahOnboardingSearchCitiesTip => 'البحث عن المدن';

  @override
  String get salahOnboardingEnter2Chars =>
      'أدخل حرفين على الأقل من اسم مدينتك أو بلدتك.';

  @override
  String get salahOnboardingNoMatches =>
      'لا توجد نتائج مطابقة. جرّب مدينة قريبة أو تحقّق من اتصالك بالإنترنت.';

  @override
  String get salahOnboardingLocError =>
      'تعذّر تحديد موقعك. ابحث عن مدينتك بدلًا من ذلك.';

  @override
  String get salahOnboardingSaveError =>
      'تعذّر حفظ موقعك. يُرجى المحاولة مرة أخرى.';

  @override
  String get salahOnboardingCalcTitle => 'إعدادات الحساب الفلكي';

  @override
  String get salahOnboardingCalcSub => 'طابِق التوقيت مع مسجدك المحلي';

  @override
  String get salahOnboardingCalcMethodLabel => 'طريقة الحساب';

  @override
  String get salahOnboardingAsrLabel => 'مذهب حساب العصر';

  @override
  String get salahOnboardingSaving => 'جارٍ الحفظ…';

  @override
  String get salahOnboardingChooseAlerts => 'اختر تنبيهات الصلاة';

  @override
  String get salahSettingsSubtitle => 'مواقيت الصلاة والتنبيهات';

  @override
  String get salahSettingsSetLocation => 'تحديد الموقع';

  @override
  String get salahSettingsChipLocation => 'الموقع';

  @override
  String get salahSettingsChipMethod => 'الطريقة';

  @override
  String get salahSettingsChipMadhab => 'المذهب';

  @override
  String get salahSettingsTimesUnavailableRetry =>
      'المواقيت غير متاحة · إعادة المحاولة';

  @override
  String salahSettingsModeNeedsPerms(String mode) {
    return 'وضع \"$mode\" يتطلب أذونات';
  }

  @override
  String get salahSettingsAlarmRequires => 'يتطلب هذا النوع من التنبيه:';

  @override
  String get salahSettingsLoadingTimes => 'جارٍ تحميل مواقيت الصلاة…';

  @override
  String get salahSettingsTimesUnavailable => 'مواقيت الصلاة غير متاحة';

  @override
  String get salahSettingsCheckConnRetry =>
      'تحقّق من اتصالك بالإنترنت واضغط للمحاولة';

  @override
  String get salahSettingsSetYourLocation => 'حدّد موقعك';

  @override
  String get salahSettingsAutoDetectOrSearch =>
      'حدّد موقعك تلقائيًا أو ابحث عن مدينة لتحميل المواقيت';

  @override
  String get salahSettingsNoUpcomingToday => 'انتهت صلوات اليوم';

  @override
  String get salahSettingsViewTomorrow =>
      'تصفّح الغد للاطلاع على المواقيت القادمة';

  @override
  String get salahSettingsNextPrayerUpper => 'الصلاة القادمة';

  @override
  String get salahSettingsInWord => 'بعد';

  @override
  String get salahSettingsDetectingLocation => 'جارٍ تحديد موقعك…';

  @override
  String salahSettingsAutoDetected(String city) {
    return 'تم الكشف تلقائيًا: $city';
  }

  @override
  String get salahSettingsSearchCityHint => 'ابحث عن مدينة...';

  @override
  String get salahSettingsAutoDetectTooltip => 'تحديد الموقع تلقائيًا';

  @override
  String get salahSettingsCalcMethodUpper => 'طريقة الحساب';

  @override
  String get salahSettingsAsrSchoolTitle => 'مذهب حساب صلاة العصر';

  @override
  String get salahSettingsDefaultMethod => 'الافتراضي';

  @override
  String get salahSettingsLocPermPermanent =>
      'تم رفض إذن الموقع نهائيًا. يُرجى تفعيله من الإعدادات.';

  @override
  String get salahSettingsOpenSettingsAction => 'فتح الإعدادات';

  @override
  String get salahSettingsCouldNotDetectLoc => 'تعذّر تحديد الموقع.';

  @override
  String salahSettingsAlarmTurnedOff(String label) {
    return 'تم إيقاف منبّه $label';
  }

  @override
  String salahSettingsTimeUnavailableErr(String label) {
    return 'وقت $label غير متاح';
  }

  @override
  String salahSettingsAlarmSetFor(String label, String time) {
    return 'تم ضبط منبّه $label على الساعة $time';
  }

  @override
  String salahSettingsCouldNotSetAlarm(String error) {
    return 'تعذّر ضبط المنبّه: $error';
  }

  @override
  String get salahSettingsSectionDisplay => 'العرض';

  @override
  String get salahSettingsHomeWidget => 'ويدجت الشاشة الرئيسية';

  @override
  String get salahSettingsHomeWidgetSub =>
      'عرض بطاقة الصلاة القادمة على الشاشة الرئيسية';

  @override
  String get salahSettingsWidgetStyle => 'نمط الويدجت';

  @override
  String get salahSettingsWidgetStandard => 'قياسي';

  @override
  String get prayerPeriodMorning => 'الصباح';

  @override
  String get prayerPeriodAfternoon => 'الظهيرة';

  @override
  String get prayerPeriodEvening => 'المساء';

  @override
  String get prayerPeriodNight => 'الليل';

  @override
  String ramadanDayBadge(int day) {
    return 'رمضان · اليوم $day';
  }

  @override
  String get fastingSetLocInSettings => 'حدّد الموقع في الإعدادات';

  @override
  String get fastingTapToRetry => 'اضغط لإعادة المحاولة';

  @override
  String get salahTrackerHeader => 'متابعة الصلوات';

  @override
  String get salahTrackerAllDone => 'أتممت جميع الصلوات! ✨';

  @override
  String salahTrackerRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تبقّت $count صلاة',
      many: 'تبقّت $count صلاة',
      few: 'تبقّت $count صلوات',
      two: 'تبقّت صلاتان',
      one: 'تبقّت صلاة واحدة',
      zero: 'لا صلوات متبقية',
    );
    return '$_temp0';
  }

  @override
  String salahTrackerNafilCount(int count) {
    return 'النوافل · $count/4';
  }

  @override
  String get salahTrackerNafilUpper => 'صلاة النوافل';

  @override
  String get celebrationBadge => 'ما شاء الله · 5 / 5';

  @override
  String get celebrationTitle => 'أتممتَ الصلوات الخمس';

  @override
  String get celebrationSubtitle => 'تقبّل الله طاعاتكم وبارك في صلاتكم';

  @override
  String get celebrationTapContinue => 'اضغط في أي مكان للمتابعة';

  @override
  String get prayerWeeklyActivity => 'النشاط الأسبوعي';

  @override
  String get prayerAnalyticsTitle => 'إحصائيات الصلاة';

  @override
  String get prayerAnalyticsPaywallSub =>
      'تابع رحلتك الإيمانية برؤى تفصيلية\nومؤشرات دقيقة لتقدّمك';

  @override
  String get prayerAnalyticsUpgrade => 'الترقية إلى النسخة الاحترافية';

  @override
  String get prayerAnalyticsHeaderSub => 'مسيرتك الإيمانية';

  @override
  String get prayerAnalyticsTabOverview => 'نظرة عامة';

  @override
  String get prayerAnalyticsTabQadha => 'القضاء';

  @override
  String get prayerAnalyticsTabCalendar => 'التقويم';

  @override
  String get prayerAnalyticsTabAchievements => 'الإنجازات';

  @override
  String get prayerAnalyticsRecentPrayers => 'الصلوات الأخيرة';

  @override
  String get prayerAnalyticsTotalPrayers => 'إجمالي الصلوات';

  @override
  String get prayerAnalyticsTodayUpper => 'اليوم';

  @override
  String get prayerAnalyticsThisMonth => 'هذا الشهر';

  @override
  String get prayerAnalyticsTotalNafil => 'إجمالي النوافل';

  @override
  String get prayerAnalyticsDayStreakUpper => 'أيام متواصلة';

  @override
  String get prayerAnalyticsSaveStreakHint => 'أدِّ 3 صلوات للحفاظ على السلسلة';

  @override
  String get prayerAnalyticsDailyGoalDone => 'تم تحقيق هدف اليوم';

  @override
  String get prayerAnalyticsDailyGoal => 'الهدف اليومي';

  @override
  String prayerAnalyticsRemainingToday(int count) {
    return 'المتبقّي اليوم: $count';
  }

  @override
  String get prayerAnalyticsPerfectBadge => '✓ يوم كامل';

  @override
  String prayerAnalyticsTotalBadge(int count) {
    return 'الإجمالي $count';
  }

  @override
  String get prayerNafilGuideTitle => 'دليل صلوات النوافل';

  @override
  String get prayerNafilTahajjudTime => 'جوف الليل (الثلث الأخير من الليل)';

  @override
  String get prayerNafilTahajjudDesc =>
      'أفضل الصلاة بعد المكتوبة؛ تُنير القلب وتُقرّب العبد من ربّه.';

  @override
  String get prayerNafilIshraqTime => 'بعد شروق الشمس بـ 15 إلى 20 دقيقة';

  @override
  String get prayerNafilIshraqDesc =>
      'صلاة ركعتين إلى أربع ركعات لها ثواب حجة وعمرة تامة (رواه الترمذي).';

  @override
  String get prayerNafilChashtTime => 'من ارتفاع الشمس حتى قبيل الظهر';

  @override
  String get prayerNafilChashtDesc =>
      'صدقة عن كل سُلامى في الجسد، وتُعرف بصلاة الأوّابين.';

  @override
  String get prayerNafilAwwabinTime => 'بين صلاتي المغرب والعشاء';

  @override
  String get prayerNafilAwwabinDesc =>
      'ست ركعات أو أكثر بعد المغرب طلبًا للمغفرة والتقرّب إلى الله.';

  @override
  String prayerCalendarNamazSubtitle(int year) {
    return 'الصلاة • $year';
  }

  @override
  String prayerAchievementsUnlockedOf(int unlocked, int total) {
    return '$unlocked من $total';
  }

  @override
  String get prayerAchievementsUnlockedLabel => 'إنجازًا تم فتحه';

  @override
  String get prayerMilestonesUpper => 'محطّات الإنجاز';

  @override
  String get prayerAchievementUnlocked => 'مفتوح';

  @override
  String get prayerAchievementLocked => 'مقفل';

  @override
  String get prayerAchievementTierBronze => 'برونزي';

  @override
  String get prayerAchievementTierSilver => 'فضي';

  @override
  String get prayerAchievementTierGold => 'ذهبي';

  @override
  String get prayerAchievementTierPlatinum => 'بلاتيني';

  @override
  String get prayerAchFirstOrd => '1';

  @override
  String get prayerAchSubPrayer => 'أول صلاة';

  @override
  String get prayerAchDescFirstPrayer => 'أدِّ أول صلاة لك';

  @override
  String get prayerAchSubPerfectDay => 'يوم كامل';

  @override
  String get prayerAchDescFirstPerfect => 'أتمّ الصلوات الخمس في يوم واحد';

  @override
  String get prayerAchSubDayStreak => 'سلسلة أيام';

  @override
  String get prayerAchDescStreak7 => 'حافظ على المواظبة لـ 7 أيام متتالية';

  @override
  String get prayerAchSubPrayers => 'صلاة';

  @override
  String get prayerAchDesc100Prayers => 'أتمّ 100 صلاة';

  @override
  String get prayerAchDescStreak30 => 'حافظ على المواظبة لـ 30 يومًا';

  @override
  String get prayerAchSubPerfectDays => 'أيام كاملة';

  @override
  String get prayerAchDesc10Perfect => 'حقّق 10 أيام كاملة بجميع الصلوات';

  @override
  String get prayerAchSubFajr => 'الفجر';

  @override
  String get prayerAchDesc30Fajr => 'صلِّ الفجر 30 مرة';

  @override
  String get prayerAchDesc500Prayers => 'أتمّ 500 صلاة';

  @override
  String get prayerAchDescStreak100 => 'حافظ على المواظبة لـ 100 يوم';

  @override
  String get qadhaTrackerTitle => 'متابعة القضاء';

  @override
  String get qadhaIntroDesc =>
      'تابِع صلواتك الفائتة واقضِها.\nابدأ بالتقدير أو أدخِل العدد يدويًا.';

  @override
  String get qadhaEstimateBtn => 'تقدير صلوات القضاء';

  @override
  String get qadhaEnterManuallyBtn => 'الإدخال يدويًا';

  @override
  String get qadhaIntentionQuote =>
      'نيّتك لقضاء ما فاتك من الصلوات\nهي بحدّ ذاتها عبادة عظيمة';

  @override
  String get qadhaCompleteLabel => 'اكتمل!';

  @override
  String get qadhaStatPrayed => 'تم قضاؤها';

  @override
  String get qadhaStatRemaining => 'المتبقّية';

  @override
  String get qadhaStatTotal => 'الإجمالي';

  @override
  String get qadhaPlusFullDay => '+1 يوم كامل (الصلوات الخمس)';

  @override
  String get qadhaBreakdownUpper => 'تفصيل الصلوات';

  @override
  String get qadhaAutoAddedNotice =>
      'الصلوات الفائتة في المتابع الرئيسي تُضاف هنا تلقائيًا.';

  @override
  String qadhaCountRemaining(int count) {
    return 'متبقٍ $count';
  }

  @override
  String get qadhaIPrayedBtn => 'صلّيتها';

  @override
  String get qadhaReestimateBtn => 'إعادة التقدير';

  @override
  String get qadhaEncouragementNote => 'كل صلاة تقضيها تقرّبك إلى الله خطوة';

  @override
  String get qadhaManualTitle => 'إدخال الصلوات الفائتة';

  @override
  String get qadhaManualSub => 'أدخِل أقرب تقدير لكل صلاة';

  @override
  String get qadhaLockStartBtn => 'حفظ وبدء المتابعة';

  @override
  String get qadhaResetDialogTitle => 'إعادة ضبط متابعة القضاء؟';

  @override
  String get qadhaResetDialogBody =>
      'سيؤدي هذا إلى مسح جميع بيانات القضاء.\nستحتاج إلى إعدادها من جديد.';

  @override
  String get interruptPauseReflect => 'توقّف وتأمّل';

  @override
  String interruptOpeningApp(String appName) {
    return 'فتح $appName';
  }

  @override
  String get interruptGentleMsg => 'خُذ لحظة للتأمّل قبل التصفّح.';

  @override
  String interruptModerateMsg(int count) {
    return 'هذه المرة رقم $count اليوم.\nلنذكر الله أولًا.';
  }

  @override
  String interruptFirmMsg(int count) {
    return 'فتحتَ التطبيق $count مرات اليوم.\nوقتك ثمين.';
  }

  @override
  String interruptStrongMsg(int count) {
    return '$count محاولة فتح اليوم.\nتأمّل هل ينسجم هذا مع أهدافك.';
  }

  @override
  String get interruptTimeBalance => 'ميزان وقتك اليوم';

  @override
  String get interruptIslamicLabel => 'العبادة والذكر';

  @override
  String get interruptSocialLabel => 'التواصل';

  @override
  String interruptAheadOnDeen(int minutes) {
    return 'متقدّم بـ $minutes د في وقت الطاعة';
  }

  @override
  String interruptBehindOnDeen(int minutes) {
    return 'متأخّر بـ $minutes د عن وقت الطاعة';
  }

  @override
  String get interruptDhikrToUnlock => 'اذكر الله للفتح';

  @override
  String get interruptTapSubhanAllah => 'اضغط لتسبيح «سبحان الله»';

  @override
  String get interruptTapLabel => 'تسبيح';

  @override
  String get interruptMashaAllahProceed => 'ما شاء الله! يمكنك المتابعة الآن.';

  @override
  String get interruptBreathingTitle => 'تمرين التنفّس';

  @override
  String get interruptBreatheIn => 'شهيق';

  @override
  String get interruptBreatheOut => 'زفير';

  @override
  String interruptCycleProgress(int current, int total) {
    return 'الدورة $current من $total';
  }

  @override
  String get interruptCompleteCheck => 'مكتمل ✓';

  @override
  String get interruptStartBreathing => 'ابدأ التنفّس';

  @override
  String interruptContinueToApp(String appName) {
    return 'المتابعة إلى $appName';
  }

  @override
  String get interruptCompleteDhikrFirst => 'أتمّ الذكر للمتابعة';

  @override
  String get interruptMashaAllahExclaim => 'ما شاء الله!';

  @override
  String interruptCompletedDhikrCount(int count) {
    return 'أتممتَ $count تسبيحة';
  }

  @override
  String get interruptEarnedMindfully => 'نِلت وقتك بوعي وحضور قلب.';

  @override
  String get dhikrSectionTitle => 'الذِّكْر';

  @override
  String get dhikrSetTarget => 'تحديد الهدف';

  @override
  String get dhikrHowManyPerRound => 'كم مرة في كل جولة؟';

  @override
  String get dhikrTapToCount => 'اضغط للعَدّ';

  @override
  String get dhikrAnalyticsTitle => 'إحصاءات الذكر';

  @override
  String dhikrAnalyticsSub(String total, int streak) {
    return '$total إجمالاً · سلسلة $streak يوم';
  }

  @override
  String get calTaskToday => 'اليوم';

  @override
  String get calTaskAdd => 'إضافة مهمة';

  @override
  String get calTaskEdit => 'تعديل المهمة';

  @override
  String get calTaskDelete => 'حذف المهمة';

  @override
  String get calTaskSave => 'حفظ';

  @override
  String get calTaskCancel => 'إلغاء';

  @override
  String get weeklyBarakahTitle => 'تقرير البركة الأسبوعية';

  @override
  String get weeklyBarakahShare => 'شارك تقدّمك';

  @override
  String get yearDotsSwipeToExit => 'اسحب للأسفل للخروج';

  @override
  String yearDotsDay(int n) {
    return 'يوم $n';
  }

  @override
  String get yearDotsToday => 'اليوم';

  @override
  String get yearDotsColor => 'اللَّوْن';

  @override
  String get donationUpiTitle => 'التبرع عبر UPI';

  @override
  String get donationUpiInstructions =>
      'استخدم هذا المعرّف في تطبيق UPI الذي تفضّله لدعم أبو بكر.';

  @override
  String get donationUpiCopied => 'تم نسخ معرّف UPI';

  @override
  String get donationCopyUpi => 'نسخ معرّف UPI';

  @override
  String get donationKofiError => 'تعذّر فتح Ko-fi. يُرجى المحاولة مجددًا.';

  @override
  String get donationSupportTitle => 'دعم سكون';

  @override
  String get donationHeading => 'ساعدني على مواصلة تطوير سكون';

  @override
  String get donationDeveloperMessage =>
      'طوّرت سكون ليجمع القرآن وأدوات الصلاة وشاشة رئيسية أكثر هدوءًا في مكان واحد. إن وجدت فيه نفعًا، فإن تبرّعك، مهما كان مقداره، يساعدني على إصلاح الأخطاء ومواصلة تحديث التطبيق.';

  @override
  String get donationDeveloperSignature => '— أبو بكر، مطوّر سكون';

  @override
  String get donationGiveUpi => 'التبرع باستخدام UPI';

  @override
  String get donationGiveKofi => 'الدعم عبر Ko-fi';

  @override
  String get donationVoluntaryNotice =>
      'اختر المبلغ الذي يناسبك. التبرعات اختيارية وغير قابلة للاسترداد.';

  @override
  String get donationReadFullVerse => 'قراءة الآية كاملة على Quran.com';

  @override
  String get donationVerseTitle => 'البقرة ٢:١٩٥';

  @override
  String get donationVerseBrowserError =>
      'تعذّر فتح Quran.com. تحقّق من اتصالك بالإنترنت.';

  @override
  String get donationOpenVerseBrowser => 'فتح الآية في المتصفح';

  @override
  String get usagePermissionNeeded => 'يلزم منح الإذن';

  @override
  String get usagePermissionExplanation =>
      'يحتاج مؤقّت التطبيقات (الوضع الدقيق) إلى إذن «الوصول إلى بيانات الاستخدام» لمعرفة التطبيق المفتوح وتطبيق الحدود الزمنية التي تحدّدها.\n\nاضغط على «منح الإذن»، ثم ابحث عن سكون وفعّل الإذن.';

  @override
  String get updateAvailableTitle => 'يتوفر تحديث';

  @override
  String get updateAvailableBody => 'يتوفر إصدار جديد من سكون لانشر.';

  @override
  String get updateBackgroundBody =>
      'سيُنزل التحديث في الخلفية بينما تواصل استخدام التطبيق.';

  @override
  String get updateAction => 'تحديث';

  @override
  String get updateReadyTitle => 'التحديث جاهز';

  @override
  String get updateDownloadedBody => 'تم تنزيل التحديث بنجاح.';

  @override
  String get updateRestartBody => 'أعِد تشغيل التطبيق لتطبيق التحديث.';

  @override
  String get updateRestartAction => 'إعادة التشغيل الآن';

  @override
  String get permissionsDetail1 => 'الموقع · مواقيت الصلاة';

  @override
  String get permissionsDetail2 => 'التنبيهات · التذكير بالصلاة';

  @override
  String get permissionsDetail3 => 'جدولة دقيقة';

  @override
  String get permissionsDetail4 =>
      'الظهور فوق التطبيقات · وضع الكهف وحظر التطبيقات';

  @override
  String get permissionsDetail5 => 'مؤقّت التطبيقات · إحصاءات الاستخدام';

  @override
  String get permissionsDetail6 => 'كتم التنبيهات أثناء وضع الكهف';

  @override
  String get permissionsDetail7 => 'موثوقية العمل في الخلفية';

  @override
  String get permissionsDetail8 => 'صوت أذان مخصّص';

  @override
  String get eventNew => 'حدث جديد';

  @override
  String get eventTitleHint => 'عنوان الحدث';

  @override
  String get eventDescriptionHint => 'الوصف (اختياري)';

  @override
  String get eventDate => 'التاريخ';

  @override
  String get eventAllDay => 'طوال اليوم';

  @override
  String get eventAddTime => 'إضافة وقت محدّد';

  @override
  String get eventStart => 'البداية';

  @override
  String get eventEnd => 'النهاية';

  @override
  String get eventOptional => '(اختياري)';

  @override
  String get eventColor => 'اللون';

  @override
  String get eventCreate => 'إنشاء الحدث';

  @override
  String get dhikrAnalyticsLabel => 'الإحصاءات';

  @override
  String dhikrDayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '🔥 $count يوم من المواظبة',
      many: '🔥 $count يومًا من المواظبة',
      few: '🔥 $count أيام من المواظبة',
      two: '🔥 يومان من المواظبة',
      one: '🔥 يوم واحد من المواظبة',
      zero: 'لم تبدأ سلسلة المواظبة بعد',
    );
    return '$_temp0';
  }

  @override
  String get calendarAddDayTask => 'إضافة مهمة لهذا اليوم';

  @override
  String get calendarFridaySunnahs => 'سنن الجمعة';

  @override
  String get calendarTask => 'مهمة';

  @override
  String get calendarTaskHint => 'مثل: قراءة القرآن، الاتصال بالوالدين...';

  @override
  String get bismillahTransliteration => 'بسم الله';

  @override
  String get bismillahMeaning => 'بسم الله';

  @override
  String get dashboardDeenMode => 'وضع العبادة';

  @override
  String get dashboardDeenDndAccess => 'إذن عدم الإزعاج';

  @override
  String get dashboardDeenDndExplanation =>
      'يحتاج وضع العبادة إلى إذن «عدم الإزعاج» لكتم جميع الإشعارات.\n\nابحث عن «سكون» وفعّل الإذن.';

  @override
  String get dashboardGrantPermission => 'منح الإذن';

  @override
  String get dashboardDeenAlreadyLeaving => 'هل ستغادر الآن؟';

  @override
  String get dashboardDeenStay => 'البقاء في وضع العبادة';

  @override
  String get dashboardKeepGoing => 'واصل';

  @override
  String get dashboardBeautifulSession => 'جلسة طيبة!';

  @override
  String get dashboardStayMore => 'البقاء قليلًا';

  @override
  String get dashboardDeenFocus => 'بلا مشتتات · تركيز تام';

  @override
  String get dashboardVerseMoment => 'آية للتدبر';

  @override
  String get dashboardTafseer => 'التفسير';

  @override
  String get dashboardDhikrCounter => 'عداد الذكر';

  @override
  String get dashboardTarget => 'الهدف';

  @override
  String get dashboardIslamicHub => 'الواحة الإسلامية';

  @override
  String get dashboardPhoneCall => 'المكالمات';

  @override
  String get dashboardCallsAvailable =>
      'إجراء المكالمات واستقبالها متاح دائمًا';

  @override
  String get dashboardDial => 'اتصال';

  @override
  String get dashboardLeaveDeen => 'مغادرة وضع العبادة';

  @override
  String get dashboardRead => 'قراءة';

  @override
  String get dashboardDhikrAnalyticsIntro =>
      'تابع رحلتك مع الذكر بإحصاءات مفصلة\nوإنجازاتك';

  @override
  String get dashboardRememberAllah => 'اذكر الله دائمًا';

  @override
  String get dashboardWeeklyActivity => 'النشاط الأسبوعي';

  @override
  String get dashboardDhikrBreakdown => 'تفصيل الأذكار';

  @override
  String get dashboardNextMilestone => 'الإنجاز القادم';

  @override
  String get dashboardTotalDhikrUpper => 'مجموع الأذكار';

  @override
  String get dashboardGoalsMet => 'الأهداف المحققة';

  @override
  String get dashboardDhikrSaveStreak =>
      'سجّل أذكارك اليوم للحفاظ على استمراريتك';

  @override
  String get dashboardWeeklyEstimate => 'التقدير الأسبوعي';

  @override
  String get dashboardDailyAverage => 'المتوسط اليومي';

  @override
  String get dashboardAllMilestones => 'اكتملت جميع الإنجازات';

  @override
  String get dashboardNextMilestoneUpper => 'الإنجاز القادم';

  @override
  String get dashboardYearStats => 'إحصاءات السنة';

  @override
  String get dashboardActiveDays => 'الأيام النشطة';

  @override
  String get dashboardYearTotal => 'مجموع السنة';

  @override
  String get dashboardBestDay => 'أفضل يوم';

  @override
  String get dashboardDhikrYearHint =>
      'كلما زاد سطوع النقطة زاد ذكرك في ذلك اليوم. واظب على الذكر لتملأ سنتك.';

  @override
  String get dashboardNames99 => 'أسماء الله الحسنى';

  @override
  String get dashboardDuas => 'الأدعية';

  @override
  String get dashboardMorningAdhkar => 'أذكار الصباح';

  @override
  String get dashboardEveningAdhkar => 'أذكار المساء';

  @override
  String get dashboardTapIncrement => 'اضغط لإضافة ١';

  @override
  String get dashboardAsmaHusna => 'أسماء الله الحسنى';

  @override
  String get dashboardPropheticDuas => 'الأدعية النبوية';

  @override
  String get dashboardAuthenticSupplications => 'أدعية مأثورة';

  @override
  String get dashboardMilestone => 'إنجاز';

  @override
  String get dashboardFirstStep => 'الخطوة الأولى';

  @override
  String get dashboardFirstDhikr => 'سجّل أول ذكر لك';

  @override
  String get dashboardCenturyClub => 'نادي المائة';

  @override
  String get dashboardReach100 => 'بلوغ مجموع ١٠٠ ذكر';

  @override
  String get dashboardWeekWarrior => 'أسبوع من المثابرة';

  @override
  String get dashboardGoalGetter => 'محقق الأهداف';

  @override
  String get dashboardComplete10Targets => 'حقق هدفك اليومي ١٠ مرات';

  @override
  String get dashboardDevoted => 'مواظب';

  @override
  String get dashboardReach1000 => 'بلوغ مجموع ١٬٠٠٠ ذكر';

  @override
  String get dashboardMonthMaster => 'شهر من المثابرة';

  @override
  String get dashboardRisingStar => 'نجم صاعد';

  @override
  String get dashboardReach10000 => 'بلوغ مجموع ١٠٬٠٠٠ ذكر';

  @override
  String get dashboardDhikrMaster => 'الذاكر المثابر';

  @override
  String get dashboardReach100000 => 'بلوغ مجموع ١٠٠٬٠٠٠ ذكر';

  @override
  String get dashboardFortyDuas => '٤٠ دعاءً';

  @override
  String get dashboardEssentialSupplications => 'أدعية جامعة';

  @override
  String get dashboardDuaCopied => 'تم نسخ الدعاء';

  @override
  String get dashboardCopy => 'نسخ';

  @override
  String get dashboardTapRead => 'اضغط للقراءة';

  @override
  String get dashboardFortyHadiths => '٤٠ حديثًا';

  @override
  String get dashboardPropheticWisdom => 'من هدي النبي ﷺ';

  @override
  String get dashboardHadithCopied => 'تم نسخ الحديث';

  @override
  String get dashboardShare => 'مشاركة';

  @override
  String get dashboardTapTranslation => 'اضغط لقراءة الترجمة';

  @override
  String get dashboardQadhaEstimation => 'تقدير الصلوات الفائتة';

  @override
  String get dashboardAlwaysPrayed => 'أصلي بانتظام دائمًا';

  @override
  String get dashboardLastYear => 'منذ سنة';

  @override
  String get dashboardStartedRecently => 'بدأت مؤخرًا';

  @override
  String get dashboardLast3Years => 'منذ سنتين إلى ٣ سنوات';

  @override
  String get dashboardFewYearsAgo => 'منذ بضع سنوات';

  @override
  String get dashboardLast5Years => 'منذ ٥ سنوات';

  @override
  String get dashboardHalfDecade => 'نصف عقد';

  @override
  String get dashboardMore5Years => 'منذ أكثر من ٥ سنوات';

  @override
  String get dashboardLongTime => 'منذ مدة طويلة';

  @override
  String get dashboardEnterExactYears => 'أدخل عدد السنوات';

  @override
  String get dashboardQadhaWhen => 'متى بدأت\nالمحافظة على الصلاة؟';

  @override
  String get dashboardQadhaWhenHint =>
      'فكّر في الوقت الذي بدأت فيه المحافظة على الصلوات الخمس يوميًا.';

  @override
  String get dashboardQadhaNone => 'ما شاء الله! لا توجد صلوات فائتة لقضائها.';

  @override
  String get dashboardYearsNotPraying => 'سنوات انقطاعك عن الصلاة';

  @override
  String get dashboardRarely => 'نادرًا';

  @override
  String get dashboardMissedFew => 'فاتتني صلوات قليلة متفرقة';

  @override
  String get dashboardSometimes => 'أحيانًا';

  @override
  String get dashboardMissedRegular => 'فاتتني صلوات متكررة، لكن ليس يوميًا';

  @override
  String get dashboardOften => 'كثيرًا';

  @override
  String get dashboardMissedMost => 'فاتتني معظم الصلوات';

  @override
  String get dashboardAlmostAll => 'معظمها تقريبًا';

  @override
  String get dashboardRarelyPrayed => 'نادرًا ما كنت أصلي في تلك الفترة';

  @override
  String get dashboardQadhaFrequency => 'قبل ذلك، كم مرة\nكانت تفوتك الصلاة؟';

  @override
  String get dashboardQadhaHonesty =>
      'كن صادقًا مع نفسك. نحن هنا لمساعدتك دون أحكام.';

  @override
  String get dashboardConservative => 'تقدير أقل';

  @override
  String get dashboardLowerEstimate => 'عدد أقل لتبدأ بما تطيق';

  @override
  String get dashboardBalanced => 'متوازن';

  @override
  String get dashboardMiddleEstimate => 'موصى به — تقدير متوسط';

  @override
  String get dashboardStrict => 'تقدير احتياطي';

  @override
  String get dashboardHigherEstimate => 'عدد أكبر للاحتياط';

  @override
  String get dashboardQadhaChooseStyle => 'اختر طريقة\nالتقدير';

  @override
  String get dashboardQadhaStyleHint =>
      'يحدد هذا عدد الصلوات المقدّر. يمكنك تغييره لاحقًا.';

  @override
  String get dashboardRecommended => 'موصى به';

  @override
  String get dashboardPrayersLower => 'صلاة';

  @override
  String get dashboardEstimatedQadha => 'الصلوات الفائتة المقدّرة';

  @override
  String get dashboardYears => 'السنوات';

  @override
  String get dashboardFrequency => 'التكرار';

  @override
  String get dashboardStyle => 'طريقة التقدير';

  @override
  String get dashboardQadhaEstimateNotice =>
      'هذا تقدير تقريبي فقط.\nوالأهم صدق نيتك.';

  @override
  String get dashboardAcceptEstimate => 'اعتماد التقدير';

  @override
  String get dashboardEditManually => 'تعديل يدوي';

  @override
  String get dashboardSavedVerses => 'الآيات المحفوظة';

  @override
  String get dashboardNoSavedVerses => 'لا توجد آيات محفوظة بعد';

  @override
  String get dashboardBookmarkHint =>
      'اضغط علامة الحفظ في\n«آية للتدبر» لحفظها';

  @override
  String get dashboardWidgets => 'الأدوات';

  @override
  String get dashboardDeenSummary => 'قرآن · ذكر · مكالمات فقط';

  @override
  String get dashboardSaved => 'المحفوظات';

  @override
  String get dashboardEditWidgets => 'تعديل الأدوات';

  @override
  String get dashboardWidgetsHint =>
      'فعّل الأدوات أو عطّلها لإظهارها أو إخفائها في لوحتك';

  @override
  String get dashboardCharityLog => 'سجل الصدقات';

  @override
  String get dashboardTotalCharity => 'مجموع الصدقات';

  @override
  String get dashboardEntries => 'السجلات';

  @override
  String get dashboardCharityHint => 'اضغط + لتسجيل صدقتك';

  @override
  String get dashboardLogCharity => 'تسجيل صدقة';

  @override
  String get dashboardCharityDescriptionHint =>
      'ما الذي تبرعت به؟ (مثل التبرع لمسجد)';

  @override
  String get dashboardAmount => 'المبلغ';

  @override
  String get dashboardCategoryUpper => 'الفئة';

  @override
  String get dashboardSupportSukoonCharity => 'ادعم سكون بصدقة جارية';

  @override
  String get dashboardSaveEntry => 'حفظ السجل';

  @override
  String get dashboardAllCharityEntries => 'جميع الصدقات';

  @override
  String get dashboardDuaUpper => 'دعاء';

  @override
  String get dashboardArabicUpper => 'العربية';

  @override
  String get dashboardTapSeeTranslation => 'اضغط لعرض الترجمة';

  @override
  String get dashboardTranslationUpper => 'الترجمة';

  @override
  String get dashboardTapSeeArabic => 'اضغط لعرض النص العربي';

  @override
  String get dashboardFastingTimes => 'أوقات الصيام';

  @override
  String get dashboardUnavailable => 'غير متاح';

  @override
  String get dashboardFetchingTimes => 'جارٍ جلب الأوقات…';

  @override
  String get dashboardFastingDone => 'انتهى';

  @override
  String get dashboardLoadingFasting => 'جارٍ تحميل أوقات الصيام…';

  @override
  String get dashboardQuickNote => 'ملاحظة سريعة';

  @override
  String get dashboardWriteNote => 'اكتب ملاحظتك…';

  @override
  String get dashboardPreparingOffline => 'جارٍ تجهيز المحتوى دون اتصال…';

  @override
  String get dashboardOfflinePending => 'المحتوى دون اتصال غير مكتمل';

  @override
  String get dashboardOfflineContent => 'المحتوى دون اتصال';

  @override
  String get dashboardHadiths => 'الأحاديث';

  @override
  String get dashboardDownloaded => 'تم التنزيل';

  @override
  String get dashboardPending => 'قيد الانتظار';

  @override
  String get dashboardPreparing => 'جارٍ التجهيز…';

  @override
  String get dashboardStartDownload => 'بدء التنزيل';

  @override
  String get dashboardRedownloadAll => 'إعادة تنزيل الكل';

  @override
  String get dashboardJustNow => 'الآن';

  @override
  String get dashboardAllSurahs => 'جميع السور الـ١١٤';

  @override
  String get dashboardNotDownloaded => 'لم يُنزّل';

  @override
  String get dashboardDownload => 'تنزيل';

  @override
  String get dashboardThanksSukoon => 'جزاك الله خيرًا لاستخدامك سكون';

  @override
  String get dashboardRatingExplanation =>
      'يساعد تقييمك المسلمين على اكتشاف التطبيق. نقرأ كل مراجعة ونحسّن التطبيق بناءً على ملاحظاتك.';

  @override
  String get dashboardConstantlyImproving => 'نعمل باستمرار على التحسين';

  @override
  String get dashboardImproveQuranSeerah => 'تجربة أغنى للقرآن والسيرة';

  @override
  String get dashboardImproveFocus => 'مؤقتات تطبيقات وأدوات تركيز أذكى';

  @override
  String get dashboardImproveDhikrDua =>
      'المزيد من الأذكار والأدعية والمحتوى الإسلامي';

  @override
  String get dashboardImproveBugs => 'إصلاحات في كل تحديث';

  @override
  String get dashboardImproveFeedback =>
      'ملاحظاتك تسهم مباشرة في تطوير التطبيق';

  @override
  String get dashboardFeedbackFirst =>
      'هل تواجه مشكلة؟ أرسل ملاحظاتك أولًا، ونعمل على حلها سريعًا بإذن الله.';

  @override
  String get dashboardShareFeedback => 'إرسال ملاحظات';

  @override
  String get reviewFeedbackUnavailable =>
      'تعذّر فتح رابط الملاحظات. يُرجى المحاولة لاحقًا.';

  @override
  String get dashboardMaybeLater => 'ربما لاحقًا';

  @override
  String get dashboardUpgrade => 'ترقية';

  @override
  String get dashboardPremiumActive => 'الميزات المميزة مفعّلة';

  @override
  String get dashboardThanksSupport => 'شكرًا لدعمك!';

  @override
  String get dashboardPlan => 'الخطة';

  @override
  String get dashboardLifetimeFree => 'مدى الحياة — مجانًا';

  @override
  String get dashboardStatus => 'الحالة';

  @override
  String get dashboardAllUnlocked => 'جميع الميزات متاحة';

  @override
  String get dashboardAllUnlockedCheck => 'جميع الميزات متاحة ✓';

  @override
  String get dashboardUnlockAll => 'إتاحة جميع الميزات والسمات';

  @override
  String get dashboardPremiumActiveCheck => 'الميزات المميزة مفعّلة ✓';

  @override
  String get dashboardAllUnlockedFree => 'جميع الميزات متاحة — مجانًا دائمًا';

  @override
  String get dashboardPremiumFeature => 'ميزة مميزة';

  @override
  String get dashboardTapUnlock => 'اضغط للإتاحة';

  @override
  String get dashboardQadhaUpper => 'قضاء الصلوات';

  @override
  String get dashboardQadhaEnterEstimate => 'أدخل تقديرك للصلوات الفائتة';

  @override
  String get dashboardQadhaSetupHint =>
      'قدّر عدد الصلوات التي فاتتك منذ البلوغ، ثم ثبّت العدد لتتابع تقدمك.';

  @override
  String get dashboardQadhaAtLeastOne => 'أدخل عددًا لصلاة واحدة على الأقل';

  @override
  String get dashboardQadhaResetHint =>
      'يمكنك إعادة ضبط هذا لاحقًا من الإعدادات عند الحاجة.';

  @override
  String get dashboardLock => 'تثبيت';

  @override
  String get dashboardQadhaAllComplete => 'أكملت قضاء جميع الصلوات! ✨';

  @override
  String get dashboardQadhaClearWarning =>
      'سيؤدي هذا إلى مسح بيانات القضاء، وستحتاج إلى إعدادها من جديد.';

  @override
  String get dashboardRamadanMubarak => 'رمضان مبارك';

  @override
  String get dashboardTaraweeh => 'التراويح';

  @override
  String get dashboardPrayedCheck => 'صليت ✓';

  @override
  String get dashboardTapMark => 'اضغط للتسجيل';

  @override
  String get dashboardFasting => 'الصيام';

  @override
  String get dashboardKeptCheck => 'صمت ✓';

  @override
  String get dashboardPossibleQadr => 'ليلة يُرجى أن تكون ليلة القدر!';

  @override
  String get dashboardQadr => 'ليلة القدر';

  @override
  String get dashboardOpenDeen => 'فتح وضع العبادة';

  @override
  String get dashboardSeekOddNights => 'تحرّها في الليالي الوترية';

  @override
  String get dashboardFast => 'الصوم';

  @override
  String get dashboardGuardian => 'مثابر';

  @override
  String get dashboardSeeker => 'ساعٍ';

  @override
  String get dashboardMindful => 'يقظ';

  @override
  String get dashboardBeginner => 'مبتدئ';

  @override
  String get dashboardDhikr => 'الذكر';

  @override
  String get dashboardPrayers => 'الصلوات';

  @override
  String get dashboardIslamicTime => 'وقت العبادة';

  @override
  String get dashboardTimeSaved => 'الوقت الموفر';

  @override
  String get dashboardCalculatingBarakah => 'جارٍ إعداد تقريرك…';

  @override
  String get dashboardWeeklyBarakah => 'بركة الأسبوع';

  @override
  String get dashboardKeepItGoing => 'واصل تقدمك!';

  @override
  String get libraryNoVersesAvailable => 'لا توجد آيات متاحة';

  @override
  String get libraryCopyVerse => 'نسخ الآية';

  @override
  String get libraryTafseer => 'التفسير';

  @override
  String get libraryJumpToVerse => 'الانتقال إلى آية';

  @override
  String get libraryPlayRecitation => 'تشغيل التلاوة';

  @override
  String get libraryAudioNotAvailableForThisSurah =>
      'الصوت غير متاح لهذه السورة';

  @override
  String get libraryFailedToLoadAudioRecitation => 'تعذّر تحميل التلاوة';

  @override
  String get libraryReadingGoal => 'هدف القراءة: ';

  @override
  String get libraryClassic => 'تقليدي';

  @override
  String get libraryMushaf => 'مصحف';

  @override
  String get libraryAppTheme => 'مظهر التطبيق';

  @override
  String get libraryMasterTheme => 'السمة الرئيسية';

  @override
  String get libraryPickTheVisualPersonality => 'اختر النمط البصري';

  @override
  String get libraryAppearanceMode => 'وضع المظهر';

  @override
  String get libraryChooseHowLightDarkShouldApply =>
      'اختر كيفية تطبيق الوضع الفاتح أو الداكن';

  @override
  String get libraryErrorLoadingQuran => 'تعذّر تحميل القرآن';

  @override
  String get libraryAllSurahs => 'جميع السور';

  @override
  String get libraryAlQuran => 'القرآن الكريم';

  @override
  String get libraryReadHistory => 'سجل القراءة';

  @override
  String get libraryFrequentlyRead => 'الأكثر قراءة';

  @override
  String get libraryMeccan => 'مكية';

  @override
  String get libraryMedinan => 'مدنية';

  @override
  String get libraryTryChapterNameAlKahfOrChapterVerse2188 =>
      'ابحث باسم السورة (الكهف) أو برقم السورة والآية (2:188)';

  @override
  String get librarySearchTheQuranByNameOrVerse =>
      'ابحث في القرآن باسم السورة أو برقم الآية';

  @override
  String get libraryRecentSearches => 'عمليات البحث الأخيرة';

  @override
  String get libraryVerse => 'آية';

  @override
  String get libraryChapterName => 'اسم السورة';

  @override
  String get libraryNoResults => 'لا توجد نتائج';

  @override
  String get libraryTRANSLATION => 'الترجمة';

  @override
  String get libraryAUDIORECITATION => 'التلاوة الصوتية';

  @override
  String get libraryREADING => 'القراءة';

  @override
  String get libraryOFFLINEDOWNLOADS => 'التنزيلات دون اتصال';

  @override
  String get libraryShowTranslation => 'إظهار الترجمة';

  @override
  String get libraryDisplayVerseTranslationBelowArabic =>
      'عرض ترجمة معاني الآية أسفل النص العربي';

  @override
  String get libraryQuranSettings => 'إعدادات القرآن';

  @override
  String get libraryTranslationLanguage => 'لغة الترجمة';

  @override
  String get librarySelectTheLanguageForQuranTranslation =>
      'اختر لغة ترجمة معاني القرآن';

  @override
  String get libraryNoLanguagesAvailable => 'لا توجد لغات متاحة';

  @override
  String get libraryRTL => 'من اليمين إلى اليسار';

  @override
  String get libraryCouldNotLoadLanguages => 'تعذّر تحميل اللغات';

  @override
  String get libraryAudioReciter => 'القارئ';

  @override
  String get libraryChooseYourPreferredQuranReciter =>
      'اختر قارئ القرآن المفضّل لديك';

  @override
  String get libraryCouldNotLoadReciters => 'تعذّر تحميل القراء';

  @override
  String get libraryArabicFont => 'الخط العربي';

  @override
  String get libraryChooseYourPreferredQuranArabicFont =>
      'اختر الخط العربي المفضّل لعرض القرآن';

  @override
  String get libraryTafseerEdition => 'كتاب التفسير';

  @override
  String get libraryChooseYourPreferredTafseerCommentary =>
      'اختر كتاب التفسير المفضّل لديك';

  @override
  String get libraryCouldNotLoadEditions => 'تعذّر تحميل كتب التفسير';

  @override
  String get librarySomeSurahsFailedTapToRetry =>
      'تعذّر تنزيل بعض السور. اضغط للمحاولة مجددًا.';

  @override
  String get libraryDownloadTranslationsToReadTheQuranOfflineInAnyLanguage =>
      'نزّل ترجمات المعاني لقراءة القرآن دون اتصال بأي لغة متاحة.';

  @override
  String
  get libraryThisWillRemoveTheOfflineTranslationYouCanReDownloadItLater =>
      'ستُحذف الترجمة المحفوظة دون اتصال. يمكنك تنزيلها مجددًا لاحقًا.';

  @override
  String get libraryCopiedToClipboard => 'نُسخ إلى الحافظة';

  @override
  String get libraryTafseerNotAvailable => 'التفسير غير متاح';

  @override
  String get libraryTrySelectingADifferentEditionInSettings =>
      'جرّب اختيار كتاب تفسير آخر من الإعدادات';

  @override
  String get libraryCouldNotLoadTafseer => 'تعذّر تحميل التفسير';

  @override
  String get libraryCheckYourInternetConnection => 'تحقّق من اتصالك بالإنترنت';

  @override
  String get libraryChooseTafseer => 'اختيار التفسير';

  @override
  String get librarySearchSurahNameOr2188 => 'ابحث باسم السورة أو اكتب 2:188';

  @override
  String get libraryDuasAdhkar => 'الأدعية والأذكار';

  @override
  String get librarySupplicationsFromQuranSunnah => 'أدعية من القرآن والسنة';

  @override
  String get librarySelectACategory => 'اختر قسمًا';

  @override
  String get librarySahih => 'صحيح';

  @override
  String get libraryCouldNotLoadChapters => 'تعذّر تحميل الأبواب';

  @override
  String get libraryLoadingChapters => 'جارٍ تحميل الأبواب…';

  @override
  String get libraryFailedToLoadChapters => 'تعذّر تحميل الأبواب';

  @override
  String get libraryAllHadiths => 'جميع الأحاديث';

  @override
  String get libraryCouldNotLoadHadiths => 'تعذّر تحميل الأحاديث';

  @override
  String get libraryNoHadithsFound => 'لم يُعثر على أحاديث';

  @override
  String get libraryCheckYourConnectionAndTryAgain =>
      'تحقّق من اتصالك وحاول مجددًا';

  @override
  String get libraryTryADifferentFilter => 'جرّب تصفية أخرى';

  @override
  String get libraryRetryLoadingMore => 'إعادة محاولة تحميل المزيد';

  @override
  String get libraryLoadMore => 'تحميل المزيد';

  @override
  String get libraryLoadingHadiths => 'جارٍ تحميل الأحاديث…';

  @override
  String get libraryFailedToLoadHadiths => 'تعذّر تحميل الأحاديث';

  @override
  String get libraryTryAgain => 'حاول مجددًا';

  @override
  String get libraryTransliteration => 'النطق بالحروف اللاتينية';

  @override
  String get libraryTranslation => 'الترجمة';

  @override
  String get librarySource => 'المصدر: ';

  @override
  String get libraryBenefitReward => 'الفضل والثواب';

  @override
  String get librarySwipeForMore => 'اسحب لعرض المزيد';

  @override
  String get libraryNoDuasFound => 'لم يُعثر على أدعية';

  @override
  String get libraryTryAnotherCategory => 'جرّب قسمًا آخر';

  @override
  String get librarySearchHadithOrDua => 'ابحث عن حديث أو دعاء…';

  @override
  String get libraryCopy => 'نسخ';

  @override
  String get libraryShare => 'مشاركة';

  @override
  String get libraryLoadingHadithsAlt => 'جارٍ تحميل الأحاديث…';

  @override
  String get libraryAllGrades => 'جميع الدرجات';

  @override
  String get libraryHasan => 'حسن';

  @override
  String get libraryTypeToSearch => 'اكتب للبحث…';

  @override
  String get librarySearching => 'جارٍ البحث…';

  @override
  String get libraryNoResultsFound => 'لا توجد نتائج';

  @override
  String get libraryNarrator => 'الراوي';

  @override
  String get libraryArabicText => 'النص العربي';

  @override
  String get libraryArabicTextCopied => 'نُسخ النص العربي';

  @override
  String get libraryCopyArabic => 'نسخ النص العربي';

  @override
  String get libraryTranslationCopied => 'نُسخت الترجمة';

  @override
  String get libraryCopyTranslation => 'نسخ الترجمة';

  @override
  String get libraryCopyAll => 'نسخ الكل';

  @override
  String get libraryArabicCopied => 'نُسخ النص العربي';

  @override
  String get libraryReferenceCopied => 'نُسخ المرجع';

  @override
  String get libraryCopyReference => 'نسخ المرجع';

  @override
  String get librarySaveToCollection => 'حفظ في مجموعة';

  @override
  String get librarySearch => 'بحث…';

  @override
  String get libraryShowArabic => 'إظهار النص العربي';

  @override
  String get libraryHide => 'إخفاء';

  @override
  String get libraryHideReward => 'إخفاء الفضل';

  @override
  String get libraryShowReward => 'إظهار الفضل';

  @override
  String get libraryNoBookmarksYet => 'لا توجد إشارات مرجعية بعد';

  @override
  String get libraryErrorLoadingData => 'تعذّر تحميل البيانات';

  @override
  String get librarySearchAlt => 'بحث…';

  @override
  String get libraryNoSavedDuasYet => 'لا توجد أدعية محفوظة بعد';

  @override
  String get libraryNoEntries => 'لا توجد عناصر';

  @override
  String get libraryCopied => 'تم النسخ ✓';

  @override
  String get libraryRewardVirtue => 'الثواب والفضل';

  @override
  String get libraryFailedToLoadData => 'تعذّر تحميل البيانات';

  @override
  String get libraryHisnulMuslimFortressOfTheMuslim => 'حصن المسلم';

  @override
  String get libraryCATEGORIES => 'الأقسام';

  @override
  String get libraryMySavedDuas => 'أدعيتي المحفوظة';

  @override
  String get libraryChapters => 'الفصول';

  @override
  String get libraryContentComingSoonStayTuned =>
      'سيُضاف المحتوى قريبًا، ترقّبوا المزيد!';

  @override
  String get libraryTheme => 'السمة';

  @override
  String get libraryContinueReading => 'متابعة القراءة';

  @override
  String get libraryNoContentAvailable => 'لا يوجد محتوى متاح.';

  @override
  String get libraryContents => 'المحتويات';

  @override
  String get libraryContentComingSoon => 'المحتوى قريبًا';

  @override
  String get libraryWeAreCurrentlyAddingMoreChaptersCheckBackSoon =>
      'نعمل على إضافة المزيد من الفصول.\nعُد قريبًا.';

  @override
  String get libraryBackToChapters => 'العودة إلى الفصول';

  @override
  String get libraryTESTYOURSELF => 'اختبر معلوماتك';

  @override
  String get libraryExcellentMastery => 'إتقان ممتاز!';

  @override
  String get libraryGoodUnderstanding => 'فهم جيد!';

  @override
  String get libraryKeepStudyingYouLlGetThere => 'واصل التعلّم، ستصل إلى هدفك!';

  @override
  String get libraryRetryQuiz => 'إعادة الاختبار';

  @override
  String get libraryComingSoon => 'قريبًا';

  @override
  String get libraryRelease => 'أفلت';

  @override
  String get libraryPullUpForNextUnit =>
      'اسحب للأعلى للانتقال إلى الوحدة التالية';

  @override
  String get libraryBookmark => 'إضافة إشارة مرجعية';

  @override
  String get librarySUMMARY => 'الملخص';

  @override
  String get libraryKEYLEARNINGS => 'أبرز الدروس';

  @override
  String get libraryCOMPREHENSION => 'الاستيعاب';

  @override
  String get libraryGoodUnderstandingAlt => 'فهم جيد.';

  @override
  String get libraryKeepStudyingYouWillGetThere =>
      'واصل التعلّم، ستصل إلى هدفك.';

  @override
  String get libraryReadingTheme => 'سمة القراءة';

  @override
  String get libraryAppliesAcrossTheWholeLibrary =>
      'تُطبّق على المكتبة بأكملها';

  @override
  String get libraryReadingSettings => 'إعدادات القراءة';

  @override
  String get libraryLineSpacing => 'تباعد الأسطر';

  @override
  String get libraryComfortable => 'مريح';

  @override
  String get libraryRelaxed => 'واسع';

  @override
  String get libraryOriginal => 'الأصل';

  @override
  String get libraryHinglish => 'هينغليش';

  @override
  String get libraryRomanUrdu => 'الأردية بالحروف اللاتينية';

  @override
  String get libraryReadingLanguage => 'لغة القراءة';

  @override
  String get libraryAppliesAcrossTheWholeBook => 'تُطبّق على الكتاب بأكمله';

  @override
  String get libraryMorningEvening => 'الصباح والمساء';

  @override
  String get libraryDailyMorningAndEveningRemembrance =>
      'أذكار الصباح والمساء اليومية';

  @override
  String get libraryProtection => 'التحصين';

  @override
  String get librarySeekingAllahSProtection => 'طلب الحفظ من الله';

  @override
  String get libraryAfterSalah => 'بعد الصلاة';

  @override
  String get librarySupplicationsAfterPrayer => 'الأدعية بعد الصلاة';

  @override
  String get libraryRamadan => 'رمضان';

  @override
  String get libraryFastingSuhoorIftarLaylatulQadr =>
      'الصيام والسحور والإفطار وليلة القدر';

  @override
  String get libraryDaroodSalawat => 'الصلاة على النبي ﷺ';

  @override
  String get libraryBlessingsUponProphetMuhammad =>
      'الصلاة والسلام على النبي محمد ﷺ';

  @override
  String get libraryOtherBeneficialSupplications => 'أدعية نافعة متنوعة';

  @override
  String get libraryMorningAdhkar => 'أذكار الصباح';

  @override
  String get libraryEveningAdhkar => 'أذكار المساء';

  @override
  String get libraryAfterSalahAdhkar => 'الأذكار بعد الصلاة';

  @override
  String get libraryWakingUpSleeping => 'الاستيقاظ والنوم';

  @override
  String get libraryHomeFamily => 'المنزل والأسرة';

  @override
  String get libraryGeneralPraiseRepentance => 'الثناء والتوبة';

  @override
  String get libraryFoodDrink => 'الطعام والشراب';

  @override
  String get libraryTravelingMoving => 'السفر والتنقّل';

  @override
  String get libraryHardshipAnxiety => 'الشدّة والهمّ';

  @override
  String get libraryIllnessDeath => 'المرض والموت';

  @override
  String get libraryKnowledgeProtection => 'العلم والتحصين';

  @override
  String get libraryMosquePrayer => 'المسجد والصلاة';

  @override
  String get librarySocialInteractions => 'التعامل مع الناس';

  @override
  String get libraryDressAppearance => 'اللباس والمظهر';

  @override
  String get libraryToiletCleanliness => 'قضاء الحاجة والطهارة';

  @override
  String get libraryPaper => 'ورق';

  @override
  String get librarySepia => 'بني دافئ';

  @override
  String get libraryBlack => 'أسود';

  @override
  String get libraryNord => 'نورْد';

  @override
  String get libraryForest => 'غابة';

  @override
  String get libraryFollowDeviceSettings => 'اتباع إعدادات الجهاز';

  @override
  String get libraryAlwaysLight => 'فاتح دائمًا';

  @override
  String get libraryAlwaysDark => 'داكن دائمًا';

  @override
  String get libraryManuscriptWarmthClassicDefault =>
      'دفء المخطوطات، النمط التقليدي الافتراضي';

  @override
  String get libraryPastelModernTonesCalmAndClean =>
      'ألوان باستيل عصرية وهادئة ونقية';

  @override
  String get libraryNeonNightContrastModernAndFocused =>
      'تباين ليلي مضيء، عصري ويساعد على التركيز';

  @override
  String get libraryElegantAndSoftContrastPalette =>
      'لوحة ألوان أنيقة بتباين ناعم';

  @override
  String get libraryEarthyVintageContrastTheme =>
      'ألوان ترابية كلاسيكية متباينة';

  @override
  String get libraryDeveloperFavoriteNeutralPalette =>
      'لوحة ألوان محايدة محبّبة للمطوّرين';

  @override
  String get libraryTheMostAuthenticCollection => 'من أصحّ كتب الحديث';

  @override
  String get librarySecondMostAuthenticCollection =>
      'من أصحّ كتب الحديث بعد صحيح البخاري';

  @override
  String get libraryFocusedOnJurisprudence => 'يركّز على أحاديث الأحكام';

  @override
  String get libraryJurisprudenceCommentary => 'الأحكام وشرح الأحاديث';

  @override
  String get libraryStrictAuthenticationCriteria =>
      'معايير دقيقة في انتقاء الأحاديث';

  @override
  String get libraryComprehensiveLegalTraditions =>
      'مجموعة شاملة من أحاديث الأحكام';

  @override
  String get creditsText0 => 'المصادر والتراخيص';

  @override
  String get creditsText1 => '📖 نص القرآن وترجمة معانيه';

  @override
  String get creditsText2 =>
      'يتضمن هذا التطبيق نص القرآن وترجمات معانيه للقراءة والتدبّر.';

  @override
  String get creditsText3 => 'نص القرآن الكريم بالعربية';

  @override
  String get creditsText4 =>
      'مصدر النص العربي للقرآن مجموعات بيانات متاحة للملكية العامة بالرسم العثماني.';

  @override
  String get creditsText5 => 'الترجمة الإنجليزية';

  @override
  String get creditsText6 =>
      'ترجمة معاني القرآن إلى الإنجليزية مقدّمة من مصادر متاحة للملكية العامة.\n\nتُستخدم الترجمة لأغراض تعليمية وإيمانية.\n\nتنبيه: هذه ترجمة للمعاني ولا تغني عن النص العربي الأصلي.';

  @override
  String get creditsText7 => 'مصدر بيانات القرآن';

  @override
  String get creditsText8 =>
      'استُلهمت بنية بيانات القرآن وتنظيمها من مصادر إسلامية مفتوحة المصدر.\n\nنُقدّر إسهامات المجتمع المسلم العالمي في إتاحة بيانات القرآن للجميع.';

  @override
  String get creditsText9 => '🕌 مواقيت الصلاة';

  @override
  String get creditsText10 =>
      'يُعتمد على خدمة خارجية عبر واجهة برمجية لحساب مواقيت الصلاة بدقة.';

  @override
  String get creditsText11 => 'واجهة Aladhan لمواقيت الصلاة';

  @override
  String get creditsText12 =>
      'تُجلب مواقيت الصلاة من واجهة Aladhan ‏(api.aladhan.com).\n\nتوفّر هذه الخدمة العامة المجانية المواقيت وفق طرق حساب متعددة، منها الجمعية الإسلامية لأمريكا الشمالية، ورابطة العالم الإسلامي، والهيئة المصرية، وأم القرى.';

  @override
  String get creditsText13 => '🔊 الصوتيات والأصوات';

  @override
  String get creditsText14 =>
      'الأصوات المحيطية والملفات الصوتية المستخدمة في التطبيق:';

  @override
  String get creditsText15 => 'أصوات الطبيعة';

  @override
  String get creditsText16 =>
      'أصوات الشلالات والطبيعة من Chosic.com ومكتبات أصوات أخرى معفاة من رسوم الاستخدام.\n\nتُستخدم في وضع الكهف وجلسات تركيز بومودورو.';

  @override
  String get creditsText17 => '🎨 التصميم والأيقونات';

  @override
  String get creditsText18 => 'يستخدم هذا التطبيق موارد مختارة بعناية:';

  @override
  String get creditsText19 => 'أيقونات Material Design';

  @override
  String get creditsText20 => 'الأيقونات مقدّمة من Material Design من Google.';

  @override
  String get creditsText22 =>
      'تُستخدم خطوط Google Fonts، وتُنزل عند الطلب وتُحفظ محليًا.';

  @override
  String get creditsText23 => 'رسوم Lottie المتحركة';

  @override
  String get creditsText24 => 'خلفيات متحركة باستخدام Lottie من Airbnb.';

  @override
  String get creditsText25 => 'الدعم الاختياري';

  @override
  String get creditsText26 =>
      'جميع الميزات مجانية. تفتح التبرعات الاختيارية تطبيق UPI أو موقع Ko-fi خارج سكون لانشر. تتولى الجهة التي تختارها معالجة الدفع وفق شروطها.';

  @override
  String get creditsText29 => '📦 الحزم مفتوحة المصدر';

  @override
  String get creditsText30 =>
      'بُني هذا التطبيق باستخدام Flutter ويعتمد على الحزم مفتوحة المصدر التالية:';

  @override
  String get creditsText32 => 'أدوات Google لبناء واجهات المستخدم عبر المنصات.';

  @override
  String get creditsText34 => 'إدارة تفاعلية للحالة في Flutter.';

  @override
  String get creditsText36 =>
      'قاعدة بيانات محلية خفيفة وسريعة تعتمد على المفاتيح والقيم.';

  @override
  String get creditsText38 => 'الوصول إلى الموقع عبر GPS لحساب مواقيت الصلاة.';

  @override
  String get creditsText40 => 'جدولة التنبيهات المحلية لمنبّهات الصلاة.';

  @override
  String get creditsText42 =>
      'جدولة المنبّهات في الخلفية لضبط مواقيت الصلاة بدقة.';

  @override
  String get creditsText44 => 'تشغيل أصوات الطبيعة ونغمات المنبّه.';

  @override
  String get creditsText45 => 'حزم أخرى';

  @override
  String get creditsText47 => 'عرض جميع تراخيص المصادر المفتوحة';

  @override
  String get creditsText48 => '💙 شكر وتقدير';

  @override
  String get creditsText49 =>
      'نتقدّم بخالص الشكر إلى:\n\n• المجتمع المسلم العالمي على حفظ القرآن ونشره\n\n• المساهمين في المصادر المفتوحة الذين يتيحون الموارد الإسلامية\n\n• مجتمع Flutter على تطوير أدوات مميّزة\n\n• Aladhan.com على توفير بيانات مواقيت الصلاة مجانًا\n\n• جميع المستخدمين الذين يدعمون هذا المشروع بتبرعاتهم';

  @override
  String get creditsText51 => 'تنبيه مهم';

  @override
  String get creditsText52 =>
      'مع حرصنا على الدقة، فإن النص الإنجليزي ترجمة للمعاني ولا يغني عن قراءة القرآن بنصه العربي الأصلي.\n\nللدراسة الشرعية، يُرجى الرجوع إلى أهل العلم المؤهّلين والمصادر الموثوقة.';

  @override
  String get privacyText0 => 'سياسة الخصوصية';

  @override
  String get privacyText1 => 'آخر تحديث: ٢ أبريل ٢٠٢٦';

  @override
  String get privacyText2 =>
      'سكون لانشر («نحن» أو «التطبيق») تطبيق واجهة رئيسية إسلامي هادئ صُمّم لحياة رقمية أكثر تركيزًا ووعيًا. نولي خصوصيتك عناية كبيرة. توضّح سياسة الخصوصية هذه كيفية تعاملنا مع المعلومات عند استخدامك التطبيق.\n\nباستخدامك هذا التطبيق، فإنك توافق على الممارسات الواردة في هذه السياسة.';

  @override
  String get privacyText3 => '١. المعلومات التي نجمعها';

  @override
  String get privacyText4 =>
      '• لا نجمع أي بيانات شخصية أو نخزّنها أو نبيعها.\n\n• تُحفظ جميع تفضيلات المستخدم، ومنها الخلفيات والمفضلة والتطبيقات المخفية وسجلات الصلاة وأعداد الذكر وسجل بومودورو وقواعد حظر التطبيقات وسجلات الصيام والصدقات ومقاطع المشاهدة الهادئة المحفوظة والإعدادات، محليًا على جهازك فقط باستخدام Hive.\n\n• لا نطلب منك إنشاء حساب.\n\n• لا تُجمع أو تُرسل أي بيانات للتحليلات أو التتبّع أو القياس عن بُعد.';

  @override
  String get privacyText5 => '٢. الوصول إلى الموقع';

  @override
  String get privacyText6 =>
      '• يطلب التطبيق إذن الموقع عبر GPS والشبكة لحساب مواقيت الصلاة بدقة واتجاه القبلة وفق إحداثياتك الجغرافية فقط.\n\n• تُعالج بيانات الموقع على الجهاز فقط، ولا تُرسل أو تُخزّن على أي خادم أو تُشارك مع جهات خارجية.\n\n• منح إذن الموقع اختياري، ويمكنك تحديد موقعك يدويًا في الإعدادات إن رغبت.';

  @override
  String get privacyText7 => '٣. إذن الوصول إلى بيانات استخدام التطبيقات';

  @override
  String get privacyText8 =>
      '• عند تفعيل مؤقّت التطبيقات أو حظر التطبيقات، قد يطلب التطبيق إذن الوصول إلى بيانات الاستخدام.\n\n• تُعالج بيانات الاستخدام على جهازك فقط لعرض الوقت الذي تقضيه في كل تطبيق وتطبيق الحدود الزمنية التي تحدّدها.\n\n• لا نجمع معلومات استخدام التطبيقات أو نخزّنها أو نرسلها إلى أي خادم.\n\n• منح هذا الإذن اختياري تمامًا.';

  @override
  String get privacyText9 => '٤. الوصول إلى الإشعارات';

  @override
  String get privacyText10 =>
      '• عند تفعيل تصفية الإشعارات، يطلب التطبيق إذن الاستماع إلى الإشعارات لالتقاطها وعرضها داخل الواجهة الرئيسية.\n\n• تُخزّن بيانات الإشعارات مؤقتًا على جهازك ولا تُرسل خارجه.\n\n• تتيح لك هذه الميزة إدارة الإشعارات وتصفيتها وإزالتها دون مغادرة الواجهة الرئيسية.\n\n• منح هذا الإذن اختياري تمامًا.';

  @override
  String get privacyText11 => '٥. معلومات التطبيقات المثبّتة';

  @override
  String get privacyText12 =>
      '• يقرأ سكون، بصفته تطبيق واجهة رئيسية، قائمة التطبيقات المثبّتة التي لها نشاط تشغيل، لعرضها والبحث فيها وفتحها من الشاشة الرئيسية ودرج التطبيقات.\n\n• تُعالج هذه المعلومات بالكامل على جهازك، ولا تُرسل أو تُرفع أو تُشارك مع أي خادم أو جهة خارجية.';

  @override
  String get privacyText13 => '٦. المنبّهات والإشعارات وخدمات الخلفية';

  @override
  String get privacyText14 =>
      '• يستخدم التطبيق جدولة المنبّهات الدقيقة (SCHEDULE_EXACT_ALARM) لإيصال منبّهات الصلاة (الاستيقاظ للصلاة) في أوقاتها المحدّدة.\n\n• يستخدم التطبيق خدمة في المقدّمة لميزة حظر التطبيقات، لمراقبة الحدود الزمنية التي تضبطها وتطبيقها.\n\n• قد يعرض التطبيق إشعارات للتذكير بالصلاة وانتهاء مؤقّت بومودورو وبلوغ الحدود الزمنية للتطبيقات.\n\n• يُستخدم إذن إبقاء الجهاز نشطًا لضمان تشغيل أصوات المنبّه بموثوقية حتى عندما تكون الشاشة مطفأة.\n\n• يُستخدم إذن اكتمال الإقلاع لإعادة تشغيل خدمة حظر التطبيقات بعد إعادة تشغيل الجهاز.\n\n• تُحفظ جميع بيانات المنبّهات والإشعارات وتُعالج محليًا.';

  @override
  String get privacyText15 => '٧. الظهور فوق التطبيقات وعدم الإزعاج';

  @override
  String get privacyText16 =>
      '• يستخدم التطبيق إذن الظهور فوق التطبيقات لوضع الكهف، الذي يعرض شاشة تركيز كاملة ويمنع سحب شريط الإشعارات أثناء جلسات التركيز.\n\n• يُطلب الوصول إلى «عدم الإزعاج» لكتم الإشعارات أثناء جلسات وضع الكهف.\n\n• لا تُستخدم هذه الأذونات إلا عندما تبدأ جلسة وضع الكهف بنفسك.\n\n• منح هذه الأذونات اختياري تمامًا.';

  @override
  String get privacyText17 => '٨. إدارة الجهاز';

  @override
  String get privacyText18 =>
      '• يطلب التطبيق اختياريًا صلاحية إدارة الجهاز لميزة قفل الشاشة بالنقر المزدوج فقط.\n\n• لا يُستخدم هذا الإذن مطلقًا للتحكم في جهازك أو مسحه أو تعديله بأي طريقة أخرى.\n\n• يمكنك إلغاء صلاحية إدارة الجهاز في أي وقت من إعدادات Android.';

  @override
  String get privacyText19 => '٩. القرآن والمحتوى الإسلامي';

  @override
  String get privacyText20 =>
      '• يعرض التطبيق آيات القرآن والأحاديث والأدعية والأذكار للقراءة والتذكير.\n\n• يُحفظ المحتوى الإسلامي محليًا للاستخدام دون اتصال.\n\n• تُذكر مصادر الترجمات في قسم المصادر والتراخيص داخل التطبيق.\n\n• لا نتتبّع نشاط القراءة أو نجمعه.';

  @override
  String get privacyText21 => '١٠. التبرعات الاختيارية ومعالجة المدفوعات';

  @override
  String get privacyText22 =>
      '• يتيح التطبيق تبرعات اختيارية لدعم التطوير. لا يفتح التبرع ميزات أو يقيّدها؛ فجميع ميزات التطبيق مجانية.\n\n• تفتح روابط التبرع تطبيق UPI أو موقع Ko-fi خارج سكون لانشر. تتولى الجهة التي تختارها معالجة الدفع وفق شروطها وسياسة الخصوصية الخاصة بها.\n\n• لا يجمع سكون لانشر بيانات بطاقات الدفع أو المعلومات المصرفية للمتبرع أو تأكيدات المعاملات. ولا يتحقق من التبرعات أو المشتريات لإتاحة الميزات.';

  @override
  String get privacyText23 => '١١. سياسة الاسترداد والإلغاء';

  @override
  String get privacyText24 =>
      '• جميع التبرعات المقدّمة عبر التطبيق مساهمات اختيارية (صدقة) لدعم تطوير سكون لانشر وصيانته.\n\n• نظرًا إلى أن التبرعات ليست ثمنًا لسلع أو خدمات، فهي غير قابلة للاسترداد عمومًا.\n\n• مع ذلك، إذا أُجريت معاملة عن طريق الخطأ، كدفع مكرّر أو معاملة غير مصرّح بها أو خلل تقني، فيمكنك طلب استردادها بالتواصل معنا خلال ٧ أيام من المعاملة.\n\n• لطلب الاسترداد، راسلنا على mewatxpro2@gmail.com مع معرّف المعاملة ووسيلة الدفع وتاريخ المعاملة وسبب طلب الاسترداد.\n\n• تُراجع طلبات الاسترداد خلال ٥–٧ أيام عمل. وإذا قُبل الطلب، يُعاد المبلغ إلى وسيلة الدفع الأصلية خلال ٧–١٠ أيام عمل.\n\n• الإلغاء: التبرعات دفعات اختيارية لمرة واحدة وليست اشتراكات، ولذلك لا توجد فواتير دورية لإلغائها. كل تبرع معاملة واحدة مستقلة.';

  @override
  String get privacyText25 => '١٢. شروط الخدمة';

  @override
  String get privacyText26 =>
      '• باستخدام سكون لانشر، فإنك توافق على الشروط التالية:\n\n• الترخيص: تُمنح ترخيصًا غير حصري وغير قابل للنقل لاستخدام التطبيق على جهاز Android الشخصي الخاص بك.\n\n• الاستخدام المجاني: تُقدّم جميع ميزات التطبيق مجانًا، ولا يلزم إجراء مشتريات للوصول إلى أي وظيفة.\n\n• التبرعات الاختيارية: جميع تبرعاتك اختيارية بالكامل، وتُستخدم لدعم التطوير والبنية التحتية للخوادم ونمو المجتمع. لا يُعدّ التبرع عملية شراء ولا يمنحك حقًا في ميزات أو خدمات إضافية تتجاوز المتاح مجانًا أصلًا.\n\n• دقة المحتوى: نسعى إلى تقديم محتوى إسلامي دقيق، بما فيه مواقيت الصلاة ونص القرآن والأحاديث والأدعية، لكننا لا نضمن الدقة المطلقة. ينبغي الرجوع إلى أهل العلم المؤهّلين للتحقّق من الأحكام الشرعية.\n\n• عدم الضمان: يُقدّم التطبيق «كما هو» دون ضمانات من أي نوع، صريحة أو ضمنية.\n\n• حدود المسؤولية: لا نتحمّل المسؤولية عن أي أضرار مباشرة أو غير مباشرة أو عرضية أو تبعية تنشأ عن استخدام هذا التطبيق.\n\n• التعديلات: نحتفظ بحق تعديل أي ميزة أو تحديثها أو إيقافها في أي وقت.\n\n• القانون الواجب التطبيق: تخضع هذه الشروط لقوانين الهند وتُفسّر وفقًا لها.';

  @override
  String get privacyText27 => '١٣. الوصول إلى الإنترنت';

  @override
  String get privacyText28 =>
      '• يُستخدم إذن الإنترنت من أجل:\n\n  – جلب مواقيت الصلاة من واجهة Aladhan.\n\n  – تنزيل محتوى الحديث من hadithapi.com لإتاحته دون اتصال.\n\n  – جلب عناوين مقاطع الفيديو من واجهة YouTube oEmbed العامة عند حفظ رابط في المشاهدة الهادئة.\n\n• تستخدم المشاهدة الهادئة واجهة YouTube IFrame Player، وهي طريقة التضمين الرسمية من YouTube، لتشغيل الفيديو داخل التطبيق. لا تُرسل بيانات شخصية إلى YouTube.\n\n• لا تُرسل أي بيانات شخصية أخرى عبر الشبكة مطلقًا.';

  @override
  String get privacyText29 => '١٤. الوصول إلى التخزين والوسائط';

  @override
  String get privacyText30 =>
      '• قد يطلب التطبيق الوصول إلى التخزين أو الوسائط لتتمكّن من اختيار أصوات منبّه مخصّصة من جهازك.\n\n• تُقرأ الملفات محليًا ولا تُرفع أو تُرسل مطلقًا.';

  @override
  String get privacyText31 => '١٥. خدمات الجهات الخارجية';

  @override
  String get privacyText32 =>
      'يستخدم التطبيق خدمات خارجية موثوقة تشمل:\n\n• واجهة Aladhan لحساب مواقيت الصلاة\n\n• تطبيقات UPI وموقع Ko-fi للتبرعات الاختيارية خارج التطبيق — ko-fi.com/privacy\n\n• hadithapi.com لمحتوى الحديث\n\n• واجهة YouTube IFrame Player لتشغيل الفيديو داخل المشاهدة الهادئة\n\n• واجهة YouTube oEmbed لجلب عناوين الفيديو في المشاهدة الهادئة\n\nتعمل هذه الخدمات وفق سياسات الخصوصية الخاصة بها. تتولى الجهة الخارجية التي تختارها معالجة بيانات التبرع، ولا يعالجها سكون لانشر.';

  @override
  String get privacyText33 => '١٦. خصوصية الأطفال';

  @override
  String get privacyText34 =>
      'لا يجمع هذا التطبيق عن علم أي معلومات شخصية من الأطفال الذين تقل أعمارهم عن ١٣ عامًا.';

  @override
  String get privacyText35 => '١٧. أمان البيانات';

  @override
  String get privacyText36 =>
      'تُحفظ جميع بيانات المستخدم وإعداداته محليًا على الجهاز باستخدام تخزين محلي مشفّر. ولا تُرسل البيانات إلى خوادم خارجية. نتخذ خطوات معقولة لحماية التطبيق من الوصول غير المصرّح به.';

  @override
  String get privacyText37 => '١٨. التغييرات على هذه السياسة';

  @override
  String get privacyText38 =>
      'قد نحدّث سياسة الخصوصية هذه من وقت إلى آخر. وستظهر أي تغييرات على هذه الصفحة مع تاريخ محدّث.';

  @override
  String get privacyText39 => '١٩. معلومات التاجر والمطوّر';

  @override
  String get privacyText40 =>
      'اسم التطبيق: سكون لانشر\n\nالمطوّر: أبو بكر (مؤسسة سكون)\n\nالعنوان المسجّل: الهند\n\nالبريد الإلكتروني: mewatxpro2@gmail.com\n\nالموقع: https://sukoon-launcher.web.app (إن انطبق)';

  @override
  String get privacyText41 => '٢٠. تواصل معنا';

  @override
  String get privacyText42 =>
      'إذا كانت لديك أسئلة أو مخاوف أو طلبات استرداد تتعلق بسياسة الخصوصية هذه، فيمكنك التواصل معنا عبر:\n\n📧 mewatxpro2@gmail.com\n\n💬 WhatsApp: +91 81711 14186\n\nنسعى إلى الرد على جميع الاستفسارات خلال ٤٨ ساعة.';

  @override
  String creditsLicenseLabel(String license) {
    return 'الترخيص: $license';
  }

  @override
  String get dashboardPrayerTimes => 'أوقات الصلاة';

  @override
  String get dashboardPrayerTracker => 'متابعة الصلاة';

  @override
  String get dashboardQadhaNamaz => 'قضاء الصلوات';

  @override
  String get dashboardSadaqah => 'صدقة';

  @override
  String get dashboardZakat => 'زكاة';

  @override
  String get dashboardKaffarah => 'كفارة';

  @override
  String get dashboardFidyah => 'فدية';

  @override
  String get dashboardLillah => 'تبرع لوجه الله';

  @override
  String get dashboardHadithGift => 'هدية';

  @override
  String get dashboardOther => 'أخرى';

  @override
  String get dashboardCategoryAll => 'الكل';

  @override
  String get dashboardCategoryFaith => 'الإيمان';

  @override
  String get dashboardCategoryCharacter => 'الأخلاق';

  @override
  String get dashboardCategoryWorship => 'العبادات';

  @override
  String get dashboardCategorySocial => 'المعاملات';

  @override
  String get dashboardCategoryWisdom => 'الحكمة';

  @override
  String get dashboardCategoryParadise => 'الجنة';

  @override
  String get dashboardCategoryMorning => 'الصباح';

  @override
  String get dashboardCategoryEvening => 'المساء';

  @override
  String get dashboardCategoryProtection => 'التحصين';

  @override
  String get dashboardCategoryWaking => 'الاستيقاظ';

  @override
  String get dashboardCategorySleeping => 'النوم';

  @override
  String get dashboardCategoryBeforeEating => 'قبل الطعام';

  @override
  String get dashboardCategoryAfterEating => 'بعد الطعام';

  @override
  String get dashboardCategoryEnteringMosque => 'دخول المسجد';

  @override
  String get dashboardCategoryLeavingMosque => 'الخروج من المسجد';

  @override
  String get dashboardCategoryBeforePrayer => 'قبل الصلاة';

  @override
  String get dashboardCategoryAfterPrayer => 'بعد الصلاة';

  @override
  String get dashboardCategoryTravel => 'السفر';

  @override
  String get dashboardCategoryReturning => 'العودة من السفر';

  @override
  String get dashboardCategoryEnteringHome => 'دخول المنزل';

  @override
  String get dashboardCategoryLeavingHome => 'الخروج من المنزل';

  @override
  String get dashboardCategoryEnteringBathroom => 'دخول الخلاء';

  @override
  String get dashboardCategoryLeavingBathroom => 'الخروج من الخلاء';

  @override
  String get dashboardCategoryDistress => 'الكرب';

  @override
  String get dashboardCategoryAnxiety => 'الهم والحزن';

  @override
  String get dashboardCategoryDifficulty => 'الشدة';

  @override
  String get dashboardCategoryRelief => 'الفرج';

  @override
  String get dashboardCategoryForgiveness => 'الاستغفار';

  @override
  String get dashboardCategoryMasterIstighfar => 'سيد الاستغفار';

  @override
  String get dashboardCategoryGuidance => 'الهداية';

  @override
  String get dashboardCategoryIstikhara => 'الاستخارة';

  @override
  String get dashboardCategoryVisitingSick => 'عيادة المريض';

  @override
  String get dashboardCategoryHealing => 'الشفاء';

  @override
  String get dashboardCategoryGratitude => 'الشكر';

  @override
  String get dashboardCategoryBlessing => 'البركة';

  @override
  String get dashboardCategoryEvilEye => 'العين';

  @override
  String get dashboardCategoryParents => 'الوالدان';

  @override
  String get dashboardCategoryFamily => 'الأسرة';

  @override
  String get dashboardCategoryDeceased => 'الميت';

  @override
  String get dashboardCategoryPatience => 'الصبر';

  @override
  String get dashboardDuaQadr => 'ليلة القدر';

  @override
  String get dashboardDuaIftar => 'دعاء الإفطار';

  @override
  String get dashboardDuaSuhoor => 'دعاء السحور';

  @override
  String get dashboardDuaBothWorlds => 'خير الدنيا والآخرة';

  @override
  String get dashboardDuaRamadan => 'قدوم رمضان';

  @override
  String get dashboardDuaGuidance => 'الهداية';

  @override
  String get dashboardDuaDirection => 'السداد';

  @override
  String get dashboardDuaDeceased => 'الدعاء للميت';

  @override
  String get dashboardDuaSteadfast => 'المحافظة على الصلاة';

  @override
  String get dashboardDuaGratitude => 'الذكر والشكر';

  @override
  String get dashboardDuaCrescent => 'رؤية الهلال';

  @override
  String get dashboardDuaAnger => 'الغضب أثناء الصيام';

  @override
  String get dashboardReminderBismillah => 'ابدأ ببسم الله';

  @override
  String get dashboardReminderHamd => 'قل الحمد لله';

  @override
  String get dashboardReminderSubhan => 'سبّح الله';

  @override
  String get dashboardReminderIstighfar => 'استغفر الله';

  @override
  String get dashboardReminderTawhid => 'لا إله إلا الله';

  @override
  String get dashboardReminderTakbir => 'الله أكبر';

  @override
  String get dashboardReminderDua => 'ادع الله بالخير';

  @override
  String get dashboardReminderSalawat => 'صلِّ على النبي ﷺ';

  @override
  String get dashboardLessMinute => 'أقل من دقيقة';

  @override
  String get dashboardNotificationsSilent => '🔕 الإشعارات مكتومة · تركيز تام';

  @override
  String get dashboardAlhamdulillah => 'الحمد لله';

  @override
  String dashboardDeenElapsedTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ما شاء الله، $countString دقيقة!';
  }

  @override
  String dashboardDeenLeaveDelay(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'مغادرة ($countString ث)';
  }

  @override
  String dashboardDeenLeaveBody(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'قضيت $countString دقيقة في وضع العبادة، ما شاء الله!\n\nتقبّل الله منك ورزقك السكينة.\n\nهل تريد المغادرة؟';
  }

  @override
  String dashboardDeenEarlyBefore(String duration) {
    return 'لم تمض هنا إلا $duration.';
  }

  @override
  String get dashboardDeenEarlyAfter => 'ابق قليلًا، فروحك تستحق هذه السكينة.';

  @override
  String get dashboardDeenMidBefore => 'أنت تبني عادة طيبة.';

  @override
  String get dashboardDeenMidAfter => 'واصل رحلتك، فكل ثانية لها أثر.';

  @override
  String get dashboardSurahs114 => '١١٤ سورة';

  @override
  String get dashboardBooks9 => '٩ كتب';

  @override
  String dashboardDhikrFallback(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'الذكر $countString';
  }

  @override
  String dashboardDhikrYear(int year) {
    final intl.NumberFormat yearNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String yearString = yearNumberFormat.format(year);

    return 'الذكر • $yearString';
  }

  @override
  String dashboardSavedVersesCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString آية محفوظة',
      many: '$countString آية محفوظة',
      few: '$countString آيات محفوظة',
      two: 'آيتان محفوظتان',
      one: 'آية واحدة محفوظة',
      zero: 'لا توجد آيات محفوظة',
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
      other: '+ $countString سجل إضافي',
      many: '+ $countString سجلًا إضافيًا',
      few: '+ $countString سجلات إضافية',
      two: '+ سجلان إضافيان',
      one: '+ سجل إضافي',
    );
    return '$_temp0';
  }

  @override
  String dashboardTotalCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'المجموع: $countString';
  }

  @override
  String dashboardDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $countString يوم',
      many: 'منذ $countString يومًا',
      few: 'منذ $countString أيام',
      two: 'منذ يومين',
      one: 'منذ يوم',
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
      other: 'منذ $countString دقيقة',
      many: 'منذ $countString دقيقة',
      few: 'منذ $countString دقائق',
      two: 'منذ دقيقتين',
      one: 'منذ دقيقة',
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
      other: 'منذ $countString ساعة',
      many: 'منذ $countString ساعة',
      few: 'منذ $countString ساعات',
      two: 'منذ ساعتين',
      one: 'منذ ساعة',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNow => 'الآن';

  @override
  String dashboardInMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'بعد $countString د';
  }

  @override
  String dashboardInHoursMinutes(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'بعد $hoursString س و$minutesString د';
  }

  @override
  String dashboardInHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'بعد $countString س';
  }

  @override
  String dashboardLastUpdated(String time) {
    return 'آخر تحديث: $time';
  }

  @override
  String dashboardSurahsDownloaded(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString من ١١٤ سورة';
  }

  @override
  String dashboardLockQadhaTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'تثبيت $countString صلاة فائتة؟';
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

    return 'الفجر: $fajrString · الظهر: $dhuhrString · العصر: $asrString\nالمغرب: $maghribString · العشاء: $ishaString';
  }

  @override
  String dashboardQadhaRemainingOf(int remaining, int total) {
    final intl.NumberFormat remainingNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String remainingString = remainingNumberFormat.format(remaining);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'المتبقي: $remainingString من $totalString';
  }

  @override
  String dashboardQadhaPrayedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'تم قضاء $countString';
  }

  @override
  String dashboardRamadanNight(int night) {
    final intl.NumberFormat nightNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String nightString = nightNumberFormat.format(night);

    return 'الليلة $nightString من ٣٠';
  }

  @override
  String dashboardPercentComplete(int percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'اكتمل $percentString٪';
  }

  @override
  String dashboardNightsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $countString ليلة',
      many: 'بقيت $countString ليلة',
      few: 'بقيت $countString ليالٍ',
      two: 'بقيت ليلتان',
      one: 'بقيت ليلة واحدة',
      zero: 'لم تبق ليالٍ',
    );
    return '$_temp0';
  }

  @override
  String dashboardHideWeek(int week) {
    final intl.NumberFormat weekNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String weekString = weekNumberFormat.format(week);

    return 'إخفاء سجل الأسبوع $weekString';
  }

  @override
  String dashboardSeeWeek(int week) {
    final intl.NumberFormat weekNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String weekString = weekNumberFormat.format(week);

    return 'عرض سجل الأسبوع $weekString';
  }

  @override
  String dashboardNextOddNight(int night) {
    final intl.NumberFormat nightNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String nightString = nightNumberFormat.format(night);

    return 'الليلة الوترية التالية: $nightString';
  }

  @override
  String dashboardWeekShort(int week) {
    final intl.NumberFormat weekNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String weekString = weekNumberFormat.format(week);

    return 'أسبوع $weekString';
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

    return 'الأسبوع $weekString · الليالي $startString–$endString';
  }

  @override
  String dashboardNightShort(int night) {
    final intl.NumberFormat nightNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String nightString = nightNumberFormat.format(night);

    return 'ل$nightString';
  }

  @override
  String dashboardDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString يوم من المواظبة!',
      many: '$countString يومًا من المواظبة!',
      few: '$countString أيام من المواظبة!',
      two: 'يومان من المواظبة!',
      one: 'يوم من المواظبة!',
    );
    return '$_temp0';
  }

  @override
  String dashboardBarakahScore(int score) {
    final intl.NumberFormat scoreNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String scoreString = scoreNumberFormat.format(score);

    return 'البركة $scoreString٪';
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

    return '📿 تقرير بركة الأسبوع\n\n✨ مؤشر المواظبة: $scoreString/١٠٠\n🏆 المستوى: $level\n\n📊 هذا الأسبوع:\n• $dhikrString من الأذكار\n• $worshipTime للعبادة\n• $savedTime وُفّر من المشتتات\n• $streakString يوم من المواظبة 🔥\n\nبارك الله في جهودنا. 🤲\n\n#بركة #سكون';
  }

  @override
  String libraryVerseCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString آية',
      many: '$countString آية',
      few: '$countString آيات',
      two: 'آيتان',
      one: 'آية واحدة',
      zero: 'لا آيات',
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
      other: '$countString باب',
      many: '$countString بابًا',
      few: '$countString أبواب',
      two: 'بابان',
      one: 'باب واحد',
      zero: 'لا أبواب',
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
      other: '$countString حديث',
      many: '$countString حديثًا',
      few: '$countString أحاديث',
      two: 'حديثان',
      one: 'حديث واحد',
      zero: 'لا أحاديث',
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
      other: '$countString دعاء',
      many: '$countString دعاءً',
      few: '$countString أدعية',
      two: 'دعاءان',
      one: 'دعاء واحد',
      zero: 'لا أدعية',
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
      other: '$countString وحدة',
      many: '$countString وحدة',
      few: '$countString وحدات',
      two: 'وحدتان',
      one: 'وحدة واحدة',
      zero: 'لا وحدات',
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
      other: 'اقرأ $countString مرة',
      many: 'اقرأ $countString مرة',
      few: 'اقرأ $countString مرات',
      two: 'اقرأ مرتين',
      one: 'اقرأ مرة واحدة',
      zero: 'لا تكرار',
    );
    return '$_temp0';
  }

  @override
  String libraryReadCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'قُرئ $countString';
  }

  @override
  String libraryLoadedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'حُمّل $countString';
  }

  @override
  String libraryRemainingCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'تحميل المزيد · المتبقي $countString';
  }

  @override
  String libraryQuestionProgress(int current, int total) {
    final intl.NumberFormat currentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String currentString = currentNumberFormat.format(current);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'السؤال $currentString من $totalString';
  }

  @override
  String libraryCorrectScore(int score, int total) {
    final intl.NumberFormat scoreNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String scoreString = scoreNumberFormat.format(score);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$scoreString/$totalString إجابات صحيحة';
  }

  @override
  String libraryUnitProgress(int current, int total) {
    final intl.NumberFormat currentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String currentString = currentNumberFormat.format(current);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'الوحدة $currentString / $totalString';
  }

  @override
  String libraryChapterNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'الفصل $numberString';
  }

  @override
  String libraryHadithChapterNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'الباب $numberString';
  }

  @override
  String libraryReadMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'قراءة في $countString د';
  }

  @override
  String librarySurahVerse(String surah, int verse) {
    final intl.NumberFormat verseNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String verseString = verseNumberFormat.format(verse);

    return '$surah · الآية $verseString';
  }

  @override
  String libraryGoToVerse(String reference) {
    return 'الانتقال إلى $reference';
  }

  @override
  String librarySurahNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'السورة $numberString';
  }

  @override
  String libraryDownloadProgress(int completed, int total) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'جارٍ التنزيل… $completedString/$totalString';
  }

  @override
  String libraryTafseerDownloaded(String edition) {
    return 'نُزّل تفسير $edition!';
  }

  @override
  String libraryDeleteTranslation(String language) {
    return 'حذف ترجمة $language؟';
  }

  @override
  String librarySavedToCollection(String collection) {
    return 'حُفظ في $collection';
  }

  @override
  String libraryNarratorChain(String chain) {
    return 'السند: $chain';
  }

  @override
  String get libraryBookLoadError => 'تعذّر تحميل الكتاب';

  @override
  String get libraryStudyAidDisclaimer =>
      'الملخص والدروس والاختبار أدناه وسائل مساعدة للتعلّم أُنشئت بالذكاء الاصطناعي، وليست من الكتاب، وقد تتضمّن أخطاء. يُرجى التحقّق منها بالرجوع إلى النص أعلاه والمصادر الموثوقة.';

  @override
  String get libraryHisnulTitle1 => 'افتتاح أذكار الصباح';

  @override
  String get libraryHisnulTitle2 => 'توحيد الله وشكره في الصباح';

  @override
  String get libraryHisnulTitle3 => 'سيد الاستغفار';

  @override
  String get libraryHisnulTitle4 => 'الشهادة بالإيمان في الصباح (٤ مرات)';

  @override
  String get libraryHisnulTitle5 => 'شكر النعم في الصباح';

  @override
  String get libraryHisnulTitle6 => 'سور التحصين في الصباح (٣ مرات)';

  @override
  String get libraryHisnulTitle7 => 'الرضا بالله وبالإسلام وبالنبي ﷺ';

  @override
  String get libraryHisnulTitle8 => 'افتتاح أذكار المساء';

  @override
  String get libraryHisnulTitle9 => 'توحيد الله وشكره في المساء';

  @override
  String get libraryHisnulTitle10 => 'التحصين باسم الله (٣ مرات)';

  @override
  String get libraryHisnulTitle11 => 'الشهادة بالإيمان في المساء (٤ مرات)';

  @override
  String get libraryHisnulTitle12 => 'الاستعاذة من شرّ الخلق (٣ مرات)';

  @override
  String get libraryHisnulTitle13 => 'سيد الاستغفار في المساء';

  @override
  String get libraryHisnulTitle14 => 'سور التحصين في المساء (٣ مرات)';

  @override
  String get libraryHisnulTitle15 => 'الاستغفار والثناء على الله بالسلام';

  @override
  String get libraryHisnulTitle16 => 'التهليل بعد الصلاة';

  @override
  String get libraryHisnulTitle17 => 'التسبيح والتحميد والتكبير بعد الصلاة';

  @override
  String get libraryHisnulTitle18 => 'آية الكرسي بعد كل صلاة مكتوبة';

  @override
  String get libraryHisnulTitle19 => 'السور بعد الفجر والمغرب (٣ مرات)';

  @override
  String get libraryHisnulTitle20 => 'دعاء طلب العون على العبادة';

  @override
  String get libraryHisnulTitle21 => 'الاستعاذة من الجبن والبخل وعذاب القبر';

  @override
  String get libraryHisnulTitle22 => 'عند الاستيقاظ من النوم';

  @override
  String get libraryHisnulTitle23 => 'قبل النوم';

  @override
  String get libraryHisnulTitle24 => 'الاستعاذة من العذاب قبل النوم (٣ مرات)';

  @override
  String get libraryHisnulTitle25 => 'التسبيح والتحميد والتكبير قبل النوم';

  @override
  String get libraryHisnulTitle26 => 'السور الثلاث قبل النوم (٣ مرات)';

  @override
  String get libraryHisnulTitle27 => 'آية الكرسي قبل النوم';

  @override
  String get libraryHisnulTitle28 => 'الثناء على الله قبل النوم';

  @override
  String get libraryHisnulTitle29 => 'عند دخول المنزل';

  @override
  String get libraryHisnulTitle30 => 'عند الخروج من المنزل';

  @override
  String get libraryHisnulTitle31 => 'تحصين الأهل والأطفال';

  @override
  String get libraryHisnulTitle32 => 'قبل الجماع';

  @override
  String get libraryHisnulTitle33 => 'السلام عند دخول المنزل';

  @override
  String get libraryHisnulTitle34 => 'عند لبس الثوب الجديد أو غيره';

  @override
  String get libraryHisnulTitle35 => 'تهنئة من لبس ثوبًا جديدًا';

  @override
  String get libraryHisnulTitle36 => 'طلب الخير عند لبس الثوب الجديد';

  @override
  String get libraryHisnulTitle37 => 'الدعاء عند النظر في المرآة';

  @override
  String get libraryHisnulTitle38 => 'قبل دخول الخلاء';

  @override
  String get libraryHisnulTitle39 => 'عند الخروج من الخلاء';

  @override
  String get libraryHisnulTitle40 => 'قبل الوضوء';

  @override
  String get libraryHisnulTitle41 => 'قبل الطعام';

  @override
  String get libraryHisnulTitle42 => 'عند نسيان التسمية في أول الطعام';

  @override
  String get libraryHisnulTitle43 => 'بعد الطعام';

  @override
  String get libraryHisnulTitle44 => 'عند الإفطار';

  @override
  String get libraryHisnulTitle45 => 'الدعاء لمن قدّم لك الطعام';

  @override
  String get libraryHisnulTitle46 => 'عند دخول المسجد';

  @override
  String get libraryHisnulTitle47 => 'عند الخروج من المسجد';

  @override
  String get libraryHisnulTitle48 => 'بعد سماع الأذان';

  @override
  String get libraryHisnulTitle49 => 'دعاء الاستفتاح في الصلاة';

  @override
  String get libraryHisnulTitle50 => 'التسبيح في الركوع (٣ مرات)';

  @override
  String get libraryHisnulTitle51 => 'التسبيح في السجود (٣ مرات)';

  @override
  String get libraryHisnulTitle52 => 'التشهّد';

  @override
  String get libraryHisnulTitle53 => 'عند ركوب وسيلة النقل أو بدء السفر';

  @override
  String get libraryHisnulTitle54 => 'الرجوع من السفر';

  @override
  String get libraryHisnulTitle55 => 'عند دخول بلدة أو مدينة';

  @override
  String get libraryHisnulTitle56 => 'عند النزول في منزل أثناء السفر';

  @override
  String get libraryHisnulTitle57 => 'الدعاء للتحصين عند السفر ليلًا';

  @override
  String get libraryHisnulTitle58 => 'الاستعاذة من الضلال';

  @override
  String get libraryHisnulTitle59 => 'الاستعاذة من الهمّ والحزن';

  @override
  String get libraryHisnulTitle60 => 'دعاء يونس عليه السلام عند الكرب';

  @override
  String get libraryHisnulTitle61 => 'الدعاء عند المصيبة';

  @override
  String get libraryHisnulTitle62 => 'التوكّل على الله عند الشدائد';

  @override
  String get libraryHisnulTitle63 => 'دعاء جامع لزوال الحزن';

  @override
  String get libraryHisnulTitle64 => 'الدعاء عند استصعاب أمر';

  @override
  String get libraryHisnulTitle65 => 'الرقية وطلب الشفاء من الله';

  @override
  String get libraryHisnulTitle66 =>
      'الرقية باسم الله والاستعاذة من الألم (٧ مرات)';

  @override
  String get libraryHisnulTitle67 => 'عيادة المريض';

  @override
  String get libraryHisnulTitle68 => 'رقية جبريل عليه السلام';

  @override
  String get libraryHisnulTitle69 => 'الدعاء للميت في صلاة الجنازة';

  @override
  String get libraryHisnulTitle70 => 'عند إغماض عيني الميت';

  @override
  String get libraryHisnulTitle71 => 'تحية الإسلام';

  @override
  String get libraryHisnulTitle72 => 'ردّ السلام';

  @override
  String get libraryHisnulTitle73 => 'عند العطاس';

  @override
  String get libraryHisnulTitle74 => 'عند الغضب';

  @override
  String get libraryHisnulTitle75 => 'شكر من أسدى إليك معروفًا';

  @override
  String get libraryHisnulTitle76 => 'عند سماع خبر سارّ';

  @override
  String get libraryHisnulTitle77 => 'ردّ التهنئة';

  @override
  String get libraryHisnulTitle78 => 'الاستعاذة من العلم الذي لا ينفع';

  @override
  String get libraryHisnulTitle79 => 'طلب العلم النافع والرزق الطيّب';

  @override
  String get libraryHisnulTitle80 => 'التحصين من العين';

  @override
  String get libraryHisnulTitle81 => 'دعاء الصباح لطلب خير اليوم';

  @override
  String get libraryHisnulTitle82 => 'الاستعاذة من عذاب القبر';

  @override
  String get libraryHisnulTitle83 => 'التسبيح والتحميد (١٠٠ مرة)';

  @override
  String get libraryHisnulTitle84 => 'الكلمتان الحبيبتان إلى الرحمن';

  @override
  String get libraryHisnulTitle85 => 'التهليل، أفضل الذكر (١٠٠ مرة)';

  @override
  String get libraryHisnulTitle86 => 'صيغة التسبيح الجامعة';

  @override
  String get libraryHisnulTitle87 => 'طلب المغفرة وقبول التوبة';

  @override
  String get libraryHisnulTitle88 => 'دعاء جامع لخير الدنيا والآخرة';

  @override
  String get libraryHisnulTitle89 => 'الاستغفار خلال اليوم';

  @override
  String get libraryHisnulTitle90 => 'كفارة المجلس';

  @override
  String get libraryContentLabel1 => 'أذكار الصباح';

  @override
  String get libraryContentLabel2 => 'أذكار المساء';

  @override
  String get libraryContentLabel3 => 'التحصين في الصباح';

  @override
  String get libraryContentLabel4 => 'الاستعاذة';

  @override
  String get libraryContentLabel5 => 'التحصين من الشرّ';

  @override
  String get libraryContentLabel6 => 'قبل النوم';

  @override
  String get libraryContentLabel7 => 'دعاء النوم';

  @override
  String get libraryContentLabel8 => 'عند الاستيقاظ';

  @override
  String get libraryContentLabel9 => 'قبل الطعام';

  @override
  String get libraryContentLabel10 => 'بعد الطعام';

  @override
  String get libraryContentLabel11 => 'عند نسيان التسمية';

  @override
  String get libraryContentLabel12 => 'بعد شرب الماء';

  @override
  String get libraryContentLabel13 => 'بدء السفر';

  @override
  String get libraryContentLabel14 => 'الرجوع من السفر';

  @override
  String get libraryContentLabel15 => 'دخول بلدة أو مدينة';

  @override
  String get libraryContentLabel16 => 'سيد الاستغفار';

  @override
  String get libraryContentLabel17 => 'استغفار مختصر';

  @override
  String get libraryContentLabel18 => 'للهمّ والحزن';

  @override
  String get libraryContentLabel19 => 'عند الكرب';

  @override
  String get libraryContentLabel20 => 'طلب الهداية';

  @override
  String get libraryContentLabel21 => 'دعاء الاستخارة';

  @override
  String get libraryContentLabel22 => 'شكر النعم';

  @override
  String get libraryContentLabel23 => 'عند رؤية مبتلى';

  @override
  String get libraryContentLabel24 => 'عند تلقّي خبر سارّ';

  @override
  String get libraryContentLabel25 => 'طلب العافية';

  @override
  String get libraryContentLabel26 => 'طلب الشفاء';

  @override
  String get libraryContentLabel27 => 'عيادة المريض';

  @override
  String get libraryContentLabel28 => 'طلب العلم النافع';

  @override
  String get libraryContentLabel29 => 'طلب الزيادة في العلم';

  @override
  String get libraryContentLabel30 => 'قبل الدراسة';

  @override
  String get libraryContentLabel31 => 'دعاء السحور';

  @override
  String get libraryContentLabel32 => 'دعاء الإفطار';

  @override
  String get libraryContentLabel33 => 'دعاء مختصر عند الإفطار';

  @override
  String get libraryContentLabel34 => 'قبل الإفطار';

  @override
  String get libraryContentLabel35 => 'دعاء ليلة القدر';

  @override
  String get libraryContentLabel36 => 'في رمضان';

  @override
  String get libraryContentLabel37 => 'طلب قبول الصيام';

  @override
  String get libraryContentLabel38 => 'بعد صلاة التراويح';

  @override
  String get libraryContentLabel39 => 'الاستغفار في رمضان';

  @override
  String get libraryContentLabel40 => 'العشر الأواخر من رمضان';

  @override
  String get libraryContentLabel41 => 'الدعاء للوالدين';

  @override
  String get libraryContentLabel42 => 'الدعاء للزوج والأبناء';

  @override
  String get libraryContentLabel43 => 'طلب الذرية الصالحة';

  @override
  String get libraryContentLabel44 => 'دعاء جامع';

  @override
  String get libraryContentLabel45 => 'طلب الخير كله';

  @override
  String get libraryContentLabel46 => 'طلب الثبات';

  @override
  String get libraryContentLabel47 => 'دخول المسجد';

  @override
  String get libraryContentLabel48 => 'الخروج من المسجد';

  @override
  String get libraryContentLabel49 => 'التكبير بعد التسليم';

  @override
  String get libraryContentLabel50 => 'الاستغفار (٣ مرات)';

  @override
  String get libraryContentLabel51 => 'السلام والثناء على الله';

  @override
  String get libraryContentLabel52 => 'إعلان التوحيد';

  @override
  String get libraryContentLabel53 => 'دعاء الثناء بعد الصلاة';

  @override
  String get libraryContentLabel54 => 'طلب المغفرة والعون';

  @override
  String get libraryContentLabel55 => 'التسبيح (٣٣ مرة)';

  @override
  String get libraryContentLabel56 => 'التحميد (٣٣ مرة)';

  @override
  String get libraryContentLabel57 => 'التكبير (٣٣ مرة)';

  @override
  String get libraryContentLabel58 => 'إتمام المائة';

  @override
  String get libraryContentLabel59 => 'آية الكرسي';

  @override
  String get libraryContentLabel60 => 'الصلاة الإبراهيمية';

  @override
  String get libraryContentLabel61 => 'صيغة مختصرة للصلاة على النبي ﷺ';

  @override
  String get libraryContentLabel62 => 'الصلاة اللكهية (ثواب مائة ألف)';

  @override
  String get libraryContentLabel63 => 'الصلاة المنجية';

  @override
  String get libraryContentLabel64 => 'الصلاة النارية';

  @override
  String get libraryContentLabel65 => 'الصلاة على النبي ﷺ يوم الجمعة';

  @override
  String get libraryContentLabel66 => 'الصلاة على النبي ﷺ صباحًا ومساءً';

  @override
  String get libraryContentLabel67 => 'صحيح البخاري';

  @override
  String get libraryContentLabel68 => 'صحيح مسلم';

  @override
  String get libraryContentLabel69 => 'سنن أبي داود';

  @override
  String get libraryContentLabel70 => 'جامع الترمذي';

  @override
  String get libraryContentLabel71 => 'سنن النسائي';

  @override
  String get libraryContentLabel72 => 'سنن ابن ماجه';

  @override
  String get libraryContentLabel73 => 'البخاري';

  @override
  String get libraryContentLabel74 => 'مسلم';

  @override
  String get libraryContentLabel75 => 'أبو داود';

  @override
  String get libraryContentLabel76 => 'الترمذي';

  @override
  String get libraryContentLabel77 => 'النسائي';

  @override
  String get libraryContentLabel78 => 'ابن ماجه';

  @override
  String get libraryContentLabel79 => 'ضعيف';

  @override
  String get libraryContentLabel80 => 'غير مصنّف';

  @override
  String get libraryContentLabel81 => 'الصلاة';

  @override
  String get libraryContentLabel82 => 'الصيام';

  @override
  String get libraryContentLabel83 => 'الصدقة';

  @override
  String get libraryContentLabel84 => 'الحج';

  @override
  String get libraryContentLabel85 => 'الأخلاق';

  @override
  String get libraryContentLabel86 => 'العلم';

  @override
  String get libraryContentLabel87 => 'الأسرة';

  @override
  String get libraryContentLabel88 => 'الإيمان';

  @override
  String get libraryContentLabel89 => 'الجهاد';

  @override
  String get libraryContentLabel90 => 'المعاملات';

  @override
  String get libraryContentLabel91 => 'الصحة';

  @override
  String get libraryContentLabel92 => 'الزواج';

  @override
  String get libraryContentLabel93 => 'الدعاء';

  @override
  String get libraryContentLabel94 => 'الآداب';

  @override
  String get libraryContentLabel95 => 'النبوة';

  @override
  String get libraryContentLabel96 => 'اتباع إعدادات جهازك';

  @override
  String get libraryContentLabel97 => 'استخدام الوضع الفاتح دائمًا';

  @override
  String get libraryContentLabel98 => 'استخدام الوضع الداكن دائمًا';

  @override
  String get backupFileAccessError => 'تعذّر الوصول إلى الملف.';

  @override
  String get backupFileMissing => 'لم يُعثر على الملف.';

  @override
  String get backupInvalidFormat => 'تنسيق ملف النسخة الاحتياطية غير صالح.';

  @override
  String get backupInvalidApp =>
      'هذا الملف ليس نسخة احتياطية صالحة من سكون لانشر.';

  @override
  String get backupNewerVersion =>
      'هذه النسخة الاحتياطية من إصدار أحدث. يُرجى تحديث التطبيق.';

  @override
  String get backupRestoreError =>
      'تعذّرت استعادة النسخة الاحتياطية. تحقّق من الملف وحاول مجددًا.';

  @override
  String get backupUnknownDate => 'تاريخ غير معروف';

  @override
  String get backupPrayerRecords => 'سجلات الصلاة';

  @override
  String get backupDhikrCount => 'إجمالي الأذكار';

  @override
  String get backupNotes => 'الملاحظات';

  @override
  String get backupTodos => 'المهام';

  @override
  String get backupEvents => 'الأحداث';

  @override
  String get backupDoubts => 'الأسئلة الدراسية';

  @override
  String get backupBlockRules => 'قواعد الحظر';

  @override
  String get backupSavedVerses => 'الآيات المحفوظة';

  @override
  String get backupCharityEntries => 'سجلات الصدقة';

  @override
  String get dhikrNotificationTitle => 'عدّاد الأذكار';

  @override
  String get dhikrNotificationStart => 'اضغط لعدّ التسبيح';

  @override
  String get dhikrNotificationTap => 'اضغط لبدء العدّ';

  @override
  String get dhikrNotificationSubhanComplete => 'أكملت التسبيح! واصل الذكر';

  @override
  String get dhikrNotificationComplete => 'اكتمل التسبيح! ما شاء الله ✨';

  @override
  String backupRestored(int categories, int settings, String date) {
    return 'تمت استعادة $categories من فئات البيانات و$settings من الإعدادات.\nتاريخ النسخة: $date';
  }

  @override
  String dhikrNotificationRemaining(String dhikr, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count',
      many: 'بقي $count',
      few: 'بقي $count',
      two: 'بقي اثنان',
      one: 'بقي واحد',
      zero: 'اكتمل العدد',
    );
    return '$dhikr • $_temp0';
  }

  @override
  String dhikrNotificationToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ذكر اليوم 🌟',
      many: '$count ذكرًا اليوم 🌟',
      few: '$count أذكار اليوم 🌟',
      two: 'ذِكران اليوم 🌟',
      one: 'ذِكر واحد اليوم 🌟',
      zero: 'لم يُسجّل ذكر اليوم',
    );
    return '$_temp0';
  }

  @override
  String calendarHijriDate(String date) {
    return '$date هـ';
  }

  @override
  String get calendarSourceLanguageNotice =>
      'يُعرض محتوى المصدر بلغته الإنجليزية الأصلية.';

  @override
  String get calendarCategoryWorship => 'العبادات';

  @override
  String get calendarCategoryBattle => 'الغزوات والمعارك';

  @override
  String get calendarCategoryHistorical => 'التاريخ';

  @override
  String get calendarCategoryProphet => 'السيرة النبوية';

  @override
  String get calendarCategoryCalendar => 'التقويم';

  @override
  String get libraryBookLanguageNotice =>
      'لغة الكتاب مستقلة عن لغة التطبيق. يتوفّر هذا الكتاب بالإنجليزية والأردية بالحروف اللاتينية.';

  @override
  String get libraryHisnulTitle91 => 'عند رؤية هلال رمضان';

  @override
  String get libraryHisnulTitle92 => 'الإفطار عند المغرب';

  @override
  String get libraryHisnulTitle93 => 'عند إساءة أحد إليك وأنت صائم';

  @override
  String get libraryHisnulTitle94 => 'تحرّي ليلة القدر في العشر الأواخر';

  @override
  String get libraryHisnulTitle95 => 'تكبيرات العيد';

  @override
  String get libraryHisnulTitle96 => 'تهنئة المسلم بالعيد';

  @override
  String get libraryHisnulTitle97 => 'قنوت الوتر في الركعة الأخيرة';

  @override
  String get libraryHisnulTitle98 => 'الإكثار من الاستغفار في رمضان';

  @override
  String get libraryHisnulTitle99 => 'التسبيح في ليالي رمضان والتراويح';

  @override
  String get libraryHisnulTitle100 => 'الدعاء عند سماع أذان الفجر في رمضان';

  @override
  String get libraryHisnulTitle101 => 'الدعاء للصائم الذي أفطر عندك';

  @override
  String get libraryHisnulTitle102 => 'الدعاء عند ختام رمضان';

  @override
  String get libraryAfterlife => 'الآخرة';

  @override
  String libraryHadithBookNumber(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'الكتاب $numberString';
  }

  @override
  String librarySurahTitle(String name) {
    return 'سورة $name';
  }

  @override
  String get hijriMonth1 => 'محرم';

  @override
  String get hijriMonth2 => 'صفر';

  @override
  String get hijriMonth3 => 'ربيع الأول';

  @override
  String get hijriMonth4 => 'ربيع الآخر';

  @override
  String get hijriMonth5 => 'جمادى الأولى';

  @override
  String get hijriMonth6 => 'جمادى الآخرة';

  @override
  String get hijriMonth7 => 'رجب';

  @override
  String get hijriMonth8 => 'شعبان';

  @override
  String get hijriMonth9 => 'رمضان';

  @override
  String get hijriMonth10 => 'شوال';

  @override
  String get hijriMonth11 => 'ذو القعدة';

  @override
  String get hijriMonth12 => 'ذو الحجة';

  @override
  String get contentEnglishFallback =>
      'الترجمة الإنجليزية الأصلية. لا تتوفر ترجمة إندونيسية موثقة.';

  @override
  String contentLanguageNotice(String language) {
    return 'لغة المحتوى: $language. لغة المصدر مستقلة عن لغة التطبيق.';
  }

  @override
  String get contentSourceLanguage => 'لغة المصدر الأصلية';

  @override
  String get clockWordHeader => 'الساعة الآن';

  @override
  String get clockWordOnHour => 'تماماً';

  @override
  String get clockWordMorning => 'صباحاً';

  @override
  String get clockWordMidday => 'بعد الظهر';

  @override
  String get clockWordAfternoon => 'مساءً';

  @override
  String get clockWordNight => 'ليلاً';

  @override
  String get clockNumberWords =>
      'صفر|واحد|اثنان|ثلاثة|أربعة|خمسة|ستة|سبعة|ثمانية|تسعة|عشرة|أحد عشر|اثنا عشر|ثلاثة عشر|أربعة عشر|خمسة عشر|ستة عشر|سبعة عشر|ثمانية عشر|تسعة عشر';

  @override
  String get clockWordTens => 'عشرات';
}
