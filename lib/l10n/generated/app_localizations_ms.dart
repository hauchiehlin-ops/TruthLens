// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get commonCancel => 'Batal';

  @override
  String get commonDelete => 'Padam';

  @override
  String get commonClose => 'Tutup';

  @override
  String commonCopyrightNotice(Object year) {
    return '© $year B&B出版 · E-mail: dr.cobra.lin@gmail.com';
  }

  @override
  String get verdictHuman => 'Ditulis oleh manusia';

  @override
  String get verdictLikelyHuman => 'Kemungkinan manusia';

  @override
  String get verdictMixed => 'Kandungan campuran';

  @override
  String get verdictLikelyAi => 'Kemungkinan AI';

  @override
  String get verdictAi => 'Dijana AI';

  @override
  String get inputSubtitle =>
      'Tampal atau taip teks untuk mengesan kandungan yang dijana AI';

  @override
  String get inputHint => 'Taip atau tampal teks untuk dianalisis…';

  @override
  String get inputHistoryTooltip => 'Sejarah';

  @override
  String get inputHelpTooltip => 'Panduan Pengguna';

  @override
  String get inputPrivacyTooltip => 'Dasar Privasi';

  @override
  String get inputSettingsTooltip => 'Tetapan';

  @override
  String get inputPasteButton => 'Tampal';

  @override
  String get inputOcrButton => 'OCR Imej';

  @override
  String get inputImportButton => 'Import Fail';

  @override
  String get inputStartButton => 'Mula Mengesan';

  @override
  String get inputClearTooltip => 'Kosongkan kandungan';

  @override
  String get inputTooShortSnackbar =>
      'Sila masukkan sekurang-kurangnya 40 aksara untuk analisis yang boleh dipercayai';

  @override
  String get inputOcrUnsupported =>
      'Pengecaman teks OCR tidak disokong pada platform ini';

  @override
  String get inputOcrRecognizing => 'Sedang mengecam…';

  @override
  String get inputOcrNoText => 'Tiada teks dikenal pasti dalam imej';

  @override
  String inputOcrRecognized(int count) {
    return 'Berjaya kenal pasti $count aksara';
  }

  @override
  String inputImportNoText(String fileName) {
    return '\"$fileName\" tiada kandungan teks yang boleh dibaca';
  }

  @override
  String inputImportSuccess(String fileName, int count) {
    return '\"$fileName\" telah diimport（$count aksara）';
  }

  @override
  String inputPdfOcrProgress(int page, int total) {
    return 'Lapisan teks PDF tidak tersedia; mengecam halaman $page daripada $total dengan OCR…';
  }

  @override
  String inputPdfOcrSuccess(String fileName, int count) {
    return 'Mengimport \"$fileName\" dengan OCR PDF ($count aksara)';
  }

  @override
  String inputPdfNeedsOcr(String fileName) {
    return '\"$fileName\" tiada lapisan teks yang boleh dipercayai. Konfigurasikan Web OCR atau gunakan aplikasi terpasang dengan OCR asli, kemudian import semula.';
  }

  @override
  String inputPdfTooManyPages(String fileName, int max) {
    return '\"$fileName\" memerlukan OCR tetapi melebihi had keselamatan $max halaman. Pisahkan PDF dan import setiap bahagian.';
  }

  @override
  String inputPdfUnreadable(String fileName) {
    return '\"$fileName\" tidak dapat dibaca dengan boleh dipercayai. Ia mungkin rosak, dilindungi kata laluan, atau tidak disokong oleh perkhidmatan OCR yang dikonfigurasi.';
  }

  @override
  String inputDocLegacyUnreadable(Object fileName) {
    return '\"$fileName\" ialah fail .doc lama dan teksnya tidak dapat diekstrak dengan boleh dipercayai. Simpan sebagai .docx dalam Word atau eksport ke PDF, kemudian import semula.';
  }

  @override
  String inputActiveModel(String modelId) {
    return 'Model: $modelId';
  }

  @override
  String get inputNoModel =>
      'Tiada model dipasang（hanya analisis statistik/gaya）';

  @override
  String inputCharCount(int count) {
    return '$count aksara';
  }

  @override
  String get analysisAppBarTitle => 'Menganalisis';

  @override
  String get analysisEngineTransformer => 'Pengelas Transformer';

  @override
  String get analysisEngineStatistical => 'Analisis Statistik';

  @override
  String get analysisEngineStylometry => 'Analisis Gaya Penulisan';

  @override
  String get analysisEngineAdversarial => 'Pertahanan Adversarial';

  @override
  String analysisProgressSemantics(int done, int total) {
    return 'Analisis sedang berjalan, $done daripada $total enjin selesai';
  }

  @override
  String get analysisDoneSemantics => 'Selesai';

  @override
  String analysisPreliminaryResult(int percent) {
    return 'Keputusan awal: kebarangkalian AI $percent%';
  }

  @override
  String analysisPreliminaryResultRefining(int percent) {
    return 'Keputusan awal: kebarangkalian AI $percent% (memperhalusi…)';
  }

  @override
  String get engineNameAdversarialFull =>
      'Pertahanan Adversarial（Pengesanan Parafrasa）';

  @override
  String get modelNecessityText =>
      'Tanpa memuat turun model pengesanan rangkaian neural, OmniTrace masih berfungsi tetapi hanya menggunakan analisis statistik dan gaya penulisan, dengan ketepatan dan sokongan berbilang bahasa yang terhad. Selepas memuat turun model, pengelas Transformer berbilang bahasa akan menyertai undian ensemble, meningkatkan ketepatan dan kebolehpercayaan dengan ketara. Model dijalankan pada peranti; selepas dimuat turun, ia tidak memuat naik sebarang kandungan.';

  @override
  String get modelPromptTitle =>
      'Disyorkan memuat turun model pengesanan untuk analisis lengkap';

  @override
  String get modelPromptDontRemind => 'Jangan ingatkan saya lagi';

  @override
  String get modelPromptSkip => 'Langkau buat masa ini';

  @override
  String get modelPromptDownload => 'Pergi memuat turun';

  @override
  String get firstRunModelPromptTitle => 'Tambah model pengesanan?';

  @override
  String get firstRunModelPromptBody =>
      'OmniTrace sudah boleh digunakan: enjin statistik dan gaya penulisan sudah sedia. Menambah model neural pada peranti akan membawa pengelas berbilang bahasa ke dalam undian ensemble, sekali gus meningkatkan ketepatan dan liputan bahasa dengan ketara. Model berjalan sepenuhnya dalam pelayar anda dan tidak pernah memuat naik dokumen anda. Anda juga boleh membuat keputusan kemudian melalui \"Tetapan → Pengurusan Model AI\".';

  @override
  String get firstRunModelPromptLater => 'Bukan sekarang';

  @override
  String get firstRunModelPromptGo => 'Pilih model';

  @override
  String get modernChineseModelPromptTitle =>
      'Tingkatkan pengesanan bahasa Cina';

  @override
  String get modernChineseModelPromptBody =>
      'Dokumen bahasa Cina ini kini tidak mempunyai pengesan bahasa Cina moden (kira-kira 98 MB). Model berbilang bahasa yang lama ditentukur pada teks generasi awal dan mungkin terlepas tulisan Cina masa kini bergaya DeepSeek, Gemini dan GPT. Muat turun model khusus pada peranti untuk hasil yang lebih tepat ditentukur, atau teruskan dengan sandaran merentas bahasa yang lebih lemah.';

  @override
  String get onboardingWelcomeTitle => 'Selamat datang ke OmniTrace';

  @override
  String get onboardingHeadline => 'Pengesanan kandungan AI pada peranti';

  @override
  String get onboardingDetectedDevice => 'Peranti dikesan';

  @override
  String get onboardingChooseModel => 'Pilih model untuk dimuat turun';

  @override
  String get onboardingRecommendHint =>
      '\"Disyorkan\" ditanda berdasarkan perkakasan anda; anda juga boleh memilih pilihan lain.';

  @override
  String get onboardingBundleTitle => 'Cadangan untuk peranti ini';

  @override
  String onboardingBundleSummary(int count, String size) {
    return '$count model · sejumlah $size MB';
  }

  @override
  String onboardingBundleStorage(String available, String remaining) {
    return 'Storan pelayar: $available MB tersedia, kira-kira $remaining MB tinggal selepas muat turun';
  }

  @override
  String get onboardingStorageNotPersisted =>
      'Model yang dimuat turun belum dilindungi daripada pembersihan automatik. Jika ruang cakera berkurangan, pelayar boleh membuangnya dan anda terpaksa memuat turun semula. Memasang OmniTrace sebagai aplikasi meningkatkan peluang pelayar mengekalkannya.';

  @override
  String get onboardingInstallAppButton => 'Pasang sebagai aplikasi';

  @override
  String get onboardingSkipButton =>
      'Putuskan kemudian（guna analisis statistik/gaya tanpa model）';

  @override
  String get onboardingSkipHint =>
      'Anda masih boleh memuat turun bila-bila masa dari \"Tetapan → Pengurusan Model AI\"; anda akan diingatkan semula apabila menggunakan analisis yang memerlukan model.';

  @override
  String get modelListCustomImportedLabel => 'Model diimport tersuai:';

  @override
  String get modelListActiveChip => 'Digunakan';

  @override
  String get modelListRecommendedChip => 'Disyorkan';

  @override
  String get modelListCustomChip => 'Tersuai';

  @override
  String modelListSizeLangRam(
    String size,
    String langs,
    int ram,
    String version,
  ) {
    return '$size · $langs · Perlu ${ram}GB RAM · v$version';
  }

  @override
  String modelListSizeTokenizerLabel(String size, String tokenizer, int index) {
    return 'Saiz: $size · Tokenizer: $tokenizer · Indeks Label AI: $index';
  }

  @override
  String modelListDownloadingProgress(
    int percent,
    String downloaded,
    String total,
  ) {
    return 'Memuat turun… $percent%（$downloaded / $total）';
  }

  @override
  String modelListDownloadButton(String size) {
    return 'Muat turun（$size）';
  }

  @override
  String get modelListComingSoonChip => 'Akan datang';

  @override
  String get modelListSetActiveButton => 'Tetapkan sebagai aktif';

  @override
  String get modelListUpdateButton => 'Kemas kini';

  @override
  String get modelListDeleteTooltip => 'Padam';

  @override
  String get modelListPageButton => 'Halaman model';

  @override
  String get modelListMayExceedMemory => 'Mungkin melebihi memori peranti';

  @override
  String modelListFailedPrefix(String error) {
    return 'Gagal: $error';
  }

  @override
  String get modelCatalogLoadFailed => 'Tidak dapat memuatkan katalog model';

  @override
  String get modelCatalogEmpty => 'Tiada model tersedia';

  @override
  String modelDownloadPathChip(String label) {
    return 'Laluan muat turun $label';
  }

  @override
  String get modelDownloadPathModelFile => 'Fail model';

  @override
  String get modelDownloadPathCopied => 'Laluan muat turun disalin';

  @override
  String settingsSaveFailed(String error) {
    return 'Gagal menyimpan tetapan: $error';
  }

  @override
  String get modelListDeleteConfirmTitle => 'Padam model?';

  @override
  String modelListDeleteConfirmBody(String name, String size) {
    return 'Ini akan memadam \"$name\"（$size）. Anda perlu memuat turun semula untuk menggunakannya lagi.';
  }

  @override
  String modelListDeleteCustomConfirmBody(String name, String size) {
    return 'Ini akan memadam \"$name\" yang diimport tersuai（$size）. Anda perlu mengimport semula untuk menggunakannya lagi.';
  }

  @override
  String get modelImportAppBarTitle => 'Import Model ONNX Tersuai';

  @override
  String get modelImportStep1Title => '1. Pilih fail model ONNX';

  @override
  String modelImportSelectedFile(String name) {
    return 'Dipilih: $name';
  }

  @override
  String get modelImportNoFileSelected => 'Tiada fail model dipilih (.onnx)';

  @override
  String get modelImportBrowseButton => 'Semak imbas';

  @override
  String get modelImportCheckingDuplicate =>
      'Menyemak sama ada fail yang sama telah diimport…';

  @override
  String get modelImportDuplicateTitle =>
      'Model dengan kandungan yang sama telah diimport';

  @override
  String modelImportDuplicateBody(String name, String role) {
    return 'Fail ini mempunyai kandungan yang sama sepenuhnya dengan \"$name\"（peranan: $role）. Jika anda hanya ingin menukar model aktif, pergi ke \"Pengurusan Model AI\" dan tetapkan sebagai aktif secara terus — tidak perlu import semula. Anda masih boleh meneruskan langkah di bawah.';
  }

  @override
  String get modelImportStep2Title => '2. Konfigurasi';

  @override
  String get modelImportNameLabel => 'Nama paparan model';

  @override
  String get modelImportNameRequired => 'Nama tidak boleh kosong';

  @override
  String get modelImportRoleLabel => 'Peranan enjin sasaran';

  @override
  String get modelImportTokenizerTypeLabel => 'Jenis Tokenizer';

  @override
  String get modelImportTokenizerBert => 'BERT (WordPiece)';

  @override
  String get modelImportTokenizerRoberta => 'RoBERTa (BPE)';

  @override
  String get modelImportTokenizerNone => 'Tiada (tiada Tokenizer/aras aksara)';

  @override
  String get modelImportNoTokenizerSelected =>
      'Tiada fail Tokenizer dipilih (.json)';

  @override
  String modelImportTokenizerSelected(String name) {
    return 'Dipilih: $name';
  }

  @override
  String get modelImportAiLabelIndexLabel => 'Indeks output label AI';

  @override
  String get modelImportIndex0 => 'Indeks 0 (cth. RoBERTa)';

  @override
  String get modelImportIndex1 => 'Indeks 1 (cth. DistilBERT)';

  @override
  String get modelImportStep3Title => '3. Uji & sahkan';

  @override
  String get modelImportTestInputLabel => 'Teks input ujian';

  @override
  String get modelImportRunTestButton => 'Jalankan inferens ujian';

  @override
  String get modelImportResultLabel => 'Hasil inferens (kebarangkalian AI):';

  @override
  String modelImportTestFailed(String error) {
    return 'Ujian gagal: $error';
  }

  @override
  String get modelImportConfirmButton => 'Sahkan import dan aktifkan model';

  @override
  String get modelImportSelectTokenizerFirst =>
      'Sila pilih fail Tokenizer dahulu';

  @override
  String get modelImportSelectTokenizer => 'Sila pilih fail Tokenizer';

  @override
  String get modelImportSuccessSnackbar =>
      'Model berjaya diimport! Ditetapkan secara automatik sebagai model aktif.';

  @override
  String get modelImportFailedSnackbar =>
      'Import model gagal. Sila semak kebenaran atau log';

  @override
  String get settingsAppBarTitle => 'Tetapan';

  @override
  String get settingsEslTitle => 'Pembetulan bias ESL (bukan penutur asli)';

  @override
  String get settingsEslSubtitle =>
      'Secara automatik mengurangkan pemberat model statistik apabila gaya penulisan bukan penutur asli dikesan';

  @override
  String get settingsEngineSectionTitle =>
      'Tetapan enjin sub-pengesanan (Ensemble)';

  @override
  String get settingsEngineTransformerTitle =>
      'Pengelas AI berbilang bahasa (Transformer)';

  @override
  String get settingsEngineTransformerSubtitle =>
      'Menggunakan model rangkaian neural Transformer untuk ramalan kebarangkalian AI pada peranti';

  @override
  String get settingsEngineStatisticalTitle =>
      'Enjin analisis statistik (Statistical)';

  @override
  String get settingsEngineStatisticalSubtitle =>
      'Menentukan keteraturan bahasa melalui variasi panjang ayat, Burstiness dan PPL';

  @override
  String get settingsEngineStylometryTitle =>
      'Analisis gaya penulisan (Stylometry)';

  @override
  String get settingsEngineStylometrySubtitle =>
      'Menganalisis kelancaran semantik, corak ayat berulang dan penggunaan kata hubung';

  @override
  String get settingsEngineAdversarialTitle =>
      'Pengesanan parafrasa adversarial (Adversarial)';

  @override
  String get settingsEngineAdversarialSubtitle =>
      'Mengesan sama ada teks telah diparafrasa mesin atau diproses untuk menghapuskan kesan AI';

  @override
  String get settingsEngineWeightsTitle => 'Pemberat model AI';

  @override
  String get settingsEngineWeightsSubtitle =>
      'Tetapkan pengaruh setiap enjin pada hasil gabungan. Jumlah mesti tepat 100% sebelum disimpan.';

  @override
  String get settingsEngineInfoTooltip => 'Fungsi enjin ini';

  @override
  String get settingsEngineTransformerHelp =>
      'Menilai blok perenggan yang mengekalkan konteks dengan Transformer berbilang bahasa, kemudian memetakan skor blok kembali kepada ayat untuk laporan terperinci. Pemberat menetapkan pengaruh, manakala isyarat AI menentukan sumbangan sebenar.';

  @override
  String get settingsEngineStatisticalHelp =>
      'Mengukur perplexity, kebolehramalan, burstiness dan variasi panjang ayat. Pembetulan ESL boleh mengurangkan pemberat berkesan.';

  @override
  String get settingsEngineStylometryHelp =>
      'Memeriksa penanda gaya seperti pembukaan berulang, peralihan berformula dan senarai berlebihan. Tanpa padanan, isyarat ialah 0%.';

  @override
  String get settingsEngineAdversarialHelp =>
      'Mencari teks AI yang diparafrasa atau dibuang jejaknya. Skor rendah hanya bukti baki yang lemah, bukan pengesanan positif.';

  @override
  String settingsEngineWeightsTotalValid(int total) {
    return 'Jumlah: $total% — sedia disimpan';
  }

  @override
  String settingsEngineWeightsTotalInvalid(int total) {
    return 'Jumlah: $total% — laraskan tepat kepada 100%';
  }

  @override
  String get settingsEngineWeightsSave => 'Simpan pemberat';

  @override
  String get settingsEngineWeightsSaved =>
      'Pemberat model AI disimpan pada peranti ini';

  @override
  String get settingsEngineWeightsRestoreDefaults => 'Pulihkan lalai';

  @override
  String get engineReasonDisabledByUser =>
      'Pengguna telah mematikan enjin ini dalam Tetapan';

  @override
  String engineReasonTransformerNoStrongSentence(
    String model,
    int total,
    int percent,
  ) {
    return '$model: tiada daripada $total ayat melepasi ambang AI kuat; isyarat lemah yang ditentukur ialah $percent%';
  }

  @override
  String reportEngineSignalLabel(int percent) {
    return 'Isyarat AI $percent%';
  }

  @override
  String reportEngineDirectionalIndex(int percent) {
    return 'Arah lemah $percent/100';
  }

  @override
  String get reportEngineNoDirectionalSignal => 'Tiada isyarat arah';

  @override
  String get reportEngineExecutedNoStrongSignal =>
      'Dijalankan, tiada isyarat kuat';

  @override
  String get reportEngineSignalExplanation =>
      'Isyarat AI ialah kebarangkalian enjin untuk dokumen ini. Berat yang ditetapkan mengawal pengaruhnya dan mata sumbangan diagihkan supaya jumlah yang dipaparkan sepadan tepat dengan kebarangkalian AI keseluruhan. ‘Tidak dikesan’ bermaksud di bawah ambang isyarat kuat 60%, bukan semestinya bernilai sifar.';

  @override
  String engineReasonAdversarialNoStrongSentence(int total, int percent) {
    return 'Tiada satu pun daripada $total ayat melepasi ambang parafrasa kuat; isyarat lemah yang ditentukur ialah $percent%';
  }

  @override
  String engineReasonAdversarialStrongSentences(
    int count,
    int total,
    int percent,
  ) {
    return '$count daripada $total ayat melepasi ambang parafrasa kuat; isyarat dokumen yang ditentukur ialah $percent%';
  }

  @override
  String get settingsLinkVerificationTitle =>
      'Pengesahan pautan hiper & bibliografi';

  @override
  String get settingsLinkVerificationSubtitle =>
      'Laporan akan menyambung untuk menyemak sama ada URL dan entri bibliografi yang dikesan dalam dokumen benar-benar wujud (kandungan yang dijana AI sering menyertakan rujukan yang kelihatan munasabah tetapi rekaan). Pautan akademik format DOI, dan rujukan format \"pengarang—tahun\" tanpa pautan, kedua-duanya disemak terhadap daftar awam Crossref. Model pengesanan AI teras masih berjalan sepenuhnya pada peranti dan tidak pernah menghantar kandungan dokumen; sambungan hanya digunakan untuk pengesahan ini dan semakan kemas kini model, dan boleh dimatikan di sini.';

  @override
  String get settingsThemeTitle => 'Tema paparan';

  @override
  String get settingsLanguageTitle => 'Bahasa';

  @override
  String get settingsLanguageSubtitle => 'Pilih bahasa paparan aplikasi';

  @override
  String get settingsModelManagementTitle => 'Pengurusan Model AI';

  @override
  String get settingsModelManagementSubtitle =>
      'Muat turun model pengesanan dan LLM penulisan laporan untuk mengaktifkan keupayaan inferens penuh';

  @override
  String get settingsModelManagementUpdateSubtitle =>
      'Kemas kini model dikesan — disyorkan untuk disemak';

  @override
  String get settingsOpenButton => 'Buka';

  @override
  String get settingsCustomImportTitle => 'Import & uji model ONNX tersuai';

  @override
  String get settingsCustomImportSubtitle =>
      'Import model ONNX tersuai tempatan dan konfigurasi Tokenizer serta jalankan ujian inferens';

  @override
  String get modelImportWebUnsupported =>
      'Import model tersuai belum disokong dalam versi web. Sila gunakan versi aplikasi.';

  @override
  String get settingsModelManagerAppBarTitle => 'Pengurusan Model AI';

  @override
  String get settingsImportTooltip => 'Import model ONNX tempatan';

  @override
  String settingsDeviceLabel(String summary) {
    return 'Peranti: $summary';
  }

  @override
  String get historyAppBarTitle => 'Sejarah';

  @override
  String get historyClearAllTooltip => 'Kosongkan semua';

  @override
  String get historySearchHint => 'Cari sejarah…';

  @override
  String get historyUntitledDocument => 'Dokumen tanpa tajuk';

  @override
  String get historyDeletedSnackbar => 'Entri telah dipadam';

  @override
  String get historyClearAllTitle => 'Kosongkan semua sejarah?';

  @override
  String historyClearAllBody(int count) {
    return 'Ini akan memadam semua $count entri. Tindakan ini tidak boleh dibatalkan.';
  }

  @override
  String get historyClearButton => 'Kosongkan';

  @override
  String get historyDeleteEntryTitle => 'Padam entri ini?';

  @override
  String get historyReanalyzeTooltip => 'Analisis semula';

  @override
  String get historyEmptyDefault => 'Belum ada sejarah pengesanan';

  @override
  String historyEmptySearch(String query) {
    return 'Tiada entri sepadan dengan \"$query\"';
  }

  @override
  String historyEntrySemantics(
    String verdict,
    int percent,
    String time,
    String text,
  ) {
    return '$verdict, kebarangkalian AI $percent%, $time. $text';
  }

  @override
  String get reportAppBarTitle => 'Laporan Pengesanan';

  @override
  String get reportExportTooltip => 'Eksport laporan';

  @override
  String get reportHomeTooltip => 'Kembali ke utama';

  @override
  String get reportGeneratingTitle => 'Menjana laporan…';

  @override
  String get reportSourceLlm => 'Laporan dijana AI';

  @override
  String get reportSourceTemplate => 'Laporan dijana templat';

  @override
  String reportSentenceSummary(int total, int ai, int human, String seconds) {
    return '$total ayat · $ai kemungkinan AI · $human kemungkinan manusia · $seconds saat berlalu';
  }

  @override
  String get reportExportPdf => 'Eksport laporan PDF';

  @override
  String get reportExportCsv => 'Eksport data CSV';

  @override
  String get reportExportJson => 'Eksport JSON (integrasi sistem)';

  @override
  String get reportExportPng => 'Eksport kad ringkasan (PNG)';

  @override
  String reportExported(String path) {
    return 'Dieksport: $path';
  }

  @override
  String reportExportFailed(String error) {
    return 'Eksport gagal: $error';
  }

  @override
  String get reportEngineWeightLabel => 'Pemberatan';

  @override
  String get privacySealNoticeText =>
      'Notis analisis pada peranti: semua penilaian AI dalam laporan ini dikira pada peranti anda; dokumen tidak dimuat naik ke mana-mana pelayan.';

  @override
  String get reportModelCalibrationTitle =>
      'Penyelarasan Automatik Penanda Aras Model';

  @override
  String get reportCommunityDiscoveredTag => 'Komuniti (HuggingFace)';

  @override
  String get reportEngineBreakdownTitle => 'Pecahan enjin';

  @override
  String get reportEngineNotInstalled => 'Tidak dipasang';

  @override
  String get reportEngineLoadFailedBadge => 'Gagal memuatkan';

  @override
  String get reportEngineAnalysisLevelTitle => 'Lapisan analisis enjin';

  @override
  String get reportVerdictAiLikelihood => 'Kecenderungan AI';

  @override
  String get reportVerdictHumanLikelihood => 'Penulisan Manusia';

  @override
  String get reportRadarRoleTransformer => 'Pengelas Transformer';

  @override
  String get reportRadarRoleStatistical => 'Analisis statistik';

  @override
  String get reportRadarRoleStylometry => 'Analisis stilometri';

  @override
  String get reportRadarRoleAdversarial => 'Pertahanan adversarial';

  @override
  String get reportRadarAxisTransformer => 'Pengelas ayat';

  @override
  String get reportRadarAxisStatistical => 'Keteraturan bahasa';

  @override
  String get reportRadarAxisStylometry => 'Gaya penulisan';

  @override
  String get reportRadarAxisAdversarial => 'Pertahanan penulisan semula';

  @override
  String get reportVerdictBadgeTitle => 'Keputusan keseluruhan';

  @override
  String reportVerdictBadgeProbability(int percent) {
    return 'Kebarangkalian AI keseluruhan $percent%';
  }

  @override
  String get reportVerdictHintHuman =>
      'Kebanyakan isyarat enjin condong kepada penulisan manusia yang semula jadi.';

  @override
  String get reportVerdictHintLikelyHuman =>
      'Secara keseluruhan condong kepada manusia, dengan sedikit ketidakpastian model yang tinggal.';

  @override
  String get reportVerdictHintMixed =>
      'Isyarat enjin bercampur; baca analisis terperinci bersama keputusan ini.';

  @override
  String get reportVerdictHintLikelyAi =>
      'Beberapa penunjuk condong kepada AI; semak semula bahagian berskor tinggi.';

  @override
  String get reportVerdictHintAi =>
      'Isyarat keseluruhan sangat condong kepada kandungan yang dijana atau ditulis semula oleh AI.';

  @override
  String reportSynthesisOverall(String verdict, int percent) {
    return 'Keputusan keseluruhan: $verdict; kebarangkalian AI keseluruhan $percent%.';
  }

  @override
  String reportSynthesisStrongestSignal(String label, int percent) {
    return 'Isyarat tunggal terkuat: $label ($percent%), tetapi keputusan akhir menggabungkan wajaran enjin dan bukan kesimpulan satu enjin sahaja.';
  }

  @override
  String reportSynthesisStrongestContribution(String label, int points) {
    return 'Sumbangan berwajaran terbesar buat masa ini datang daripada $label (kira-kira $points mata peratusan).';
  }

  @override
  String get reportSynthesisStyleCaveat =>
      '\"Tiada gaya penulisan AI yang jelas dikesan\" hanya bermaksud enjin gaya tidak menemui corak ayat tetap atau corak perkataan peralihan; model lain masih boleh meningkatkan skor keseluruhan melalui keteraturan bahasa, pengelasan ayat, atau isyarat penulisan semula.';

  @override
  String get reportSynthesisModelGap =>
      'Apabila sesetengah enjin tidak mengambil bahagian, gunakan dahulu \"Lengkapkan model analisis yang disyorkan\" dalam Pengurusan Model; jika masih gagal, analisis terperinci akan menyatakan sama ada puncanya model hilang, tokenizer tidak disokong, fail hilang, atau had keserasian Web/ONNX Runtime.';

  @override
  String reportEngineRelationshipUnavailable(String label, String hint) {
    return '$label tidak mengambil bahagian dalam undian berwajaran ini, jadi dimensi ini dipaparkan sebagai 0%. $hint';
  }

  @override
  String reportEngineRelationshipAvailable(
    int weight,
    int points,
    String variantText,
  ) {
    return 'Berat peranan $weight%, menyumbang kira-kira $points mata peratusan kepada skor keseluruhan$variantText.';
  }

  @override
  String reportEngineVariantMerged(int count) {
    return ' (menggabungkan $count varian model)';
  }

  @override
  String reportEngineFallbackUnavailable(String label) {
    return '$label tidak mengambil bahagian dalam undian ini.';
  }

  @override
  String reportEngineFallbackAvailable(String label) {
    return '$label tidak mengembalikan sebarang penjelasan teks tambahan.';
  }

  @override
  String get reportEngineResolutionTransformer =>
      'Penyelesaian: muat turun dan aktifkan Transformer berbilang bahasa dalam Pengurusan Model; jika telah dimuat turun, muat turun semula model dan tokenizer.';

  @override
  String get reportEngineResolutionAdversarial =>
      'Penyelesaian: muat turun semula model pengesanan penulisan semula dan tokenizer dalam Pengurusan Model; pada web, kemas kini kepada versi dengan pembaikan keserasian BigInt dan analisis semula.';

  @override
  String reportEngineReasonBigInt(String reason) {
    return '$reason. Punca: Web ONNX Runtime mengembalikan tensor BigInt yang tidak dapat ditukar oleh jambatan lama; kemas kini kepada versi yang telah dibaiki dan analisis semula.';
  }

  @override
  String reportEngineReasonTokenizer(String reason) {
    return '$reason. Penyelesaian: tukar kepada model katalog, atau muat turun semula model dan tokenizer.';
  }

  @override
  String reportEngineReasonNoActiveTransformer(String reason) {
    return '$reason. Penyelesaian: buka Pengurusan Model, ketik \"Lengkapkan model analisis yang disyorkan\", dan sahkan Transformer berbilang bahasa ditandakan aktif.';
  }

  @override
  String get reportDetailAnalysisTitle => 'Analisis terperinci';

  @override
  String get reportNoEngineData => 'Tiada data enjin';

  @override
  String get ocrGeminiKeyRequired => 'Masukkan kunci API Gemini dahulu.';

  @override
  String get ocrGeminiKeyValid => 'Kunci API Gemini sah dan boleh dicapai.';

  @override
  String get ocrGeminiKeyUnreachable =>
      'Tidak dapat menghubungi API Gemini. Sila semak kunci.';

  @override
  String get ocrStatusLocalUnset =>
      'OCR setempat: titik akhir belum ditetapkan';

  @override
  String get ocrStatusLocalUntested =>
      'OCR setempat: titik akhir ditetapkan, belum diuji';

  @override
  String get ocrStatusLocalTesting => 'OCR setempat: menguji sambungan';

  @override
  String get ocrStatusLocalReady => 'OCR setempat: sedia';

  @override
  String get ocrStatusLocalUnreachable => 'OCR setempat: tidak dapat dicapai';

  @override
  String get ocrStatusGeminiUnset => 'Gemini: tiada kunci';

  @override
  String get ocrStatusGeminiUntested => 'Gemini: kunci ditetapkan, belum diuji';

  @override
  String get ocrStatusGeminiVerifying => 'Gemini: mengesahkan kunci';

  @override
  String get ocrStatusGeminiValid => 'Gemini: kunci sah';

  @override
  String get ocrStatusGeminiInvalid =>
      'Gemini: tidak sah atau tidak dapat dicapai';

  @override
  String get ocrActiveLocalVerified =>
      'Enjin aktif: pelayan OCR setempat (disahkan)';

  @override
  String get ocrActiveLocalUntested =>
      'Enjin aktif: pelayan OCR setempat (belum diuji)';

  @override
  String get ocrActiveGeminiVerified => 'Enjin aktif: API Gemini (disahkan)';

  @override
  String get ocrActiveGeminiUntested => 'Enjin aktif: API Gemini (belum diuji)';

  @override
  String get ocrActiveNone => 'Belum ada enjin OCR dikonfigurasi';

  @override
  String get ocrDetectAndDownload => 'Kesan sistem & muat turun pemasang';

  @override
  String get ocrAutoInstallUnavailable => 'Pemasangan automatik tidak tersedia';

  @override
  String get ocrUnsupportedPlatformBody =>
      'Platform semasa bukan sasaran pemasangan desktop satu klik yang disokong. Pelayar web tidak boleh memasang dan memulakan perkhidmatan OCR setempat pada iOS, Android, Linux atau sistem yang tidak diketahui.\n\nPilihan:\n1. Gunakan pembantu ini daripada pelayar desktop macOS atau Windows.\n2. Gunakan kunci API Gemini sebagai sandaran OCR web.\n3. Pengguna mahir boleh membuka projek OCR, menjalankan titik akhir /ocr yang serasi, kemudian masukkan URL di sini.';

  @override
  String ocrInstallerReady(String osName) {
    return 'Pemasang $osName sudah sedia';
  }

  @override
  String get ocrRunInstructionMac => 'bash ~/Downloads/setup_and_run_ocr.sh';

  @override
  String get ocrRunInstructionWindows =>
      'klik dua kali setup_and_run_ocr.bat dalam Downloads';

  @override
  String ocrAssistantDownloadedBody(
    String osName,
    String endpoint,
    String fileName,
    String runInstruction,
    String testButton,
  ) {
    return '$osName dikesan, dan titik akhir setempat telah diisi secara automatik:\n$endpoint\n\nPelayar anda mula memuat turun $fileName. Atas sebab keselamatan pelayar, OmniTrace Web tidak boleh menjalankan pemasang atau mengubah tetapan permulaan.\n\nLangkah seterusnya:\n1. Jalankan pemasang yang dimuat turun: $runInstruction\n2. Tunggu sehingga terminal atau tetingkap menyatakan perkhidmatan OCR sedia.\n3. Kembali ke sini dan pilih \"$testButton\".\n\nSelepas ujian berjaya, OCR imej akan menggunakan perkhidmatan setempat ini dahulu. Imej tidak dihantar ke Gemini melainkan anda turut menetapkan kunci API Gemini sebagai sandaran.';
  }

  @override
  String get reportEngineNotParticipated => 'Tidak terlibat';

  @override
  String get reportAiContentReportTitle => 'Laporan Pengesanan Kandungan AI';

  @override
  String reportAnalysisTimeLabel(String time) {
    return 'Masa analisis: $time';
  }

  @override
  String get reportDownloadPdfButton => 'Muat turun PDF';

  @override
  String get reportSuspiciousLocationsTitle => 'Lokasi kandungan mencurigakan';

  @override
  String reportSentenceCount(int count) {
    return '$count ayat';
  }

  @override
  String get reportAiProbabilityPrefix => 'Kebarangkalian AI: ';

  @override
  String get helpAdvantage5 =>
      'Forensik asal dokumen: membaca rekod penyuntingan dalam fail .docx / .odt / .doc — masa yang digunakan, bilangan simpanan, taburan kelompok suntingan. Bukti itu bebas daripada keputusan ke atas teks dan dipaparkan berasingan daripada kebarangkalian AI. PDF dan imej tiada sejarah penyuntingan sendiri, jadi tidak dapat membekalkannya.';

  @override
  String get helpAdvantage6 =>
      'Ia berkecuali dengan jujur apabila buktinya nipis: ayat yang boleh dianalisis kurang daripada 5, perkataan kurang daripada 100, enjin yang menyertai kurang daripada 2, atau enjin berbeza lebih daripada 60 mata peratus semuanya menghasilkan “bukti tidak mencukupi untuk menilai”. Kebanyakan tuduhan palsu bermula dengan angka yang yakin dipulangkan atas input yang terlalu lemah.';

  @override
  String get settingsAiSampleTitle => 'Tambah sampel hasil AI';

  @override
  String get settingsAiSampleSubtitle =>
      'Penentukuran latar belakang hanya mengumpul sampel manusia dengan sendirinya. Untuk mengaktifkan pemberat enjin yang dipelajari, anda juga memerlukan tulisan yang diketahui dihasilkan AI — tampal atau import satu, dan ia akan terus dianalisis serta dilabel sebagai sampel AI.';

  @override
  String get settingsAiSampleFromClipboard => 'Tampal dari papan keratan';

  @override
  String get settingsAiSampleFromFile => 'Import dokumen';

  @override
  String get settingsAiSampleAnalyzing => 'Menganalisis…';

  @override
  String settingsAiSampleAdded(int count) {
    return 'Sampel AI ditambah — $count kesemuanya';
  }

  @override
  String get settingsAiSampleTooShort =>
      'Terlalu pendek untuk dijadikan sampel (sekurang-kurangnya 100 patah perkataan)';

  @override
  String get settingsAiSampleFailed =>
      'Tiada kandungan yang boleh digunakan ditemui';

  @override
  String get helpFormatCoverageTitle => '2a. Batasan format bagi bukti asal';

  @override
  String get helpFormatCoverage =>
      '**Batasan penting: hanya .docx dan .odt membawa rekod penyuntingan.**\n\n| Sumber | Rekod penyuntingan |\n|---|---|\n| .docx / .odt | ✅ ada |\n| .pdf | ❌ formatnya memang tiada sejarah |\n| .doc (lama) | ✅ ada (OLE2 SummaryInformation) |\n| .txt / .md | ❌ tiada bekas |\n| OCR imej | ❌ tinggal piksel sahaja |\n| Teks tampalan | ❌ tiada fail langsung |\n\nIni memberi kesan terus kepada tonggak 3: **hanya dokumen berrekod penyuntingan ditambah secara automatik ke set asas berjaminan statistik.** Jika semua yang anda terima ialah PDF, set asas itu tidak akan pernah bertambah — yang terkumpul hanyalah sampel rujukan tanpa jaminan.\n\nAgar bukti asal dan penentukuran automatik benar-benar berkesan, kumpulkan fail asal .docx, .odt atau .doc, bukan PDF yang dicetak atau dieksport. Ini keperluan aliran kerja, bukan batasan yang boleh dipintas perisian: PDF ialah format output dan memang tidak merekodkan bagaimana teks itu ditulis.';

  @override
  String provenanceUnsupportedFormat(String format) {
    return 'Format $format langsung tidak membawa sejarah penyuntingan, jadi ini bukan kes rekod dipadam — memang tidak pernah ada. Hanya .docx dan .odt yang merekodkan masa penyuntingan, bilangan simpanan dan kelompok suntingan.';
  }

  @override
  String get provenanceStripped =>
      'Format ini disokong, tetapi tiada rekod penyuntingan ditemui dalam fail. Lazimnya ini bermakna ia disimpan sebagai fail baharu, ditukar dalam talian, atau dieksport daripada Google Dokumen — semuanya mengosongkan rekod.';

  @override
  String get provenanceHowToGetRecord =>
      'Agar bukti asal berguna, dapatkan **fail asal .docx, .odt atau .doc**, bukan PDF yang dicetak atau dieksport. Hanya fail asal mengekalkan sejarah penyuntingan, dan hanya ia boleh ditambah secara automatik ke set asas berjaminan statistik.';

  @override
  String get calibrationAutoTitle => 'Mengumpul di latar belakang';

  @override
  String get calibrationAutoSubtitle =>
      'Dokumen yang anda analisis ditambah ke set asas secara automatik — tiada pelabelan manual diperlukan.';

  @override
  String calibrationAutoStatus(int auto, int observed) {
    return 'Disahkan ditulis manusia melalui rekod penyuntingan: $auto; sampel rujukan sahaja: $observed';
  }

  @override
  String get calibrationAutoWhy =>
      'Hanya dokumen yang membawa rekod penyuntingan (masa digunakan, bilangan simpanan, taburan kelompok suntingan) masuk ke set asas berjaminan statistik, kerana bukti itu **bebas daripada keputusan ke atas teks**. Melabel berdasarkan keputusan alat ini sendiri sama seperti menyemak kertas sendiri: tulisan yang tersilap ditanda tidak akan pernah masuk set asas, ambang akan makin ketat setiap pusingan, dan lebih banyak tulisan manusia tulen akhirnya ditanda. Teks tampalan tiada rekod penyuntingan, jadi ia hanya dikira untuk persentil rujukan di bawah.';

  @override
  String calibrationObservedPercentile(int percentile, int count) {
    return 'Sebagai rujukan: skor ini berada pada persentil ke-$percentile daripada $count dokumen yang anda analisis (tanpa jaminan statistik)';
  }

  @override
  String get settingsAutoCollectTitle =>
      'Kumpul sampel penentukuran di latar belakang';

  @override
  String get settingsAutoCollectSubtitle =>
      'Menambah dokumen yang dianalisis ke set asas secara automatik. Label datang daripada rekod penyuntingan dokumen, bukan daripada keputusan alat ini.';

  @override
  String get settingsStoreTextTitle =>
      'Simpan teks untuk pengesahan luar talian';

  @override
  String get settingsStoreTextSubtitle =>
      'Apabila dihidupkan, tulisan yang anda tambah ke set asas disimpan dalam peranti berserta teks penuhnya, supaya nanti boleh dieksport sebagai fail korpus untuk penilaian luar talian.';

  @override
  String get settingsStoreTextWarning =>
      'Teks itu lazimnya karya orang lain dan bersifat sensitif. Hidupkan hanya semasa anda benar-benar mengumpul korpus pengesahan, dan gunakan “Kosongkan teks tersimpan” sebaik selesai mengeksport. Mengosongkannya tidak menjejaskan ramalan konformal — ia hanya perlukan skor.';

  @override
  String get settingsExportCorpusTitle => 'Eksport korpus penentukuran';

  @override
  String settingsExportCorpusSubtitle(int human, int ai, int required) {
    return 'Sedia dieksport: $human manusia, $ai AI ($required diperlukan bagi setiap kelas)';
  }

  @override
  String get settingsExportCorpusButton => 'Eksport sebagai JSONL';

  @override
  String get settingsExportCorpusEmpty =>
      'Tiada apa untuk dieksport — hidupkan “simpan teks” dahulu, kemudian kumpulkan set asas';

  @override
  String settingsExportCorpusDone(int count, int skipped) {
    return '$count sampel dieksport; $skipped dilangkau kerana tiada teks tersimpan';
  }

  @override
  String get settingsClearStoredText => 'Kosongkan teks tersimpan';

  @override
  String get settingsClearStoredTextDone =>
      'Semua teks tersimpan telah dikosongkan. Skor dan penentukuran kekal tidak berubah.';

  @override
  String get helpDesignTitle =>
      'Falsafah reka bentuk dan batasan yang diketahui';

  @override
  String get helpShiftTitle =>
      '1. Peralihan: kami tidak bersaing pada ketepatan skor';

  @override
  String get helpShiftBody =>
      'Hampir setiap pengesan di pasaran menjawab soalan yang sama: adakah teks ini kelihatan ditulis oleh AI?\n\nItu perlumbaan senjata yang pasti kalah. Semakin kuat model, semakin hampir keluarannya kepada tulisan manusia dari segi statistik — dan alat penulisan semula bertambah baik jauh lebih pantas daripada pengesan. Di laluan itu, model besar di pelayan cuma kalah lebih perlahan.\n\nOmniTrace bertanya soalan lain: apakah bukti yang benar-benar kita ada tentang bagaimana dokumen ini terhasil, dan sekuat mana setiap satunya?\n\nItulah peralihan daripada meneka gaya penulisan kepada menimbang bukti asal usul bersama kesimpulan yang jujur dari segi statistik. Sebab itulah alat ini sengaja tidak mengejar kedudukan dalam ranking ketepatan skor tunggal, sebaliknya membentangkan setiap bukti secara berasingan dan berterus terang apabila ia tidak tahu. Kelebihan sebenar berjalan dalam pelayar anda bukan kelajuan, tetapi melihat apa yang pelayan tidak pernah lihat: fail yang lengkap, dan asas yang anda kumpulkan sendiri.';

  @override
  String get helpPillarsTitle => '2. Lima tonggak';

  @override
  String get helpPillarsBody =>
      '1. Forensik asal dokumen (beroperasi)\nMembaca rekod penyuntingan dalam bekas DOCX dan ODT: jumlah masa penyuntingan, bilangan simpanan, masa penciptaan dan pengubahsuaian, serta penanda kelompok penyuntingan (RSID) dalam badan teks. Satu atau dua RSID bagi keseluruhan tugasan lazimnya bermakna teks masuk sekali gus; 3,000 patah perkataan dengan empat minit penyuntingan ialah bukti yang lebih keras daripada mana-mana skor kekeliruan. Ini dikira sebagai bukti asal dan dipaparkan berasingan daripada kebarangkalian AI — sengaja tidak pernah digabungkan ke dalam skor.\n\n2. Penentukuran asas setempat dan ramalan konformal (beroperasi)\nTambahkan tulisan yang anda pasti ditulis sendiri oleh penulisnya, dan sistem akan menilai berdasarkan taburan kumpulan ini, bukan ambang global. Ramalan konformal memberi jaminan bebas taburan: jika asas dan sampel yang diuji boleh ditukar ganti, kadar positif palsu kekal di bawah alfa yang anda tetapkan. Inilah kunci mengurangkan salah nilai pada tulisan bukan penutur asli, dan sesuatu yang produk komersial tidak mampu lakukan: mereka tiada tulisan asas daripada orang yang anda nilai.\n\n3. Pemberat enjin yang dipenulisi (beroperasi)\nSebaik asas mengandungi sampel manusia dan AI, sistem mengukur sejauh mana setiap enjin memisahkan kedua-dua kumpulan (saiz kesan Cohen\'s d) lalu mencadangkan pemberat yang sepadan, menggantikan nisbah tetap yang ditetapkan secara manual. Tiada apa berubah sehingga anda menekan Guna — tetapan tidak pernah diubah secara senyap.\n\n4. Kekeliruan silang Binoculars (teras pemarkahan siap, belum beroperasi)\nKekeliruan mentah menganggap sejauh mana teks boleh diramal seolah-olah itu mengukur sejauh mana ia menyerupai AI — di situlah punca positif palsu sistematiknya pada tulisan bukan penutur asli yang bersahaja. Binoculars mengukur kebolehramalan itu berbanding sejauh mana dua model berbeza antara satu sama lain. Matematiknya telah dilaksana dan diuji, tetapi menghidupkannya masih memerlukan sepasang model bahasa kecil yang boleh berjalan dalam pelayar, serta pengesahan dengan data berlabel.\n\n5. Pengesanan tera air (disemak, tidak boleh dilaksana, tidak dibina)\nPengesanan SynthID-Text terikat kepada kunci: pengesan mesti mengira dengan kunci yang sama seperti semasa penjanaan, sedangkan kunci pengeluaran Google tidak didedahkan. Melakukannya dalam pelayar tidak akan sekali-kali bertindak balas terhadap keluaran sebenar ChatGPT, Claude atau Gemini — ia hanya menjadi ciri yang tidak pernah tercetus sambil membuat anda percaya tera air sedang disemak. Maka ia sengaja ditinggalkan.';

  @override
  String get helpCascadeTitle =>
      '3. Kaskad berperingkat dan keputusan berkecuali';

  @override
  String get helpCascadeBody =>
      'Untuk kekal pantas dalam bajet pengiraan pelayar yang terhad, analisis berjalan berperingkat: isyarat murah dahulu, yang mahal hanya apabila perlu.\n\nPeringkat 0  Bukti asal dokumen (kos hampir sifar)\nPeringkat 1  Ciri statistik dan stilometrik (enjin sedia ada, murah)\nPeringkat 2  Pengelas Transformer peringkat ayat\nPeringkat 3  Kekeliruan silang (paling mahal, hanya jika gambarannya masih kabur)\n\nHasilnya kemudian masuk ke penentukuran setempat, yang menghasilkan kesimpulan berjaminan positif palsu — atau berkecuali secara jelas.\n\n[Mengapa berkecuali itu penting]\nKebanyakan tuduhan palsu lahir daripada memulangkan angka yang yakin bagi input yang terlalu pendek atau terlalu lemah untuk menyokongnya. Alat ini memaparkan terus terang \"Bukti tidak mencukupi untuk menilai\", dan bukannya memaksa skor, apabila:\n\n- ayat yang boleh dianalisis kurang daripada 5\n- teks kurang daripada 100 patah perkataan\n- enjin yang menyertainya kurang daripada 2\n- enjin berbeza lebih daripada 60 mata peratus (purata sudah hilang makna)\n\nSemasa berkecuali, skor penuh dan bukti setiap ayat tetap dipaparkan di bawah untuk rujukan anda — tetapi jangan anggap ia sebagai kesimpulan. Sistem yang sanggup berkata \"saya tidak tahu\" lebih layak dipercayai daripada yang sentiasa menghulurkan angka.';

  @override
  String get helpRisksTitle => '4. Risiko yang wajar dihadapi dengan jujur';

  @override
  String get helpRisksBody =>
      'Setiap perkara di bawah ialah batasan sebenar alat ini. Sila timbangkannya sebelum bertindak atas apa jua yang dilaporkan.\n\n1. Bukti asal boleh dipadam atau dipalsukan\nMenyimpan sebagai fail baharu, menukar dalam talian, mengeksport daripada Google Dokumen, atau menyalin ke dokumen baharu semuanya mengosongkan rekod penyuntingan. Isyarat di sini hanyalah bukti sokongan, dan ketiadaannya sudah tentu tidak membuktikan manusia yang menulisnya.\n\n2. Jaminan konformal bergantung pada keterbolehtukaran\nIa hanya berkuat kuasa jika sampel asas dan teks yang diuji datang daripada kumpulan orang yang sama melakukan jenis tugasan yang sama. Jika penulisan penulis jelas bertambah baik, atau jenis tugas berubah sepenuhnya, premisnya gugur dan asas perlu dibina semula.\n\n3. Set asas itu sendiri boleh tercemar\nJika tugasan yang digunakan sebagai asas sebenarnya ditulis oleh AI, seluruh penentukuran menjadi senget. Sampel asas mesti dikumpulkan dalam keadaan terkawal — contohnya karya yang disiapkan di bawah penyeliaan.\n\n4. Model kecil dalam pelayar kurang tepat berbanding model besar di pelayan\nItulah harga yang tidak dapat dielakkan dibayar oleh keputusan Web sahaja demi privasi. Nilai alat ini bukan skor tunggal yang lebih tepat, tetapi kebolehjelasan, kebolehtentukuran, dan kejujuran untuk berkecuali.\n\n5. Tiada skor yang boleh berdiri sendiri sebagai asas tuduhan\nSentiasa bacanya bersama bukti setiap ayat, asal dokumen, dan apa yang anda sudah tahu tentang penulis tersebut. Alat ini direka untuk menyokong perbualan yang anda kendalikan, bukan menjatuhkan keputusan bagi pihak anda.';

  @override
  String get calibrationAddHuman => 'Tambah sebagai asas tulisan manusia';

  @override
  String get calibrationAddAi => 'Tambah sebagai sampel AI yang diketahui';

  @override
  String calibrationCounts(int human, int ai) {
    return 'Asas: $human manusia, $ai AI';
  }

  @override
  String get learnedWeightsTitle => 'Pemberat enjin yang dipelajari';

  @override
  String learnedWeightsNeedMore(int human, int ai, int required) {
    return 'Kini terdapat $human sampel manusia dan $ai sampel AI. Setiap kelas memerlukan sekurang-kurangnya $required sebelum pemberat boleh dipelajari dengan yakin; sehingga itu pemberat manual anda kekal digunakan.';
  }

  @override
  String learnedWeightsReady(int human, int ai) {
    return 'Pemberat kini boleh dipelajari daripada $human sampel manusia dan $ai sampel AI anda.';
  }

  @override
  String learnedWeightsRow(String engine, int weight, String effect) {
    return '$engine: pemberat dicadangkan $weight% (pemisahan $effect)';
  }

  @override
  String learnedWeightsReversed(String engine) {
    return 'Perhatian: $engine menterbalikkan kedua-dua kumpulan — sampel AI mendapat skor lebih rendah, bukan lebih tinggi — jadi pemberatnya menjadi sifar. Lazimnya ini bermakna enjin itu tidak sesuai untuk teks jenis ini.';
  }

  @override
  String get learnedWeightsApply => 'Guna pemberat yang dipelajari';

  @override
  String get learnedWeightsApplied =>
      'Pemberat yang dipelajari telah digunakan';

  @override
  String get learnedWeightsExplain =>
      'Pemberat datang daripada sejauh mana setiap enjin memisahkan sampel manusia anda daripada sampel AI (saiz kesan Cohen\'s d): semakin jauh kedua-dua kumpulan terpisah dan semakin stabil setiap satu, semakin banyak pemberat diperoleh enjin itu. Ini menggantikan pemberat tetap yang ditetapkan secara manual supaya ensembel sepadan dengan jenis teks yang anda gunakan.';

  @override
  String get calibrationTitle => 'Penentukuran asas setempat';

  @override
  String get calibrationEmpty =>
      'Belum ada set asas. Tambahkan beberapa tulisan yang anda pasti ditulis sendiri oleh penulisnya — contohnya karya yang disiapkan di bawah penyeliaan — supaya sistem boleh menilai berdasarkan taburan kumpulan ini sendiri, bukan ambang global yang sama untuk semua. Inilah yang menurunkan positif palsu pada tulisan bukan penutur asli.';

  @override
  String calibrationNotEnough(int count, int required, int alpha) {
    return 'Set asas mempunyai $count sampel; untuk siling positif palsu $alpha% benar-benar berkuat kuasa, sekurang-kurangnya $required diperlukan. Sehingga itu angka hanya dipaparkan sebagai rujukan dan tiada apa ditanda berdasarkannya.';
  }

  @override
  String calibrationFlagged(int alpha) {
    return 'Pada siling positif palsu $alpha%, teks ini **ditanda**.';
  }

  @override
  String calibrationNotFlagged(int alpha) {
    return 'Pada siling positif palsu $alpha%, teks ini **tidak ditanda**.';
  }

  @override
  String calibrationPValue(String value, int count) {
    return 'Nilai p konservatif $value (berbanding $count sampel asas)';
  }

  @override
  String calibrationPercentile(int percentile) {
    return 'Skor berada pada persentil ke-$percentile set asas';
  }

  @override
  String get calibrationCaveat =>
      'Jaminan ini bergantung pada sampel asas dan teks yang diuji boleh ditukar ganti — kumpulan orang yang sama, jenis tugasan menulis yang sama. Jika penulisan penulis jelas bertambah baik, atau jenis tugas berubah sepenuhnya, syarat itu tidak lagi dipenuhi dan set asas perlu dibina semula. Perhatikan juga: jika tulisan asas itu sendiri ditulis oleh AI, seluruh penentukuran akan senget, jadi kumpulkannya dalam keadaan terkawal.';

  @override
  String get calibrationAddButton => 'Tambah teks ini ke set asas';

  @override
  String calibrationAdded(int count) {
    return 'Ditambah ke set asas — kini $count sampel';
  }

  @override
  String get settingsCalibrationTitle => 'Set asas setempat';

  @override
  String settingsCalibrationSubtitle(int count, int required) {
    return '$count sampel disimpan ($required diperlukan pada α ini)';
  }

  @override
  String get settingsCalibrationClear => 'Kosongkan set asas';

  @override
  String get settingsCalibrationCleared => 'Set asas dikosongkan';

  @override
  String get settingsAlphaTitle => 'Siling positif palsu (α)';

  @override
  String settingsAlphaSubtitle(int alpha, int required) {
    return 'Kini $alpha% — lebih rendah lebih ketat, tetapi memerlukan lebih banyak sampel asas (sekurang-kurangnya $required)';
  }

  @override
  String get abstentionHeadline => 'Bukti tidak mencukupi untuk menilai';

  @override
  String abstentionTooFewSentences(int count, int required) {
    return 'Hanya $count ayat yang boleh dianalisis, sedangkan sekurang-kurangnya $required diperlukan. Pada panjang ini isyarat statistik dan setiap ayat tidak membawa berat, dan memaksa skor daripadanya hanya mengelirukan.';
  }

  @override
  String abstentionTooFewWords(int count, int required) {
    return 'Teks mengandungi $count patah perkataan, sekurang-kurangnya $required diperlukan. Di bawah itu, sebarang ciri penulisan mungkin hanya kebetulan.';
  }

  @override
  String abstentionTooFewEngines(int available, int total) {
    return 'Hanya $available daripada $total enjin menyertainya, jadi tiada apa yang boleh disemak silang dari sudut lain. Lengkapkan model yang hilang dalam pengurusan model dan jalankan semula.';
  }

  @override
  String abstentionEnginesConflict(int spread) {
    return 'Enjin berbeza sebanyak $spread mata peratus — cukup jauh sehingga purata kehilangan makna. Gunakan bukti setiap ayat dan asal dokumen, kemudian nilai sendiri.';
  }

  @override
  String get abstentionNoEvidenceFound =>
      'Semua enjin telah dijalankan, tetapi tiada satu pun menemui bukti yang boleh digunakan. Skor sandaran yang rendah ialah keluaran diagnostik, bukan bukti bahawa teks ditulis oleh manusia.';

  @override
  String abstentionSingleWeakEvidenceSource(int count) {
    return 'Hanya $count enjin menemui bukti yang boleh digunakan, dan skor keseluruhan masih di bawah ambang AI. Anggap ini sebagai liputan yang lemah, bukan bukti tulisan manusia.';
  }

  @override
  String get abstentionScoreStillShown =>
      'Skor penuh dan bukti setiap ayat masih dipaparkan di bawah untuk rujukan anda. Jangan anggap ia sebagai kesimpulan.';

  @override
  String get provenanceTitle => 'Bukti asal dokumen';

  @override
  String get provenanceRiskHigh => 'Sejarah penyuntingan jelas luar biasa';

  @override
  String get provenanceRiskMedium =>
      'Ada yang ganjil pada sejarah penyuntingan';

  @override
  String get provenanceRiskLow => 'Tiada keganjilan dalam rekod suntingan';

  @override
  String get provenanceRiskUnknown => 'Tiada sejarah penyuntingan tersedia';

  @override
  String get provenanceNoMetadata =>
      'Input ini tidak membawa sejarah penyuntingan — teks tampalan, PDF, atau fail yang rekodnya telah dibuang. Tiada apa untuk dinilai dari asal usulnya di sini, hanya analisis teks sahaja.';

  @override
  String provenanceEditingDuration(int minutes) {
    return 'Masa penyuntingan yang direkodkan: $minutes minit';
  }

  @override
  String provenanceRevisionCount(int count) {
    return 'Bilangan simpanan: $count kali';
  }

  @override
  String provenanceApplication(String name) {
    return 'Dihasilkan dengan: $name';
  }

  @override
  String provenanceSignalSingleSession(int count, int words) {
    return 'Badan teks hanya membawa $count penanda kelompok penyuntingan bagi $words patah perkataan. Menulis sambil berfikir biasanya meninggalkan berpuluh; kepekatan sebegini lazimnya bermakna teks masuk sekali gus — ditampal, contohnya.';
  }

  @override
  String provenanceSignalTypingSpeed(int words, int minutes, int wpm) {
    return '$words patah perkataan berbanding $minutes minit penyuntingan yang direkodkan menjadi $wpm patah seminit, jauh melebihi apa yang mampu dikekalkan semasa benar-benar menulis.';
  }

  @override
  String provenanceSignalNoEditingTime(int words) {
    return 'Fail hampir tidak merekodkan masa penyuntingan, sedangkan badan teks mencecah $words patah perkataan.';
  }

  @override
  String provenanceSignalFewRevisions(int count, int words) {
    return 'Kandungan $words patah perkataan, disimpan hanya $count kali.';
  }

  @override
  String get provenanceCaveat =>
      'Perlu diketahui: rekod ini boleh dipadam atau ditetapkan semula — menyimpan sebagai fail baharu, menukar dalam talian, mengeksport dari Google Dokumen, atau menyalin ke dokumen baharu semuanya mengosongkannya. Jadi isyarat di sini ialah bukti sokongan, bukan kesimpulan tersendiri; ketiadaannya juga tidak membuktikan manusia yang menulisnya.';

  @override
  String get telemetrySummaryTitle => 'Ringkasan analisis';

  @override
  String telemetrySummaryVerdict(
    int engines,
    int total,
    int percent,
    String verdict,
  ) {
    return '$engines daripada $total enjin telah selesai. Kebarangkalian AI keseluruhan ialah $percent%, jadi ia jatuh pada “$verdict”.';
  }

  @override
  String telemetrySummaryAgreement(int high, int low) {
    return 'Enjin-enjin ini agak sependapat (tertinggi $high%, terendah $low%), jadi kesimpulan ini cukup kukuh.';
  }

  @override
  String telemetrySummaryDisagreement(
    String highLabel,
    int high,
    String lowLabel,
    int low,
  ) {
    return 'Enjin tidak sependapat: $highLabel memberi $high% manakala $lowLabel hanya $low%. Kalau begini, jangan bergantung pada skor keseluruhan sahaja — bukti ayat demi ayat di bawah jauh lebih memberitahu.';
  }

  @override
  String telemetrySummaryDriver(String label, int points) {
    return 'Yang paling menaikkan skor ialah $label, kira-kira $points mata peratus.';
  }

  @override
  String telemetrySummarySentencesNone(int total) {
    return 'Daripada $total ayat yang diteliti, tiada satu pun melepasi garis isyarat AI yang kuat.';
  }

  @override
  String telemetrySummarySentencesSome(int count, int total) {
    return 'Daripada $total ayat, $count melepasi garis isyarat AI yang kuat — berbaloi dibaca satu persatu.';
  }

  @override
  String get telemetrySummaryAdviceHuman =>
      'Ia berbunyi seperti tulisan orang sendiri, tiada apa yang perlu disiasat lanjut.';

  @override
  String get telemetrySummaryAdviceMixed =>
      'Yang ini berada di zon kelabu. Membuat kesimpulan berdasarkan skor sahaja terlalu berisiko — lihat sekali dengan bukti setiap ayat dan asal usul dokumen itu.';

  @override
  String get telemetrySummaryAdviceAi =>
      'Isyaratnya jelas menunjuk kepada penjanaan atau penulisan semula oleh AI. Semak ayat yang ditanda satu persatu sebelum membuat keputusan.';

  @override
  String telemetrySummaryModelGap(int count) {
    return 'Selain itu $count enjin tidak menyertai undian kali ini, jadi kurangkan sedikit keyakinan anda; lengkapkan di pengurusan model dan jalankan semula untuk hasil lebih tepat.';
  }

  @override
  String reportVerdictRangeBelow(int value) {
    return 'Kebarangkalian AI < $value%';
  }

  @override
  String reportVerdictRangeBetween(int low, int high) {
    return 'Kebarangkalian AI $low%–$high%';
  }

  @override
  String reportVerdictRangeAbove(int value) {
    return 'Kebarangkalian AI ≥ $value%';
  }

  @override
  String reportConfidenceLowTooltip(int threshold, int available, int total) {
    return 'Keyakinan rendah: berat model yang tersedia di bawah 60% (ambang $threshold%). $available/$total enjin mengambil bahagian. Semak analisis enjin terperinci.';
  }

  @override
  String reportConfidenceHighTooltip(int available, int total, int threshold) {
    return 'Keyakinan tinggi: $available/$total model pengesanan mencapai konsensus (berat $threshold% atau lebih bersetuju dengan keputusan ini).';
  }

  @override
  String reportConfidenceLowBadge(int available, int total) {
    return 'Keyakinan rendah ($available/$total)';
  }

  @override
  String reportConfidenceHighBadge(int available, int total) {
    return 'Keyakinan tinggi ($available/$total)';
  }

  @override
  String get reportMetricAiSentenceRatio =>
      'Nisbah ayat dengan isyarat AI kuat';

  @override
  String reportStrongAiSentenceCount(int count, int total) {
    return '$count daripada $total melepasi ambang isyarat kuat 60%';
  }

  @override
  String get reportMetricElapsed => 'Masa analisis';

  @override
  String get reportMetricElapsedNormal => '0.5-5s normal';

  @override
  String get reportMetricElapsedSlow => 'Melebihi sasaran 5 saat';

  @override
  String get reportMetricReliability => 'Kebolehpercayaan';

  @override
  String get reportReliabilityLow => 'Rendah';

  @override
  String get reportReliabilityHigh => 'Tinggi';

  @override
  String get reportReliabilityNeedsReview => 'Perlu semakan';

  @override
  String get reportReliabilityHighTrust => 'Sangat boleh dipercayai';

  @override
  String get reportSentenceAnalysisTitle => 'Analisis peringkat ayat';

  @override
  String get suspiciousFilterAll => 'Mencurigakan';

  @override
  String get suspiciousFilterHigh => 'Tinggi';

  @override
  String get suspiciousFilterMedium => 'Sederhana';

  @override
  String get suspiciousExcludedTooltip =>
      'Huruf tunggal, nombor halaman, nombor bahagian, dan serpihan OCR/PDF yang terlalu pendek telah dikecualikan.';

  @override
  String suspiciousCount(int count) {
    return '$count item';
  }

  @override
  String get suspiciousEmpty => 'Tiada kandungan mencurigakan';

  @override
  String get suspiciousRiskHigh => 'Tinggi';

  @override
  String get suspiciousRiskMedium => 'Sederhana';

  @override
  String get suspiciousReasonHighModelSignals =>
      'Beberapa isyarat model sangat condong kepada AI';

  @override
  String get suspiciousReasonSentenceSignal =>
      'Isyarat model peringkat ayat meningkat';

  @override
  String suspiciousOriginalLocation(String location) {
    return 'Lokasi asal $location';
  }

  @override
  String suspiciousOriginalLocationWithReason(String location, String reason) {
    return 'Lokasi asal $location · $reason';
  }

  @override
  String suspiciousSentenceNumber(int number) {
    return 'Ayat #$number';
  }

  @override
  String get suspiciousEvidenceLabel => 'Bukti:';

  @override
  String reportSentenceTooltip(String text, int percent, String patterns) {
    return '$text. Kebarangkalian AI $percent%$patterns';
  }

  @override
  String get reportLinkAuthenticityTitle => 'Ketulenan pautan hiper';

  @override
  String get reportLinkNoneDetected =>
      'Tiada pautan hiper dikesan dalam dokumen ini.';

  @override
  String get reportLinkCheckingProgress => 'Mengesahkan pautan…';

  @override
  String reportLinkDetectedPending(int count) {
    return '$count pautan hiper dikesan; belum disahkan';
  }

  @override
  String get reportLinkDisabledHint =>
      'Kandungan yang dijana AI sering menyertakan pautan rujukan yang kelihatan munasabah tetapi rekaan. Anda telah mematikan pengesahan pautan hiper dalam Tetapan; anda boleh menghidupkannya semula untuk pengesahan automatik, atau ketik di bawah untuk semakan sekali sahaja.';

  @override
  String get reportVerifyNowButton => 'Sahkan sekarang (perlu rangkaian)';

  @override
  String get reportLinkReachable => 'Boleh dicapai — URL wujud';

  @override
  String get reportLinkNotFound =>
      'URL tidak wujud (404) — mungkin rujukan rekaan';

  @override
  String get reportLinkUnreachable =>
      'Tidak dapat disahkan (tamat masa atau tiada respons pelayan)';

  @override
  String reportLinkCitationVerified(String journal, String title) {
    return 'Disahkan dalam daftar jurnal: berdaftar dengan $journal$title';
  }

  @override
  String get reportLinkCitationNotFound =>
      'Tiada pendaftaran DOI sepadan ditemui — mungkin rujukan rekaan';

  @override
  String get reportLinkCitationUnreachable =>
      'Tidak dapat disahkan (tamat masa atau tiada respons daripada Crossref)';

  @override
  String reportLinkTruncated(int max, int count) {
    return 'Hanya $max pautan pertama disahkan (jumlah $count dikesan)';
  }

  @override
  String get reportBibAuthenticityTitle => 'Ketulenan petikan';

  @override
  String get reportBibNoneDetected =>
      'Tiada entri bibliografi dikesan dalam dokumen ini.';

  @override
  String get reportBibCheckingProgress => 'Mengesahkan bibliografi…';

  @override
  String reportBibDetectedPending(int count) {
    return 'Bibliografi dikesan ($count entri); belum disahkan';
  }

  @override
  String get reportBibDisabledHint =>
      'Kandungan yang dijana AI sering menyertakan rujukan yang kelihatan munasabah tetapi rekaan. Anda telah mematikan pengesahan pautan hiper dalam Tetapan; anda boleh menghidupkannya semula untuk pengesahan automatik, atau ketik di bawah untuk semakan sekali sahaja.';

  @override
  String get reportVerifyNowBibButton => 'Sahkan sekarang (perlu rangkaian)';

  @override
  String get reportBibRecheckAllUnreliableButton =>
      'Semak semula semua petikan yang belum disahkan';

  @override
  String get reportBibRecheckOneTooltip => 'Semak semula petikan ini';

  @override
  String get reportBibResultHint =>
      'Dipadankan terhadap daftar awam Crossref mengikut persamaan pengarang, tahun dan tajuk. Bukan jaminan mutlak — apabila \"tidak pasti\", sila sahkan secara manual.';

  @override
  String reportBibVerificationSource(String source) {
    return 'Sumber pengesahan: $source';
  }

  @override
  String get reportBibGoogleScholarManualLookup =>
      'Semak secara manual dalam Google Scholar';

  @override
  String reportBibHighConfidence(String journal) {
    return 'Keyakinan tinggi: kemungkinan wujud$journal';
  }

  @override
  String reportBibJournalSuffix(String journal) {
    return ' (berdaftar dengan $journal)';
  }

  @override
  String reportBibJournalMismatch(String reported, String registered) {
    return 'Nama jurnal tidak sepadan: dokumen menyatakan \"$reported\", manakala daftar yang disahkan menyatakan \"$registered\". Sila semak petikan ini.';
  }

  @override
  String get reportBibNotFound =>
      'Tiada padanan hampir ditemui — mungkin rujukan rekaan';

  @override
  String get reportBibUncertain =>
      'Disyaki: tidak disahkan melalui padanan pendaftaran';

  @override
  String reportBibTruncated(int max, int count) {
    return 'Hanya $max entri pertama disahkan (jumlah $count dikesan)';
  }

  @override
  String reportBibCompletedPreview(int count) {
    return '$count selesai; hasil akan terus dikemas kini.';
  }

  @override
  String reportBibProgress(int completed, int total, String current) {
    return 'Kemajuan $completed/$total, $current';
  }

  @override
  String reportBibProgressCurrent(String text) {
    return 'Semasa: $text';
  }

  @override
  String get reportBibProgressFinalizing => 'Memuktamadkan hasil';

  @override
  String reportBibUncertainWithCandidate(String base, String candidate) {
    return '$base: calon serupa ditemui \"$candidate\", tetapi pengarang, tahun atau tajuk tidak mencapai ambang padanan yang boleh dipercayai.';
  }

  @override
  String reportBibUncertainNoReliableResponse(String base) {
    return '$base: sumber pengesahan tidak memberikan respons yang boleh dipercayai atau entri kekurangan maklumat yang mencukupi; OmniTrace tidak menganggap petikan ini disahkan.';
  }

  @override
  String get reportNetworkWarningTitle => 'Sambungan rangkaian lemah';

  @override
  String get reportNetworkWarningBody =>
      'Apl ini mengandaikan sambungan rangkaian tersedia secara lalai; analisis ketulenan pautan hiper dan petikan kedua-duanya memerlukan akses rangkaian untuk menghasilkan keputusan. Sambungan tidak dapat diwujudkan — sila semak rangkaian anda dan cuba lagi.';

  @override
  String get reportRetryConnectionButton => 'Semak semula sambungan';

  @override
  String get reportAiProbabilityLabel => 'Kebarangkalian AI';

  @override
  String summaryCardStats(int total, int ai, int human) {
    return '$total ayat\n$ai kemungkinan AI\n$human kemungkinan manusia';
  }

  @override
  String get summaryCardFooter =>
      'Inferens AI teras berjalan sepenuhnya pada peranti';

  @override
  String get exportReportTitle => 'Laporan Pengesanan OmniTrace';

  @override
  String pdfPageFooter(int page, int total) {
    return 'OmniTrace · Halaman $page / $total';
  }

  @override
  String pdfAnalyzedAtElapsed(String datetime, String seconds) {
    return 'Dianalisis: $datetime · $seconds saat berlalu';
  }

  @override
  String reportOverallVerdictLabel(String verdict) {
    return 'Penentuan keseluruhan: $verdict';
  }

  @override
  String get pdfEslAppliedSuffix => ' (pembetulan ESL digunakan)';

  @override
  String pdfSentenceCounts(int total, int ai, int human) {
    return '$total ayat · $ai kemungkinan AI · $human kemungkinan manusia';
  }

  @override
  String pdfTruncationNotice(
    int max,
    int count,
    String csvLabel,
    String jsonLabel,
  ) {
    return 'Untuk mengekalkan kebolehbacaan PDF, hanya $max ayat pertama dipaparkan (daripada jumlah $count); untuk data penuh setiap ayat, gunakan \"$csvLabel\" atau \"$jsonLabel\" sebagai gantinya.';
  }

  @override
  String get pdfSentenceColumnHeader => 'Ayat (dengan corak sepadan)';

  @override
  String composerHeadlineAi(int percent) {
    return 'Teks ini berkemungkinan besar dijana AI (kebarangkalian AI $percent%)';
  }

  @override
  String composerHeadlineLikelyAi(int percent) {
    return 'Teks ini cenderung dijana AI; disyorkan semakan lanjut (kebarangkalian AI $percent%)';
  }

  @override
  String composerHeadlineMixed(int percent) {
    return 'Teks ini menunjukkan ciri campuran manusia dan AI (kebarangkalian AI $percent%)';
  }

  @override
  String composerHeadlineLikelyHuman(int percent) {
    return 'Teks ini cenderung ditulis oleh manusia (kebarangkalian AI $percent%)';
  }

  @override
  String composerHeadlineHuman(int percent) {
    return 'Teks ini berkemungkinan besar ditulis oleh manusia (kebarangkalian AI $percent%)';
  }

  @override
  String composerThresholdFlagged(int percent) {
    return 'Kebarangkalian AI keseluruhan melebihi ambang tetap $percent% dan ditandakan sebagai AI.';
  }

  @override
  String composerThresholdNotFlagged(int percent) {
    return 'Kebarangkalian AI keseluruhan di bawah ambang penandaan tetap $percent%.';
  }

  @override
  String composerThresholdFlaggedDetailed(int aiPercent, int thresholdPercent) {
    return 'Kebarangkalian AI keseluruhan ialah $aiPercent%, yang mencapai ambang penandaan AI tetap $thresholdPercent%, jadi laporan menandakan teks ini sebagai AI. Semak bukti peringkat ayat dan sebab enjin sebelum membuat keputusan akhir.';
  }

  @override
  String composerThresholdNotFlaggedDetailed(
    int aiPercent,
    int thresholdPercent,
  ) {
    return 'Kebarangkalian AI keseluruhan ialah $aiPercent%, di bawah ambang penandaan AI tetap $thresholdPercent%, jadi laporan tidak menandakan teks ini sebagai AI secara rasmi. Kebarangkalian dan bukti masih dipaparkan untuk semakan.';
  }

  @override
  String get composerNarrativeTitle => 'Interpretasi analisis';

  @override
  String get composerParaphraseTitle => 'Kesan parafrasa dikesan';

  @override
  String get composerParaphraseBody =>
      'Teks ini mungkin telah diproses oleh alat parafrasa (cth. QuillBot, Undetectable.ai) untuk mengelak pengesanan. Walaupun ia kelihatan semula jadi ayat demi ayat, cap jari statistik keseluruhannya masih berbeza daripada penulisan manusia yang tulen — sila beri perhatian khusus.';

  @override
  String get composerPatternListTitle => 'Corak penulisan AI utama';

  @override
  String get composerEslTitle => 'Pembetulan bias ESL (bukan penutur asli)';

  @override
  String get composerEslBody =>
      'Teks ini mungkin daripada penulis bukan penutur asli. Kekeliruan rendah dan corak ayat teratur yang biasa dalam kalangan penulis bukan penutur asli bukanlah tanda AI dengan sendirinya, jadi sistem telah mengurangkan pemberat model statistik untuk mengelakkan salah anggap.';

  @override
  String composerNarrativeIntro(int total, int ai, int human) {
    return 'Teks ini mempunyai $total ayat secara keseluruhan, di mana $ai menunjukkan ciri AI yang kuat dan $human cenderung ditulis manusia.';
  }

  @override
  String get composerNarrativeAiPattern =>
      'Kebanyakan ayat sangat teratur dari segi rentak, pilihan perkataan dan penggunaan kata hubung — cap jari biasa teks yang dijana AI.';

  @override
  String get composerNarrativeMixedPattern =>
      'Teks mengandungi kedua-dua bahagian yang teratur dan berubah-ubah secara semula jadi, menunjukkan draf manusia yang digilap AI, atau kerjasama manusia-AI.';

  @override
  String get composerNarrativeHumanPattern =>
      'Panjang ayat dan pilihan perkataan menunjukkan variasi semula jadi dan gaya peribadi, tanpa tanda keteraturan AI yang jelas.';

  @override
  String engineReasonPplLow(String ppl) {
    return 'Kekeliruan model bahasa rendah ($ppl) — teks sangat boleh diramal, penunjuk penjanaan AI';
  }

  @override
  String engineReasonPplHigh(String ppl) {
    return 'Kekeliruan model bahasa tinggi ($ppl), selaras dengan sifat tidak boleh diramal penulisan manusia';
  }

  @override
  String engineReasonPplMid(String ppl) {
    return 'Kekeliruan model bahasa sederhana ($ppl)';
  }

  @override
  String engineReasonBurstinessLow(String value) {
    return 'Panjang ayat sangat seragam (burstiness $value) — rentak yang sekata adalah tanda statistik biasa teks yang dijana AI';
  }

  @override
  String engineReasonBurstinessHigh(String value) {
    return 'Variasi ketara dalam panjang ayat (burstiness $value); tidak dikira sebagai bukti penulisan manusia, kerana output AI semasa dan susun atur dokumen menghasilkan nilai yang serupa';
  }

  @override
  String engineReasonBurstinessMid(String value) {
    return 'Variasi panjang ayat (burstiness $value) kekal dalam jalur neutral 0,30–0,55';
  }

  @override
  String engineReasonTtrLow(String value) {
    return 'Kepelbagaian perbendaharaan kata rendah (TTR $value) — pengulangan perkataan tinggi';
  }

  @override
  String engineReasonTtrHigh(String value) {
    return 'Kepelbagaian perbendaharaan kata tinggi (TTR $value)';
  }

  @override
  String engineReasonMattrNoAiSignal(String value, String cut) {
    return 'Kepelbagaian kosa kata (MATTR $value) tidak melepasi had isyarat AI yang ditentukur $cut';
  }

  @override
  String engineReasonStatisticalSummaryAi(String percent) {
    return 'Ringkasan statistik keseluruhan: Condong kepada ciri-ciri yang dijana AI (kebarangkalian AI $percent%)';
  }

  @override
  String engineReasonStatisticalSummaryHuman(String percent) {
    return 'Ringkasan statistik keseluruhan: Condong kepada penulisan manusia semula jadi (kebarangkalian AI $percent%)';
  }

  @override
  String engineReasonStatisticalSummaryNeutral(String percent) {
    return 'Ringkasan statistik keseluruhan: Penunjuk seimbang, menunjukkan ciri neutral (kebarangkalian AI $percent%)';
  }

  @override
  String get reportFormulaTitle =>
      'Ketelusan Pengiraan Berwajaran & Pecahan Parameter';

  @override
  String get reportFormulaExplanation =>
      'Kebarangkalian AI keseluruhan dikira sebagai purata berwajaran kebarangkalian daripada semua enjin aktif:';

  @override
  String get reportFormulaActiveEngines => 'Enjin aktif & berat yang diberikan';

  @override
  String get reportFormulaCalculation => 'Pengiraan formula berwajaran';

  @override
  String get reportFormulaFinalResult => 'Kebarangkalian AI Berwajaran Akhir';

  @override
  String get reportFormulaEslApplied =>
      'Pelarasan penulisan bukan asli ESL digunakan (berat model statistik dikurangkan separuh)';

  @override
  String get engineReasonNeutral =>
      'Petunjuk statistik tidak menunjukkan kecenderungan ketara — penentuan neutral dikekalkan';

  @override
  String engineReasonTransitionWords(String words, String density) {
    return 'Penggunaan kerap kata hubung generik ($words), purata $density setiap ayat — jarang sepadat ini dalam penulisan manusia';
  }

  @override
  String engineReasonRepeatedOpeners(int count) {
    return 'Beberapa ayat bersebelahan bermula dengan perkataan yang sama ($count kejadian) — struktur ayat berulang';
  }

  @override
  String get engineReasonNoStyleMarkers =>
      'Tiada corak penulisan AI yang ketara dikesan';

  @override
  String get engineStatisticalPerplexityModule => 'Perpleksiti model bahasa';

  @override
  String get engineStatisticalLexicalModule => 'Cap leksikal';

  @override
  String get engineStatisticalHeuristicModule => 'Statistik heuristik';

  @override
  String get engineStylometryRulesModule => 'Penanda gaya berasaskan peraturan';

  @override
  String get engineStylometryPan25Module => 'Cap leksikal PAN 2025';

  @override
  String get engineStylometryDetectRlModule => 'Cap aksara DetectRL-ZH';

  @override
  String get modelNameMbertMultilingual =>
      'Pengesan berbilang bahasa (EN+ZH · INT8)';

  @override
  String get modelNameTruthlensZh =>
      'Pengesan bahasa Cina OmniTrace (penjana 2026 · INT8)';

  @override
  String get modelNameAigcZhv3 =>
      'Pengesan bahasa Cina moden (DeepSeek/GPT-4 · INT8)';

  @override
  String get modelNameRobertaEn => 'Pengesan RoBERTa (Inggeris · ChatGPT)';

  @override
  String get modelNameQwenPpl =>
      'Model perpleksiti berbilang bahasa (Qwen2.5-0.5B · INT8)';

  @override
  String get modelNameDistilgpt2Ppl => 'Model perpleksiti DistilGPT2 (INT8)';

  @override
  String get modelNameAdversarial => 'Pengesan tulisan semula (INT8)';

  @override
  String get modelNameEnDetector =>
      'Pengesan bahasa Inggeris (data komersial · INT8)';

  @override
  String get modelNameMultilingualDetector =>
      'Pengesan pelbagai bahasa (Arab, Jerman, Sepanyol, Perancis, Portugis, Rusia · INT8)';

  @override
  String get modelErrorNoSource =>
      'Varian ini belum mempunyai sumber muat turun.';

  @override
  String modelErrorStorageShort(String mb) {
    return 'Storan pelayar tidak mencukupi — kurang kira-kira $mb MB. Buang model yang tidak diperlukan atau kosongkan ruang cakera.';
  }

  @override
  String get modelErrorChecksum =>
      'Checksum tidak sepadan — fail mungkin rosak.';

  @override
  String get modelErrorTokenizerIncomplete =>
      'JSON tokenizer yang dimuat turun tidak lengkap atau sambungan terputus.';

  @override
  String modelErrorSizeMismatch(String got, String expected) {
    return 'Muat turun tidak lengkap: $got MB diterima, dijangka kira-kira $expected MB.';
  }

  @override
  String get modelErrorChunkAborted =>
      'Muat turun terputus di pertengahan blok dan cubaan semula gagal.';

  @override
  String get modelErrorTokenizerInvalid => 'JSON tokenizer tidak sah.';

  @override
  String deviceCapabilitySummary(
    String platform,
    int cpu,
    String ram,
    String estimated,
    String tier,
  ) {
    return '$platform · $cpu CPU · $ram GB RAM$estimated · $tier';
  }

  @override
  String get deviceCapabilityEstimated => ' (anggaran)';

  @override
  String engineReasonPan25LexicalAi(int percent) {
    return 'Cap leksikal PAN 2025 condong kepada AI ($percent/100); garis dasar bahasa Inggeris bebas ini mengesan taburan perkataan dan frasa yang berbeza daripada korpus manusianya';
  }

  @override
  String engineReasonPan25LexicalHuman(int percent) {
    return 'Cap leksikal PAN 2025 condong kepada manusia ($percent/100); ini kekal sebagai bukti model, bukan bukti kepengarangan';
  }

  @override
  String engineReasonPan25LexicalNeutral(int percent) {
    return 'Cap leksikal PAN 2025 adalah neutral ($percent/100) dan tidak memberikan arah';
  }

  @override
  String engineReasonDetectRlZhAi(int percent) {
    return 'Cap aksara Cina DetectRL-ZH melepasi pintu bukti AI yang konservatif ($percent/100); ia diuji secara bebas terhadap DeepSeek-V3, teks campuran, terjemahan balik, gangguan aksara dan panjang yang berbeza-beza';
  }

  @override
  String engineReasonDetectRlZhNoAiSignal(int percent) {
    return 'Cap aksara Cina DetectRL-ZH tidak melepasi pintu bukti AI yang konservatif ($percent/100); ini ialah pengecualian diri, bukan bukti bahawa teks ditulis oleh manusia';
  }

  @override
  String engineReasonCompressionCoherence(String value) {
    return 'Kepaduan mampatan merentas sempadan ($value) melebihi saringan persentil ke-95 manusia PAN 2025 [isyarat lemah di pihak AI]';
  }

  @override
  String engineReasonAssistantResponseArtifact(int count) {
    return 'Dikesan $count kesan respons pembantu perbualan, seperti menyapa pemohon atau menawarkan untuk menyemak semula teks yang diminta';
  }

  @override
  String get engineReasonAdversarialNotInstalled =>
      'Model pengesanan parafrasa tidak dipasang; ia tidak mengambil bahagian dalam undian ini';

  @override
  String get engineReasonTransformerNotInstalled =>
      'Tiada model dipasang atau model aktif tidak disokong; ia tidak mengambil bahagian dalam undian ini';

  @override
  String get modelRepairNoActiveVariant =>
      'Tiada model aktif ditemui; muat turun model yang disyorkan dalam Pengurusan Model.';

  @override
  String get modelRepairCustomRemoved =>
      'Model tersuai yang gagal dimuatkan telah dialih keluar. Model tersuai tidak boleh dimuat turun semula secara automatik; sila import semula model dan tokenizer.';

  @override
  String get modelRepairNoSource =>
      'Fail model yang gagal dimuatkan telah dialih keluar, tetapi tiada sumber katalog tersedia buat masa ini untuk dimuat turun semula; sila muat turun semula model yang disyorkan dalam Pengurusan Model.';

  @override
  String modelRepairRedownloaded(Object name) {
    return 'Dikesan bahawa fail model mungkin rosak atau tidak serasi; $name telah dimuat turun semula secara automatik. Sila jalankan analisis semula.';
  }

  @override
  String modelRepairRedownloadFailed(Object name) {
    return 'Fail model yang gagal dimuatkan telah dialih keluar, tetapi muat turun semula automatik tidak selesai; sila semak sambungan rangkaian anda dan muat turun semula $name dalam Pengurusan Model.';
  }

  @override
  String get engineTransformerNoActiveVariant =>
      'Tiada model Transformer aktif ditemui; muat turun atau aktifkan dalam Pengurusan Model';

  @override
  String engineTransformerUnsupportedTokenizer(Object tokenizer) {
    return 'Jenis tokenizer model aktif tidak disokong ($tokenizer); tukar kepada model yang menyokong bert-wordpiece atau roberta-bpe';
  }

  @override
  String get engineTransformerMissingPaths =>
      'Laluan model Transformer atau tokenizer tiada; muat turun semula dalam Pengurusan Model';

  @override
  String get engineTransformerMissingFiles =>
      'Fail model Transformer atau tokenizer tidak wujud; muat turun semula dalam Pengurusan Model';

  @override
  String engineTransformerOpsetUnsupported(Object variantId) {
    return 'Versi opset ONNX tidak disokong (versi model ini terlalu baharu; kemas kini aplikasi): $variantId';
  }

  @override
  String engineTransformerTokenizerCorrupt(Object message) {
    return 'Format tokenizer rosak: $message';
  }

  @override
  String get engineTransformerRepairFailed =>
      'Model gagal dimuatkan atau inferens gagal, dan pembaikan automatik tidak selesai; muat turun semula model Transformer aktif dan tokenizer dalam Pengurusan Model.';

  @override
  String get engineAdversarialNoActiveVariant =>
      'Tiada model pengesanan penulisan semula aktif ditemui';

  @override
  String get engineAdversarialMissingFiles =>
      'Fail model atau tokenizer tidak wujud; muat turun semula dalam Pengurusan Model';

  @override
  String get engineAdversarialRepairFailed =>
      'Model gagal dimuatkan atau inferens gagal, dan pembaikan automatik tidak selesai; muat turun semula model pengesanan penulisan semula dan tokenizer dalam Pengurusan Model.';

  @override
  String engineReasonNotParticipatedWithError(Object error) {
    return 'Model tidak mengambil bahagian dalam undian ini. $error';
  }

  @override
  String get patternNotAnalyzable =>
      'Segmen terlalu pendek atau disyaki hingar PDF/OCR; penilaian AI peringkat ayat tidak dilakukan';

  @override
  String engineReasonTransformerLoadFailed(String error) {
    return 'Model gagal dimuatkan dan tidak mengambil bahagian dalam undian ini ($error)';
  }

  @override
  String engineReasonTransformerResult(String model, int aiCount, int total) {
    return '$model menilai $aiCount daripada $total ayat menunjukkan ciri AI';
  }

  @override
  String get engineReasonAdversarialDetected =>
      'Model adversarial mengesan kesan AI yang mungkin dihapuskan oleh alat parafrasa (cth. QuillBot / Undetectable.ai)';

  @override
  String get engineReasonAdversarialClean =>
      'Tiada kesan pengelakan parafrasa yang jelas dikesan';

  @override
  String get engineReasonGenericNotInstalled =>
      'Model tidak dipasang; tidak mengambil bahagian dalam undian ini';

  @override
  String patternGenericTransition(String word) {
    return 'kata hubung generik \"$word\"';
  }

  @override
  String get helpAppBarTitle => 'Panduan Pengguna';

  @override
  String get helpAboutTitle => 'Mengenai OmniTrace';

  @override
  String get helpAboutBody =>
      'OmniTrace ialah pengesan kandungan AI yang berjalan **sepenuhnya dalam pelayar anda**. Empat enjin bebas — pengelas neural Transformer, analisis ciri statistik, stilometri, dan pengesanan penulisan semula adversarial — mengundi secara berpemberat sama ada teks dijana AI, dan dokumen anda tidak pernah meninggalkan mesin.\n\nLaporan menyatakan keputusannya sebagai kebarangkalian AI yang dikelaskan ke dalam lima jalur tetap (bawah 20%, 20–40%, 40–60%, 60–80%, 80% ke atas), berserta bukti setiap ayat, sumbangan setiap enjin, bukti asal dokumen, dan nama fail semasa mengimport. Titik pemisahnya tidak boleh dilaraskan, jadi dokumen yang sama sentiasa jatuh dalam jalur yang sama. Apabila buktinya nipis — terlalu sedikit ayat atau perkataan, atau enjin terlalu berbeza pendapat — ia menyatakannya terus terang dan bukannya memaksa skor.';

  @override
  String get helpComparisonTitle => 'Perbandingan dengan alat terkemuka';

  @override
  String get helpComparisonDisclaimer =>
      'Perbandingan ini disusun daripada maklumat awam setiap alat dan persepsi pasaran umum, hanya untuk rujukan kedudukan fungsi — bukan data penanda aras yang disahkan pihak ketiga.';

  @override
  String get helpVsGptZeroTitle => 'vs GPTZero';

  @override
  String get helpVsGptZero1 =>
      'GPTZero melakukan kebanyakan kerjanya di awan dan memerlukan muat naik dokumen; keempat-empat enjin OmniTrace berjalan dalam pelayar anda sendiri dan kandungannya tidak dihantar ke mana-mana.';

  @override
  String get helpVsGptZero2 =>
      'GPTZero mempelopori metrik Perplexity/Burstiness dan penyerlahan ayat — OmniTrace menggabungkan ini dan menambah pengelas Transformer, analisis stilometrik, dan pertahanan adversarial, membentuk undian ensemble empat model dan bukan metrik tunggal.';

  @override
  String get helpVsGptZero3 =>
      'GPTZero berasaskan langganan; OmniTrace tidak memerlukan langganan dan tiada had penggunaan.';

  @override
  String get helpVsTurnitinTitle => 'vs Turnitin';

  @override
  String get helpVsTurnitin1 =>
      'Turnitin dijual hanya kepada institusi; individu tidak boleh membelinya secara langsung. Sesiapa sahaja boleh memasang dan menggunakan OmniTrace.';

  @override
  String get helpVsTurnitin2 =>
      'Proses keputusan Turnitin hampir seperti kotak hitam; OmniTrace menyediakan kebarangkalian AI setiap ayat, corak penulisan yang sepadan, dan perincian skor serta sebab setiap enjin.';

  @override
  String get helpVsTurnitin3 =>
      'Turnitin kebanyakannya memberikan keputusan binari \"adakah ia AI\"; OmniTrace menyokong pelabelan manusia/AI/campuran pada peringkat perenggan/ayat.';

  @override
  String get helpVsOriginalityTitle => 'vs Originality.ai';

  @override
  String get helpVsOriginality1 =>
      'Originality.ai mengenakan bayaran sekeping secara langganan dan memerlukan muat naik ke awan; OmniTrace melakukan kerja terasnya dalam pelayar, tanpa langganan dan tanpa had penggunaan.';

  @override
  String get helpVsOriginality2 =>
      'Originality.ai menawarkan konsep semakan fakta dan analisis kebolehbacaan; OmniTrace menyahut ini dengan modul ciri gaya pada peranti, dan boleh melakukan analisis asas walaupun luar talian.';

  @override
  String get helpVsCopyleaksTitle => 'vs Copyleaks';

  @override
  String get helpVsCopyleaks1 =>
      'Copyleaks terutamanya API awan yang terkenal dengan kadar positif palsu yang rendah dan sokongan berbilang bahasa yang kukuh; OmniTrace menggunakan falsafah yang sama dengan model asas berbilang bahasa XLM-RoBERTa dan undian ensemble berbilang model, tetapi kandungan dokumen anda tidak pernah dimuat naik ke mana-mana pelayan.';

  @override
  String get helpVsCopyleaks2 =>
      'Copyleaks mempunyai had penggunaan API bergantung pada pelan; OmniTrace tiada had penggunaan.';

  @override
  String get helpVsWinstonTitle => 'vs Winston AI';

  @override
  String get helpVsWinston1 =>
      'OCR imej Winston AI memuat naik gambar ke awan; OCR OmniTrace mengutamakan pelayan OCR setempat yang anda konfigurasikan, dan hanya berundur ke awan jika anda sendiri membekalkan kunci API Gemini — sama ada awan terlibat langsung kekal keputusan anda.';

  @override
  String get helpVsWinston2 =>
      'Winston AI terkenal dengan laporan yang kemas dan boleh dicetak; OmniTrace menjana susun atur laporan dinamik oleh AI (kembali kepada templat jika tiada LLM dipasang), boleh dieksport sebagai PDF/CSV/JSON/PNG.';

  @override
  String get helpAdvantagesTitle => 'Kelebihan khusus OmniTrace';

  @override
  String get helpAdvantage1 =>
      'Pengesahan ketulenan pautan hiper: secara automatik menyemak sama ada URL yang ditemui dalam dokumen benar-benar boleh dicapai; pautan akademik format DOI disemak lagi terhadap daftar awam Crossref untuk mengesahkan jurnal benar-benar mengindeks karya tersebut.';

  @override
  String get helpAdvantage2 =>
      'Pengesahan ketulenan petikan: walaupun rujukan tanpa sebarang pautan hiper (gaya \"pengarang—tahun\" biasa) boleh disemak terhadap daftar bibliografi untuk mengesan petikan yang berkemungkinan rekaan — tanda biasa halusinasi AI.';

  @override
  String get helpAdvantage3 =>
      'Pembetulan bias ESL (bukan penutur asli): secara automatik mengesan ciri penulisan bukan penutur asli dan mengurangkan pemberat model statistik, mengelakkan salah anggap penulisan semula jadi bukan penutur asli sebagai AI.';

  @override
  String get helpAdvantage4 =>
      'Import model tersuai: pengguna lanjutan boleh mengimport model ONNX tempatan mereka sendiri untuk menggantikan atau menambah enjin pengesanan terbina dalam.';

  @override
  String get helpWorkflowTitle => 'Aliran kerja operasi penuh';

  @override
  String helpWorkflowStepLabel(int step) {
    return 'Langkah $step';
  }

  @override
  String get helpWorkflowStep1Title => 'Muat turun & kemas kini model';

  @override
  String get helpWorkflowStep1Body =>
      'Aplikasi sentiasa dibuka pada skrin utama. Pada pelancaran pertama, jika tiada model pengesanan dipasang lagi, satu gesaan akan bertanya sama ada anda mahu memilih satu — jika menolak, anda boleh terus menganalisis menggunakan enjin statistik dan gaya penulisan. Anda boleh menyemak, memuat turun, mengemas kini atau membuang model pada bila-bila masa melalui \"Tetapan → Pengurusan Model AI\". Aplikasi menyemak versi terkini semasa dilancarkan dan memaparkan lencana pada ikon tetapan serta entri \"Pengurusan Model AI\" apabila kemas kini tersedia.';

  @override
  String get helpWorkflowStep2Title => 'Memilih model (tujuan & kesan)';

  @override
  String get helpWorkflowStep2Bullet1 =>
      'Pengelas AI berbilang bahasa (pemberat 40%): menganalisis blok perenggan terbatas untuk mengekalkan konteks, kemudian memetakan kebarangkalian kembali kepada ayat bagi bukti terperinci. Apabila beberapa varian pengelas dipasang, setiap analisis memilih varian yang disahkan untuk bahasa dokumen — dokumen bahasa Cina memerlukan pengesan bahasa Cina moden yang khusus, dan aplikasi akan memberitahu apabila model itu tiada.';

  @override
  String get helpWorkflowStep2Bullet2 =>
      'Enjin analisis statistik (pemberat 25%): analisis tetingkap gelongsor kekeliruan dan burstiness, menangkap rentak teratur dan pilihan perkataan boleh diramal teks AI.';

  @override
  String get helpWorkflowStep2Bullet3 =>
      'Analisis stilometrik (pemberat 20%): kelancaran semantik, corak ayat berulang, penggunaan kata hubung — paling boleh dijelaskan, paling mudah difahami \"mengapa\".';

  @override
  String get helpWorkflowStep2Bullet4 =>
      'Pertahanan adversarial (pemberat 15%): mengesan teks yang telah dicuci melalui alat parafrasa (cth. QuillBot, Undetectable.ai).';

  @override
  String get helpWorkflowStep2Bullet5 =>
      'LLM penulisan laporan (pilihan): setelah dipasang, teks laporan ditulis secara dinamik oleh LLM pada peranti; tanpanya, apl kembali kepada templat tetap — analisis itu sendiri tidak terjejas.';

  @override
  String get helpWorkflowStep2Bullet6 =>
      'Anda boleh mengaktifkan/menyahaktifkan enjin secara individu dan melaraskan pemberat enjin dalam Tetapan. Lima jalur keputusan menggunakan titik pemisah tetap (20% / 40% / 60% / 80%) dan tidak boleh diubah, jadi dokumen yang sama memberi keputusan yang sama kepada semua orang.';

  @override
  String get helpWorkflowStep3Title => 'Memuat naik dokumen';

  @override
  String get helpWorkflowStep3Body =>
      'Tiga cara masuk: tampal teks terus, kenali imej dengan OCR, atau import dokumen (txt / md / pdf / docx / doc / odt). Import PDF membandingkan dua penghurai lapisan teks dan membuang keluaran yang kacau; PDF imbasan dikenali muka demi muka apabila OCR tersedia. Semasa mengimport, nama fail muncul di bawah tajuk input dan pada barisnya sendiri dalam tajuk laporan; semasa menampal atau menaip, ia kekal kosong.\n\nOCR mengutamakan pelayan setempat yang anda konfigurasikan dan hanya menggunakan awan jika anda sendiri membekalkan kunci API Gemini.';

  @override
  String get helpWorkflowStep4Title => 'Menjalankan analisis';

  @override
  String get helpWorkflowStep4Body =>
      'Tap \"Start Detection\" and the enabled engines run with live progress shown on screen. Desktop browsers may run more work in parallel; iOS Web uses sequential execution and model release to avoid tab reloads. If non-native writing characteristics are detected, ESL bias correction is applied automatically (can be turned off in Settings). You can stop a running analysis at any time from the toolbar; the document text is kept, but unfinished results are not saved.';

  @override
  String get helpWorkflowStep5Title => 'Melihat & mengeksport hasil';

  @override
  String get helpWorkflowStep5Body =>
      'Halaman laporan termasuk: tolok kebarangkalian AI keseluruhan, peta haba peringkat ayat, perincian skor dan sebab setiap enjin, ketulenan pautan hiper, dan ketulenan petikan. Anda boleh mengeksport laporan PDF penuh, data CSV setiap ayat, JSON (untuk integrasi sistem), atau kad ringkasan PNG (untuk perkongsian). Setiap analisis disimpan secara automatik dalam \"Sejarah\" untuk semakan kemudian.';

  @override
  String get helpWorkspaceActionsTitle =>
      'Workspace actions and platform limits';

  @override
  String get helpWorkspaceImportTitle => 'Import document';

  @override
  String get helpWorkspaceImportBody =>
      '\"Import document\" replaces the current input with a newly selected file. If a previous report is visible, importing a new file clears that report and starts a new draft from the new file\'s text and metadata. The imported filename becomes the document identity shown in the workspace, history, and exported report.';

  @override
  String get helpWorkspaceNewAnalysisTitle => 'New analysis';

  @override
  String get helpWorkspaceNewAnalysisBody =>
      '\"New analysis\" means start over with a blank workspace. It clears the current imported text, source filename, report, sentence evidence, and analysis progress, then returns to the empty import/paste entry. It should not re-run the previously imported file.';

  @override
  String get helpWorkspaceEngineStatusTitle => 'Engine status in reports';

  @override
  String get helpWorkspaceEngineStatusBody =>
      'An engine can be available, executed, and still show no strong evidence. That is different from a missing or disabled model. Reports separate these states: unavailable means the model could not participate; weak direction means it ran but did not cross the evidence gate; no strong signal means it ran and found nothing usable for voting.';

  @override
  String get helpWorkspaceIosWebTitle => 'iOS browser memory limits';

  @override
  String get helpWorkspaceIosWebBody =>
      'On iPhone and iPad browsers, every browser uses WebKit and each tab has a tighter memory budget than desktop macOS. Large ONNX models can make the tab reload during analysis. OmniTrace therefore runs engines sequentially on iOS Web, releases each model after use, and skips oversized perplexity submodels such as the 488 MB Qwen PPL model while keeping the statistical engine active through local statistical features. This prevents mid-analysis reloads, but macOS can still include the full PPL submodel while iOS may report that it was skipped.';

  @override
  String get helpWorkflowStep1ChipOnboarding => 'Pelancaran pertama';

  @override
  String get helpWorkflowStep1ChipModelManager => 'Pengurusan model';

  @override
  String get helpWorkflowStep1ChipUpdateCheck => 'Semakan auto kemas kini';

  @override
  String get helpWorkflowStep2ChipTransformer => 'Transformer (40%)';

  @override
  String get helpWorkflowStep2ChipStatistics => 'Analisis statistik (25%)';

  @override
  String get helpWorkflowStep2ChipStylometry => 'Stilometri (20%)';

  @override
  String get helpWorkflowStep2ChipAdversarial => 'Pertahanan adversarial (15%)';

  @override
  String get helpWorkflowStep2ChipReportLlm => 'LLM laporan (pilihan)';

  @override
  String get helpWorkflowStep3ChipPaste => 'Tampal teks';

  @override
  String get helpWorkflowStep3ChipImageOcr => 'OCR imej';

  @override
  String get helpWorkflowStep3ChipImportFormats =>
      'PDF / DOCX / DOC / ODT / TXT / MD';

  @override
  String get helpWorkflowStep3ChipCodeFormulaIsolation =>
      'Asingkan kod/formula';

  @override
  String get helpWorkflowStep4ChipEnsemble => 'Ensembel 4 enjin';

  @override
  String get helpWorkflowStep4ChipLiveProgress => 'Kemajuan langsung';

  @override
  String get helpWorkflowStep4ChipEslCorrection => 'Pembetulan ESL';

  @override
  String get helpWorkflowStep4ChipStoppable =>
      'Boleh dihentikan pada bila-bila masa';

  @override
  String get helpWorkflowStep5ChipOverviewGauge => 'Tolok gambaran AI';

  @override
  String get helpWorkflowStep5ChipSentenceHeatmap => 'Peta haba ayat';

  @override
  String get helpWorkflowStep5ChipCitationVerification => 'Pengesahan petikan';

  @override
  String get helpWorkflowStep5ChipExportFormats =>
      'Eksport PDF / CSV / JSON / PNG';

  @override
  String get helpTuningTitle =>
      'Panduan muat turun & penalaan model (tiada pengalaman diperlukan)';

  @override
  String get helpTuningStep1Title => 'Buka Pengurusan Model';

  @override
  String get helpTuningStep1Body =>
      'Dari skrin utama, ketik ikon gear untuk membuka \"Tetapan\", kemudian ketik \"Buka\" di sebelah \"Pengurusan Model AI\".';

  @override
  String get helpTuningStep2Title => 'Pilih model untuk peranti anda';

  @override
  String get helpTuningStep2Body =>
      'Skrin secara automatik mencadangkan tahap model yang sesuai berdasarkan keupayaan peranti anda (RAM, teras CPU), dan menyenaraikan setiap varian yang tersedia bagi setiap peranan (pengelas berbilang bahasa / analisis statistik / pertahanan adversarial / LLM laporan).';

  @override
  String get helpTuningStep3Title => 'Muat turun & gunakan';

  @override
  String get helpTuningStep3Body =>
      'Ketik \"Muat turun\" di sebelah model yang anda mahu dan tunggu sehingga selesai — model pertama yang anda muat turun akan ditetapkan sebagai aktif secara automatik. Jika anda mempunyai beberapa varian dipasang, ketik \"Tetapkan sebagai aktif\" untuk bertukar bila-bila masa; ketik ikon tong sampah untuk membuang model yang tidak diperlukan bagi membebaskan ruang.';

  @override
  String get helpTuningStep4Title => 'Mengemas kini model';

  @override
  String get helpTuningStep4Body =>
      'Apabila versi baharu tersedia, \"Pengurusan Model AI\" dan ikon gear tetapan menunjukkan lencana — kembali ke skrin ini untuk melihat dan memuat turun kemas kini (versi yang dipasang sebelum ini dikekalkan melainkan anda membuangnya secara manual).';

  @override
  String get helpTuningStep5Title => 'Lanjutan: mengimport model tersuai';

  @override
  String get helpTuningStep5Body =>
      'Jika anda sudah mempunyai, atau telah menala halus, model .onnx yang serasi di tempat lain, anda boleh mengimportnya melalui \"Tetapan → Import & uji model ONNX tersuai\" — anda perlu menyediakan fail model, konfigurasi Tokenizer yang sepadan (atau pilih \"tiada\"), dan indeks kelas AI. Sebelum mengimport, apl secara automatik menyemak sama ada fail yang sama ini telah diimport, untuk mengelakkan pertindanan tidak sengaja.';

  @override
  String get helpOfficialLinksTitle => 'Pautan muat turun model rasmi';

  @override
  String get helpOfficialLinksHint =>
      'Mengetik item akan membuka halaman rasmi model tersebut dalam pelayar sistem anda.';

  @override
  String get helpLinkRoleTransformer =>
      'Pengelas AI berbilang bahasa (Transformer, pemberat 40%)';

  @override
  String get helpLinkRoleStatistical =>
      'Model statistik kekeliruan (Statistical, pemberat 25%)';

  @override
  String get helpLinkRoleAdversarial =>
      'Model pengesanan parafrasa adversarial (Adversarial, pemberat 15%)';

  @override
  String get helpLinkRoleLlm => 'LLM penulisan laporan (pilihan)';

  @override
  String get privacyAppBarTitle => 'Dasar Privasi';

  @override
  String privacyPlatformTitle(String platform) {
    return 'Dasar Privasi $platform';
  }

  @override
  String privacyLastUpdated(String date) {
    return 'Kemas kini terakhir: $date';
  }

  @override
  String get privacyIosOverview1 =>
      'OmniTrace tidak mengumpul sebarang data yang dikaitkan dengan identiti anda, dan tidak menggunakan sebarang data untuk penjejakan, jadi ia tidak memerlukan kebenaran Ketelusan Penjejakan Apl (ATT).';

  @override
  String get privacyIosOverview2 =>
      'Apl ini menggunakan pemilih fail sistem untuk mengakses fail atau imej yang anda pilih secara aktif; ia tidak boleh mengakses fail yang tidak anda pilih (dikuatkuasakan oleh Sandbox Apl iOS).';

  @override
  String get privacyAndroidOverview1 =>
      'OmniTrace tidak mengumpul data peribadi, dan tidak berkongsi data pengguna dengan mana-mana pihak ketiga.';

  @override
  String get privacyAndroidOverview2 =>
      'Apl ini hanya mengakses storan apabila anda secara aktif memilih untuk mengimport fail atau imej; ia tidak mengimbas atau mengakses fail lain di latar belakang.';

  @override
  String get privacyMacosOverview1 =>
      'OmniTrace berjalan di bawah Sandbox Apl macOS dan hanya boleh mengakses fail yang anda pilih secara aktif melalui dialog fail sistem (files.user-selected.read-write) — ia tidak boleh menyemak imbas atau mengakses mana-mana fail atau folder lain sendiri.';

  @override
  String get privacyMacosOverview2 =>
      'Akses rangkaian (network.client) hanya digunakan untuk fungsi yang disenaraikan dalam \"Perilaku sambungan yang diperlukan\" di bawah.';

  @override
  String get privacyWindowsOverview1 =>
      'OmniTrace ialah aplikasi desktop mandiri; data disimpan dalam folder pengguna tempatan anda (cth. AppData/Documents) dan tidak pernah disegerakkan ke awan.';

  @override
  String get privacyWindowsOverview2 =>
      'Apl ini hanya mengakses fail yang anda pilih secara aktif untuk diimport; ia tidak mengimbas fail lain di latar belakang.';

  @override
  String get privacyDataHandling1 =>
      'OmniTrace tiada akaun pengguna, tidak memerlukan log masuk, dan tidak mengandungi sebarang SDK pengiklanan atau penjejakan pihak ketiga dalam apa jua bentuk.';

  @override
  String get privacyDataHandling2 =>
      'Sebarang kandungan dokumen yang anda taip, tampal, atau import dianalisis sepenuhnya oleh model AI pada peranti anda sendiri — ia tidak pernah dimuat naik ke OmniTrace atau mana-mana pelayan pihak ketiga.';

  @override
  String get privacyDataHandling3 =>
      'Keputusan analisis dan sejarah disimpan hanya dalam folder peribadi aplikasi ini pada peranti anda; setiap rekod mengandungi teks yang dianalisis, skor, masa dan nama fail sumber apabila dokumen diimport. Mengosongkan sejarah dalam aplikasi atau memadam aplikasi akan membuang data ini. OmniTrace tidak menyimpan sebarang salinan.';

  @override
  String get privacyNetworkIntro =>
      'Pengesanan AI teras apl ini berjalan sepenuhnya pada peranti, tetapi tiga ciri berikut memerlukan akses rangkaian:';

  @override
  String get privacyNetwork1 =>
      '1. Katalog dan muat turun model: menyambung ke GitHub Releases / Hugging Face untuk memuat turun model pengesanan yang anda pilih. Ia hanya memuat turun dan tidak memuat naik data pengguna. Oleh kerana model yang dimuat turun boleh diperoleh semula pada bila-bila masa, ia dikecualikan daripada sandaran iCloud dan peranti.';

  @override
  String get privacyNetwork2 =>
      '2. Semakan kemas kini model: semasa pelancaran, apl menyambung untuk membandingkan nombor versi sahaja, digunakan untuk menunjukkan sama ada versi baharu tersedia.';

  @override
  String get privacyNetwork3 =>
      '3. Pengesahan ketulenan pautan hiper & petikan: dihidupkan secara lalai, boleh dimatikan dalam Tetapan. Apabila diaktifkan, URL atau teks bibliografi yang dikesan dalam dokumen dihantar terus ke URL itu sendiri, atau ke API awam Crossref, menghantar hanya teks URL/DOI/petikan itu sendiri — tidak pernah kandungan lain dokumen.';

  @override
  String get privacyNetwork4 =>
      '4. Pengecaman teks (OCR): menggunakan enjin terbina dalam sistem pengendalian (Apple Vision pada iOS / iPadOS / macOS, Google ML Kit pada Android, Windows.Media.Ocr pada Windows). Imej dan teks yang dikenal pasti diproses pada peranti anda dan tidak dimuat naik. Pada Android, ML Kit mungkin menghantar statistik penggunaan yang tidak mengandungi kandungan imej atau teks, tertakluk kepada terma Google.';

  @override
  String get privacyRightsIntro =>
      'Anda boleh mengosongkan sejarah analisis tempatan bila-bila masa dalam \"Sejarah\", atau mematikan pengesahan pautan hiper/petikan dalam \"Tetapan\", atau membuang semua data tempatan dengan';

  @override
  String get privacyRemoveIos => 'memadam apl';

  @override
  String get privacyRemoveAndroid => 'menyahpasang apl';

  @override
  String get privacyRemoveMacos => 'mengalihkan apl ke Tong Sampah';

  @override
  String get privacyRemoveWindows => 'menyahpasang apl';

  @override
  String get privacyDisclaimer =>
      'Halaman ini ialah penjelasan privasi yang ditulis OmniTrace untuk mencerminkan perilaku fungsi sebenarnya, bukan dokumen undang-undang formal yang disemak peguam; untuk semakan pematuhan formal di bawah undang-undang wilayah anda, sila rujuk peguam bebas.';

  @override
  String get privacyPurchaseApple =>
      'Pembelian dan percubaan: pada iPhone, iPad dan Mac, percubaan 7 hari dan pembelian sekali versi Pro dikendalikan oleh App Store. Butiran pembayaran diurus oleh Apple; OmniTrace tidak menerima nama, Akaun Apple atau data pembayaran anda dan hanya menyemak status pembelian pada peranti anda.';

  @override
  String get privacySectionOverviewIos =>
      'Gambaran keseluruhan (setara dengan \"Label Pemakanan\" Privasi App Store)';

  @override
  String get privacySectionOverviewAndroid =>
      'Gambaran keseluruhan (setara dengan pendedahan \"Keselamatan Data\" Google Play)';

  @override
  String get privacySectionOverviewMacos =>
      'Gambaran keseluruhan (kebenaran Sandbox Apl)';

  @override
  String get privacySectionOverviewWindows => 'Gambaran keseluruhan';

  @override
  String get privacySectionDataHandling => 'Cara kami mengendalikan data anda';

  @override
  String get privacySectionNetwork => 'Sambungan rangkaian yang diperlukan';

  @override
  String get privacySectionRights => 'Hak anda';

  @override
  String get privacyGenericPlatformName => 'Platform ini';

  @override
  String settingsVersionSubtitle(String version, String build) {
    return 'Versi $version (Build $build) · Enjin privasi yang mengutamakan setempat';
  }

  @override
  String get webOcrSettingsTitle => 'Tetapan OCR Web';

  @override
  String get webOcrPurpose =>
      'Mengecam teks bercetak atau tulisan tangan dalam imej sebelum analisis.';

  @override
  String get webOcrGeminiKeyTitle => 'Kunci API Gemini (pilihan)';

  @override
  String get webOcrGetKeyButton => 'Dapatkan kunci';

  @override
  String get webOcrGeminiDescription =>
      'Hanya digunakan apabila pelayan OCR setempat tidak tersedia. Kunci disimpan dalam pelayar ini.';

  @override
  String get webOcrLocalServerTitle => 'Pelayan OCR setempat (disyorkan)';

  @override
  String get webOcrLocalServerDescription =>
      'Menjalankan OCR pada komputer dengan Apple Vision di macOS atau Windows OCR di Windows. Masukkan titik akhir setempat di bawah.';

  @override
  String get webOcrSetupGuideButton => 'Panduan persediaan';

  @override
  String get webOcrPriorityTitle => 'Turutan pengecaman';

  @override
  String get webOcrPriorityDescription =>
      '1. Pelayan OCR setempat apabila URL ditetapkan\n2. Gemini apabila kunci API ditetapkan\n3. Diagnosis khusus jika kedua-duanya gagal';

  @override
  String get webOcrSetupGuideTitle => 'Sediakan pelayan OCR setempat';

  @override
  String get webOcrSetupGuideBody =>
      '1. Pilih Buka projek OCR di bawah.\n2. macOS: muat turun setup_and_run_ocr.sh, buka Terminal dan jalankan: bash ~/Downloads/setup_and_run_ocr.sh\n3. Windows: muat turun setup_and_run_ocr.bat, klik dua kali dan benarkan pemasangan.\n4. Tunggu sehingga pemasang menyatakan OCR sedia; mula automatik turut disediakan.\n5. Masukkan http://127.0.0.1:5001/ocr dan pilih Uji sambungan.\n6. Buka OCR Imej dan pilih imej yang jelas.\n\nUntuk menggunakan 127.0.0.1, pelayar dan pelayan mesti berjalan pada komputer yang sama. Jika gagal, semak pemasangan, port 5001 dan akhiran /ocr.';

  @override
  String get webOcrOpenProjectButton => 'Buka projek OCR';

  @override
  String get webOcrTestServerButton => 'Uji sambungan';

  @override
  String get webOcrTestServerMissingUrl =>
      'Masukkan URL pelayan OCR setempat dahulu.';

  @override
  String get webOcrTestServerSuccess =>
      'Pelayan OCR setempat sedang berjalan dan sedia.';

  @override
  String get webOcrTestServerFailure =>
      'Pelayan OCR setempat tidak dapat dicapai. Semak panduan, tembok api dan URL.';

  @override
  String get workspaceModeSectionTitle => 'Mod ruang kerja';

  @override
  String get workspaceModeSectionSubtitle =>
      'Pilih cara sumber, analisis langsung dan bukti akhir berkongsi satu ruang kerja.';

  @override
  String get workspaceModeOriginal => 'Susun atur asal';

  @override
  String get workspaceModeCommandGrid => 'Grid arahan';

  @override
  String get workspaceModeTimeline => 'Garis masa misi';

  @override
  String get workspaceModeEvidence => 'Kanvas bukti';

  @override
  String get workspaceModeTooltip => 'Tukar mod ruang kerja';

  @override
  String get workspaceMoreMenuTooltip => 'Pilihan lain';

  @override
  String get workspaceLanguageMenuTitle => 'Bahasa';

  @override
  String get workspaceStageImport => 'Import';

  @override
  String get workspaceStageParse => 'Hurai';

  @override
  String get workspaceStageAnalyze => 'Analisis empat enjin';

  @override
  String get workspaceStageVerify => 'Pengesahan';

  @override
  String get workspaceStageReport => 'Laporan';

  @override
  String get workspaceLiveFindings => 'Penemuan langsung';

  @override
  String get workspaceTelemetry => 'Telemetri analisis';

  @override
  String get workspaceDocument => 'Ruang dokumen';

  @override
  String get workspaceOverallProgress => 'Kemajuan keseluruhan';

  @override
  String workspaceProgressStatusSummary(
    Object current,
    Object stage,
    Object total,
  ) {
    return 'Langkah $current/$total · $stage';
  }

  @override
  String get workspaceWaiting => 'Menunggu dokumen';

  @override
  String get workspaceAnalyzing => 'Analisis sedang berjalan';

  @override
  String get workspaceAnalysisComplete => 'Analisis selesai';

  @override
  String workspaceAnalysisActivity(
    Object done,
    Object engines,
    Object seconds,
    Object total,
  ) {
    return '$done/$total modul selesai · ${seconds}s berlalu · Sedang berjalan: $engines';
  }

  @override
  String workspaceAnalysisSlow(Object seconds) {
    return 'Analisis masih berjalan dan antara muka kekal responsif. Tiada modul selesai dalam ${seconds}s terakhir; dokumen besar atau model setempat mungkin mengambil masa lebih lama.';
  }

  @override
  String get workspaceAnalysisFailed =>
      'Analisis terhenti tanpa dijangka. Cuba lagi atau semak tetapan model.';

  @override
  String get workspaceNewAnalysis => 'Analisis baharu';

  @override
  String get workspaceStopAnalysis => 'Hentikan analisis';

  @override
  String get workspaceStopAnalysisTitle => 'Hentikan analisis semasa?';

  @override
  String get workspaceStopAnalysisBody =>
      'Analisis masih berjalan. Teks dokumen akan dikekalkan, tetapi hasil yang belum selesai tidak akan disimpan.';

  @override
  String get workspaceAnalysisStopped =>
      'Analisis dihentikan. Teks dokumen kekal dalam ruang kerja.';

  @override
  String get workspaceSelectedEvidence => 'Bukti dipilih';

  @override
  String get workspaceNoEvidence =>
      'Bukti ayat muncul apabila setiap enjin selesai.';

  @override
  String workspacePreliminaryVerdict(int percent) {
    return 'Kebarangkalian AI awal: $percent%';
  }

  @override
  String get workspaceSentenceSignalTooltip =>
      'Peratusan ialah skor model sendiri untuk ayat ini, bukan keputusan dokumen. Lebih tinggi bermakna susunan katanya lebih mirip hasil AI. Skor rendah hanya bermakna model tidak melihat ciri AI dalam ayat ini; ia bukan bukti tulisan manusia. Nombor bertanda “tidak dikira” datang daripada enjin yang tidak mencapai ambang buktinya. Laporan akhir menggabungkan enjin mengikut pemberatnya.';

  @override
  String get workspaceSentenceSignalHeader => 'Isyarat AI setiap ayat';

  @override
  String get workspaceSentenceColumnHeader => 'Ayat';

  @override
  String get workspaceAiEvidenceIndexShort => 'indeks';

  @override
  String reportEngineRelationshipNoEvidence(String engine, int weight) {
    return '$engine tidak menemui bukti kali ini, jadi ia tidak menyertai undian (pemberat peranan $weight%). Ini bermakna tiada kesan AI pada paksinya sendiri — bukan bermakna ia menganggap teks ini ditulis manusia.';
  }

  @override
  String reportEngineRelationshipDirectionalOnly(String engine, int weight) {
    return '$engine hanya menemui isyarat arah yang lemah. Ia didiskaunkan untuk saringan dan tidak dikira sebagai bukti yang melepasi ambang (had berat peranan $weight%).';
  }

  @override
  String telemetrySummarySingleSource(String engine) {
    return 'Hanya $engine menemui sesuatu; enjin lain tidak menemui apa-apa kali ini. Kesimpulan bersandar pada satu garis bukti sahaja, jadi laraskan keyakinan sewajarnya.';
  }

  @override
  String telemetrySummarySilentEngines(int count) {
    return '$count enjin lain berjalan tetapi tidak menemui bukti, dan dikecualikan daripada undian supaya \'tiada apa untuk dilaporkan\' tidak tersalah kira sebagai \'nampak ditulis manusia\'.';
  }

  @override
  String get engineReasonPplUncalibratedLanguage =>
      'Perplexity tidak dikira untuk dokumen ini: model perplexity (DistilGPT2) hanya dilatih dalam bahasa Inggeris, dan bagi teks Cina, Jepun atau Korea ia mengukur kebolehramalan bait, bukan kebolehramalan bahasa. Diukur pada data berlabel, keupayaannya memisahkan tulisan manusia daripada AI ialah 0%, jadi mengiranya hanya akan menghasilkan positif palsu.';

  @override
  String settingsCalibrationByLanguage(String breakdown) {
    return 'Asas mengikut bahasa: $breakdown';
  }

  @override
  String settingsCalibrationLegacySamples(int count) {
    return 'Terdapat $count sampel terdahulu tanpa penanda bahasa yang tidak boleh masuk ke asas mana-mana bahasa — teks asal tidak disimpan, jadi bahasanya tidak dapat dipulihkan kemudian. Ia akan digantikan apabila analisis baharu bertambah.';
  }

  @override
  String engineRoutedToBetterVariant(String variant, String language) {
    return 'Dokumen ini dialihkan ke \"$variant\": varian yang anda pilih belum disahkan untuk $language, manakala yang ini sudah.';
  }

  @override
  String engineLanguageNotValidated(String variant, String language) {
    return '\"$variant\" ialah model berbilang bahasa tetapi belum disahkan pada $language, jadi anggap skornya bukti yang lebih lemah daripada bahasa yang telah disahkan.';
  }

  @override
  String engineLanguageUnsupported(String variant, String language) {
    return '\"$variant\" tidak merangkumi $language. Skornya hanya sebagai rujukan dan tidak boleh dibaca sebagai bukti ke arah mana pun.';
  }

  @override
  String get engineReasonPplLanguageUndetermined =>
      'Perplexity tidak dikira: bahasa dokumen ini tidak dapat ditentukan, jadi tiada ambang terkalibrasi untuk dibandingkan. Meneka bahasa bermakna menggunakan skala yang salah — justeru kesilapan yang ingin dicegah oleh pemeriksaan ini.';

  @override
  String engineReasonPplNoCalibrationForModel(String model, String language) {
    return 'Perplexity tidak dikira: model yang digunakan (\"$model\") belum mempunyai ambang terukur untuk $language. Tanpa skala terkalibrasi, nilai mentahnya tidak bermakna, jadi ia diabaikan dan bukan diteka.';
  }

  @override
  String engineReasonPplSkippedConstrainedWeb(int sizeMb) {
    return 'iOS browser memory limit: skipped the large perplexity model (~$sizeMb MB) and used local statistical features to avoid a reload during analysis.';
  }

  @override
  String get inputNoEditingRecordHint =>
      'Format ini tidak membawa rekod suntingan. PDF, imej dan teks yang ditampal tidak menyimpan sejarah cara ia ditulis, jadi analisis bergantung sepenuhnya pada statistik teks. Jika anda boleh mendapatkan fail .docx, .odt atau .doc asal, sejarah suntingannya ialah bukti yang jauh lebih kukuh — dan tidak seperti statistik teks, ia tidak melemah apabila model bahasa bertambah baik.';

  @override
  String get reportLowScoreNotProofOfHuman =>
      'Skor rendah bukan pengesahan bahawa manusia menulisnya. Tanpa bukti asal usul, keputusan ini bersandar pada statistik teks sahaja, yang boleh menandakan penulisan berformula dengan yakin tetapi bukan keluaran model semasa yang ditulis dengan baik.';

  @override
  String get reportProvenanceContradictsLowScore =>
      'Rekod suntingan fail ini bercanggah dengan skor rendah tersebut. Bukti asal usul tidak melemah apabila model bahasa bertambah baik, manakala statistik teks tidak dapat mengenal pasti keluaran model semasa yang ditulis dengan baik. Baca dahulu bukti asal usul di bawah sebelum membuat kesimpulan daripada skor di atas.';

  @override
  String provenanceSignalConcentratedBatch(
    int paragraphs,
    int total,
    int percent,
  ) {
    return '$paragraphs daripada $total perenggan berada dalam satu kelompok suntingan dan mengandungi $percent% daripada jumlah perkataan — sepadan dengan blok yang ditulis atau ditampal sekali gus, walaupun fail ini mempunyai kelompok suntingan lain.';
  }

  @override
  String provenanceSignalAiGenerator(String name) {
    return 'Fail menyatakan ia dihasilkan oleh alat penulisan AI: “$name”. Ini asal usul yang dinyatakan oleh fail sendiri, bukan tekaan daripada gaya penulisan.';
  }

  @override
  String provenanceSignalProgrammatic(int words) {
    return '$words perkataan tanpa kelompok suntingan (RSID) dan tanpa masa suntingan: fail dijana sekali gus oleh program atau eksport, bukan ditaip dalam pemproses kata. Penukar juga berbuat begitu, jadi ia hanya bukti sokongan.';
  }

  @override
  String findingEvasionDetected(int count) {
    return 'Ditemui $count kesan pengelakan pada peringkat aksara (aksara lebar sifar, huruf serupa, atau kawalan arah). Alat penulisan biasa tidak menghasilkan ini — seseorang telah memproses teks untuk mengelak pengesanan.';
  }

  @override
  String findingCitationsNotFound(int notFound, int total) {
    return 'Daripada $total karya yang dipetik, $notFound tidak dijumpai dalam mana-mana pangkalan data rujukan yang disemak. Petikan rekaan ialah perilaku model bahasa, dan tidak seperti gaya penulisan, sama ada sesuatu makalah wujud adalah fakta yang boleh disahkan.';
  }

  @override
  String findingCitationsAllVerified(int total) {
    return 'Kesemua $total karya yang dipetik dijumpai dalam pangkalan data awam.';
  }

  @override
  String findingEditingRecordNormal(int minutes, int revisions) {
    return 'Fail merekodkan $minutes minit suntingan merentasi $revisions kali simpanan, sepadan dengan teks yang ditulis dalam dokumen ini.';
  }

  @override
  String findingPublicationPredatesGenerativeAi(String doi, int year) {
    return 'DOI sumber $doi sepadan dengan dokumen ini dan didaftarkan pada $year, sebelum sistem penulisan AI generatif moden.';
  }

  @override
  String findingPublicationIdentityMismatch(String doi) {
    return 'DOI sumber $doi boleh dirungkai, tetapi tajuk berdaftarnya tidak sepadan dengan dokumen ini. Sahkan identiti dokumen sebelum bergantung padanya.';
  }

  @override
  String get integratedStabilityUnavailable =>
      'Kestabilan segmen tidak tersedia · tiada bukti peringkat ayat yang mengundi';

  @override
  String get integratedNeutralBaseline =>
      'Tiada bukti khusus kepengarangan yang cukup kuat untuk dinaikkan taraf ditemui. Keputusan yang dipaparkan ialah saringan arah terbaik yang ada, bukan dakwaan bahawa bukti AI dan manusia adalah seimbang.';

  @override
  String get reportVerifiableFindingsTitle => 'Yang boleh disahkan';

  @override
  String get reportVerifiableFindingsSubtitle =>
      'Setiap butiran di bawah boleh disemak secara bebas. Tidak seperti kebarangkalian, ia tidak melemah apabila model bahasa bertambah baik.';

  @override
  String get aiSignalInventoryTitle => 'Inventori isyarat AI';

  @override
  String get aiSignalInventorySubtitle =>
      'Setiap isyarat berkaitan AI yang ditangkap dalam analisis ini, disenaraikan satu demi satu bersama kategori, kekuatan, peranan dalam keputusan dan lokasinya, supaya setiap butiran boleh disemak dengan fail atau teks asal.';

  @override
  String get aiSignalInventoryEmpty =>
      'Analisis ini tidak menangkap sebarang isyarat AI. Ini tidak semestinya bermakna dokumen ditulis oleh manusia.';

  @override
  String aiSignalInventoryCount(int count) {
    return '$count isyarat';
  }

  @override
  String get aiSignalColumnCategory => 'Kategori';

  @override
  String get aiSignalColumnSignal => 'Isyarat';

  @override
  String get aiSignalColumnStrength => 'Kekuatan';

  @override
  String get aiSignalColumnRole => 'Peranan dalam keputusan';

  @override
  String get aiSignalColumnLocation => 'Lokasi';

  @override
  String get aiSignalLocationBody => 'Teks kandungan';

  @override
  String get aiSignalLocationSentences => 'Analisis setiap ayat';

  @override
  String get aiSignalLocationReferences => 'Rujukan';

  @override
  String aiSignalEngineStatement(String engine, int percent, String reasons) {
    return '$engine memberi skor AI $percent%. Sebab: $reasons';
  }

  @override
  String aiSignalSentencesFlagged(int count, int threshold, String sentences) {
    return '$count ayat mencapai ambang AI $threshold% dalam model neural: ayat $sentences';
  }

  @override
  String aiSignalPatternStatement(String pattern, int count, String sentences) {
    return '$pattern: dalam $count ayat (ayat $sentences)';
  }

  @override
  String get aiSignalCategoryFileNative => 'Kesan AI asli dalam fail';

  @override
  String get aiSignalCategoryConcealment => 'Kesan pencucian / pemalsuan';

  @override
  String get aiSignalCategoryEvasion => 'Aksara pengelakan';

  @override
  String get aiSignalCategoryTextEngine => 'Enjin teks';

  @override
  String get aiSignalCategorySentence => 'Corak setiap ayat';

  @override
  String get aiSignalCategoryProcess => 'Anomali proses penulisan';

  @override
  String get aiSignalCategorySource => 'Integriti sumber';

  @override
  String get aiSignalCategoryInformational => 'Maklumat';

  @override
  String get aiSignalStrengthStrong => 'Kuat';

  @override
  String get aiSignalStrengthNotable => 'Ketara';

  @override
  String get aiSignalStrengthInfo => 'Info';

  @override
  String get aiSignalRoleIdentity =>
      'Bukti kepengarangan: boleh membentuk arah AI dengan sendirinya';

  @override
  String get aiSignalRoleStrengthens => 'Mengukuhkan arah AI yang sedia ada';

  @override
  String get aiSignalRoleConcealment =>
      'Mengukuhkan arah AI; rekod suntingan tidak lagi dikira sebagai bukti tulisan manusia';

  @override
  String get aiSignalRoleVetoesHuman =>
      'Rekod suntingan tidak lagi dikira sebagai bukti tulisan manusia; tidak mendorong ke arah AI';

  @override
  String get aiSignalRoleTextInference =>
      'Inferens statistik teks, dikira melalui gabungan bukti';

  @override
  String get aiSignalRoleEvasion =>
      'Pengelakan sengaja; hanya sokongan lemah apabila enjin teks sudah menunjukkan isyarat AI';

  @override
  String get aiSignalRoleSourceQuality =>
      'Kualiti sumber; tidak dikira dalam keputusan kepengarangan';

  @override
  String get aiSignalRoleInformational => 'Untuk rujukan sahaja; tidak dikira';

  @override
  String findingBulkPaste(int characters) {
    return 'Semasa teks ditaip, satu tampalan sebanyak $characters aksara telah direkodkan. Model bahasa tidak boleh memalsukan cara teks muncul dalam penyunting — blok ini tidak ditaip di sini.';
  }

  @override
  String findingWrittenInApp(int minutes, int deleted) {
    return 'Teks ditaip dalam apl ini selama $minutes minit, dengan $deleted aksara disunting sepanjang proses. Penulisan yang berlaku di sini meninggalkan rekod yang tidak dapat ditiru oleh mana-mana model bahasa.';
  }

  @override
  String get evidenceMatrixTitle => 'Penilaian pelbagai bukti';

  @override
  String get evidenceMatrixSubtitle =>
      'Enam paksi dipaparkan secara berasingan. Hanya bukti khusus kepengarangan mempengaruhi keputusan; liputan menunjukkan apa yang sempat diperiksa.';

  @override
  String evidenceMatrixCoverage(int available, int total) {
    return 'Liputan bukti: $available daripada $total paksi';
  }

  @override
  String get evidenceAxisText => 'Kesan penjanaan teks';

  @override
  String get evidenceAxisTextNote =>
      'Corak kebarangkalian daripada empat pengesan setempat';

  @override
  String get evidenceAxisProcess => 'Proses penulisan';

  @override
  String get evidenceAxisProcessNote =>
      'Peristiwa menaip, menyunting dan menampal yang direkodkan tanpa menyimpan kandungannya';

  @override
  String get evidenceAxisOrigin => 'Asal usul dokumen';

  @override
  String get evidenceAxisOriginNote =>
      'Masa penyuntingan, bilangan simpanan dan metadata DOCX/ODT/RSID';

  @override
  String get evidenceAxisSources => 'Integriti dakwaan dan sumber';

  @override
  String get evidenceAxisSourcesNote =>
      'Dakwaan yang boleh disemak, sauh petikan dan pengesahan bibliografi';

  @override
  String get evidenceStateUnavailable => 'Tidak tersedia';

  @override
  String get evidenceStateInconclusive => 'Tidak muktamad';

  @override
  String get evidenceStateReassuring => 'Konsisten';

  @override
  String get evidenceStateConcern => 'Perlu disemak';

  @override
  String get evidenceStrengthNone => 'Tiada bukti';

  @override
  String get evidenceStrengthLimited => 'Terhad';

  @override
  String get evidenceStrengthModerate => 'Sederhana';

  @override
  String get evidenceStrengthStrong => 'Kuat';

  @override
  String get evidenceMatrixTextOnlyWarning =>
      'Hanya paksi corak teks yang tersedia. AI generasi kini boleh meniru prosa manusia, jadi laporan ini tidak dapat menetapkan kepengarangan hanya berdasarkan skor.';

  @override
  String get evidenceMatrixStrongConcern =>
      'Sekurang-kurangnya satu paksi bebas mengandungi isyarat semakan yang kuat. Periksa bukti itu sebelum bergantung pada skor teks.';

  @override
  String findingUnsupportedClaims(int unsupported, int total) {
    return '$unsupported daripada $total dakwaan yang boleh disemak mengandungi nombor, perbandingan atau rujukan penyelidikan tanpa sauh sumber dalam ayat yang sama. Ini tidak membuktikan ia palsu, tetapi menandakan dakwaan yang perlu disahkan dahulu.';
  }

  @override
  String get integratedAssessmentTitle => 'Penilaian kepengarangan bersepadu';

  @override
  String get integratedInsufficientEvidence =>
      'Tiada isyarat kepengarangan yang boleh diukur';

  @override
  String get integratedLikelyAi => 'Lebih berkemungkinan dijana AI';

  @override
  String get integratedLikelyMixed =>
      'Lebih berkemungkinan campuran manusia dan AI';

  @override
  String get integratedLikelyHuman => 'Lebih berkemungkinan bukan dijana AI';

  @override
  String get integratedBalanced =>
      'Tiada isyarat dominan AI yang jelas dikesan';

  @override
  String get integratedPreliminaryAi =>
      'Kini condong kepada AI, hampir dengan sempadan';

  @override
  String get integratedPreliminaryHuman =>
      'Kini condong kepada manusia, hampir dengan sempadan';

  @override
  String integratedLikelihoodLabel(int percent) {
    return 'Indeks bukti AI: $percent/100';
  }

  @override
  String get integratedLikelihoodUnavailable =>
      'Indeks bukti AI: tidak dapat dianggarkan';

  @override
  String integratedTextScoreLabel(int percent) {
    return 'Skor model teks: $percent%';
  }

  @override
  String integratedConfidenceLabel(String confidence) {
    return 'Keyakinan: $confidence';
  }

  @override
  String get integratedConfidenceLow => 'Rendah';

  @override
  String get integratedConfidenceModerate => 'Sederhana';

  @override
  String get integratedConfidenceHigh => 'Tinggi';

  @override
  String integratedEvidenceSufficiency(int percent, String tier) {
    return 'Kecukupan bukti: $percent/100 · $tier';
  }

  @override
  String get integratedIncompleteModelWarning =>
      'Core text engines did not fully participate. This is a low-coverage screening result and should not be compared directly with a complete model analysis. Complete the recommended analysis models in Model Management; if they are already installed, check tokenizer support, missing files, or Web/ONNX Runtime compatibility.';

  @override
  String get integratedEvidenceTierScreening => 'saringan awal';

  @override
  String get integratedEvidenceTierReference => 'setaraf rujukan';

  @override
  String get integratedEvidenceTierStrong => 'disokong dengan baik';

  @override
  String integratedBoundaryAi(int index, int gap) {
    return 'Indeks $index hanyalah arah lemah di pihak AI dan masih $gap mata di bawah garis peningkatan 60 mata. Ia belum membuktikan kepengarangan AI.';
  }

  @override
  String integratedBoundaryHuman(int index, int gap) {
    return 'Indeks $index condong kepada manusia dan masih $gap mata di bawah garis peningkatan AI 60 mata, tetapi bukti yang terhad tidak dapat menolak kemungkinan bantuan AI.';
  }

  @override
  String integratedEvidenceCoverage(int families, int coverage) {
    return 'Keluarga isyarat arah: $families/4 · liputan kebolehgunaan $coverage%';
  }

  @override
  String get integratedEvidenceGatePassed => 'Pintu bukti AI: lulus';

  @override
  String get integratedEvidenceGateNotPassed =>
      'Pintu bukti AI: tidak lulus · saringan arah sahaja';

  @override
  String integratedQualifiedWarning(String reason) {
    return '$reason Sistem tetap memberikan arah yang paling berkemungkinan, tetapi keyakinannya berkurangan; anggap ia sebagai keputusan saringan, bukan bukti.';
  }

  @override
  String get integratedIndexCaveat =>
      'Pintu bukti AI yang berasingan menunjukkan sama ada sokongan bebas cukup kuat untuk peningkatan taraf. Kualiti petikan, gelagat menampal dan metadata mencurigakan tidak boleh menghasilkan keputusan AI dengan sendirinya. Ini ialah skor bukti, bukan kebarangkalian statistik yang ditentukur.';

  @override
  String get reportTextEngineSignalExplanation =>
      'Bar ini menunjukkan isyarat diagnostik daripada empat enjin teks. Enjin yang berkaitan digabungkan mengikut keluarga, termasuk keluaran pengelas di pihak manusia yang didiskaunkan secara konservatif, sebelum kebolehgunaan bahasa/domain dan kebolehpercayaan penentukuran digunakan. Arah menjawab penjelasan mana yang lebih disokong; pintu bukti AI yang berasingan menjawab sama ada sokongan itu cukup untuk peningkatan taraf.';

  @override
  String reportSynthesisTextScoreContext(int percent) {
    return 'Skor mentah model teks empat enjin: $percent%. Ini satu input kepada penilaian bersepadu, bukan keputusan kedua.';
  }

  @override
  String reportSynthesisStrongestTextSignal(String label, int percent) {
    return 'Isyarat enjin teks terkuat: $label ($percent%). Ia boleh mempengaruhi skor model teks, tetapi tidak boleh mengatasi penilaian bersepadu dengan sendirinya.';
  }

  @override
  String composerTextScoreThresholdReached(
    int aiPercent,
    int thresholdPercent,
  ) {
    return 'Skor mentah model teks ialah $aiPercent%, mencapai penanda diagnostik $thresholdPercent%. Ini hanya pemerhatian isyarat teks; penilaian bersepadu di atas kekal sebagai arah kepengarangan laporan.';
  }

  @override
  String composerTextScoreThresholdNotReached(
    int aiPercent,
    int thresholdPercent,
  ) {
    return 'Skor mentah model teks ialah $aiPercent%, di bawah penanda diagnostik $thresholdPercent%. Kegagalan mencapai penanda itu bukan bukti kepengarangan manusia; penilaian bersepadu di atas kekal sebagai arah kepengarangan laporan.';
  }

  @override
  String telemetryIntegratedVerdict(
    String direction,
    int percent,
    String confidence,
  ) {
    return 'Selepas menimbang bukti yang ada, dokumen ini ialah \"$direction\" (indeks bukti AI $percent/100, keyakinan $confidence).';
  }

  @override
  String telemetryIntegratedUnavailable(String direction, String confidence) {
    return 'Modul yang tersedia tidak menghasilkan arah kepengarangan yang boleh diukur (\"$direction\", keyakinan $confidence); tiada indeks berangka dikeluarkan.';
  }

  @override
  String integratedStabilityLabel(int percent, int lower, int upper) {
    return 'Kestabilan segmen $percent% · selang $lower–$upper%';
  }

  @override
  String integratedInputQualityLabel(int percent) {
    return 'Kualiti pengekstrakan input: $percent%';
  }

  @override
  String integratedCalibrationLabel(String value, int count) {
    return 'Garis dasar setempat yang sepadan: p=$value · n=$count';
  }

  @override
  String analysisReadinessLabel(String level) {
    return 'Asas keyakinan sebelum analisis: $level';
  }

  @override
  String get analysisReadinessShortText => 'perlukan lebih banyak teks';

  @override
  String get analysisReadinessFewSentences => 'segmen terlalu sedikit';

  @override
  String get analysisReadinessCoreModel => 'pengelas teras tidak tersedia';

  @override
  String get analysisReadinessFewEngines =>
      'kurang daripada dua enjin diaktifkan';

  @override
  String get analysisReadinessExtraction => 'kualiti pengekstrakan terhad';

  @override
  String get analysisReadinessBaseline =>
      'tiada garis dasar setempat yang sepadan';

  @override
  String get ocrChipLocalVerified => 'OCR tempatan (disahkan)';

  @override
  String get ocrChipLocalUntested => 'OCR tempatan (belum diuji)';

  @override
  String get ocrChipGeminiVerified => 'Gemini (disahkan)';

  @override
  String get ocrChipGeminiUntested => 'Gemini (belum diuji)';

  @override
  String get ocrChipNone => 'Enjin OCR: belum dikonfigurasi';

  @override
  String ocrErrorLocalServerReported(String detail) {
    return 'Pelayan OCR setempat melaporkan ralat: $detail';
  }

  @override
  String get ocrErrorLocalServerFormat =>
      'Pelayan OCR setempat memulangkan format respons yang tidak serasi; dijangka tatasusunan blok teks, results[].text, atau text.';

  @override
  String get ocrErrorNoTextDetected =>
      'OCR selesai, tetapi tiada teks yang boleh digunakan ditemui dalam imej.';

  @override
  String ocrErrorLocalServerStatus(String status, String detail) {
    return 'Pelayan OCR setempat membalas HTTP $status: $detail';
  }

  @override
  String ocrErrorLocalUnreachable(String detail) {
    return 'Tidak dapat menghubungi pelayan OCR setempat, atau permintaan tamat masa: $detail';
  }

  @override
  String get ocrErrorNotConfigured =>
      'OCR belum disediakan. Tambah kunci API Gemini dalam tetapan, atau masukkan URL pelayan OCR setempat.';

  @override
  String get ocrErrorGeminiNoParsableText =>
      'Gemini membalas, tetapi respons tidak mengandungi teks yang boleh dibaca.';

  @override
  String get ocrErrorGeminiRateLimited =>
      'Gemini OCR mencapai had kadar atau kuota (429). Cuba lagi kemudian, atau tukar kepada pelayan OCR setempat.';

  @override
  String ocrErrorGeminiBadRequest(String detail) {
    return 'Gemini OCR menolak permintaan (400): $detail';
  }

  @override
  String get ocrErrorGeminiUnauthorized =>
      'Kunci API Gemini tidak sah atau tidak dibenarkan (401). Sila tampal semula kunci yang sah.';

  @override
  String ocrErrorGeminiHttpFailed(String status, String detail) {
    return 'Gemini OCR gagal (HTTP $status): $detail';
  }

  @override
  String ocrErrorGeminiException(String detail) {
    return 'Gemini OCR tidak dapat bersambung atau menghurai respons: $detail';
  }

  @override
  String get ocrErrorNoImageData =>
      'Tiada data imej diterima. Sila pilih imej semula; jika masih gagal, pelayar mungkin tidak menyediakan bait fail.';

  @override
  String ocrErrorGeminiKeyInvalid(String status) {
    return 'Kunci API Gemini tidak sah atau tidak dibenarkan (HTTP $status).';
  }

  @override
  String ocrErrorGeminiTestFailed(String status) {
    return 'Ujian sambungan API Gemini gagal (HTTP $status).';
  }

  @override
  String ocrErrorGeminiTestException(String detail) {
    return 'Ujian sambungan API Gemini gagal: $detail';
  }

  @override
  String get ocrErrorNativePluginNoPing =>
      'Pemalam OCR asli pada platform ini tidak membalas ping.';

  @override
  String get ocrErrorNativePluginMissing =>
      'Tiada pemalam OCR asli didaftarkan pada platform ini.';

  @override
  String ocrErrorNativeCheckFailed(String detail) {
    return 'Pemeriksaan pemalam OCR asli gagal: $detail';
  }

  @override
  String ocrErrorNativeFailed(String detail) {
    return 'OCR asli gagal: $detail';
  }

  @override
  String get settingsEngineLlmTitle => 'LLM penulisan laporan';

  @override
  String get modelNameGemma2Llm => 'Gemma 2 · 2B Instruct (Q4_K_M)';

  @override
  String get firstRunModelListTitle => 'Model untuk dimuat turun';

  @override
  String get firstRunModelOptionalReason =>
      'Pilihan — hanya mempengaruhi teks laporan, bukan keputusan analisis';

  @override
  String get firstRunModelStorageReason =>
      'Mungkin tidak muat dalam storan pelayar yang tersedia';

  @override
  String firstRunModelRamReason(String ramGb) {
    return 'Memerlukan RAM $ramGb GB — lebih daripada yang dilaporkan peranti ini';
  }

  @override
  String firstRunModelSelectionSummary(int count, String size) {
    return '$count dipilih · jumlah $size';
  }

  @override
  String get firstRunModelConfirm => 'Muat turun pilihan';

  @override
  String get firstRunModelCancel => 'Batal';

  @override
  String get firstRunModelManualTitle => 'Muat turun model kemudian';

  @override
  String get firstRunModelManualBody =>
      'Anda boleh memuat turunnya bila-bila masa: buka Tetapan (ikon gear pada bar atas) dan pilih «Pengurusan Model AI». Sementara itu OmniTrace terus berfungsi dengan enjin statistik dan gayanya.';

  @override
  String get commonGotIt => 'Faham';

  @override
  String get publicGuideMenuTitle => 'Alat dan panduan awam';

  @override
  String get publicGuideFreeDetector => 'Pengesan teks pendek percuma';

  @override
  String get publicGuideZhDetector => 'Pengesan Cina Tradisional';

  @override
  String get publicGuideLocalVsCloud =>
      'Pengesanan AI setempat berbanding muat naik awan';

  @override
  String get publicGuidePdfLimits => 'Had pengesanan AI untuk PDF';

  @override
  String get publicGuideDocxEvidence => 'Bukti sejarah suntingan DOCX';

  @override
  String get publicGuideLowBurstiness => 'Burstiness rendah dalam penulisan AI';

  @override
  String get publicGuideFakeCitations => 'Semakan petikan palsu dan rujukan';

  @override
  String get analysisPlanTitle => 'Pelan analisis';

  @override
  String get analysisPlanSubtitle =>
      'Memilih model paling sesuai bagi setiap enjin berdasarkan bahasa dan genre yang dikesan';

  @override
  String get analysisPlanAttention => 'Ada perkara yang perlu diberi perhatian';

  @override
  String analysisPlanLanguageLabel(String language) {
    return 'Bahasa: $language';
  }

  @override
  String get analysisPlanLanguageUnknown => 'Tidak dapat ditentukan';

  @override
  String get languageNameZh => 'Cina';

  @override
  String get languageNameEn => 'Inggeris';

  @override
  String get analysisPlanMixedScripts => 'Campuran Cina/Inggeris';

  @override
  String get analysisDomainAcademic => 'Akademik';

  @override
  String get analysisDomainNews => 'Berita';

  @override
  String get analysisDomainCreative => 'Kreatif';

  @override
  String get analysisDomainGeneral => 'Umum';

  @override
  String get analysisDomainCode => 'Kod';

  @override
  String analysisPlanDomainLabel(String domain) {
    return 'Genre: $domain';
  }

  @override
  String analysisPlanFormatLabel(String format) {
    return 'Format: $format';
  }

  @override
  String get analysisPlanFormatPasted => 'Teks yang ditampal atau ditaip';

  @override
  String analysisPlanWords(int count) {
    return '$count perkataan';
  }

  @override
  String analysisPlanExtraction(int percent) {
    return 'Kualiti pengekstrakan $percent%';
  }

  @override
  String get routingBasisPinned => 'Model yang anda kunci';

  @override
  String routingBasisMeasuredDomain(String domain, int recall) {
    return 'Dipilih berdasarkan ukuran pada teks “$domain” (recall purata $recall%, had atas positif palsu ≤ 1%)';
  }

  @override
  String routingBasisMeasuredGeneral(String domain, int recall) {
    return 'Ukuran untuk “$domain” belum mencukupi; dipilih berdasarkan korpus umum (recall purata $recall%)';
  }

  @override
  String get routingBasisLanguageOnly =>
      'Tiada ukuran setanding; dipilih hanya berdasarkan liputan bahasa';

  @override
  String get routingBasisLanguageUnknown =>
      'Bahasa tidak dapat ditentukan; menggunakan model lalai';

  @override
  String get routingBasisMixedScripts =>
      'Dokumen campuran Cina/Inggeris; menggunakan model pelbagai bahasa';

  @override
  String get routingFitPlausible =>
      'Belum disahkan untuk bahasa ini; bukti lebih lemah';

  @override
  String get routingFitUnsupported =>
      'Tiada model terpasang yang menyokong bahasa ini; enjin ini tidak akan menyumbang';

  @override
  String get routingNoModel =>
      'Tiada model dipasang; enjin ini tidak akan menyertai';

  @override
  String routingDomainProbe(String domain, int count, int recall) {
    return 'Hanya $count dokumen ujian untuk “$domain” (recall $recall%); tidak cukup untuk membandingkan model';
  }

  @override
  String routingSuggestion(String name, String size) {
    return 'Muat turun “$name” ($size): lebih sesuai dengan bahasa dan genre dokumen ini';
  }

  @override
  String get routingSeeModelManager =>
      'Model yang lebih sesuai tersedia di Pengurusan model';

  @override
  String get modelListAutoSelectTitle =>
      'Pilih model secara automatik (disyorkan)';

  @override
  String get modelListAutoSelectSubtitle =>
      'Setiap dokumen menggunakan model yang sesuai dengan bahasa, genre dan prestasi terukurnya; mod manual membolehkan anda mengunci satu';

  @override
  String get modelListAutoChip => 'Automatik';

  @override
  String get modelListPinnedChip => 'Dikunci';

  @override
  String get modelListPinButton => 'Kunci model ini';

  @override
  String get modelListDefaultChip => 'Lalai';

  @override
  String provenanceSignalProgrammaticLibrary(String tool) {
    return 'Medan penjana menunjukkan fail ditulis oleh pustaka “$tool”: biasanya aliran automatik atau eksport perkhidmatan AI, bukan suntingan dalam pemproses kata. Sistem laporan dan penukar juga begitu, jadi ia hanya bukti sokongan.';
  }

  @override
  String provenanceSignalGeneratorMismatch(String app) {
    return 'Fail mendakwa berasal daripada “$app”, tetapi tiada tetapan dan jadual fon yang sentiasa ditulis oleh perisian itu: metadata mungkin diubah, atau alat lain meminjam nama itu.';
  }

  @override
  String provenanceSignalWebPaste(int count) {
    return '$count perenggan atau blok mempunyai format tampal web (gaya “Normal (Web)”, blok HTML atau fon web): kandungan ditampal terus dari laman web atau antara muka sembang. Ini bukan tanda AI, tetapi teks tidak ditaip dalam dokumen ini.';
  }

  @override
  String provenanceSignalChatFont(String font) {
    return 'Teks mengisytiharkan fon “$font”, yang digunakan oleh antara muka web sembang AI; biasanya hasil salinan terus dari tetingkap sembang.';
  }

  @override
  String provenanceSignalChatCitation(int count) {
    return 'Teks mengandungi $count penanda petikan yang dihasilkan oleh perkhidmatan sembang AI (seperti “【4†source】”, “citeturn0search3” atau “[oaicite:2]”). Hanya sistem petikan perkhidmatan sembang yang menghasilkan penanda ini; kandungan disalin daripada perbualan AI.';
  }

  @override
  String provenanceSignalAiReferral(int count) {
    return '$count pautan membawa tag rujukan carian AI “utm_source=chatgpt.com”: sumber-sumber ini ditemui melalui carian ChatGPT. Ia menunjukkan cara sumber dikumpul, bukan siapa yang menulis teks.';
  }

  @override
  String provenanceSignalUnregisteredRsids(int count, int total) {
    return '$count daripada $total sesi suntingan (RSID) dalam kandungan tiada dalam daftar sesi yang disimpan Word dalam settings.xml: sesi suntingan kelihatan disuntik ke dalam kandungan kemudian.';
  }

  @override
  String provenanceSignalTimeExceedsLifetime(int minutes, int lifetime) {
    return 'Fail mendakwa $minutes minit suntingan, tetapi hanya $lifetime minit berlalu antara penciptaan dan simpanan terakhir. Masa suntingan tidak mungkin melebihi hayat fail; medan ini telah ditulis semula.';
  }

  @override
  String provenanceSignalSessionsExceedRevisions(int sessions, int revisions) {
    return 'Kandungan mempunyai $sessions sesi suntingan, tetapi fail hanya disimpan $revisions kali. Word memulakan sesi baharu setiap kali menyimpan; salah satu daripada dua angka itu dipalsukan.';
  }

  @override
  String provenanceSignalForgedProducer(String producer) {
    return 'Producer PDF “$producer” mendakwa sebagai output sistem macOS/iOS, tetapi formatnya tidak sepadan dengan apa yang ditulis sistem (nombor binaan tiada, atau bukan milik versi tersebut): medan producer telah ditulis semula.';
  }

  @override
  String provenanceSignalHollowWordParts(String app) {
    return 'Fail mendakwa disimpan oleh “$app”, tetapi tetapan dan jadual fonnya hanyalah cangkerang kosong (tiada tetapan keserasian, tiada fon), tidak seperti yang ditulis Word: bahagian itu ditambah untuk melepasi pemeriksaan.';
  }

  @override
  String provenanceSignalStatsMismatch(int declared, int actual) {
    return 'Fail mengisytiharkan $declared perkataan, tetapi kandungan sebenarnya $actual. Word mengira semula setiap kali menyimpan; kandungan ditulis semula di luar Word (contohnya oleh alat penulisan semula automatik).';
  }

  @override
  String provenanceSignalRunFragmentation(int count, int runs) {
    return '$count daripada $runs larian teks (run) dipecah atau ditanda dengan cara yang tidak pernah disimpan Word (larian bersebelahan yang serupa, atau ID semakan yang diulang pada setiap larian): teks dicincang oleh program untuk meniru semakan aksara demi aksara.';
  }

  @override
  String provenanceSignalProducerRewritten(String history) {
    return 'Semakan terdahulu yang tersimpan dalam PDF ini menunjukkan producer lain: $history. Producer semasa hanya menulis fail penuh, jadi ia ditulis kemudian melalui kemas kini tokokan.';
  }

  @override
  String provenanceSignalInfoXmpConflict(String producer) {
    return 'Maklumat dokumen mendakwa output sistem atau Word, tetapi metadata XMP mencatat “$producer” sebagai producer: salah satu daripadanya telah ditulis semula.';
  }

  @override
  String get provenanceSignalPdfStructureMismatch =>
      'PDF mendakwa sebagai output sistem macOS/iOS tetapi menggunakan struktur objek termampat yang tidak pernah ditulis sistem: fail disimpan semula oleh alat lain selepas producer ditetapkan.';

  @override
  String provenanceSignalWebStyleResidue(int count) {
    return 'Helaian gaya mentakrifkan $count gaya tampal web (seperti “Normal (Web)”) yang tidak lagi digunakan kandungan: kandungan pernah ditampal daripada halaman web lalu diformat semula.';
  }

  @override
  String get provenanceConcealmentDetected =>
      'Kesan pencucian dikesan: medan-medan fail bercanggah antara satu sama lain dengan cara yang tidak pernah dihasilkan oleh simpanan biasa. Seseorang cuba memadam kesan AI atau memalsukan sejarah suntingan, jadi rekod suntingan fail ini tidak lagi dikira sebagai bukti tulisan manusia.';

  @override
  String provenanceSignalC2pa(String generator) {
    return 'Kandungan terbenam membawa Kelayakan Kandungan C2PA yang menamakan “$generator” sebagai penjana (tandatangan tidak disahkan secara setempat). Ia menerangkan asal imej atau media, bukan penulis teks.';
  }

  @override
  String get provenanceSignalC2paUnknown =>
      'Kandungan terbenam membawa Kelayakan Kandungan C2PA, tetapi penjana tidak dapat dibaca (tandatangan tidak disahkan secara setempat). Ia menerangkan asal imej atau media, bukan penulis teks.';

  @override
  String get evasionKindZeroWidth => 'aksara lebar sifar';

  @override
  String get evasionKindHomoglyph => 'huruf kembar Cyril/Greek';

  @override
  String get evasionKindUnusualSpace => 'ruang tidak standard';

  @override
  String get evasionKindBidiControl => 'kawalan dua hala';

  @override
  String get evasionKindTagCharacter => 'aksara Tag tersembunyi';

  @override
  String get evasionKindVariationSelector => 'pemilih variasi';

  @override
  String get evasionKindSoftHyphen => 'tanda sempang lembut dalam perkataan';

  @override
  String get evasionKindInvisibleFiller => 'aksara pengisi tidak kelihatan';

  @override
  String get evasionKindFullwidthLatin => 'huruf Latin lebar penuh';

  @override
  String get evasionKindMathAlphanumeric => 'simbol huruf matematik';

  @override
  String get evasionKindCjkRadical => 'kembar radikal Kangxi';

  @override
  String get evasionKindCombiningStack => 'tanda gabung bertindih';

  @override
  String evasionTechniqueCount(String technique, int count) {
    return '$technique: $count';
  }

  @override
  String findingEvasionTechniques(String techniques) {
    return 'Teknik yang ditemui: $techniques.';
  }

  @override
  String get listSeparator => ', ';

  @override
  String get textDiscriminabilityTitle =>
      'Enjin teks tidak dapat membezakan jenis dokumen ini dengan boleh dipercayai';

  @override
  String gapDomainKnownMiss(String domain, int missed, int total) {
    return 'Dalam dokumen ujian teks “$domain”, pengelas semasa terlepas $missed/$total dokumen AI';
  }

  @override
  String gapDomainUnmeasured(String domain) {
    return 'Tiada ukuran mencukupi untuk teks “$domain”; prestasi pengelas di sini tidak diketahui';
  }

  @override
  String get gapLanguageUnvalidated =>
      'Pengelas belum disahkan untuk bahasa ini';

  @override
  String get gapPerplexityOutdated =>
      'Ambang perplexity ditentukur dengan teks AI awal (2022) dan kurang mampu membezakan output model moden';

  @override
  String gapEnginesUnavailable(int count) {
    return '$count enjin teks tidak menyokong bahasa ini atau belum dipasang';
  }

  @override
  String get reportEngineResolutionLanguage =>
      'Model enjin ini tidak menyokong bahasa dokumen; memuat turun semula atau mengemas kini tidak akan menyelesaikannya.';

  @override
  String get gapRemedyLabel => 'Yang membantu: ';

  @override
  String get gapRemedyDomain =>
      'Untuk jenis dokumen ini, bergantung pada asal fail, semakan rujukan dan proses penulisan; skor teks hanya sebagai rujukan.';

  @override
  String get gapRemedyLanguageUnvalidated =>
      'Tukar dalam Pengurusan model kepada pengelas yang disahkan untuk bahasa ini jika ada; jika tiada, skor teks hanya sebagai rujukan.';

  @override
  String get gapRemedyPerplexity =>
      'Ini had kaedah itu sendiri: kekeliruan (perplexity) teks panjang AI moden bertindih dengan tulisan manusia, jadi menukar model atau tetapan tidak akan membaikinya. Bergantung pada asal fail, semakan rujukan dan proses penulisan.';

  @override
  String get gapRemedyEngineLanguage =>
      'Ini had liputan model: katalog model belum mempunyai model sejenis untuk bahasa ini, jadi memuat turun semula atau mengemas kini tidak akan menyelesaikannya.';

  @override
  String get gapRemedyEngineInstall =>
      'Muat turun semula model dalam Pengurusan model, kemudian analisis sekali lagi.';

  @override
  String gapEngineLanguageUnsupported(String engine, String language) {
    return '$engine: modelnya tidak menyokong $language';
  }

  @override
  String gapEngineNotInstalled(String engine) {
    return '$engine: tidak dipasang atau gagal dimuatkan';
  }

  @override
  String workspaceFindingsSummary(
    int measured,
    int total,
    int flagged,
    int threshold,
  ) {
    return '$measured/$total ayat diberi skor oleh model · $flagged pada atau melebihi ambang $threshold%';
  }

  @override
  String get workspaceFindingsSortScore => 'Mengikut skor';

  @override
  String get workspaceFindingsSortOrder => 'Susunan dokumen';

  @override
  String get workspaceFindingsMeasuredOnly => 'Yang berskor sahaja';

  @override
  String workspaceFindingsScreenedBanner(int measured, int total) {
    return 'Saringan pantas dokumen panjang: hanya $measured daripada $total ayat dihantar ke model. Selebihnya ditanda “tidak disampel”.';
  }

  @override
  String get workspaceFindingsFullAnalysis => 'Analisis setiap ayat';

  @override
  String get sentenceScoreBelowEvidenceHint =>
      'Skor model sendiri untuk ayat ini. Enjin tidak mencapai ambang buktinya dalam analisis ini, jadi nombor ini tidak dikira dalam keputusan. Skor rendah hanya bermakna model tidak melihat ciri AI di sini; ia bukan bukti tulisan manusia.';

  @override
  String get sentenceScoreBelowEvidenceLabel => 'tidak dikira';

  @override
  String get sentenceStatusScreenedOut => 'tidak disampel';

  @override
  String get sentenceStatusScreenedOutHint =>
      'Saringan pantas dokumen panjang tidak menyampel ayat ini. Gunakan “Analisis setiap ayat” untuk memberinya skor.';

  @override
  String get sentenceStatusNotSent => 'tidak dihantar';

  @override
  String get sentenceStatusNotSentHint =>
      'Rujukan, tajuk dan baris seumpamanya tidak dihantar ke model.';

  @override
  String get sentenceStatusNoModel => 'tiada model';

  @override
  String get sentenceStatusNoModelHint =>
      'Tiada model neural untuk bahasa ini menghasilkan skor setiap ayat dalam analisis ini.';

  @override
  String get sentenceStatusNotAnalyzable => 'dilangkau';

  @override
  String get sentenceStatusNotAnalyzableHint =>
      'Terlalu pendek atau bukan ayat lengkap, jadi tidak dianalisis.';

  @override
  String get textDiscriminabilityClosing =>
      'Jadi “dijalankan, tiada isyarat kuat” bermaksud alat tidak dapat membezakan, bukan teks kelihatan ditulis manusia. Utamakan bukti asal dokumen dan proses penulisan.';

  @override
  String get textDiscriminabilityProvenance =>
      'Kesimpulan ini terutamanya berdasarkan bukti asal dokumen, bukan enjin teks.';

  @override
  String engineReasonFastScreening(int measured, int total) {
    return 'Saringan pantas dokumen panjang: $measured daripada $total unit analisis diproses oleh model. Perenggan yang sampelnya tidak menunjukkan isyarat mencurigakan dianggarkan daripada sampel itu dan tidak ditanda ayat demi ayat. Matikan saringan pantas dalam Tetapan untuk analisis penuh.';
  }

  @override
  String get settingsFastScreeningTitle => 'Saringan pantas dokumen panjang';

  @override
  String get settingsFastScreeningSubtitle =>
      'Bagi dokumen yang mempunyai banyak ayat, setiap perenggan disampel dahulu dan hanya perenggan yang mencurigakan serta perenggan bersebelahan dianalisis ayat demi ayat. Jauh lebih pantas; laporan menyatakan bilangan ayat yang dianalisis. Matikan untuk menganalisis setiap ayat.';

  @override
  String get settingsPrivacyPolicyWebLink => 'Dasar Privasi (laman web)';

  @override
  String get settingsSupportLink => 'Sokongan';

  @override
  String get proTitle => 'OmniTrace Pro';

  @override
  String get proSubtitle =>
      'Beli sekali dan guna semua ciri selamanya. Tiada langganan, tiada akaun.';

  @override
  String proStatusTrial(int days) {
    return 'Percubaan percuma: $days hari lagi';
  }

  @override
  String get proStatusExpired => 'Percubaan percuma anda telah tamat';

  @override
  String get proStatusPurchased =>
      'Pro dibuka. Terima kasih atas sokongan anda!';

  @override
  String proLockedExplain(int days) {
    return 'Percubaan percuma $days hari merangkumi semua ciri. Selepas tamat, anda memerlukan Pro untuk terus menggunakan aplikasi. Sejarah anda kekal selamat pada peranti ini dan boleh digunakan semula sebaik sahaja anda membeli atau memulihkan Pro.';
  }

  @override
  String get proFeatureAnalysis =>
      'Analisis teks, imej dan dokumen tanpa had pada peranti';

  @override
  String get proFeatureReports =>
      'Laporan boleh dijelaskan peringkat ayat dan eksport PDF';

  @override
  String get proFeaturePrivacy =>
      'Semuanya kekal pada peranti anda — dokumen tidak pernah dimuat naik';

  @override
  String proBuyButton(String price) {
    return 'Beli Pro · $price';
  }

  @override
  String get proBuyButtonNoPrice => 'Beli Pro';

  @override
  String get proRestoreButton => 'Pulihkan Pembelian';

  @override
  String get proStoreUnavailable =>
      'App Store tidak dapat dicapai sekarang. Semak sambungan anda dan cuba lagi.';

  @override
  String get proPurchaseSuccess =>
      'Pro dibuka. Terima kasih atas sokongan anda!';

  @override
  String get proPurchasePending =>
      'Pembelian anda menunggu kelulusan. Pro akan dibuka secara automatik setelah diluluskan.';

  @override
  String get proPurchaseFailed =>
      'Pembelian tidak dapat diselesaikan. Sila cuba lagi.';

  @override
  String get proRestoreSuccess => 'Pembelian dipulihkan. Pro dibuka.';

  @override
  String get proRestoreNone =>
      'Tiada pembelian Pro terdahulu ditemui untuk Apple ID ini.';

  @override
  String get proRestoreFailed =>
      'Tidak dapat memulihkan pembelian. Semak sambungan dan Apple ID anda, kemudian cuba lagi.';

  @override
  String get proOneTimeNote =>
      'Bayaran sekali yang dicaj ke Apple ID anda. Bukan langganan.';

  @override
  String modelAutoDownloadingBanner(int done, int total, String name) {
    return 'Memuat turun model analisis secara automatik ($done/$total): $name';
  }

  @override
  String get modelCellularPromptTitle =>
      'Muat turun model melalui data mudah alih?';

  @override
  String modelCellularPromptBody(String size) {
    return 'Aplikasi perlu memuat turun kira-kira $size model analisis; selepas itu boleh digunakan luar talian. Anda sedang menggunakan data mudah alih. Muat turun sekarang, atau tunggu Wi‑Fi dan muat turun secara automatik?';
  }

  @override
  String get modelCellularPromptNow => 'Muat turun sekarang';

  @override
  String get modelCellularPromptWait => 'Tunggu Wi‑Fi';

  @override
  String get modelOptionalPromptTitle => 'Muat turun model dipertingkat?';

  @override
  String modelOptionalPromptBody(String name, String size) {
    return '“$name” ($size) meningkatkan ketepatan untuk dokumen seperti ini. Ia dimuat turun di latar belakang dan tidak melambatkan analisis ini. Anda juga boleh memuat turunnya kemudian di halaman Model.';
  }

  @override
  String get modelOptionalPromptDownload => 'Muat turun';

  @override
  String get modelOptionalPromptSkip => 'Bukan sekarang';

  @override
  String get modelListOptionalChip => 'Pilihan';

  @override
  String get modelListAutoPending => 'Akan dimuat turun secara automatik';

  @override
  String get modelListAutoIntro =>
      'Model yang diperlukan dipasang, dikemas kini dan dipilih secara automatik oleh aplikasi berdasarkan peranti dan bahasa dokumen. Model bertanda “Pilihan” ialah peningkatan bersaiz besar yang boleh anda pilih untuk dimuat turun.';

  @override
  String engineSegmentRouted(String languages, int percent, String model) {
    return 'Petikan dalam $languages (kira-kira $percent% teks) dibaca oleh $model.';
  }

  @override
  String engineSegmentUncovered(String languages, int count) {
    return 'Petikan dalam $languages ($count blok) tiada model yang sesuai, jadi enjin ini tidak menilainya.';
  }
}
