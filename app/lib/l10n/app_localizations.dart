import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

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
  static const List<Locale> supportedLocales = <Locale>[Locale('id')];

  /// No description provided for @appName.
  ///
  /// In id, this message translates to:
  /// **'Mempeng'**
  String get appName;

  /// No description provided for @tabToday.
  ///
  /// In id, this message translates to:
  /// **'Hari ini'**
  String get tabToday;

  /// No description provided for @tabInbox.
  ///
  /// In id, this message translates to:
  /// **'Inbox'**
  String get tabInbox;

  /// No description provided for @tabReflection.
  ///
  /// In id, this message translates to:
  /// **'Refleksi'**
  String get tabReflection;

  /// No description provided for @tabMethods.
  ///
  /// In id, this message translates to:
  /// **'Metode'**
  String get tabMethods;

  /// No description provided for @todayChosen.
  ///
  /// In id, this message translates to:
  /// **'{count} dari 3 dipilih'**
  String todayChosen(int count);

  /// No description provided for @todayEmptyTitle.
  ///
  /// In id, this message translates to:
  /// **'Belum ada prioritas hari ini'**
  String get todayEmptyTitle;

  /// No description provided for @todayEmptyBody.
  ///
  /// In id, this message translates to:
  /// **'Pilih maksimal 3 tugas yang paling berdampak. Sisanya bisa menunggu.'**
  String get todayEmptyBody;

  /// No description provided for @todayPick.
  ///
  /// In id, this message translates to:
  /// **'Pilih 20% teratas'**
  String get todayPick;

  /// No description provided for @todayPickMore.
  ///
  /// In id, this message translates to:
  /// **'Pilih 1 tugas lagi'**
  String get todayPickMore;

  /// No description provided for @todayFocusProgress.
  ///
  /// In id, this message translates to:
  /// **'{done} dari {target} menit fokus'**
  String todayFocusProgress(int done, int target);

  /// No description provided for @todayStartFocus.
  ///
  /// In id, this message translates to:
  /// **'Mulai fokus: {title}'**
  String todayStartFocus(String title);

  /// No description provided for @todayAllDone.
  ///
  /// In id, this message translates to:
  /// **'Semua prioritas selesai. Saatnya refleksi.'**
  String get todayAllDone;

  /// No description provided for @todayYesterdayNote.
  ///
  /// In id, this message translates to:
  /// **'Catatan kemarin: {note}'**
  String todayYesterdayNote(String note);

  /// No description provided for @tagFrog.
  ///
  /// In id, this message translates to:
  /// **'frog'**
  String get tagFrog;

  /// No description provided for @tagTop.
  ///
  /// In id, this message translates to:
  /// **'20%'**
  String get tagTop;

  /// No description provided for @ifLabel.
  ///
  /// In id, this message translates to:
  /// **'Jika'**
  String get ifLabel;

  /// No description provided for @thenLabel.
  ///
  /// In id, this message translates to:
  /// **'maka aku'**
  String get thenLabel;

  /// No description provided for @pickTitle.
  ///
  /// In id, this message translates to:
  /// **'Pilih 20% teratas'**
  String get pickTitle;

  /// No description provided for @pickSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Mana yang paling berdampak? Maksimal 3. Tandai satu sebagai frog.'**
  String get pickSubtitle;

  /// No description provided for @pickEmpty.
  ///
  /// In id, this message translates to:
  /// **'Inbox kosong. Catat dulu tugasmu di Inbox.'**
  String get pickEmpty;

  /// No description provided for @pickLimit.
  ///
  /// In id, this message translates to:
  /// **'Sudah 3 tugas. Lepas satu dulu kalau mau mengganti.'**
  String get pickLimit;

  /// No description provided for @pickDone.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get pickDone;

  /// No description provided for @frogToggle.
  ///
  /// In id, this message translates to:
  /// **'Jadikan frog'**
  String get frogToggle;

  /// No description provided for @planTitle.
  ///
  /// In id, this message translates to:
  /// **'Rencana tugas'**
  String get planTitle;

  /// No description provided for @planOutcome.
  ///
  /// In id, this message translates to:
  /// **'Hasil akhirnya apa?'**
  String get planOutcome;

  /// No description provided for @planOutcomeHint.
  ///
  /// In id, this message translates to:
  /// **'Misal: Bab 3 terkirim ke dosen'**
  String get planOutcomeHint;

  /// No description provided for @planIf.
  ///
  /// In id, this message translates to:
  /// **'Jika… (waktu atau tempat)'**
  String get planIf;

  /// No description provided for @planIfHint.
  ///
  /// In id, this message translates to:
  /// **'Misal: jam 08.00 di meja kerja'**
  String get planIfHint;

  /// No description provided for @planThen.
  ///
  /// In id, this message translates to:
  /// **'maka aku… (langkah pertama)'**
  String get planThen;

  /// No description provided for @planThenHint.
  ///
  /// In id, this message translates to:
  /// **'Misal: buka file bab 3'**
  String get planThenHint;

  /// No description provided for @planRemind.
  ///
  /// In id, this message translates to:
  /// **'Ingatkan aku jam'**
  String get planRemind;

  /// No description provided for @planRemindNone.
  ///
  /// In id, this message translates to:
  /// **'Tanpa pengingat'**
  String get planRemindNone;

  /// No description provided for @planSave.
  ///
  /// In id, this message translates to:
  /// **'Simpan rencana'**
  String get planSave;

  /// No description provided for @planRemove.
  ///
  /// In id, this message translates to:
  /// **'Kembalikan ke Inbox'**
  String get planRemove;

  /// No description provided for @planOutcomeRequired.
  ///
  /// In id, this message translates to:
  /// **'Isi hasil akhirnya dulu, supaya jelas kapan tugas ini selesai.'**
  String get planOutcomeRequired;

  /// No description provided for @inboxTitle.
  ///
  /// In id, this message translates to:
  /// **'Inbox'**
  String get inboxTitle;

  /// No description provided for @inboxCount.
  ///
  /// In id, this message translates to:
  /// **'{count} tugas'**
  String inboxCount(int count);

  /// No description provided for @inboxAddHint.
  ///
  /// In id, this message translates to:
  /// **'Catat tugas…'**
  String get inboxAddHint;

  /// No description provided for @inboxEmpty.
  ///
  /// In id, this message translates to:
  /// **'Inbox kosong. Catat semua yang ada di kepala di sini.'**
  String get inboxEmpty;

  /// No description provided for @inboxSort.
  ///
  /// In id, this message translates to:
  /// **'Pilah dengan Eisenhower Matrix'**
  String get inboxSort;

  /// No description provided for @inboxDeleted.
  ///
  /// In id, this message translates to:
  /// **'Tugas dihapus'**
  String get inboxDeleted;

  /// No description provided for @undo.
  ///
  /// In id, this message translates to:
  /// **'Urungkan'**
  String get undo;

  /// No description provided for @matrixTitle.
  ///
  /// In id, this message translates to:
  /// **'Pilah'**
  String get matrixTitle;

  /// No description provided for @matrixSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Taruh tugas ini di kotak yang paling pas'**
  String get matrixSubtitle;

  /// No description provided for @matrixDone.
  ///
  /// In id, this message translates to:
  /// **'Semua tugas sudah dipilah.'**
  String get matrixDone;

  /// No description provided for @matrixSkip.
  ///
  /// In id, this message translates to:
  /// **'Lewati'**
  String get matrixSkip;

  /// No description provided for @qDoNow.
  ///
  /// In id, this message translates to:
  /// **'Penting · Mendesak'**
  String get qDoNow;

  /// No description provided for @qDoNowHint.
  ///
  /// In id, this message translates to:
  /// **'Kerjakan hari ini'**
  String get qDoNowHint;

  /// No description provided for @qSchedule.
  ///
  /// In id, this message translates to:
  /// **'Penting · Tidak mendesak'**
  String get qSchedule;

  /// No description provided for @qScheduleHint.
  ///
  /// In id, this message translates to:
  /// **'Jadwalkan'**
  String get qScheduleHint;

  /// No description provided for @qDelegate.
  ///
  /// In id, this message translates to:
  /// **'Mendesak · Tidak penting'**
  String get qDelegate;

  /// No description provided for @qDelegateHint.
  ///
  /// In id, this message translates to:
  /// **'Persingkat atau delegasikan'**
  String get qDelegateHint;

  /// No description provided for @qDrop.
  ///
  /// In id, this message translates to:
  /// **'Tidak keduanya'**
  String get qDrop;

  /// No description provided for @qDropHint.
  ///
  /// In id, this message translates to:
  /// **'Hapus atau nanti'**
  String get qDropHint;

  /// No description provided for @focusPause.
  ///
  /// In id, this message translates to:
  /// **'Jeda'**
  String get focusPause;

  /// No description provided for @focusResume.
  ///
  /// In id, this message translates to:
  /// **'Lanjutkan'**
  String get focusResume;

  /// No description provided for @focusEmergency.
  ///
  /// In id, this message translates to:
  /// **'Buka darurat'**
  String get focusEmergency;

  /// No description provided for @focusCapture.
  ///
  /// In id, this message translates to:
  /// **'Catat ke inbox'**
  String get focusCapture;

  /// No description provided for @focusCaptured.
  ///
  /// In id, this message translates to:
  /// **'Masuk ke inbox'**
  String get focusCaptured;

  /// No description provided for @focusAutoHide.
  ///
  /// In id, this message translates to:
  /// **'Hilang sendiri setelah 5 detik'**
  String get focusAutoHide;

  /// No description provided for @focusBlocked.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi dibisukan'**
  String get focusBlocked;

  /// No description provided for @focusDoneTitle.
  ///
  /// In id, this message translates to:
  /// **'Sesi selesai'**
  String get focusDoneTitle;

  /// No description provided for @focusDoneBody.
  ///
  /// In id, this message translates to:
  /// **'{min} menit fokus tercatat.'**
  String focusDoneBody(int min);

  /// No description provided for @focusStartBreak.
  ///
  /// In id, this message translates to:
  /// **'Mulai jeda {min} menit'**
  String focusStartBreak(int min);

  /// No description provided for @focusMarkTaskDone.
  ///
  /// In id, this message translates to:
  /// **'Tugas ini sudah selesai'**
  String get focusMarkTaskDone;

  /// No description provided for @focusStop.
  ///
  /// In id, this message translates to:
  /// **'Cukup dulu'**
  String get focusStop;

  /// No description provided for @breakSkip.
  ///
  /// In id, this message translates to:
  /// **'Lewati jeda'**
  String get breakSkip;

  /// No description provided for @breakDoneTitle.
  ///
  /// In id, this message translates to:
  /// **'Jeda selesai'**
  String get breakDoneTitle;

  /// No description provided for @breakNext.
  ///
  /// In id, this message translates to:
  /// **'Mulai sesi berikutnya'**
  String get breakNext;

  /// No description provided for @settingsRounds.
  ///
  /// In id, this message translates to:
  /// **'Jumlah sesi'**
  String get settingsRounds;

  /// No description provided for @roundsCount.
  ///
  /// In id, this message translates to:
  /// **'{n} sesi'**
  String roundsCount(int n);

  /// No description provided for @roundsHint.
  ///
  /// In id, this message translates to:
  /// **'Fokus dan jeda berganti sendiri sampai semua sesi selesai.'**
  String get roundsHint;

  /// No description provided for @focusRoundOf.
  ///
  /// In id, this message translates to:
  /// **'Sesi {round} dari {total}'**
  String focusRoundOf(int round, int total);

  /// No description provided for @seriesDoneTitle.
  ///
  /// In id, this message translates to:
  /// **'Semua sesi selesai'**
  String get seriesDoneTitle;

  /// No description provided for @seriesDoneBody.
  ///
  /// In id, this message translates to:
  /// **'{n} sesi fokus tuntas.'**
  String seriesDoneBody(int n);

  /// No description provided for @notifFocusEndTitle.
  ///
  /// In id, this message translates to:
  /// **'Sesi fokus selesai'**
  String get notifFocusEndTitle;

  /// No description provided for @notifFocusEndBody.
  ///
  /// In id, this message translates to:
  /// **'Waktunya jeda sebentar.'**
  String get notifFocusEndBody;

  /// No description provided for @notifBreakEndTitle.
  ///
  /// In id, this message translates to:
  /// **'Jeda selesai'**
  String get notifBreakEndTitle;

  /// No description provided for @notifBreakEndBody.
  ///
  /// In id, this message translates to:
  /// **'Siap mulai sesi berikutnya?'**
  String get notifBreakEndBody;

  /// No description provided for @notifMorningTitle.
  ///
  /// In id, this message translates to:
  /// **'Pilih 20% teratas hari ini'**
  String get notifMorningTitle;

  /// No description provided for @notifMorningBody.
  ///
  /// In id, this message translates to:
  /// **'2 menit saja: pilih maksimal 3 tugas dan satu frog.'**
  String get notifMorningBody;

  /// No description provided for @notifEveningTitle.
  ///
  /// In id, this message translates to:
  /// **'Refleksi 2 menit'**
  String get notifEveningTitle;

  /// No description provided for @notifEveningBody.
  ///
  /// In id, this message translates to:
  /// **'Lihat apa yang selesai hari ini dan satu hal untuk besok.'**
  String get notifEveningBody;

  /// No description provided for @notifIfThenTitle.
  ///
  /// In id, this message translates to:
  /// **'Waktunya: {action}'**
  String notifIfThenTitle(String action);

  /// No description provided for @reflectionTitle.
  ///
  /// In id, this message translates to:
  /// **'Refleksi'**
  String get reflectionTitle;

  /// No description provided for @reflectionSubtitle.
  ///
  /// In id, this message translates to:
  /// **'2 menit, lalu selesai'**
  String get reflectionSubtitle;

  /// No description provided for @reflectionTopDone.
  ///
  /// In id, this message translates to:
  /// **'Tugas prioritas selesai'**
  String get reflectionTopDone;

  /// No description provided for @reflectionFocusMin.
  ///
  /// In id, this message translates to:
  /// **'Menit fokus'**
  String get reflectionFocusMin;

  /// No description provided for @reflectionTarget.
  ///
  /// In id, this message translates to:
  /// **'Target {target} · {done} dari {started} sesi tuntas'**
  String reflectionTarget(int target, int done, int started);

  /// No description provided for @reflectionImprove.
  ///
  /// In id, this message translates to:
  /// **'Satu hal yang diperbaiki besok'**
  String get reflectionImprove;

  /// No description provided for @reflectionImproveHint.
  ///
  /// In id, this message translates to:
  /// **'Misal: taruh HP di kamar lain saat sesi pertama'**
  String get reflectionImproveHint;

  /// No description provided for @reflectionSave.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get reflectionSave;

  /// No description provided for @reflectionSaved.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan. Sampai besok.'**
  String get reflectionSaved;

  /// No description provided for @reflectionLocal.
  ///
  /// In id, this message translates to:
  /// **'Angka ini hanya tersimpan di perangkat ini.'**
  String get reflectionLocal;

  /// No description provided for @methodsTitle.
  ///
  /// In id, this message translates to:
  /// **'Metode'**
  String get methodsTitle;

  /// No description provided for @methodsSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Teori di balik setiap fitur'**
  String get methodsSubtitle;

  /// No description provided for @evidenceStrong.
  ///
  /// In id, this message translates to:
  /// **'riset kuat'**
  String get evidenceStrong;

  /// No description provided for @evidenceModerate.
  ///
  /// In id, this message translates to:
  /// **'riset sedang'**
  String get evidenceModerate;

  /// No description provided for @evidencePractice.
  ///
  /// In id, this message translates to:
  /// **'teruji praktik'**
  String get evidencePractice;

  /// No description provided for @methodWhat.
  ///
  /// In id, this message translates to:
  /// **'Apa itu?'**
  String get methodWhat;

  /// No description provided for @methodHow.
  ///
  /// In id, this message translates to:
  /// **'Cara pakai di Mempeng'**
  String get methodHow;

  /// No description provided for @methodOrigin.
  ///
  /// In id, this message translates to:
  /// **'Asal-usul'**
  String get methodOrigin;

  /// No description provided for @methodResearch.
  ///
  /// In id, this message translates to:
  /// **'Dukungan riset'**
  String get methodResearch;

  /// No description provided for @methodSources.
  ///
  /// In id, this message translates to:
  /// **'Sumber'**
  String get methodSources;

  /// No description provided for @methodReadMore.
  ///
  /// In id, this message translates to:
  /// **'Baca selengkapnya'**
  String get methodReadMore;

  /// No description provided for @methodGotIt.
  ///
  /// In id, this message translates to:
  /// **'Mengerti'**
  String get methodGotIt;

  /// No description provided for @methodHonesty.
  ///
  /// In id, this message translates to:
  /// **'Label riset kuat dipakai hanya bila ada banyak eksperimen pendukung. Metode teruji praktik adalah cara kerja yang banyak dipakai, tetapi belum banyak diuji langsung.'**
  String get methodHonesty;

  /// No description provided for @settingsTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan'**
  String get settingsTitle;

  /// No description provided for @settingsTimer.
  ///
  /// In id, this message translates to:
  /// **'Timer fokus'**
  String get settingsTimer;

  /// No description provided for @settingsFocusMin.
  ///
  /// In id, this message translates to:
  /// **'Durasi fokus'**
  String get settingsFocusMin;

  /// No description provided for @settingsBreakMin.
  ///
  /// In id, this message translates to:
  /// **'Durasi jeda'**
  String get settingsBreakMin;

  /// No description provided for @minutes.
  ///
  /// In id, this message translates to:
  /// **'{min} menit'**
  String minutes(int min);

  /// No description provided for @settingsSound.
  ///
  /// In id, this message translates to:
  /// **'Nada akhir sesi'**
  String get settingsSound;

  /// No description provided for @toneBell.
  ///
  /// In id, this message translates to:
  /// **'Lonceng lembut'**
  String get toneBell;

  /// No description provided for @toneWood.
  ///
  /// In id, this message translates to:
  /// **'Ketukan kayu'**
  String get toneWood;

  /// No description provided for @toneVibrate.
  ///
  /// In id, this message translates to:
  /// **'Getar saja'**
  String get toneVibrate;

  /// No description provided for @settingsSoundNoteIos.
  ///
  /// In id, this message translates to:
  /// **'Di iPhone, nada tidak berbunyi saat mode senyap; hanya getar.'**
  String get settingsSoundNoteIos;

  /// No description provided for @settingsReminders.
  ///
  /// In id, this message translates to:
  /// **'Pengingat'**
  String get settingsReminders;

  /// No description provided for @settingsMorning.
  ///
  /// In id, this message translates to:
  /// **'Pengingat pagi'**
  String get settingsMorning;

  /// No description provided for @settingsEvening.
  ///
  /// In id, this message translates to:
  /// **'Pengingat refleksi malam'**
  String get settingsEvening;

  /// No description provided for @off.
  ///
  /// In id, this message translates to:
  /// **'Mati'**
  String get off;

  /// No description provided for @settingsBlock.
  ///
  /// In id, this message translates to:
  /// **'Mode Blokir Distraksi'**
  String get settingsBlock;

  /// No description provided for @settingsBlockToggle.
  ///
  /// In id, this message translates to:
  /// **'Bisukan notifikasi saat fokus'**
  String get settingsBlockToggle;

  /// No description provided for @settingsBlockPermission.
  ///
  /// In id, this message translates to:
  /// **'Mempeng butuh izin akses Jangan Ganggu'**
  String get settingsBlockPermission;

  /// No description provided for @settingsBlockGrant.
  ///
  /// In id, this message translates to:
  /// **'Beri izin'**
  String get settingsBlockGrant;

  /// No description provided for @settingsBlockGranted.
  ///
  /// In id, this message translates to:
  /// **'Izin sudah diberikan'**
  String get settingsBlockGranted;

  /// No description provided for @settingsBlockAndroidNote.
  ///
  /// In id, this message translates to:
  /// **'Hanya alarm Mempeng yang tetap berbunyi. Pengaturan Jangan Ganggu kamu dikembalikan saat sesi selesai atau saat Buka darurat.'**
  String get settingsBlockAndroidNote;

  /// No description provided for @settingsBlockIos.
  ///
  /// In id, this message translates to:
  /// **'Mode Blokir untuk iPhone menyusul di pembaruan berikutnya, setelah izin Screen Time dari Apple disetujui. Timer, tugas, dan nada sudah bisa dipakai.'**
  String get settingsBlockIos;

  /// No description provided for @settingsPrivacy.
  ///
  /// In id, this message translates to:
  /// **'Semua data tersimpan di perangkat ini saja. Tanpa akun, tanpa server, tanpa pelacakan.'**
  String get settingsPrivacy;

  /// No description provided for @introTitle.
  ///
  /// In id, this message translates to:
  /// **'Kenalan dulu: {name}'**
  String introTitle(String name);

  /// No description provided for @settingsBlockLaptop.
  ///
  /// In id, this message translates to:
  /// **'Di laptop, browser tidak bisa membisukan notifikasi app lain. Nyalakan mode fokus bawaan laptop (Focus Assist di Windows, Focus di Mac) saat sesi, atau pakai Mempeng di HP Android.'**
  String get settingsBlockLaptop;

  /// No description provided for @settingsRemindersLaptop.
  ///
  /// In id, this message translates to:
  /// **'Pengingat pagi, malam, dan jika–maka hanya ada di versi HP. Di laptop, nada akhir sesi berbunyi selama jendela Mempeng terbuka.'**
  String get settingsRemindersLaptop;

  /// No description provided for @desktopTagline.
  ///
  /// In id, this message translates to:
  /// **'Satu titik fokus'**
  String get desktopTagline;

  /// No description provided for @settingsSoundNoteLaptop.
  ///
  /// In id, this message translates to:
  /// **'Biarkan jendela Mempeng terbuka (boleh di belakang) supaya nada terdengar tepat waktu.'**
  String get settingsSoundNoteLaptop;

  /// No description provided for @settingsDarkMode.
  ///
  /// In id, this message translates to:
  /// **'Mode gelap'**
  String get settingsDarkMode;

  /// No description provided for @focusPanelNext.
  ///
  /// In id, this message translates to:
  /// **'Berikutnya: {title}'**
  String focusPanelNext(String title);

  /// No description provided for @focusPanelFree.
  ///
  /// In id, this message translates to:
  /// **'Sesi bebas, tanpa tugas tertentu'**
  String get focusPanelFree;

  /// No description provided for @focusStart.
  ///
  /// In id, this message translates to:
  /// **'Mulai fokus'**
  String get focusStart;

  /// No description provided for @floatOpen.
  ///
  /// In id, this message translates to:
  /// **'Mengambang'**
  String get floatOpen;

  /// No description provided for @floatHint.
  ///
  /// In id, this message translates to:
  /// **'Timer kecil yang selalu di atas app lain. Kamu bisa terus bekerja di laptop.'**
  String get floatHint;

  /// No description provided for @floatUnsupported.
  ///
  /// In id, this message translates to:
  /// **'Browser ini belum mendukung jendela mengambang. Coba Safari atau Chrome terbaru.'**
  String get floatUnsupported;

  /// No description provided for @floatPaused.
  ///
  /// In id, this message translates to:
  /// **'dijeda'**
  String get floatPaused;

  /// No description provided for @floatBreak.
  ///
  /// In id, this message translates to:
  /// **'jeda'**
  String get floatBreak;

  /// No description provided for @floatDone.
  ///
  /// In id, this message translates to:
  /// **'selesai'**
  String get floatDone;

  /// No description provided for @focusStopSession.
  ///
  /// In id, this message translates to:
  /// **'Hentikan sesi'**
  String get focusStopSession;

  /// No description provided for @sideReflection.
  ///
  /// In id, this message translates to:
  /// **'Refleksi'**
  String get sideReflection;

  /// No description provided for @sideMethods.
  ///
  /// In id, this message translates to:
  /// **'Metode'**
  String get sideMethods;

  /// No description provided for @tasksTitle.
  ///
  /// In id, this message translates to:
  /// **'Catatan tugas'**
  String get tasksTitle;

  /// No description provided for @clockTitle.
  ///
  /// In id, this message translates to:
  /// **'Jam'**
  String get clockTitle;

  /// No description provided for @calendarTitle.
  ///
  /// In id, this message translates to:
  /// **'Google Kalender'**
  String get calendarTitle;

  /// No description provided for @calendarEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tempel alamat Google Kalender kamu supaya jadwal hari ini tampil di sini.'**
  String get calendarEmpty;

  /// No description provided for @calendarSetup.
  ///
  /// In id, this message translates to:
  /// **'Hubungkan kalender'**
  String get calendarSetup;

  /// No description provided for @calendarOpen.
  ///
  /// In id, this message translates to:
  /// **'Buka Google Kalender'**
  String get calendarOpen;

  /// No description provided for @calendarFieldLabel.
  ///
  /// In id, this message translates to:
  /// **'Alamat Gmail atau link embed Google Kalender'**
  String get calendarFieldLabel;

  /// No description provided for @calendarFieldHint.
  ///
  /// In id, this message translates to:
  /// **'nama@gmail.com'**
  String get calendarFieldHint;

  /// No description provided for @calendarInvalid.
  ///
  /// In id, this message translates to:
  /// **'Isi alamat Gmail atau link yang diawali https://calendar.google.com/'**
  String get calendarInvalid;

  /// No description provided for @calendarNote.
  ///
  /// In id, this message translates to:
  /// **'Kalender dimuat langsung dari Google di browser ini. Mempeng tidak menyimpan atau mengirim isi kalendermu. Kalender pribadi hanya tampil bila browser ini sedang masuk ke akun Google-mu.'**
  String get calendarNote;

  /// No description provided for @calendarSave.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get calendarSave;

  /// No description provided for @calendarRemove.
  ///
  /// In id, this message translates to:
  /// **'Lepas kalender'**
  String get calendarRemove;

  /// No description provided for @calendarPhoneOnly.
  ///
  /// In id, this message translates to:
  /// **'Kalender tampil di versi laptop.'**
  String get calendarPhoneOnly;

  /// No description provided for @quoteTitle.
  ///
  /// In id, this message translates to:
  /// **'Kata motivasi'**
  String get quoteTitle;

  /// No description provided for @quoteNext.
  ///
  /// In id, this message translates to:
  /// **'Kata berikutnya'**
  String get quoteNext;

  /// No description provided for @todoTitle.
  ///
  /// In id, this message translates to:
  /// **'To-Do List'**
  String get todoTitle;

  /// No description provided for @journalTitle.
  ///
  /// In id, this message translates to:
  /// **'Jurnal'**
  String get journalTitle;

  /// No description provided for @journalSubtitle.
  ///
  /// In id, this message translates to:
  /// **'2 menit di akhir hari'**
  String get journalSubtitle;

  /// No description provided for @journalPrompt.
  ///
  /// In id, this message translates to:
  /// **'Tulis jurnal hari ini'**
  String get journalPrompt;

  /// No description provided for @journalHint.
  ///
  /// In id, this message translates to:
  /// **'Apa yang selesai, apa yang menghambat, dan satu hal untuk besok'**
  String get journalHint;

  /// No description provided for @methodsButton.
  ///
  /// In id, this message translates to:
  /// **'Metode'**
  String get methodsButton;

  /// No description provided for @noteDetailHint.
  ///
  /// In id, this message translates to:
  /// **'Sub judul (opsional)'**
  String get noteDetailHint;

  /// No description provided for @noteNoDetail.
  ///
  /// In id, this message translates to:
  /// **'Belum ada sub judul'**
  String get noteNoDetail;

  /// No description provided for @noteEdit.
  ///
  /// In id, this message translates to:
  /// **'Edit catatan'**
  String get noteEdit;

  /// No description provided for @noteTitleLabel.
  ///
  /// In id, this message translates to:
  /// **'Judul'**
  String get noteTitleLabel;

  /// No description provided for @noteDetailLabel.
  ///
  /// In id, this message translates to:
  /// **'Sub judul'**
  String get noteDetailLabel;

  /// No description provided for @noteSave.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get noteSave;

  /// No description provided for @noteCancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get noteCancel;

  /// No description provided for @notePlan.
  ///
  /// In id, this message translates to:
  /// **'Rencana'**
  String get notePlan;

  /// No description provided for @noteCategory.
  ///
  /// In id, this message translates to:
  /// **'Kategori'**
  String get noteCategory;

  /// No description provided for @catNone.
  ///
  /// In id, this message translates to:
  /// **'Kategori'**
  String get catNone;

  /// No description provided for @catClear.
  ///
  /// In id, this message translates to:
  /// **'Tanpa kategori'**
  String get catClear;

  /// No description provided for @catPriority.
  ///
  /// In id, this message translates to:
  /// **'Prioritas'**
  String get catPriority;

  /// No description provided for @catScheduled.
  ///
  /// In id, this message translates to:
  /// **'Dijadwalkan'**
  String get catScheduled;

  /// No description provided for @catDelegate.
  ///
  /// In id, this message translates to:
  /// **'Delegasikan'**
  String get catDelegate;

  /// No description provided for @catLater.
  ///
  /// In id, this message translates to:
  /// **'Nanti'**
  String get catLater;

  /// No description provided for @notePickDate.
  ///
  /// In id, this message translates to:
  /// **'Pilih tanggal'**
  String get notePickDate;

  /// No description provided for @noteAddTime.
  ///
  /// In id, this message translates to:
  /// **'Tambah jam'**
  String get noteAddTime;

  /// No description provided for @noteRemoveTime.
  ///
  /// In id, this message translates to:
  /// **'Hapus jam'**
  String get noteRemoveTime;

  /// No description provided for @noteAddToCalendar.
  ///
  /// In id, this message translates to:
  /// **'Tambah ke Google Kalender'**
  String get noteAddToCalendar;

  /// No description provided for @noteCalendarHint.
  ///
  /// In id, this message translates to:
  /// **'Google Kalender terbuka dengan acara terisi. Klik Simpan di sana; pengingatnya mengikuti notifikasi bawaan kalendermu.'**
  String get noteCalendarHint;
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
      <String>['id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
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
