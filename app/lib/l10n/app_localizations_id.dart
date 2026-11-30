// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Mempeng';

  @override
  String get tabToday => 'Hari ini';

  @override
  String get tabInbox => 'Inbox';

  @override
  String get tabReflection => 'Refleksi';

  @override
  String get tabMethods => 'Metode';

  @override
  String todayChosen(int count) {
    return '$count dari 3 dipilih';
  }

  @override
  String get todayEmptyTitle => 'Belum ada prioritas hari ini';

  @override
  String get todayEmptyBody =>
      'Pilih maksimal 3 tugas yang paling berdampak. Sisanya bisa menunggu.';

  @override
  String get todayPick => 'Pilih 20% teratas';

  @override
  String get todayPickMore => 'Pilih 1 tugas lagi';

  @override
  String todayFocusProgress(int done, int target) {
    return '$done dari $target menit fokus';
  }

  @override
  String todayStartFocus(String title) {
    return 'Mulai fokus: $title';
  }

  @override
  String get todayAllDone => 'Semua prioritas selesai. Saatnya refleksi.';

  @override
  String todayYesterdayNote(String note) {
    return 'Catatan kemarin: $note';
  }

  @override
  String get tagFrog => 'frog';

  @override
  String get tagTop => '20%';

  @override
  String get ifLabel => 'Jika';

  @override
  String get thenLabel => 'maka aku';

  @override
  String get pickTitle => 'Pilih 20% teratas';

  @override
  String get pickSubtitle =>
      'Mana yang paling berdampak? Maksimal 3. Tandai satu sebagai frog.';

  @override
  String get pickEmpty => 'Inbox kosong. Catat dulu tugasmu di Inbox.';

  @override
  String get pickLimit => 'Sudah 3 tugas. Lepas satu dulu kalau mau mengganti.';

  @override
  String get pickDone => 'Selesai';

  @override
  String get frogToggle => 'Jadikan frog';

  @override
  String get planTitle => 'Rencana tugas';

  @override
  String get planOutcome => 'Hasil akhirnya apa?';

  @override
  String get planOutcomeHint => 'Misal: Bab 3 terkirim ke dosen';

  @override
  String get planIf => 'Jika… (waktu atau tempat)';

  @override
  String get planIfHint => 'Misal: jam 08.00 di meja kerja';

  @override
  String get planThen => 'maka aku… (langkah pertama)';

  @override
  String get planThenHint => 'Misal: buka file bab 3';

  @override
  String get planRemind => 'Ingatkan aku jam';

  @override
  String get planRemindNone => 'Tanpa pengingat';

  @override
  String get planSave => 'Simpan rencana';

  @override
  String get planRemove => 'Kembalikan ke Inbox';

  @override
  String get planOutcomeRequired =>
      'Isi hasil akhirnya dulu, supaya jelas kapan tugas ini selesai.';

  @override
  String get inboxTitle => 'Inbox';

  @override
  String inboxCount(int count) {
    return '$count tugas';
  }

  @override
  String get inboxAddHint => 'Catat tugas…';

  @override
  String get inboxEmpty =>
      'Inbox kosong. Catat semua yang ada di kepala di sini.';

  @override
  String get inboxSort => 'Pilah dengan Eisenhower Matrix';

  @override
  String get inboxDeleted => 'Tugas dihapus';

  @override
  String get undo => 'Urungkan';

  @override
  String get matrixTitle => 'Pilah';

  @override
  String get matrixSubtitle => 'Taruh tugas ini di kotak yang paling pas';

  @override
  String get matrixDone => 'Semua tugas sudah dipilah.';

  @override
  String get matrixSkip => 'Lewati';

  @override
  String get qDoNow => 'Penting · Mendesak';

  @override
  String get qDoNowHint => 'Kerjakan hari ini';

  @override
  String get qSchedule => 'Penting · Tidak mendesak';

  @override
  String get qScheduleHint => 'Jadwalkan';

  @override
  String get qDelegate => 'Mendesak · Tidak penting';

  @override
  String get qDelegateHint => 'Persingkat atau delegasikan';

  @override
  String get qDrop => 'Tidak keduanya';

  @override
  String get qDropHint => 'Hapus atau nanti';

  @override
  String get focusPause => 'Jeda';

  @override
  String get focusResume => 'Lanjutkan';

  @override
  String get focusEmergency => 'Buka darurat';

  @override
  String get focusCapture => 'Catat ke inbox';

  @override
  String get focusCaptured => 'Masuk ke inbox';

  @override
  String get focusAutoHide => 'Hilang sendiri setelah 5 detik';

  @override
  String get focusBlocked => 'Notifikasi dibisukan';

  @override
  String get focusDoneTitle => 'Sesi selesai';

  @override
  String focusDoneBody(int min) {
    return '$min menit fokus tercatat.';
  }

  @override
  String focusStartBreak(int min) {
    return 'Mulai jeda $min menit';
  }

  @override
  String get focusMarkTaskDone => 'Tugas ini sudah selesai';

  @override
  String get focusStop => 'Cukup dulu';

  @override
  String get breakSkip => 'Lewati jeda';

  @override
  String get breakDoneTitle => 'Jeda selesai';

  @override
  String get breakNext => 'Mulai sesi berikutnya';

  @override
  String get settingsRounds => 'Jumlah sesi';

  @override
  String roundsCount(int n) {
    return '$n sesi';
  }

  @override
  String get roundsHint =>
      'Fokus dan jeda berganti sendiri sampai semua sesi selesai.';

  @override
  String focusRoundOf(int round, int total) {
    return 'Sesi $round dari $total';
  }

  @override
  String get seriesDoneTitle => 'Semua sesi selesai';

  @override
  String seriesDoneBody(int n) {
    return '$n sesi fokus tuntas.';
  }

  @override
  String get notifFocusEndTitle => 'Sesi fokus selesai';

  @override
  String get notifFocusEndBody => 'Waktunya jeda sebentar.';

  @override
  String get notifBreakEndTitle => 'Jeda selesai';

  @override
  String get notifBreakEndBody => 'Siap mulai sesi berikutnya?';

  @override
  String get notifMorningTitle => 'Pilih 20% teratas hari ini';

  @override
  String get notifMorningBody =>
      '2 menit saja: pilih maksimal 3 tugas dan satu frog.';

  @override
  String get notifEveningTitle => 'Refleksi 2 menit';

  @override
  String get notifEveningBody =>
      'Lihat apa yang selesai hari ini dan satu hal untuk besok.';

  @override
  String notifIfThenTitle(String action) {
    return 'Waktunya: $action';
  }

  @override
  String get reflectionTitle => 'Refleksi';

  @override
  String get reflectionSubtitle => '2 menit, lalu selesai';

  @override
  String get reflectionTopDone => 'Tugas prioritas selesai';

  @override
  String get reflectionFocusMin => 'Menit fokus';

  @override
  String reflectionTarget(int target, int done, int started) {
    return 'Target $target · $done dari $started sesi tuntas';
  }

  @override
  String get reflectionImprove => 'Satu hal yang diperbaiki besok';

  @override
  String get reflectionImproveHint =>
      'Misal: taruh HP di kamar lain saat sesi pertama';

  @override
  String get reflectionSave => 'Simpan';

  @override
  String get reflectionSaved => 'Tersimpan. Sampai besok.';

  @override
  String get reflectionLocal => 'Angka ini hanya tersimpan di perangkat ini.';

  @override
  String get methodsTitle => 'Metode';

  @override
  String get methodsSubtitle => 'Teori di balik setiap fitur';

  @override
  String get evidenceStrong => 'riset kuat';

  @override
  String get evidenceModerate => 'riset sedang';

  @override
  String get evidencePractice => 'teruji praktik';

  @override
  String get methodWhat => 'Apa itu?';

  @override
  String get methodHow => 'Cara pakai di Mempeng';

  @override
  String get methodOrigin => 'Asal-usul';

  @override
  String get methodResearch => 'Dukungan riset';

  @override
  String get methodSources => 'Sumber';

  @override
  String get methodReadMore => 'Baca selengkapnya';

  @override
  String get methodGotIt => 'Mengerti';

  @override
  String get methodHonesty =>
      'Label riset kuat dipakai hanya bila ada banyak eksperimen pendukung. Metode teruji praktik adalah cara kerja yang banyak dipakai, tetapi belum banyak diuji langsung.';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsTimer => 'Timer fokus';

  @override
  String get settingsFocusMin => 'Durasi fokus';

  @override
  String get settingsBreakMin => 'Durasi jeda';

  @override
  String minutes(int min) {
    return '$min menit';
  }

  @override
  String get settingsSound => 'Nada akhir sesi';

  @override
  String get toneBell => 'Lonceng lembut';

  @override
  String get toneWood => 'Ketukan kayu';

  @override
  String get toneVibrate => 'Getar saja';

  @override
  String get settingsSoundNoteIos =>
      'Di iPhone, nada tidak berbunyi saat mode senyap; hanya getar.';

  @override
  String get settingsReminders => 'Pengingat';

  @override
  String get settingsMorning => 'Pengingat pagi';

  @override
  String get settingsEvening => 'Pengingat refleksi malam';

  @override
  String get off => 'Mati';

  @override
  String get settingsBlock => 'Mode Blokir Distraksi';

  @override
  String get settingsBlockToggle => 'Bisukan notifikasi saat fokus';

  @override
  String get settingsBlockPermission =>
      'Mempeng butuh izin akses Jangan Ganggu';

  @override
  String get settingsBlockGrant => 'Beri izin';

  @override
  String get settingsBlockGranted => 'Izin sudah diberikan';

  @override
  String get settingsBlockAndroidNote =>
      'Hanya alarm Mempeng yang tetap berbunyi. Pengaturan Jangan Ganggu kamu dikembalikan saat sesi selesai atau saat Buka darurat.';

  @override
  String get settingsBlockIos =>
      'Mode Blokir untuk iPhone menyusul di pembaruan berikutnya, setelah izin Screen Time dari Apple disetujui. Timer, tugas, dan nada sudah bisa dipakai.';

  @override
  String get settingsPrivacy =>
      'Semua data tersimpan di perangkat ini saja. Tanpa akun, tanpa server, tanpa pelacakan.';

  @override
  String introTitle(String name) {
    return 'Kenalan dulu: $name';
  }

  @override
  String get settingsBlockLaptop =>
      'Di laptop, browser tidak bisa membisukan notifikasi app lain. Nyalakan mode fokus bawaan laptop (Focus Assist di Windows, Focus di Mac) saat sesi, atau pakai Mempeng di HP Android.';

  @override
  String get settingsRemindersLaptop =>
      'Pengingat pagi, malam, dan jika–maka hanya ada di versi HP. Di laptop, nada akhir sesi berbunyi selama jendela Mempeng terbuka.';

  @override
  String get desktopTagline => 'Satu titik fokus';

  @override
  String get settingsSoundNoteLaptop =>
      'Biarkan jendela Mempeng terbuka (boleh di belakang) supaya nada terdengar tepat waktu.';

  @override
  String get settingsDarkMode => 'Mode gelap';

  @override
  String focusPanelNext(String title) {
    return 'Berikutnya: $title';
  }

  @override
  String get focusPanelFree => 'Sesi bebas, tanpa tugas tertentu';

  @override
  String get focusStart => 'Mulai fokus';

  @override
  String get floatOpen => 'Mengambang';

  @override
  String get floatHint =>
      'Timer kecil yang selalu di atas app lain. Kamu bisa terus bekerja di laptop.';

  @override
  String get floatUnsupported =>
      'Browser ini belum mendukung jendela mengambang. Coba Safari atau Chrome terbaru.';

  @override
  String get floatPaused => 'dijeda';

  @override
  String get floatBreak => 'jeda';

  @override
  String get floatDone => 'selesai';

  @override
  String get focusStopSession => 'Hentikan sesi';

  @override
  String get sideReflection => 'Refleksi';

  @override
  String get sideMethods => 'Metode';

  @override
  String get tasksTitle => 'Catatan tugas';

  @override
  String get clockTitle => 'Jam';

  @override
  String get calendarTitle => 'Google Kalender';

  @override
  String get calendarEmpty =>
      'Tempel alamat Google Kalender kamu supaya jadwal hari ini tampil di sini.';

  @override
  String get calendarSetup => 'Hubungkan kalender';

  @override
  String get calendarOpen => 'Buka Google Kalender';

  @override
  String get calendarFieldLabel =>
      'Alamat Gmail atau link embed Google Kalender';

  @override
  String get calendarFieldHint => 'nama@gmail.com';

  @override
  String get calendarInvalid =>
      'Isi alamat Gmail atau link yang diawali https://calendar.google.com/';

  @override
  String get calendarNote =>
      'Kalender dimuat langsung dari Google di browser ini. Mempeng tidak menyimpan atau mengirim isi kalendermu. Kalender pribadi hanya tampil bila browser ini sedang masuk ke akun Google-mu.';

  @override
  String get calendarSave => 'Simpan';

  @override
  String get calendarRemove => 'Lepas kalender';

  @override
  String get calendarPhoneOnly => 'Kalender tampil di versi laptop.';

  @override
  String get quoteTitle => 'Kata motivasi';

  @override
  String get quoteNext => 'Kata berikutnya';

  @override
  String get todoTitle => 'To-Do List';

  @override
  String get journalTitle => 'Jurnal';

  @override
  String get journalSubtitle => '2 menit di akhir hari';

  @override
  String get journalPrompt => 'Tulis jurnal hari ini';

  @override
  String get journalHint =>
      'Apa yang selesai, apa yang menghambat, dan satu hal untuk besok';

  @override
  String get methodsButton => 'Metode';

  @override
  String get noteDetailHint => 'Sub judul (opsional)';

  @override
  String get noteNoDetail => 'Belum ada sub judul';

  @override
  String get noteEdit => 'Edit catatan';

  @override
  String get noteTitleLabel => 'Judul';

  @override
  String get noteDetailLabel => 'Sub judul';

  @override
  String get noteSave => 'Simpan';

  @override
  String get noteCancel => 'Batal';

  @override
  String get notePlan => 'Rencana';

  @override
  String get noteCategory => 'Kategori';

  @override
  String get catNone => 'Kategori';

  @override
  String get catClear => 'Tanpa kategori';

  @override
  String get catPriority => 'Prioritas';

  @override
  String get catScheduled => 'Dijadwalkan';

  @override
  String get catDelegate => 'Delegasikan';

  @override
  String get catLater => 'Nanti';

  @override
  String get notePickDate => 'Pilih tanggal';

  @override
  String get noteAddTime => 'Tambah jam';

  @override
  String get noteRemoveTime => 'Hapus jam';

  @override
  String get noteAddToCalendar => 'Tambah ke Google Kalender';

  @override
  String get noteCalendarHint =>
      'Google Kalender terbuka dengan acara terisi. Klik Simpan di sana; pengingatnya mengikuti notifikasi bawaan kalendermu.';
}
