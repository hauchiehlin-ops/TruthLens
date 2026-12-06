// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonClose => 'Close';

  @override
  String commonCopyrightNotice(Object year) {
    return '© $year B&B出版 · E-mail: dr.cobra.lin@gmail.com';
  }

  @override
  String get verdictHuman => 'Human-written';

  @override
  String get verdictLikelyHuman => 'Likely human';

  @override
  String get verdictMixed => 'Mixed content';

  @override
  String get verdictLikelyAi => 'Likely AI';

  @override
  String get verdictAi => 'AI-generated';

  @override
  String get inputSubtitle =>
      'Paste or type text to detect AI-generated content';

  @override
  String get inputHint => 'Type or paste the text to analyze…';

  @override
  String get inputHistoryTooltip => 'History';

  @override
  String get inputHelpTooltip => 'User Guide';

  @override
  String get inputPrivacyTooltip => 'Privacy Policy';

  @override
  String get inputSettingsTooltip => 'Settings';

  @override
  String get inputPasteButton => 'Paste';

  @override
  String get inputOcrButton => 'Image OCR';

  @override
  String get inputImportButton => 'Import File';

  @override
  String get inputStartButton => 'Start Detection';

  @override
  String get inputClearTooltip => 'Clear content';

  @override
  String get inputTooShortSnackbar =>
      'Please enter at least 40 characters for reliable analysis';

  @override
  String get inputOcrUnsupported =>
      'OCR text recognition is not supported on this platform';

  @override
  String get inputOcrRecognizing => 'Recognizing…';

  @override
  String get inputOcrNoText => 'No text was recognized in the image';

  @override
  String inputOcrRecognized(int count) {
    return 'Recognized $count characters';
  }

  @override
  String inputImportNoText(String fileName) {
    return '\"$fileName\" has no readable text content';
  }

  @override
  String inputImportSuccess(String fileName, int count) {
    return 'Imported \"$fileName\" ($count characters)';
  }

  @override
  String inputPdfOcrProgress(int page, int total) {
    return 'PDF text layer is unavailable; recognizing page $page of $total with OCR…';
  }

  @override
  String inputPdfOcrSuccess(String fileName, int count) {
    return 'Imported \"$fileName\" with PDF OCR ($count characters)';
  }

  @override
  String inputPdfNeedsOcr(String fileName) {
    return '\"$fileName\" has no reliable text layer. Configure Web OCR or use an installed app with native OCR, then import it again.';
  }

  @override
  String inputPdfTooManyPages(String fileName, int max) {
    return '\"$fileName\" needs OCR but exceeds the $max page safety limit. Split the PDF and import each part.';
  }

  @override
  String inputPdfUnreadable(String fileName) {
    return '\"$fileName\" could not be read reliably. It may be damaged, password-protected, or unsupported by the configured OCR service.';
  }

  @override
  String inputDocLegacyUnreadable(Object fileName) {
    return '\"$fileName\" is a legacy .doc file and its text could not be extracted reliably. In Word, save it as .docx or export it to PDF, then import again.';
  }

  @override
  String inputActiveModel(String modelId) {
    return 'Model: $modelId';
  }

  @override
  String get inputNoModel =>
      'No model installed (statistical/style analysis only)';

  @override
  String inputCharCount(int count) {
    return '$count characters';
  }

  @override
  String get analysisAppBarTitle => 'Analyzing';

  @override
  String get analysisEngineTransformer => 'Transformer classifier';

  @override
  String get analysisEngineStatistical => 'Statistical analysis';

  @override
  String get analysisEngineStylometry => 'Stylometry analysis';

  @override
  String get analysisEngineAdversarial => 'Adversarial defense';

  @override
  String analysisProgressSemantics(int done, int total) {
    return 'Analysis in progress, $done of $total engines completed';
  }

  @override
  String get analysisDoneSemantics => 'Done';

  @override
  String analysisPreliminaryResult(int percent) {
    return 'Preliminary result: AI probability $percent%';
  }

  @override
  String analysisPreliminaryResultRefining(int percent) {
    return 'Preliminary result: AI probability $percent% (refining…)';
  }

  @override
  String get engineNameAdversarialFull =>
      'Adversarial defense (paraphrase detection)';

  @override
  String get modelNecessityText =>
      'Without a downloaded neural detection model, OmniTrace still works, but only using statistical and stylistic analysis with limited accuracy and language coverage. After downloading a model, the multilingual Transformer classifier joins the ensemble vote, significantly improving accuracy and reliability. The model runs on-device; once downloaded, it never uploads any content.';

  @override
  String get modelPromptTitle => 'Download a detection model for full analysis';

  @override
  String get modelPromptDontRemind => 'Don\'t remind me again';

  @override
  String get modelPromptSkip => 'Skip for now';

  @override
  String get modelPromptDownload => 'Go to download';

  @override
  String get firstRunModelPromptTitle => 'Add a detection model?';

  @override
  String get firstRunModelPromptBody =>
      'OmniTrace already works: the statistical and stylistic engines are ready now. Adding an on-device neural model brings the multilingual classifier into the ensemble vote, which markedly improves accuracy and language coverage. The model runs entirely in your browser and never uploads your documents. You can also decide later from \"Settings → AI Model Management\".';

  @override
  String get firstRunModelPromptLater => 'Not now';

  @override
  String get firstRunModelPromptGo => 'Choose a model';

  @override
  String get modernChineseModelPromptTitle => 'Improve Chinese detection';

  @override
  String get modernChineseModelPromptBody =>
      'This Chinese document is currently missing the modern Chinese detector (about 98 MB). The older multilingual model was calibrated on early-generation text and can miss current DeepSeek, Gemini and GPT-style Chinese writing. Download the specialized on-device model for a better calibrated result, or continue with the weaker cross-language fallback.';

  @override
  String get onboardingWelcomeTitle => 'Welcome to OmniTrace';

  @override
  String get onboardingHeadline => 'On-device AI content detection';

  @override
  String get onboardingDetectedDevice => 'Detected device';

  @override
  String get onboardingChooseModel => 'Choose a model to download';

  @override
  String get onboardingRecommendHint =>
      '\"Recommended\" is marked based on your hardware; you may also pick another option.';

  @override
  String get onboardingBundleTitle => 'Recommended for this device';

  @override
  String onboardingBundleSummary(int count, String size) {
    return '$count models · $size MB total';
  }

  @override
  String onboardingBundleStorage(String available, String remaining) {
    return 'Browser storage: $available MB available, about $remaining MB left after downloading';
  }

  @override
  String get onboardingStorageNotPersisted =>
      'Downloaded models are not yet protected from automatic cleanup. If disk space runs low the browser may reclaim them and you would have to download again. Installing OmniTrace as an app makes the browser far more likely to keep them.';

  @override
  String get onboardingInstallAppButton => 'Install as an app';

  @override
  String get onboardingSkipButton =>
      'Decide later (use statistical/stylistic analysis without a model)';

  @override
  String get onboardingSkipHint =>
      'You can still download later from \"Settings → AI Model Management\"; you\'ll be reminded again when an analysis needs a model.';

  @override
  String get modelListCustomImportedLabel => 'Custom imported models:';

  @override
  String get modelListActiveChip => 'Active';

  @override
  String get modelListRecommendedChip => 'Recommended';

  @override
  String get modelListCustomChip => 'Custom';

  @override
  String modelListSizeLangRam(
    String size,
    String langs,
    int ram,
    String version,
  ) {
    return '$size · $langs · needs ${ram}GB RAM · v$version';
  }

  @override
  String modelListSizeTokenizerLabel(String size, String tokenizer, int index) {
    return 'Size: $size · Tokenizer: $tokenizer · AI Label Index: $index';
  }

  @override
  String modelListDownloadingProgress(
    int percent,
    String downloaded,
    String total,
  ) {
    return 'Downloading… $percent% ($downloaded / $total)';
  }

  @override
  String modelListDownloadButton(String size) {
    return 'Download ($size)';
  }

  @override
  String get modelListComingSoonChip => 'Coming soon';

  @override
  String get modelListSetActiveButton => 'Set active';

  @override
  String get modelListUpdateButton => 'Update';

  @override
  String get modelListDeleteTooltip => 'Delete';

  @override
  String get modelListPageButton => 'Model page';

  @override
  String get modelListMayExceedMemory => 'May exceed device memory';

  @override
  String modelListFailedPrefix(String error) {
    return 'Failed: $error';
  }

  @override
  String get modelCatalogLoadFailed => 'Could not load model catalog';

  @override
  String get modelCatalogEmpty => 'No models available';

  @override
  String modelDownloadPathChip(String label) {
    return '$label download path';
  }

  @override
  String get modelDownloadPathModelFile => 'Model file';

  @override
  String get modelDownloadPathCopied => 'Download path copied';

  @override
  String settingsSaveFailed(String error) {
    return 'Failed to save settings: $error';
  }

  @override
  String get modelListDeleteConfirmTitle => 'Delete this model?';

  @override
  String modelListDeleteConfirmBody(String name, String size) {
    return 'This will delete \"$name\" ($size). You\'ll need to download it again to use it.';
  }

  @override
  String modelListDeleteCustomConfirmBody(String name, String size) {
    return 'This will delete the custom-imported \"$name\" ($size). You\'ll need to import it again to use it.';
  }

  @override
  String get modelImportAppBarTitle => 'Import Custom ONNX Model';

  @override
  String get modelImportStep1Title => '1. Select an ONNX model file';

  @override
  String modelImportSelectedFile(String name) {
    return 'Selected: $name';
  }

  @override
  String get modelImportNoFileSelected => 'No model file selected (.onnx)';

  @override
  String get modelImportBrowseButton => 'Browse';

  @override
  String get modelImportCheckingDuplicate =>
      'Checking whether this file was already imported…';

  @override
  String get modelImportDuplicateTitle =>
      'An identical model has already been imported';

  @override
  String modelImportDuplicateBody(String name, String role) {
    return 'This file has exactly the same content as \"$name\" (role: $role). If you just want to switch the active model, go to \"AI Model Management\" and set it active there — no need to re-import. You can still continue the steps below.';
  }

  @override
  String get modelImportStep2Title => '2. Configuration';

  @override
  String get modelImportNameLabel => 'Model display name';

  @override
  String get modelImportNameRequired => 'Name cannot be empty';

  @override
  String get modelImportRoleLabel => 'Target engine role';

  @override
  String get modelImportTokenizerTypeLabel => 'Tokenizer type';

  @override
  String get modelImportTokenizerBert => 'BERT (WordPiece)';

  @override
  String get modelImportTokenizerRoberta => 'RoBERTa (BPE)';

  @override
  String get modelImportTokenizerNone => 'None (no tokenizer / char-level)';

  @override
  String get modelImportNoTokenizerSelected =>
      'No tokenizer file selected (.json)';

  @override
  String modelImportTokenizerSelected(String name) {
    return 'Selected: $name';
  }

  @override
  String get modelImportAiLabelIndexLabel => 'AI label output index';

  @override
  String get modelImportIndex0 => 'Index 0 (e.g. RoBERTa)';

  @override
  String get modelImportIndex1 => 'Index 1 (e.g. DistilBERT)';

  @override
  String get modelImportStep3Title => '3. Test & verify';

  @override
  String get modelImportTestInputLabel => 'Test input text';

  @override
  String get modelImportRunTestButton => 'Run test inference';

  @override
  String get modelImportResultLabel => 'Inference result (AI probability):';

  @override
  String modelImportTestFailed(String error) {
    return 'Test failed: $error';
  }

  @override
  String get modelImportConfirmButton => 'Confirm import and activate model';

  @override
  String get modelImportSelectTokenizerFirst =>
      'Please select a tokenizer file first';

  @override
  String get modelImportSelectTokenizer => 'Please select a tokenizer file';

  @override
  String get modelImportSuccessSnackbar =>
      'Model imported successfully and set as active!';

  @override
  String get modelImportFailedSnackbar =>
      'Model import failed. Please check permissions or logs';

  @override
  String get settingsAppBarTitle => 'Settings';

  @override
  String get settingsEslTitle => 'ESL non-native writer bias correction';

  @override
  String get settingsEslSubtitle =>
      'Automatically lowers the statistical model\'s weight when non-native writing style is detected';

  @override
  String get settingsEngineSectionTitle => 'Sub-detection engines (Ensemble)';

  @override
  String get settingsEngineTransformerTitle =>
      'Multilingual AI classifier (Transformer)';

  @override
  String get settingsEngineTransformerSubtitle =>
      'Uses a Transformer neural network model for on-device AI probability prediction';

  @override
  String get settingsEngineStatisticalTitle => 'Statistical analysis engine';

  @override
  String get settingsEngineStatisticalSubtitle =>
      'Determines language regularity via sentence-length variance, burstiness, and perplexity';

  @override
  String get settingsEngineStylometryTitle => 'Stylometry analysis';

  @override
  String get settingsEngineStylometrySubtitle =>
      'Analyzes semantic fluency, repeated sentence patterns, and transition-word usage';

  @override
  String get settingsEngineAdversarialTitle =>
      'Adversarial paraphrase detection';

  @override
  String get settingsEngineAdversarialSubtitle =>
      'Detects whether text has been machine-paraphrased or AI-trace-scrubbed';

  @override
  String get settingsEngineWeightsTitle => 'AI model weights';

  @override
  String get settingsEngineWeightsSubtitle =>
      'Set how strongly each engine affects the combined result. The total must equal 100% before saving.';

  @override
  String get settingsEngineInfoTooltip => 'What this engine does';

  @override
  String get settingsEngineTransformerHelp =>
      'Evaluates context-preserving paragraph blocks with a multilingual Transformer model, then maps block scores back to sentences for detailed reporting. Its configured weight controls influence, while its AI signal controls the actual contribution.';

  @override
  String get settingsEngineStatisticalHelp =>
      'Measures perplexity, predictability, burstiness, and sentence-length variation. Regular text can raise this signal, so ESL correction may reduce its effective weight.';

  @override
  String get settingsEngineStylometryHelp =>
      'Checks explainable writing-style markers such as repeated openings, formulaic transitions, and excessive list structure. No matched markers now produce a 0% signal.';

  @override
  String get settingsEngineAdversarialHelp =>
      'Looks for AI text that may have been paraphrased or processed to hide AI traces. A low score means only weak residual evidence, not a positive detection.';

  @override
  String settingsEngineWeightsTotalValid(int total) {
    return 'Total: $total% — ready to save';
  }

  @override
  String settingsEngineWeightsTotalInvalid(int total) {
    return 'Total: $total% — adjust to exactly 100%';
  }

  @override
  String get settingsEngineWeightsSave => 'Save weights';

  @override
  String get settingsEngineWeightsSaved =>
      'AI model weights saved on this device';

  @override
  String get settingsEngineWeightsRestoreDefaults => 'Restore defaults';

  @override
  String get engineReasonDisabledByUser =>
      'The user disabled this engine in Settings';

  @override
  String engineReasonTransformerNoStrongSentence(
    String model,
    int total,
    int percent,
  ) {
    return '$model: none of $total sentences crossed the strong-AI threshold; the calibrated weak signal is $percent%';
  }

  @override
  String reportEngineSignalLabel(int percent) {
    return 'AI signal index $percent/100';
  }

  @override
  String reportEngineDirectionalIndex(int percent) {
    return 'Weak direction $percent/100';
  }

  @override
  String get reportEngineNoDirectionalSignal => 'No directional signal';

  @override
  String get reportEngineExecutedNoStrongSignal => 'Ran, no strong signal';

  @override
  String get reportEngineSignalExplanation =>
      'Each value is a diagnostic evidence index, not an accuracy probability. Configured weight controls influence. Engines that ran but did not cross a strong-evidence threshold are shown as weak direction or no strong signal, not as missing.';

  @override
  String engineReasonAdversarialNoStrongSentence(int total, int percent) {
    return 'None of $total sentences crossed the strong paraphrase threshold; the calibrated weak signal is $percent%';
  }

  @override
  String engineReasonAdversarialStrongSentences(
    int count,
    int total,
    int percent,
  ) {
    return '$count of $total sentences crossed the strong paraphrase threshold; the calibrated document signal is $percent%';
  }

  @override
  String get settingsLinkVerificationTitle =>
      'Hyperlink & bibliography verification';

  @override
  String get settingsLinkVerificationSubtitle =>
      'The report checks detected URLs and bibliography entries against Crossref, OpenAlex, DataCite, Semantic Scholar, Europe PMC/PubMed/AGRICOLA, ERIC, DOAJ, and recognizable publisher catalogs. Only the URL, DOI, or individual citation fields (author, title, year, and venue) are queried; the rest of the document is not sent. Core AI detection remains on-device, and this verification can be turned off here.';

  @override
  String get settingsThemeTitle => 'Appearance';

  @override
  String get settingsLanguageTitle => 'Language';

  @override
  String get settingsLanguageSubtitle => 'Choose the app display language';

  @override
  String get settingsModelManagementTitle => 'AI Model Management';

  @override
  String get settingsModelManagementSubtitle =>
      'Download detection models and the report-writing LLM to enable full inference';

  @override
  String get settingsModelManagementUpdateSubtitle =>
      'A model update was detected — check it out';

  @override
  String get settingsOpenButton => 'Open';

  @override
  String get settingsCustomImportTitle => 'Custom ONNX model import & test';

  @override
  String get settingsCustomImportSubtitle =>
      'Import a local custom ONNX model and tokenizer configuration, and run a test inference';

  @override
  String get modelImportWebUnsupported =>
      'Custom model import is not supported on the web version yet. Please use the app version.';

  @override
  String get settingsModelManagerAppBarTitle => 'AI Model Management';

  @override
  String get settingsImportTooltip => 'Import a local ONNX model';

  @override
  String settingsDeviceLabel(String summary) {
    return 'Device: $summary';
  }

  @override
  String get historyAppBarTitle => 'History';

  @override
  String get historyClearAllTooltip => 'Clear all';

  @override
  String get historySearchHint => 'Search history…';

  @override
  String get historyUntitledDocument => 'Untitled document';

  @override
  String get historyDeletedSnackbar => 'Entry deleted';

  @override
  String get historyClearAllTitle => 'Clear all history?';

  @override
  String historyClearAllBody(int count) {
    return 'This will delete all $count entries. This cannot be undone.';
  }

  @override
  String get historyClearButton => 'Clear';

  @override
  String get historyDeleteEntryTitle => 'Delete this entry?';

  @override
  String get historyReanalyzeTooltip => 'Re-analyze';

  @override
  String get historyEmptyDefault => 'No analysis history yet';

  @override
  String historyEmptySearch(String query) {
    return 'No entries match \"$query\"';
  }

  @override
  String historyEntrySemantics(
    String verdict,
    int percent,
    String time,
    String text,
  ) {
    return '$verdict, AI probability $percent%, $time. $text';
  }

  @override
  String get reportAppBarTitle => 'Detection Report';

  @override
  String get reportExportTooltip => 'Export report';

  @override
  String get reportHomeTooltip => 'Back to home';

  @override
  String get reportGeneratingTitle => 'Generating report…';

  @override
  String get reportSourceLlm => 'AI-generated report';

  @override
  String get reportSourceTemplate => 'Template-generated report';

  @override
  String reportSentenceSummary(int total, int ai, int human, String seconds) {
    return '$total sentences · $ai likely AI · $human likely human · ${seconds}s elapsed';
  }

  @override
  String get reportExportPdf => 'Export PDF report';

  @override
  String get reportExportCsv => 'Export CSV data';

  @override
  String get reportExportJson => 'Export JSON (system integration)';

  @override
  String get reportExportPng => 'Export summary card (PNG)';

  @override
  String reportExported(String path) {
    return 'Exported: $path';
  }

  @override
  String reportExportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get reportEngineWeightLabel => 'Weight';

  @override
  String get privacySealNoticeText =>
      'On-device analysis notice: every AI judgment in this report was computed on your device; the document was not uploaded to any server.';

  @override
  String get reportModelCalibrationTitle => 'Model Benchmark Auto-Calibration';

  @override
  String get reportCommunityDiscoveredTag => 'Community (HuggingFace)';

  @override
  String get reportEngineBreakdownTitle => 'Engine breakdown';

  @override
  String get reportEngineNotInstalled => 'Not installed';

  @override
  String get reportEngineLoadFailedBadge => 'Load failed';

  @override
  String get reportEngineAnalysisLevelTitle => 'Engine analysis layers';

  @override
  String get reportVerdictAiLikelihood => 'AI Leaning';

  @override
  String get reportVerdictHumanLikelihood => 'Human Writing';

  @override
  String get reportRadarRoleTransformer => 'Transformer classifier';

  @override
  String get reportRadarRoleStatistical => 'Statistical analysis';

  @override
  String get reportRadarRoleStylometry => 'Stylometry analysis';

  @override
  String get reportRadarRoleAdversarial => 'Adversarial defense';

  @override
  String get reportRadarAxisTransformer => 'Sentence classifier';

  @override
  String get reportRadarAxisStatistical => 'Language regularity';

  @override
  String get reportRadarAxisStylometry => 'Writing style';

  @override
  String get reportRadarAxisAdversarial => 'Rewrite defense';

  @override
  String get reportVerdictBadgeTitle => 'Overall verdict';

  @override
  String reportVerdictBadgeProbability(int percent) {
    return 'Overall AI probability $percent%';
  }

  @override
  String get reportVerdictHintHuman =>
      'Most engine signals lean toward natural human writing.';

  @override
  String get reportVerdictHintLikelyHuman =>
      'Overall leans human, with a small amount of model uncertainty retained.';

  @override
  String get reportVerdictHintMixed =>
      'Engine signals are mixed; read the detailed analysis together with this result.';

  @override
  String get reportVerdictHintLikelyAi =>
      'Multiple indicators lean AI; review the high-scoring passages.';

  @override
  String get reportVerdictHintAi =>
      'Overall signals strongly lean AI-generated or rewritten.';

  @override
  String reportSynthesisOverall(String verdict, int percent) {
    return 'Overall verdict: $verdict; overall AI probability $percent%.';
  }

  @override
  String reportSynthesisStrongestSignal(String label, int percent) {
    return 'Strongest single signal: $label ($percent%), but the final result merges engine weights and is not the conclusion of one engine alone.';
  }

  @override
  String reportSynthesisStrongestContribution(String label, int points) {
    return 'Largest weighted contribution currently comes from $label (about $points percentage points).';
  }

  @override
  String get reportSynthesisStyleCaveat =>
      '“No obvious AI writing style detected” only means the style engine did not find fixed sentence patterns or transition-word patterns; other models may still raise the overall score through language regularity, sentence classification, or rewrite signals.';

  @override
  String get reportSynthesisModelGap =>
      'When some engines did not participate, use “Complete recommended analysis models” in Model Management first; if it still fails, the detailed analysis will state whether the cause is a missing model, unsupported tokenizer, missing file, or Web/ONNX Runtime compatibility limit.';

  @override
  String reportEngineRelationshipUnavailable(String label, String hint) {
    return '$label did not participate in this weighted vote, so this dimension is shown as 0%. $hint';
  }

  @override
  String reportEngineRelationshipAvailable(
    int weight,
    int points,
    String variantText,
  ) {
    return 'Role weight $weight%, contributing about $points percentage points to the overall score$variantText.';
  }

  @override
  String reportEngineVariantMerged(int count) {
    return ' (merged $count model variants)';
  }

  @override
  String reportEngineFallbackUnavailable(String label) {
    return '$label did not participate in this vote.';
  }

  @override
  String reportEngineFallbackAvailable(String label) {
    return '$label returned no additional text explanation.';
  }

  @override
  String get reportEngineResolutionTransformer =>
      'Fix: download and enable the multilingual Transformer in Model Management; if it is already downloaded, re-download the model and tokenizer.';

  @override
  String get reportEngineResolutionAdversarial =>
      'Fix: re-download the rewrite detection model and tokenizer in Model Management; on web, update to a version with the BigInt compatibility fix and analyze again.';

  @override
  String reportEngineReasonBigInt(String reason) {
    return '$reason. Cause: the web ONNX Runtime returned a BigInt tensor that the older bridge could not convert; update to the fixed build and analyze again.';
  }

  @override
  String reportEngineReasonTokenizer(String reason) {
    return '$reason. Fix: switch to a catalog model, or re-download the model and tokenizer.';
  }

  @override
  String reportEngineReasonNoActiveTransformer(String reason) {
    return '$reason. Fix: open Model Management, tap “Complete recommended analysis models”, and confirm the multilingual Transformer is marked active.';
  }

  @override
  String get reportDetailAnalysisTitle => 'Detailed analysis';

  @override
  String get reportNoEngineData => 'No engine data';

  @override
  String get ocrGeminiKeyRequired => 'Enter a Gemini API key first.';

  @override
  String get ocrGeminiKeyValid => 'Gemini API key is valid and reachable.';

  @override
  String get ocrGeminiKeyUnreachable =>
      'Could not reach Gemini API. Please check the key.';

  @override
  String get ocrStatusLocalUnset => 'Local OCR: endpoint not set';

  @override
  String get ocrStatusLocalUntested => 'Local OCR: endpoint set, not tested';

  @override
  String get ocrStatusLocalTesting => 'Local OCR: testing connection';

  @override
  String get ocrStatusLocalReady => 'Local OCR: ready';

  @override
  String get ocrStatusLocalUnreachable => 'Local OCR: unreachable';

  @override
  String get ocrStatusGeminiUnset => 'Gemini: no key set';

  @override
  String get ocrStatusGeminiUntested => 'Gemini: key set, not tested';

  @override
  String get ocrStatusGeminiVerifying => 'Gemini: verifying key';

  @override
  String get ocrStatusGeminiValid => 'Gemini: key valid';

  @override
  String get ocrStatusGeminiInvalid => 'Gemini: invalid or unreachable';

  @override
  String get ocrActiveLocalVerified =>
      'Active engine: local OCR server (verified)';

  @override
  String get ocrActiveLocalUntested =>
      'Active engine: local OCR server (not yet tested)';

  @override
  String get ocrActiveGeminiVerified => 'Active engine: Gemini API (verified)';

  @override
  String get ocrActiveGeminiUntested =>
      'Active engine: Gemini API (not yet tested)';

  @override
  String get ocrActiveNone => 'No OCR engine configured yet';

  @override
  String get ocrDetectAndDownload => 'Detect OS & download installer';

  @override
  String get ocrAutoInstallUnavailable => 'Automatic install is not available';

  @override
  String get ocrUnsupportedPlatformBody =>
      'The current platform is not a supported one-click desktop install target. A web browser cannot install and start a local OCR service on iOS, Android, Linux, or an unknown system.\n\nOptions:\n1. Use this assistant from a macOS or Windows desktop browser.\n2. Use a Gemini API key as the Web OCR fallback.\n3. Advanced users can open the OCR project, run a compatible /ocr endpoint manually, then enter the URL here and test the connection.';

  @override
  String ocrInstallerReady(String osName) {
    return '$osName installer is ready';
  }

  @override
  String get ocrRunInstructionMac => 'bash ~/Downloads/setup_and_run_ocr.sh';

  @override
  String get ocrRunInstructionWindows =>
      'double-click setup_and_run_ocr.bat in Downloads';

  @override
  String ocrAssistantDownloadedBody(
    String osName,
    String endpoint,
    String fileName,
    String runInstruction,
    String testButton,
  ) {
    return '$osName was detected, and the local endpoint has been filled in automatically:\n$endpoint\n\nYour browser has started downloading $fileName. For browser security reasons, OmniTrace Web cannot execute the installer or change startup settings directly.\n\nNext steps:\n1. Run the downloaded installer: $runInstruction\n2. Wait until the terminal or window says the OCR service is ready.\n3. Return here and select “$testButton”.\n\nAfter the test succeeds, Image OCR will use this local service first. Images will not be sent to Gemini unless you also configure a Gemini API key as fallback.';
  }

  @override
  String get reportEngineNotParticipated => 'Not involved';

  @override
  String get reportAiContentReportTitle => 'AI Content Detection Report';

  @override
  String reportAnalysisTimeLabel(String time) {
    return 'Analysis time: $time';
  }

  @override
  String get reportDownloadPdfButton => 'Download PDF';

  @override
  String get reportSuspiciousLocationsTitle => 'Suspicious content locations';

  @override
  String reportSentenceCount(int count) {
    return '$count sentences';
  }

  @override
  String get reportAiProbabilityPrefix => 'AI probability: ';

  @override
  String get helpAdvantage5 =>
      'Document origin forensics: reads the editing record inside .docx / .odt / .doc files — time spent editing, number of saves, how widely the editing batches are spread. That evidence is independent of the text verdict and is shown separately from the AI probability. PDFs and images carry no editing history of their own, so they cannot supply it.';

  @override
  String get helpAdvantage6 =>
      'It always gives the most likely AI / not-AI direction, while separating that direction from confidence. Short input, silent models, too few engines or sharp disagreement lower confidence instead of erasing the answer.';

  @override
  String get settingsAiSampleTitle => 'Add a known-AI sample';

  @override
  String get settingsAiSampleSubtitle =>
      'Background calibration only gathers human samples on its own. To enable learned engine weights you also need pieces known to be AI-generated — paste or import one and it will be analysed and labelled as an AI sample straight away.';

  @override
  String get settingsAiSampleFromClipboard => 'Paste from clipboard';

  @override
  String get settingsAiSampleFromFile => 'Import a document';

  @override
  String get settingsAiSampleAnalyzing => 'Analysing…';

  @override
  String settingsAiSampleAdded(int count) {
    return 'AI sample added — $count in total';
  }

  @override
  String get settingsAiSampleTooShort =>
      'Too short to use as a sample (at least 100 words needed)';

  @override
  String get settingsAiSampleFailed => 'No usable content was found';

  @override
  String get helpFormatCoverageTitle => '2a. Format limits on origin evidence';

  @override
  String get helpFormatCoverage =>
      '**An important limit: only .docx, .odt and legacy .doc carry an editing record.**\n\n| Source | Editing record |\n|---|---|\n| .docx / .odt | ✅ yes |\n| .pdf | ❌ the format holds no editing history at all |\n| .doc (legacy) | ✅ yes (OLE2 SummaryInformation) |\n| .txt / .md | ❌ no container |\n| Image OCR | ❌ only pixels remain |\n| Pasted text | ❌ no file at all |\n\nThis bears directly on pillar 3: **only documents carrying an editing record are added automatically to the statistically guaranteed baseline.** If everything you receive is PDF, that baseline will never grow — you will only accumulate reference-only samples that carry no guarantee.\n\nTo make origin evidence and automatic calibration actually work, collect .docx or .odt originals rather than printed or exported PDFs. That is a workflow requirement, not something the software can work around: PDF is an output format and simply does not record how the text came to be written.';

  @override
  String provenanceUnsupportedFormat(String format) {
    return 'The $format format does not carry an editing history at all, so this is not a case of the record being wiped — there never was one. Only .docx and .odt record editing time, save counts and editing batches.';
  }

  @override
  String get provenanceStripped =>
      'This format is supported, but no editing record was found in the file. That usually means it was saved as a new file, converted online, or exported from Google Docs — each of which resets the record.';

  @override
  String get provenanceHowToGetRecord =>
      'To make origin evidence useful, obtain the **original .docx, .odt or .doc file** rather than a printed or exported PDF. Only the original retains the editing history, and only it can be added automatically to the statistically guaranteed baseline.';

  @override
  String get calibrationAutoTitle => 'Collecting in the background';

  @override
  String get calibrationAutoSubtitle =>
      'Documents you analyse are added to the baseline automatically — no manual labelling needed.';

  @override
  String calibrationAutoStatus(int auto, int observed) {
    return 'Confirmed human-written by editing record: $auto; reference-only samples: $observed';
  }

  @override
  String get calibrationAutoWhy =>
      'Only documents carrying an editing record (time spent, number of saves, spread of editing batches) enter the statistically guaranteed baseline, because that evidence is **independent of the text verdict**. Labelling automatically from this tool\'s own verdict would mean marking its own homework — work it wrongly flagged could never enter the baseline, the threshold would tighten with each pass, and more genuine human writing would end up flagged. Pasted text carries no editing record, so it only counts towards the reference percentile below.';

  @override
  String calibrationObservedPercentile(int percentile, int count) {
    return 'For reference: this score sits at the ${percentile}th percentile of the $count documents you have analysed (no statistical guarantee attached)';
  }

  @override
  String get settingsAutoCollectTitle =>
      'Collect calibration samples in the background';

  @override
  String get settingsAutoCollectSubtitle =>
      'Adds analysed documents to the baseline automatically. Labels come from the document\'s editing record, never from this tool\'s own verdict.';

  @override
  String get settingsStoreTextTitle => 'Keep the text for offline validation';

  @override
  String get settingsStoreTextSubtitle =>
      'When on, pieces you add to the baseline are stored locally with their full text, so you can later export them as a corpus file for offline evaluation.';

  @override
  String get settingsStoreTextWarning =>
      'That text is usually someone else\'s work and therefore sensitive. Turn this on only while you are actually gathering an offline validation corpus, and use \\u201cClear stored text\\u201d below once you have exported. Clearing does not affect conformal prediction — it only needs the scores.';

  @override
  String get settingsExportCorpusTitle => 'Export the calibration corpus';

  @override
  String settingsExportCorpusSubtitle(int human, int ai, int required) {
    return 'Ready to export: $human human, $ai AI ($required of each needed for offline evaluation)';
  }

  @override
  String get settingsExportCorpusButton => 'Export as JSONL';

  @override
  String get settingsExportCorpusEmpty =>
      'Nothing to export — turn on \\u201ckeep the text\\u201d first, then build up the baseline';

  @override
  String settingsExportCorpusDone(int count, int skipped) {
    return 'Exported $count sample(s); skipped $skipped that had no stored text';
  }

  @override
  String get settingsClearStoredText => 'Clear stored text';

  @override
  String get settingsClearStoredTextDone =>
      'All stored text cleared. Scores and calibration are untouched.';

  @override
  String get helpDesignTitle => 'Design philosophy and known limits';

  @override
  String get helpShiftTitle => '1. The shift: not competing on score accuracy';

  @override
  String get helpShiftBody =>
      'Nearly every detector on the market answers the same question: does this text look like it was written by AI?\n\nThat is an arms race you lose. The stronger the model, the closer its output sits to human writing statistically — and paraphrasing tools improve far faster than detectors do. On that road a large server-side model merely loses more slowly.\n\nOmniTrace asks a different question: what evidence do we actually hold about how this document came to exist, and how strong is each piece?\n\nThat is a shift from guessing at writing style to weighing origin evidence alongside statistically honest conclusions. It is why this tool deliberately does not chase a place in the single-score accuracy rankings, but lays each piece of evidence out separately and says plainly when it does not know. The real advantage of running in your browser is not inference speed — it is seeing what a server never gets to see: the complete file, and the baseline you collected yourself.';

  @override
  String get helpPillarsTitle => '2. The five pillars';

  @override
  String get helpPillarsBody =>
      '1. Document origin forensics (live)\nReads the editing record inside DOCX and ODT containers: total editing time, number of saves, creation and modification times, and the editing-batch markers (RSIDs) in the body. One or two RSIDs across a whole essay usually means the text went in all at once; 3,000 words with four minutes of editing is harder evidence than any perplexity score. This counts as origin evidence and is shown separately from the AI probability — deliberately never folded into the score.\n\n2. Local baseline calibration and conformal prediction (live)\nAdd pieces you know the authors wrote themselves, and the system judges against this group\'s own distribution rather than a global threshold. Conformal prediction gives a distribution-free guarantee: provided baseline and tested samples are exchangeable, the false-positive rate stays under the alpha you set. This is the key to cutting misjudgements on non-native writing, and it is something commercial products cannot do — they do not have baseline writing from the people you are assessing.\n\n3. Learned engine weights (live)\nOnce the baseline holds both human and AI samples, the system measures how well each engine separates the two groups (Cohen\'s d effect size) and suggests weights accordingly, replacing the hand-set fixed ratios. Nothing changes until you press Apply — settings are never altered silently.\n\n4. Binoculars cross-perplexity (scoring core done, not yet live)\nRaw perplexity treats how predictable a text is as though that meant how AI-like it is, which is exactly why it produces systematic false positives on plain-spoken non-native writing. Binoculars measures predictability relative to how much two models disagree with each other. The scoring maths is implemented and tested, but switching it on still needs a pair of small language models that can run in a browser, plus validation against labelled data.\n\n5. Watermark detection (checked, not feasible, not built)\nSynthID-Text detection is key-bound: the detector must compute with the same keys used at generation, and Google\'s production keys are not public. Doing this in a browser would never fire on real output from ChatGPT, Claude or Gemini — it would only be a feature that never triggers while leaving you believing watermarks are being checked. So it was deliberately left out.';

  @override
  String get helpCascadeTitle => '3. Tiered analysis and integrated assessment';

  @override
  String get helpCascadeBody =>
      'Analysis runs in tiers: document origin, statistical and stylometric features, Transformer sentence classification, then expensive cross-perplexity when needed.\n\nThe six evidence axes remain separate because they answer different questions. The authorship score uses direct text traces and may be reduced by affirmative live-writing, origin, or incremental-draft evidence. Missing citations, task mismatch, bulk paste, sparse revisions, and suspicious metadata remain review concerns but cannot by themselves turn a document into an AI verdict.\n\nConfidence is calculated separately. Fewer than 5 analysable sentences, fewer than 100 words, fewer than 2 engines, silent models or sharp disagreement reduce confidence and trigger a visible limitation warning. The direction remains useful for screening, but low confidence must never be presented as proof.';

  @override
  String get helpRisksTitle => '4. Risks worth facing honestly';

  @override
  String get helpRisksBody =>
      'Every item below is a real limitation of this tool. Please weigh them before acting on anything it reports.\n\n1. Origin evidence can be wiped or faked\nSaving as a new file, converting online, exporting from Google Docs, or copying into a fresh document all reset the editing record. A signal here is supporting evidence only, and the absence of one certainly does not prove a person wrote it.\n\n2. The conformal guarantee rests on exchangeability\nIt holds only if the baseline samples and the text under test come from the same group of people doing the same kind of writing task. If an author\'s writing has clearly improved, or the kind of task has changed entirely, the premise fails and the baseline needs rebuilding.\n\n3. The baseline itself can be contaminated\nIf the work you used as a baseline was in fact ghost-written by AI, the whole calibration skews. Baseline samples must be gathered under controlled conditions — work produced under supervision, for instance.\n\n4. Small in-browser models are less accurate than large server-side ones\nThat is the unavoidable price the Web-only decision pays for privacy. This tool\'s value is not a magically accurate score, but an explainable direction with explicit confidence and evidence limitations.\n\n5. No score should ever stand alone as grounds for an accusation\nAlways read it alongside the sentence-level evidence, the document\'s origin, and what you already know about this particular author. This tool is designed to support a conversation you have, not to deliver a verdict in your place.';

  @override
  String get calibrationAddHuman => 'Add as human-written baseline';

  @override
  String get calibrationAddAi => 'Add as known-AI sample';

  @override
  String calibrationCounts(int human, int ai) {
    return 'Baseline: $human human, $ai AI';
  }

  @override
  String get learnedWeightsTitle => 'Learned engine weights';

  @override
  String learnedWeightsNeedMore(int human, int ai, int required) {
    return 'You have $human human and $ai AI samples. Each class needs at least $required before weights can be learned reliably; until then your manual weights stay in force.';
  }

  @override
  String learnedWeightsReady(int human, int ai) {
    return 'Weights can now be learned from your $human human and $ai AI samples.';
  }

  @override
  String learnedWeightsRow(String engine, int weight, String effect) {
    return '$engine: suggested weight $weight% (separation $effect)';
  }

  @override
  String learnedWeightsReversed(String engine) {
    return 'Note: $engine has the two groups the wrong way round — the AI samples scored lower, not higher — so its weight drops to zero. That usually means the engine does not suit this kind of text.';
  }

  @override
  String get learnedWeightsApply => 'Apply the learned weights';

  @override
  String get learnedWeightsApplied => 'Learned weights applied';

  @override
  String get learnedWeightsExplain =>
      'Weights come from how well each engine separates your human samples from your AI ones (Cohen\'s d effect size): the further apart the two groups, and the steadier each group is, the more weight that engine earns. This replaces the hand-set fixed weights so the ensemble fits the kind of text you actually work with.';

  @override
  String get calibrationTitle => 'Local baseline calibration';

  @override
  String get calibrationEmpty =>
      'No baseline set yet. Add a handful of pieces you know the authors wrote themselves — work produced under supervision, for instance — and the system can judge against this group\'s own distribution instead of a one-size-fits-all global threshold. That is exactly what brings down false positives on non-native writing.';

  @override
  String calibrationNotEnough(int count, int required, int alpha) {
    return 'The baseline holds $count sample(s); making a $alpha% false-positive ceiling actually hold needs at least $required. Until then the figures are shown for reference only and nothing gets flagged on their basis.';
  }

  @override
  String calibrationFlagged(int alpha) {
    return 'At a $alpha% false-positive ceiling, this text **is flagged**.';
  }

  @override
  String calibrationNotFlagged(int alpha) {
    return 'At a $alpha% false-positive ceiling, this text **is not flagged**.';
  }

  @override
  String calibrationPValue(String value, int count) {
    return 'Conservative p-value $value (against $count baseline samples)';
  }

  @override
  String calibrationPercentile(int percentile) {
    return 'The score sits at the ${percentile}th percentile of the baseline';
  }

  @override
  String get calibrationCaveat =>
      'This guarantee rests on the baseline samples and the text under test being exchangeable — same group of people, same kind of writing task. If an author\'s writing has clearly improved, or the kind of task has changed entirely, that no longer holds and the baseline needs rebuilding. Note too: if the baseline pieces were themselves ghost-written by AI, the whole calibration skews, so collect them under controlled conditions.';

  @override
  String get calibrationAddButton => 'Add this to the baseline';

  @override
  String calibrationAdded(int count) {
    return 'Added to the baseline — $count sample(s) now';
  }

  @override
  String get settingsCalibrationTitle => 'Local baseline set';

  @override
  String settingsCalibrationSubtitle(int count, int required) {
    return '$count sample(s) held ($required needed at this α)';
  }

  @override
  String get settingsCalibrationClear => 'Clear the baseline set';

  @override
  String get settingsCalibrationCleared => 'Baseline set cleared';

  @override
  String get settingsAlphaTitle => 'False-positive ceiling (α)';

  @override
  String settingsAlphaSubtitle(int alpha, int required) {
    return 'Currently $alpha% — lower is stricter but needs more baseline samples (at least $required)';
  }

  @override
  String get abstentionHeadline => 'Not enough evidence to judge';

  @override
  String abstentionTooFewSentences(int count, int required) {
    return 'Only $count analysable sentence(s), where at least $required are needed to measure segment stability. Confidence is reduced, but eligible document-level signals may still contribute.';
  }

  @override
  String abstentionTooFewWords(int count, int required) {
    return 'The text runs to $count words, where at least $required are needed. Below that, any writing trait could just be chance.';
  }

  @override
  String abstentionTooFewEngines(int available, int total) {
    return 'Only $available of $total engines took part, so nothing can be cross-checked from a second angle. Fill in the missing models under model management and run it again.';
  }

  @override
  String abstentionEnginesConflict(int spread) {
    return 'The engines are $spread percentage points apart — far enough that averaging them stops meaning anything. Read the sentence evidence and the document\'s origin instead, and judge for yourself.';
  }

  @override
  String get abstentionNoEvidenceFound =>
      'All engines ran, but none found usable evidence. The low fallback score is diagnostic output, not evidence that a person wrote the text.';

  @override
  String abstentionSingleWeakEvidenceSource(int count) {
    return 'Only $count engine found usable evidence, and the overall score is still below the AI threshold. Treat this as weak coverage, not as evidence that a person wrote it.';
  }

  @override
  String get abstentionScoreStillShown =>
      'The full score and sentence evidence are still shown below for your own reference. Please don\'t treat them as a conclusion.';

  @override
  String get provenanceTitle => 'Document origin evidence';

  @override
  String get provenanceRiskHigh => 'Editing history is clearly unusual';

  @override
  String get provenanceRiskMedium =>
      'Editing history has something odd about it';

  @override
  String get provenanceRiskLow => 'No anomalies in the editing record';

  @override
  String get provenanceRiskUnknown => 'No editing history available';

  @override
  String get provenanceNoMetadata =>
      'This input carries no editing history — pasted text, a PDF, or a file whose record was stripped. There is nothing to judge from origin here, only the text analysis itself.';

  @override
  String provenanceEditingDuration(int minutes) {
    return 'Editing time recorded in the file: $minutes minutes';
  }

  @override
  String provenanceRevisionCount(int count) {
    return 'Times saved: $count';
  }

  @override
  String provenanceApplication(String name) {
    return 'Produced with: $name';
  }

  @override
  String provenanceSignalSingleSession(int count, int words) {
    return 'The body carries only $count editing-batch marker(s) for $words words. Writing as you think normally leaves dozens; this much concentration usually means the text went in all at once — pasted, for instance.';
  }

  @override
  String provenanceSignalTypingSpeed(int words, int minutes, int wpm) {
    return '$words words against $minutes minutes of recorded editing works out to $wpm words per minute, far above what anyone sustains while actually writing.';
  }

  @override
  String provenanceSignalNoEditingTime(int words) {
    return 'The file records almost no editing time at all, yet the body runs to $words words.';
  }

  @override
  String provenanceSignalFewRevisions(int count, int words) {
    return '$words words of content, saved only $count time(s).';
  }

  @override
  String get provenanceCaveat =>
      'Worth knowing: these records can be wiped or reset — saving as a new file, converting online, exporting from Google Docs, or copying into a fresh document all zero them out. So a signal here is supporting evidence, never a conclusion on its own; and the absence of one does not prove a person wrote it.';

  @override
  String get telemetrySummaryTitle => 'What this adds up to';

  @override
  String telemetrySummaryVerdict(
    int engines,
    int total,
    int percent,
    String verdict,
  ) {
    return '$engines of $total engines finished. Overall AI probability is $percent%, which lands on “$verdict”.';
  }

  @override
  String telemetrySummaryAgreement(int high, int low) {
    return 'The engines broadly agree — the highest read $high% and the lowest $low% — so this conclusion holds up well.';
  }

  @override
  String telemetrySummaryDisagreement(
    String highLabel,
    int high,
    String lowLabel,
    int low,
  ) {
    return 'The engines disagree: $highLabel read $high% while $lowLabel read only $low%. When that happens, don\'t lean on the headline score — the sentence-level evidence below tells you much more.';
  }

  @override
  String telemetrySummaryDriver(String label, int points) {
    return 'Most of the score comes from $label, worth about $points percentage points.';
  }

  @override
  String telemetrySummarySentencesNone(int total) {
    return 'Across all $total sentences, not one crossed the strong-AI line.';
  }

  @override
  String telemetrySummarySentencesSome(int count, int total) {
    return 'Of $total sentences, $count crossed the strong-AI line — worth reading through one by one.';
  }

  @override
  String get telemetrySummaryAdviceHuman =>
      'It reads like something a person actually wrote, with nothing that needs chasing down.';

  @override
  String get telemetrySummaryAdviceMixed =>
      'This one sits in the grey zone. The score alone isn\'t enough to call it — read it alongside the sentence evidence and whatever you know about where the document came from.';

  @override
  String get telemetrySummaryAdviceAi =>
      'The signals point clearly at AI generation or rewriting. Check the flagged sentences one by one before you decide.';

  @override
  String telemetrySummaryModelGap(int count) {
    return '$count engine(s) sat this one out, so take the confidence with a pinch of salt — fill them in under model management and re-run for a sharper read.';
  }

  @override
  String reportVerdictRangeBelow(int value) {
    return 'AI probability < $value%';
  }

  @override
  String reportVerdictRangeBetween(int low, int high) {
    return 'AI probability $low%–$high%';
  }

  @override
  String reportVerdictRangeAbove(int value) {
    return 'AI probability ≥ $value%';
  }

  @override
  String reportConfidenceLowTooltip(int threshold, int available, int total) {
    return 'Low confidence: available model weight is below 60% ($threshold% threshold). $available/$total engines participated. Review detailed engine analysis.';
  }

  @override
  String reportConfidenceHighTooltip(int available, int total, int threshold) {
    return 'High confidence: $available/$total detection models reached consensus ($threshold% or more weight agrees with this verdict).';
  }

  @override
  String reportConfidenceLowBadge(int available, int total) {
    return 'Low confidence ($available/$total)';
  }

  @override
  String reportConfidenceHighBadge(int available, int total) {
    return 'High confidence ($available/$total)';
  }

  @override
  String get reportMetricAiSentenceRatio => 'Strong AI-signal sentence ratio';

  @override
  String reportStrongAiSentenceCount(int count, int total) {
    return '$count of $total crossed the 60% strong-signal threshold';
  }

  @override
  String get reportMetricElapsed => 'Analysis time';

  @override
  String get reportMetricElapsedNormal => '0.5-5s normal';

  @override
  String get reportMetricElapsedSlow => 'Above the 5 s target';

  @override
  String get reportMetricReliability => 'Reliability';

  @override
  String get reportReliabilityLow => 'Low';

  @override
  String get reportReliabilityHigh => 'High';

  @override
  String get reportReliabilityNeedsReview => 'Needs review';

  @override
  String get reportReliabilityHighTrust => 'Highly reliable';

  @override
  String get reportSentenceAnalysisTitle => 'Sentence-level analysis';

  @override
  String get suspiciousFilterAll => 'Suspicious';

  @override
  String get suspiciousFilterHigh => 'High';

  @override
  String get suspiciousFilterMedium => 'Medium';

  @override
  String get suspiciousExcludedTooltip =>
      'Single letters, page numbers, section numbers, and overly short OCR/PDF fragments have been excluded.';

  @override
  String suspiciousCount(int count) {
    return '$count items';
  }

  @override
  String get suspiciousEmpty => 'No suspicious content';

  @override
  String get suspiciousRiskHigh => 'High';

  @override
  String get suspiciousRiskMedium => 'Medium';

  @override
  String get suspiciousReasonHighModelSignals =>
      'Multiple model signals strongly lean AI';

  @override
  String get suspiciousReasonSentenceSignal =>
      'Sentence-level model signal is elevated';

  @override
  String suspiciousOriginalLocation(String location) {
    return 'Original location $location';
  }

  @override
  String suspiciousOriginalLocationWithReason(String location, String reason) {
    return 'Original location $location · $reason';
  }

  @override
  String suspiciousSentenceNumber(int number) {
    return 'Sentence #$number';
  }

  @override
  String get suspiciousEvidenceLabel => 'Evidence:';

  @override
  String reportSentenceTooltip(String text, int percent, String patterns) {
    return '$text. AI probability $percent%$patterns';
  }

  @override
  String get reportLinkAuthenticityTitle => 'Hyperlink authenticity';

  @override
  String get reportLinkNoneDetected =>
      'No hyperlinks were detected in this document.';

  @override
  String get reportLinkCheckingProgress => 'Verifying links…';

  @override
  String reportLinkDetectedPending(int count) {
    return 'Detected $count hyperlink(s); not yet verified';
  }

  @override
  String get reportLinkDisabledHint =>
      'AI-generated content often includes plausible-looking but fabricated citation links. You\'ve turned off hyperlink verification in Settings; you can turn it back on for automatic verification, or tap below for a one-time check.';

  @override
  String get reportVerifyNowButton => 'Verify now (requires network)';

  @override
  String get reportLinkReachable => 'Reachable — the URL exists';

  @override
  String get reportLinkNotFound =>
      'URL does not exist (404) — possibly a fabricated citation';

  @override
  String get reportLinkUnreachable =>
      'Could not verify (timed out or no server response)';

  @override
  String reportLinkCitationVerified(String journal, String title) {
    return 'Verified in journal registry: registered with $journal$title';
  }

  @override
  String get reportLinkCitationNotFound =>
      'No matching DOI registration found — possibly a fabricated citation';

  @override
  String get reportLinkCitationUnreachable =>
      'Could not verify (timed out or no response from bibliographic services)';

  @override
  String reportLinkTruncated(int max, int count) {
    return 'Only the first $max links were verified (detected $count total)';
  }

  @override
  String get reportBibAuthenticityTitle => 'Citation authenticity';

  @override
  String get reportBibNoneDetected =>
      'No bibliography entries were detected in this document.';

  @override
  String get reportBibCheckingProgress => 'Verifying bibliography…';

  @override
  String reportBibDetectedPending(int count) {
    return 'Detected a bibliography ($count entries); not yet verified';
  }

  @override
  String get reportBibDisabledHint =>
      'AI-generated content often includes plausible-looking but fabricated references. You\'ve turned off hyperlink verification in Settings; you can turn it back on for automatic verification, or tap below for a one-time check.';

  @override
  String get reportVerifyNowBibButton => 'Verify now (requires network)';

  @override
  String get reportBibRecheckAllUnreliableButton =>
      'Recheck all unverified citations';

  @override
  String get reportBibRecheckOneTooltip => 'Recheck this citation';

  @override
  String get reportBibResultHint =>
      'Matched by author, year, title, and venue across Crossref, OpenAlex, DataCite, Semantic Scholar, Europe PMC/PubMed/AGRICOLA, ERIC, DOAJ, and recognizable publisher catalogs. A high-confidence result requires a DOI registration or multiple consistent metadata fields; entries without a reliable match are marked as not verified. Google Scholar is available only as a user-initiated manual lookup because it does not provide automated API access.';

  @override
  String reportBibVerificationSource(String source) {
    return 'Verification source: $source';
  }

  @override
  String get reportBibGoogleScholarManualLookup =>
      'Check manually in Google Scholar';

  @override
  String reportBibHighConfidence(String journal) {
    return 'High confidence: likely exists$journal';
  }

  @override
  String reportBibJournalSuffix(String journal) {
    return ' (registered with $journal)';
  }

  @override
  String reportBibJournalMismatch(String reported, String registered) {
    return 'Journal name mismatch: the document says “$reported”, while the verified registry says “$registered”. Please review this citation.';
  }

  @override
  String get reportBibNotFound =>
      'No close match found — possibly a fabricated reference';

  @override
  String get reportBibUncertain => 'Suspect: not verified by registry match';

  @override
  String reportBibTruncated(int max, int count) {
    return 'All detected entries are verified with live progress (detected $count total)';
  }

  @override
  String reportBibCompletedPreview(int count) {
    return '$count completed; results will keep updating.';
  }

  @override
  String reportBibProgress(int completed, int total, String current) {
    return 'Progress $completed/$total, $current';
  }

  @override
  String reportBibProgressCurrent(String text) {
    return 'Current: $text';
  }

  @override
  String get reportBibProgressFinalizing => 'Finalizing results';

  @override
  String reportBibUncertainWithCandidate(String base, String candidate) {
    return '$base: similar candidate found “$candidate”, but author, year, or title did not meet the reliable-match threshold.';
  }

  @override
  String reportBibUncertainNoReliableResponse(String base) {
    return '$base: verification sources returned no reliable response or the entry lacks enough information; OmniTrace does not treat this citation as verified.';
  }

  @override
  String get reportNetworkWarningTitle => 'Poor network connection';

  @override
  String get reportNetworkWarningBody =>
      'This app assumes network connectivity is available by default; hyperlink and citation authenticity analysis both require network access to produce a result. A connection could not be established — please check your network and try again.';

  @override
  String get reportRetryConnectionButton => 'Recheck connection';

  @override
  String get reportAiProbabilityLabel => 'AI probability';

  @override
  String summaryCardStats(int total, int ai, int human) {
    return '$total sentences\n$ai likely AI\n$human likely human';
  }

  @override
  String get summaryCardFooter => 'Core AI inference runs entirely on-device';

  @override
  String get exportReportTitle => 'OmniTrace Detection Report';

  @override
  String pdfPageFooter(int page, int total) {
    return 'OmniTrace · Page $page / $total';
  }

  @override
  String pdfAnalyzedAtElapsed(String datetime, String seconds) {
    return 'Analyzed: $datetime · ${seconds}s elapsed';
  }

  @override
  String reportOverallVerdictLabel(String verdict) {
    return 'Overall verdict: $verdict';
  }

  @override
  String get pdfEslAppliedSuffix => ' (ESL correction applied)';

  @override
  String pdfSentenceCounts(int total, int ai, int human) {
    return '$total sentences · $ai likely AI · $human likely human';
  }

  @override
  String pdfTruncationNotice(
    int max,
    int count,
    String csvLabel,
    String jsonLabel,
  ) {
    return 'To keep the PDF readable, only the first $max sentences are shown (of $count total); for the complete per-sentence data, use \"$csvLabel\" or \"$jsonLabel\" instead.';
  }

  @override
  String get pdfSentenceColumnHeader => 'Sentence (with matched patterns)';

  @override
  String composerHeadlineAi(int percent) {
    return 'This text is very likely AI-generated (AI probability $percent%)';
  }

  @override
  String composerHeadlineLikelyAi(int percent) {
    return 'This text is more likely AI-generated; further review is recommended (integrated AI likelihood $percent%)';
  }

  @override
  String composerHeadlineMixed(int percent) {
    return 'This text shows a mix of human and AI characteristics (AI probability $percent%)';
  }

  @override
  String composerHeadlineLikelyHuman(int percent) {
    return 'This text is more likely not AI-generated (integrated AI likelihood $percent%)';
  }

  @override
  String composerHeadlineHuman(int percent) {
    return 'This text is very likely human-written (AI probability $percent%)';
  }

  @override
  String composerThresholdFlagged(int percent) {
    return 'The overall AI probability exceeds the fixed $percent% threshold and is flagged as AI.';
  }

  @override
  String composerThresholdNotFlagged(int percent) {
    return 'The overall AI probability is below the fixed $percent% flagging threshold.';
  }

  @override
  String composerThresholdFlaggedDetailed(int aiPercent, int thresholdPercent) {
    return 'Overall AI probability is $aiPercent%, which reaches the fixed $thresholdPercent% AI flagging threshold, so the report marks this text as AI. Review sentence evidence and engine reasons before making a final decision.';
  }

  @override
  String composerThresholdNotFlaggedDetailed(
    int aiPercent,
    int thresholdPercent,
  ) {
    return 'Overall AI probability is $aiPercent%, below the fixed $thresholdPercent% AI flagging threshold, so the report does not formally mark this text as AI. The probability and evidence are still shown for review.';
  }

  @override
  String get composerNarrativeTitle => 'Analysis interpretation';

  @override
  String get composerParaphraseTitle => 'Paraphrase traces detected';

  @override
  String get composerParaphraseBody =>
      'This text may have been processed by a paraphrasing tool (e.g. QuillBot, Undetectable.ai) to evade detection. Even if it reads naturally sentence-by-sentence, its overall statistical fingerprint still differs from genuine human writing — please pay extra attention.';

  @override
  String get composerPatternListTitle => 'Main AI writing patterns';

  @override
  String get composerEslTitle => 'ESL non-native writer bias correction';

  @override
  String get composerEslBody =>
      'This text may be from a non-native writer. Low perplexity and regular sentence patterns common among non-native writers are not themselves signs of AI, so the system has lowered the statistical model\'s weight to avoid misjudging it.';

  @override
  String composerNarrativeIntro(int total, int ai, int human) {
    return 'This text has $total sentences in total, of which $ai show strong AI characteristics and $human lean human-written.';
  }

  @override
  String get composerNarrativeAiPattern =>
      'Most sentences are highly regular in rhythm, word choice, and transition-word usage — a common fingerprint of AI-generated text.';

  @override
  String get composerNarrativeMixedPattern =>
      'The text contains both regularized and naturally-varying passages, suggesting a human draft polished by AI, or human-AI collaboration.';

  @override
  String get composerNarrativeHumanPattern =>
      'Sentence length and word choice show natural variation and personal style, with no clear signs of AI regularity.';

  @override
  String engineReasonPplLow(String ppl) {
    return 'Low language-model perplexity ($ppl) [AI-leaning], text is highly predictable';
  }

  @override
  String engineReasonPplHigh(String ppl) {
    return 'High language-model perplexity ($ppl) [Human-leaning], consistent with human writing variety';
  }

  @override
  String engineReasonPplMid(String ppl) {
    return 'Moderate language-model perplexity ($ppl) [Neutral]';
  }

  @override
  String engineReasonBurstinessLow(String value) {
    return 'Highly uniform sentence length (burstiness $value) [AI-leaning], repetitive rhythm';
  }

  @override
  String engineReasonBurstinessHigh(String value) {
    return 'Noticeable variation in sentence length (burstiness $value); not counted as human evidence, because current AI output and document layout produce similar values';
  }

  @override
  String engineReasonBurstinessMid(String value) {
    return 'Sentence-length variation (burstiness $value) stayed inside the neutral band 0.30–0.55';
  }

  @override
  String engineReasonTtrLow(String value) {
    return 'Low vocabulary diversity (TTR $value) [AI-leaning template pattern]';
  }

  @override
  String engineReasonTtrHigh(String value) {
    return 'High vocabulary diversity (TTR $value) [Human-leaning]';
  }

  @override
  String engineReasonMattrNoAiSignal(String value, String cut) {
    return 'Vocabulary diversity (MATTR $value) did not cross the calibrated AI-signal cutoff $cut';
  }

  @override
  String engineReasonStatisticalSummaryAi(String percent) {
    return 'Overall statistical summary: leans towards AI-generated characteristics (signal index $percent/100)';
  }

  @override
  String engineReasonStatisticalSummaryHuman(String percent) {
    return 'Overall statistical summary: leans towards human natural writing (AI signal index $percent/100)';
  }

  @override
  String engineReasonStatisticalSummaryNeutral(String percent) {
    return 'Overall statistical summary: qualified indicators point in different directions (AI signal index $percent/100)';
  }

  @override
  String get reportFormulaTitle =>
      'Weighted Calculation Transparency & Parameter Breakdown';

  @override
  String get reportFormulaExplanation =>
      'The overall AI probability is computed as a weighted average of probabilities from all active engines:';

  @override
  String get reportFormulaActiveEngines => 'Active Engines & Assigned Weights';

  @override
  String get reportFormulaCalculation => 'Weighted Formula Calculation';

  @override
  String get reportFormulaFinalResult => 'Final Weighted AI Probability';

  @override
  String get reportFormulaEslApplied =>
      'ESL non-native writing adjustment applied (statistical model weight halved)';

  @override
  String get engineReasonNeutral =>
      'Statistical indicators show no significant tendency — neutral verdict';

  @override
  String engineReasonTransitionWords(String words, String density) {
    return 'Frequent use of generic transition words ($words), averaging $density per sentence — rarely this dense in human writing';
  }

  @override
  String engineReasonRepeatedOpeners(int count) {
    return 'Multiple adjacent sentences start with the same word ($count instances) — repetitive sentence structure';
  }

  @override
  String get engineReasonNoStyleMarkers =>
      'No significant AI writing style patterns detected';

  @override
  String get engineStatisticalPerplexityModule => 'Language-model perplexity';

  @override
  String get engineStatisticalLexicalModule => 'Lexical fingerprint';

  @override
  String get engineStatisticalHeuristicModule => 'Heuristic statistics';

  @override
  String get engineStylometryRulesModule => 'Rule-based style markers';

  @override
  String get engineStylometryPan25Module => 'PAN 2025 lexical fingerprint';

  @override
  String get engineStylometryDetectRlModule =>
      'DetectRL-ZH character fingerprint';

  @override
  String get modelNameMbertMultilingual =>
      'Multilingual detector (EN+ZH · INT8)';

  @override
  String get modelNameTruthlensZh =>
      'OmniTrace Chinese detector (2026 generators · INT8)';

  @override
  String get modelNameAigcZhv3 =>
      'Modern Chinese detector (DeepSeek/GPT-4 · INT8)';

  @override
  String get modelNameRobertaEn => 'RoBERTa detector (English · ChatGPT)';

  @override
  String get modelNameQwenPpl =>
      'Multilingual perplexity model (Qwen2.5-0.5B · INT8)';

  @override
  String get modelNameDistilgpt2Ppl => 'DistilGPT2 perplexity model (INT8)';

  @override
  String get modelNameAdversarial => 'Rewrite detector (INT8)';

  @override
  String get modelNameEnDetector => 'English detector (commercial data · INT8)';

  @override
  String get modelNameMultilingualDetector =>
      'Multilingual detector (Arabic, German, Spanish, French, Portuguese, Russian · INT8)';

  @override
  String get modelErrorNoSource => 'This variant has no download source yet.';

  @override
  String modelErrorStorageShort(String mb) {
    return 'Not enough browser storage — about $mb MB short. Remove models you no longer need, or free up disk space, then try again.';
  }

  @override
  String get modelErrorChecksum =>
      'Checksum mismatch — the file may be corrupted.';

  @override
  String get modelErrorTokenizerIncomplete =>
      'The downloaded tokenizer JSON is incomplete or the connection dropped.';

  @override
  String modelErrorSizeMismatch(String got, String expected) {
    return 'Incomplete download: received $got MB but expected about $expected MB.';
  }

  @override
  String get modelErrorChunkAborted =>
      'The download was interrupted mid-chunk and repeated retries failed.';

  @override
  String get modelErrorTokenizerInvalid => 'Invalid tokenizer JSON.';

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
  String get deviceCapabilityEstimated => ' (estimated)';

  @override
  String engineReasonPan25LexicalAi(int percent) {
    return 'PAN 2025 lexical fingerprint leans AI ($percent/100); this independent English baseline detects word and phrase distributions that differ from its human corpus';
  }

  @override
  String engineReasonPan25LexicalHuman(int percent) {
    return 'PAN 2025 lexical fingerprint leans human ($percent/100); this remains model evidence, not proof of authorship';
  }

  @override
  String engineReasonPan25LexicalNeutral(int percent) {
    return 'PAN 2025 lexical fingerprint is neutral ($percent/100) and does not provide a direction';
  }

  @override
  String engineReasonDetectRlZhAi(int percent) {
    return 'DetectRL-ZH\'s Chinese character fingerprint crossed the conservative AI evidence gate ($percent/100); it was independently tested against DeepSeek-V3, mixed text, back-translation, character perturbation, and varying lengths';
  }

  @override
  String engineReasonDetectRlZhNoAiSignal(int percent) {
    return 'DetectRL-ZH\'s Chinese character fingerprint did not cross the conservative AI evidence gate ($percent/100); this is an abstention, not evidence that a human wrote the text';
  }

  @override
  String engineReasonCompressionCoherence(String value) {
    return 'Cross-boundary compression coherence ($value) exceeds the PAN 2025 human 95th-percentile screen [weak AI-side signal]';
  }

  @override
  String engineReasonAssistantResponseArtifact(int count) {
    return 'Detected $count conversational assistant-response artifact(s), such as addressing the requester or offering to revise the requested text';
  }

  @override
  String get engineReasonAdversarialNotInstalled =>
      'The paraphrase-detection model is not installed; it did not take part in this vote';

  @override
  String get engineReasonTransformerNotInstalled =>
      'No model is installed or the active model is unsupported; it did not take part in this vote';

  @override
  String get modelRepairNoActiveVariant =>
      'No active model found; download a recommended model in Model Management.';

  @override
  String get modelRepairCustomRemoved =>
      'Removed the custom model that failed to load. Custom models cannot be re-downloaded automatically; please re-import the model and tokenizer.';

  @override
  String get modelRepairNoSource =>
      'Removed the model file that failed to load, but no catalog source is currently available to re-download it; please re-download a recommended model in Model Management.';

  @override
  String modelRepairRedownloaded(Object name) {
    return 'Detected that the model file may be corrupted or incompatible; automatically re-downloaded $name. Please run the analysis again.';
  }

  @override
  String modelRepairRedownloadFailed(Object name) {
    return 'Removed the model file that failed to load, but the automatic re-download did not complete; please check your network connection and re-download $name in Model Management.';
  }

  @override
  String get engineTransformerNoActiveVariant =>
      'No active Transformer model found; download one or set it active in Model Management';

  @override
  String engineTransformerUnsupportedTokenizer(Object tokenizer) {
    return 'The active model\'s tokenizer type is not supported ($tokenizer); switch to a model that supports bert-wordpiece or roberta-bpe';
  }

  @override
  String get engineTransformerMissingPaths =>
      'Transformer model or tokenizer path is missing; re-download in Model Management';

  @override
  String get engineTransformerMissingFiles =>
      'Transformer model or tokenizer file does not exist; re-download in Model Management';

  @override
  String engineTransformerOpsetUnsupported(Object variantId) {
    return 'ONNX opset version is not supported (this model version is too new; update the app): $variantId';
  }

  @override
  String engineTransformerTokenizerCorrupt(Object message) {
    return 'Tokenizer format is corrupted: $message';
  }

  @override
  String get engineTransformerRepairFailed =>
      'Model loading or inference failed, and automatic repair did not complete; re-download the active Transformer model and tokenizer in Model Management.';

  @override
  String get engineAdversarialNoActiveVariant =>
      'No active rewrite-detection model found';

  @override
  String get engineAdversarialMissingFiles =>
      'Model or tokenizer file does not exist; re-download in Model Management';

  @override
  String get engineAdversarialRepairFailed =>
      'Model loading or inference failed, and automatic repair did not complete; re-download the rewrite-detection model and tokenizer in Model Management.';

  @override
  String engineReasonNotParticipatedWithError(Object error) {
    return 'Model did not participate in this vote. $error';
  }

  @override
  String get patternNotAnalyzable =>
      'Segment too short or suspected PDF/OCR noise; no sentence-level AI judgment made';

  @override
  String engineReasonTransformerLoadFailed(String error) {
    return 'The model failed to load and did not take part in this vote ($error)';
  }

  @override
  String engineReasonTransformerResult(String model, int aiCount, int total) {
    return '$model judged $aiCount of $total sentences to show AI characteristics';
  }

  @override
  String get engineReasonAdversarialDetected =>
      'The adversarial model detected likely AI traces scrubbed by a paraphrasing tool (e.g. QuillBot / Undetectable.ai)';

  @override
  String get engineReasonAdversarialClean =>
      'No clear paraphrase-evasion traces detected';

  @override
  String get engineReasonGenericNotInstalled =>
      'Model not installed; it did not take part in this vote';

  @override
  String patternGenericTransition(String word) {
    return 'generic transition word \"$word\"';
  }

  @override
  String get helpAppBarTitle => 'User Guide';

  @override
  String get helpAboutTitle => 'About OmniTrace';

  @override
  String get helpAboutBody =>
      'OmniTrace is an AI content detector that runs **entirely inside your browser**. Four text-analysis engines evaluate direct text traces; writing process, document origin and source integrity are shown as separate forensic evidence, and your document never leaves the machine.\n\nOnly authorship-specific signals can raise the AI verdict. Correlated engines are merged into independent evidence families before fusion, and a high score never increases its own weight. The report distinguishes likely human, human-AI mixed and likely AI-generated writing, with an integrated likelihood index and separate confidence level. The original engine signals and each evidence axis remain visible, so a low-confidence direction cannot masquerade as proof.';

  @override
  String get helpComparisonTitle => 'Comparison with leading tools';

  @override
  String get helpComparisonDisclaimer =>
      'This comparison is compiled from each tool\'s public information and general market perception, for positioning reference only — not third-party-certified benchmark data.';

  @override
  String get helpVsGptZeroTitle => 'vs GPTZero';

  @override
  String get helpVsGptZero1 =>
      'GPTZero does most of its work in the cloud and requires uploading your document; all four OmniTrace engines run inside your own browser, and the content is never sent anywhere.';

  @override
  String get helpVsGptZero2 =>
      'GPTZero pioneered Perplexity/Burstiness metrics and sentence highlighting — OmniTrace incorporates these and layers on a Transformer classifier, stylometric analysis, and adversarial defense, forming a four-model ensemble vote rather than a single metric.';

  @override
  String get helpVsGptZero3 =>
      'GPTZero is subscription-based; OmniTrace requires no subscription and has no usage limits.';

  @override
  String get helpVsTurnitinTitle => 'vs Turnitin';

  @override
  String get helpVsTurnitin1 =>
      'Turnitin is sold only to institutions; individuals cannot purchase it directly. Anyone can install and use OmniTrace.';

  @override
  String get helpVsTurnitin2 =>
      'Turnitin\'s decision process is close to a black box; OmniTrace provides per-sentence AI probability, matched writing patterns, and a breakdown of each engine\'s score and reasoning.';

  @override
  String get helpVsTurnitin3 =>
      'Turnitin mainly gives a binary \"is it AI\" call; OmniTrace supports paragraph/sentence-level human/AI/mixed labeling.';

  @override
  String get helpVsOriginalityTitle => 'vs Originality.ai';

  @override
  String get helpVsOriginality1 =>
      'Originality.ai charges per piece on a subscription and requires uploading to the cloud; OmniTrace does its core work in the browser, with no subscription and no usage cap.';

  @override
  String get helpVsOriginality2 =>
      'Originality.ai offers fact-checking and readability analysis concepts; OmniTrace echoes this with an on-device stylistic-feature module, and can do basic analysis offline too.';

  @override
  String get helpVsCopyleaksTitle => 'vs Copyleaks';

  @override
  String get helpVsCopyleaks1 =>
      'Copyleaks is mainly a cloud API known for low false-positive rates and strong multilingual support; OmniTrace adopts the same philosophy with an XLM-RoBERTa multilingual base model and multi-model ensemble voting, but your document content is never uploaded to any server.';

  @override
  String get helpVsCopyleaks2 =>
      'Copyleaks has API usage limits depending on plan; OmniTrace has no usage limits.';

  @override
  String get helpVsWinstonTitle => 'vs Winston AI';

  @override
  String get helpVsWinston1 =>
      'Winston AI\'s image OCR uploads the picture to the cloud; OmniTrace OCR prefers a local OCR server that you configure, and only falls back to the cloud if you supply a Gemini API key yourself — whether the cloud is involved at all stays your decision.';

  @override
  String get helpVsWinston2 =>
      'Winston AI is known for polished, printable reports; OmniTrace generates a dynamic AI-written report layout (falling back to a template if no LLM is installed), exportable as PDF/CSV/JSON/PNG.';

  @override
  String get helpAdvantagesTitle => 'OmniTrace-only advantages';

  @override
  String get helpAdvantage1 =>
      'Hyperlink and citation authenticity verification: checks reachable URLs, validates DOI registration through Crossref and DataCite, and cross-checks citation metadata with OpenAlex, Semantic Scholar, Europe PMC/PubMed/AGRICOLA, ERIC, DOAJ, and publisher catalogs. Each verified citation identifies its evidence source; Google Scholar is offered as a manual lookup only.';

  @override
  String get helpAdvantage2 =>
      'Citation authenticity verification: even references with no hyperlink at all (plain \"author-year\" style) can be checked against a bibliographic registry to catch likely-fabricated citations — a common tell of AI hallucination.';

  @override
  String get helpAdvantage3 =>
      'ESL (non-native writer) bias correction: automatically detects non-native writing characteristics and lowers the statistical model\'s weight, avoiding misjudging natural non-native writing as AI.';

  @override
  String get helpAdvantage4 =>
      'Local records and exports: reports can be saved as PDF/CSV/JSON/PNG, and the app keeps analysis history locally with the source file name when available, so you can re-run or review prior checks without an account.';

  @override
  String get helpWorkflowTitle => 'Full operating workflow';

  @override
  String helpWorkflowStepLabel(int step) {
    return 'Step $step';
  }

  @override
  String get helpWorkflowStep1Title => 'Model download & update';

  @override
  String get helpWorkflowStep1Body =>
      'The app always opens on the main screen. On first launch, if no detection model is installed yet, a prompt asks whether you want to choose one — decline it and you can analyse straight away using the statistical and stylistic engines. You can check, download, update, or remove models at any time from \"Settings → AI Model Management\". The app proactively checks for the latest version on launch, and shows a badge on the settings icon and the \"AI Model Management\" entry if an update is available.';

  @override
  String get helpWorkflowStep2Title => 'Choosing a model (purpose & effect)';

  @override
  String get helpWorkflowStep2Bullet1 =>
      'Multilingual AI classifier (40% weight): analyzes bounded paragraph blocks to retain context, then maps probabilities back to sentences for detailed evidence. When several classifier variants are installed, each analysis picks the one validated for the document\'s language — Chinese documents need the dedicated modern Chinese detector, and the app prompts for it when that model is missing.';

  @override
  String get helpWorkflowStep2Bullet2 =>
      'Statistical analysis engine (25% weight): sliding-window perplexity and burstiness analysis, capturing the regular rhythm and predictable wording of AI text.';

  @override
  String get helpWorkflowStep2Bullet3 =>
      'Stylometric analysis (20% weight): semantic fluency, repeated sentence patterns, transition-word usage — the most explainable, easiest to understand \"why\".';

  @override
  String get helpWorkflowStep2Bullet4 =>
      'Adversarial defense (15% weight): detects text that has been washed through a paraphrasing tool (e.g. QuillBot, Undetectable.ai).';

  @override
  String get helpWorkflowStep2Bullet5 =>
      'Report-writing LLM (optional): once installed, report text is dynamically written by an on-device LLM; without it, the app falls back to a fixed template — analysis itself is unaffected.';

  @override
  String get helpWorkflowStep2Bullet6 =>
      'You can individually enable/disable engines and adjust family weight ceilings in Settings. Actual weight is reduced when a model is unvalidated for the document\'s language or domain, has weak calibration, or covers too little text. Correlated engines are merged within one evidence family and cannot multiply the same signal.';

  @override
  String get helpWorkflowStep3Title => 'Adding content';

  @override
  String get helpWorkflowStep3Body =>
      'Three ways in: paste text directly, recognise an image with OCR, or import a document (txt / md / pdf / docx / doc / odt). PDF import compares two text-layer parsers and discards garbled output; scanned PDFs are recognised page by page when OCR is available. When you import, the filename appears under the input heading and on its own line in the report title; when you paste or type, it stays blank.\n\nOCR prefers the local server you configure, and only uses the cloud fallback if you supply a Gemini API key yourself.';

  @override
  String get helpWorkflowStep4Title => 'Running analysis';

  @override
  String get helpWorkflowStep4Body =>
      'Tap \"Start Detection\" and the enabled engines run with live progress shown on screen. Desktop browsers may run more work in parallel; iOS Web uses sequential execution and model release to avoid tab reloads. If non-native writing characteristics are detected, ESL bias correction is applied automatically (can be turned off in Settings). You can stop a running analysis at any time from the toolbar; the document text is kept, but unfinished results are not saved.';

  @override
  String get helpWorkflowStep5Title => 'Viewing & exporting results';

  @override
  String get helpWorkflowStep5Body =>
      'Import, live four-engine progress, and the complete report now remain in one situation-center workspace. Switch among Command grid, Mission timeline, and Evidence canvas at any time without restarting analysis; Command grid is the default. The result includes the verdict, AI probability, confidence, elapsed time, sentence evidence, engine contributions, link checks, and citation checks. You can export PDF, CSV, JSON, or PNG, and every result is saved to local History.';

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
  String get helpWorkflowStep1ChipOnboarding => 'First launch';

  @override
  String get helpWorkflowStep1ChipModelManager => 'Model management';

  @override
  String get helpWorkflowStep1ChipUpdateCheck => 'Auto update check';

  @override
  String get helpWorkflowStep2ChipTransformer => 'Transformer (40%)';

  @override
  String get helpWorkflowStep2ChipStatistics => 'Statistical analysis (25%)';

  @override
  String get helpWorkflowStep2ChipStylometry => 'Stylometry (20%)';

  @override
  String get helpWorkflowStep2ChipAdversarial => 'Adversarial defense (15%)';

  @override
  String get helpWorkflowStep2ChipReportLlm => 'Report LLM (optional)';

  @override
  String get helpWorkflowStep3ChipPaste => 'Paste text';

  @override
  String get helpWorkflowStep3ChipImageOcr => 'Image OCR';

  @override
  String get helpWorkflowStep3ChipImportFormats =>
      'PDF / DOCX / DOC / ODT / TXT / MD';

  @override
  String get helpWorkflowStep3ChipCodeFormulaIsolation =>
      'Code/formula isolation';

  @override
  String get helpWorkflowStep4ChipEnsemble => 'Four-engine ensemble';

  @override
  String get helpWorkflowStep4ChipLiveProgress => 'Live progress';

  @override
  String get helpWorkflowStep4ChipEslCorrection => 'ESL writing correction';

  @override
  String get helpWorkflowStep4ChipStoppable => 'Stop anytime';

  @override
  String get helpWorkflowStep5ChipOverviewGauge => 'AI overview gauge';

  @override
  String get helpWorkflowStep5ChipSentenceHeatmap => 'Sentence heatmap';

  @override
  String get helpWorkflowStep5ChipCitationVerification =>
      'Citation verification';

  @override
  String get helpWorkflowStep5ChipExportFormats =>
      'PDF / CSV / JSON / PNG export';

  @override
  String get helpTuningTitle =>
      'Model download & tuning walkthrough (no experience needed)';

  @override
  String get helpTuningStep1Title => 'Open Model Management';

  @override
  String get helpTuningStep1Body =>
      'From the full Settings page or the right-side settings panel on wide screens, open \"AI Model Management\" to download, update, activate, or remove local models.';

  @override
  String get helpTuningStep2Title => 'Pick a model for your device';

  @override
  String get helpTuningStep2Body =>
      'The screen automatically suggests a suitable model tier based on your device\'s capability (RAM, CPU cores), and lists every available variant for each role (multilingual classifier / statistical analysis / adversarial defense / report LLM).';

  @override
  String get helpTuningStep3Title => 'Download & apply';

  @override
  String get helpTuningStep3Body =>
      'Tap \"Download\" next to the model you want and wait for it to finish — the first model you download is automatically set active. If you have multiple variants installed, tap \"Set active\" to switch anytime; tap the trash icon to remove a model you no longer need to free up space.';

  @override
  String get helpTuningStep4Title => 'Updating a model';

  @override
  String get helpTuningStep4Body =>
      'When a new version becomes available, \"AI Model Management\" and the settings gear icon show a badge — come back to this screen to see and download the update (the previously installed version is kept unless you remove it manually).';

  @override
  String get helpTuningStep5Title => 'Advanced: importing a custom model';

  @override
  String get helpTuningStep5Body =>
      'If you already have, or have fine-tuned, a compatible .onnx model elsewhere, you can import it via \"Settings → Custom ONNX model import & test\" — you\'ll need to provide the model file, its matching tokenizer configuration (or choose \"none\"), and the AI class index. Before importing, the app automatically checks whether this exact file was already imported, to avoid accidental duplicates. You can also adjust engine weights from Settings.';

  @override
  String get helpOfficialLinksTitle => 'Official model download links';

  @override
  String get helpOfficialLinksHint =>
      'Tapping an item opens that model\'s official page in your system browser.';

  @override
  String get helpLinkRoleTransformer =>
      'Multilingual AI classifier (Transformer, 40% weight)';

  @override
  String get helpLinkRoleStatistical =>
      'Perplexity statistical model (Statistical, 25% weight)';

  @override
  String get helpLinkRoleAdversarial =>
      'Adversarial paraphrase-detection model (Adversarial, 15% weight)';

  @override
  String get helpLinkRoleLlm => 'Report-writing LLM (optional)';

  @override
  String get privacyAppBarTitle => 'Privacy Policy';

  @override
  String privacyPlatformTitle(String platform) {
    return '$platform Privacy Policy';
  }

  @override
  String privacyLastUpdated(String date) {
    return 'Last updated: $date';
  }

  @override
  String get privacyIosOverview1 =>
      'OmniTrace does not collect any data linked to your identity, and does not use any data for tracking, so it does not require App Tracking Transparency (ATT) permission.';

  @override
  String get privacyIosOverview2 =>
      'This app uses the system file picker to access files or images you actively choose; it cannot access files you haven\'t selected (enforced by the iOS App Sandbox).';

  @override
  String get privacyAndroidOverview1 =>
      'OmniTrace does not collect personal data and does not share user data with any third party.';

  @override
  String get privacyAndroidOverview2 =>
      'This app only accesses storage when you actively choose to import a file or image; it does not scan or access other files in the background.';

  @override
  String get privacyMacosOverview1 =>
      'OmniTrace runs under macOS App Sandbox and can only access files you actively selected via the system file dialog (files.user-selected.read-write) — it cannot browse or access any other files or folders on its own.';

  @override
  String get privacyMacosOverview2 =>
      'Network access (network.client) is used only for the necessary connections listed below.';

  @override
  String get privacyWindowsOverview1 =>
      'OmniTrace is a standalone desktop app; data is stored in your local user folder (e.g. AppData/Documents) and is never synced to the cloud.';

  @override
  String get privacyWindowsOverview2 =>
      'This app only accesses files you actively choose to import; it does not scan other files in the background.';

  @override
  String get privacyDataHandling1 =>
      'OmniTrace has no user accounts, requires no sign-in, and contains no advertising or third-party tracking SDKs of any kind.';

  @override
  String get privacyDataHandling2 =>
      'Any text you type, paste, or import is analyzed entirely by on-device AI models on your own device. OmniTrace does not upload document text to its own server or to a third-party AI-detection service.';

  @override
  String get privacyDataHandling3 =>
      'Analysis results and history are stored only in this app\'s private folder on your device; a record contains the analyzed text, scores, time, and the source file name when a document was imported. Clearing history in the app or deleting the app removes this data. OmniTrace keeps no copy.';

  @override
  String get privacyNetworkIntro =>
      'This app\'s core AI detection runs entirely on-device, but the following optional or supporting features require network access:';

  @override
  String get privacyNetwork1 =>
      '1. Model catalog and downloads: connects to GitHub Releases / Hugging Face to download the detection models you choose. It only downloads and never uploads user data. Because downloaded models can always be fetched again, they are excluded from iCloud and device backups.';

  @override
  String get privacyNetwork2 =>
      '2. Model update check: on launch, the app connects to compare version numbers only, used to indicate whether a new version is available.';

  @override
  String get privacyNetwork3 =>
      '3. Hyperlink & citation authenticity verification: on by default and can be turned off in Settings. When enabled, detected URLs, DOI values, or individual citation fields (author, title, year, and venue) are sent to the target website and/or Crossref, OpenAlex, DataCite, Semantic Scholar, Europe PMC/PubMed/AGRICOLA, ERIC, DOAJ, and recognizable publisher catalogs. The rest of the document is not sent. Google Scholar receives a citation query only when you press its manual lookup button.';

  @override
  String get privacyNetwork4 =>
      '4. Text recognition (OCR): uses the operating system\'s built-in engine (Apple Vision on iOS / iPadOS / macOS, Google ML Kit on Android, Windows.Media.Ocr on Windows). Images and the recognized text are processed on your device and are never uploaded. On Android, ML Kit may send usage statistics that contain no image or text content, under Google\'s terms.';

  @override
  String get privacyRightsIntro =>
      'You can clear local analysis history anytime in \"History\", or turn off hyperlink/citation verification in \"Settings\", or remove all local data by';

  @override
  String get privacyRemoveIos => 'deleting the app';

  @override
  String get privacyRemoveAndroid => 'uninstalling the app';

  @override
  String get privacyRemoveMacos => 'moving the app to the Trash';

  @override
  String get privacyRemoveWindows => 'uninstalling the app';

  @override
  String get privacyDisclaimer =>
      'This page is a privacy explanation OmniTrace wrote to reflect its actual functional behavior, not a lawyer-reviewed formal legal document; for a formal compliance review under the laws of your region, please consult independent legal counsel.';

  @override
  String get privacyPurchaseApple =>
      'Purchases and trial: on iPhone, iPad and Mac, the 7-day trial and the one-time Pro purchase are handled by the App Store. Apple manages your payment details; OmniTrace never receives your name, Apple Account or payment data, and only checks the purchase status on your device.';

  @override
  String get privacySectionOverviewIos =>
      'Overview (maps to the App Store Privacy \"Nutrition Label\")';

  @override
  String get privacySectionOverviewAndroid =>
      'Overview (maps to Google Play\'s \"Data Safety\" disclosure)';

  @override
  String get privacySectionOverviewMacos =>
      'Overview (App Sandbox permissions)';

  @override
  String get privacySectionOverviewWindows => 'Overview';

  @override
  String get privacySectionDataHandling => 'How we handle your data';

  @override
  String get privacySectionNetwork => 'Necessary network connections';

  @override
  String get privacySectionRights => 'Your rights';

  @override
  String get privacyGenericPlatformName => 'This platform';

  @override
  String settingsVersionSubtitle(String version, String build) {
    return 'Version $version (Build $build) · Local-first private detection engine';
  }

  @override
  String get webOcrSettingsTitle => 'Web OCR settings';

  @override
  String get webOcrPurpose =>
      'Recognize printed or handwritten text in an uploaded image before analysis.';

  @override
  String get webOcrGeminiKeyTitle => 'Gemini API key (optional)';

  @override
  String get webOcrGetKeyButton => 'Get a key';

  @override
  String get webOcrGeminiDescription =>
      'Used only when the local OCR server is unavailable. The key is saved in this browser.';

  @override
  String get webOcrLocalServerTitle => 'Local OCR server (recommended)';

  @override
  String get webOcrLocalServerDescription =>
      'Runs OCR on your computer with Apple Vision on macOS or Windows OCR on Windows. Enter the local endpoint below.';

  @override
  String get webOcrSetupGuideButton => 'Beginner setup guide';

  @override
  String get webOcrPriorityTitle => 'Recognition order';

  @override
  String get webOcrPriorityDescription =>
      '1. Local OCR server when a URL is set\n2. Gemini when an API key is set\n3. A specific diagnostic message when neither path succeeds';

  @override
  String get webOcrSetupGuideTitle => 'Set up the local OCR server';

  @override
  String get webOcrSetupGuideBody =>
      '1. Select Open OCR project below.\n2. macOS: download setup_and_run_ocr.sh, open Terminal, and run: bash ~/Downloads/setup_and_run_ocr.sh\n3. Windows: download setup_and_run_ocr.bat, then double-click it and allow the requested installation.\n4. Wait until the installer says OCR is ready. It will also configure automatic startup.\n5. Return here, enter http://127.0.0.1:5001/ocr, and select Test connection.\n6. Open Image OCR and choose a clear image to confirm text recognition.\n\nThe browser and OCR server must run on the same computer for 127.0.0.1 to work. If testing fails, check that the installer completed, port 5001 is not blocked, and the URL ends with /ocr.';

  @override
  String get webOcrOpenProjectButton => 'Open OCR project';

  @override
  String get webOcrTestServerButton => 'Test connection';

  @override
  String get webOcrTestServerMissingUrl =>
      'Enter the local OCR server URL first.';

  @override
  String get webOcrTestServerSuccess =>
      'Local OCR server is running and ready.';

  @override
  String get webOcrTestServerFailure =>
      'Could not reach the local OCR server. Open the setup guide and check the installer, firewall, and URL.';

  @override
  String get workspaceModeSectionTitle => 'Workspace mode';

  @override
  String get workspaceModeSectionSubtitle =>
      'Choose how source, live analysis, and final evidence share one workspace.';

  @override
  String get workspaceModeOriginal => 'Original layout';

  @override
  String get workspaceModeCommandGrid => 'Command grid';

  @override
  String get workspaceModeTimeline => 'Mission timeline';

  @override
  String get workspaceModeEvidence => 'Evidence canvas';

  @override
  String get workspaceModeTooltip => 'Switch workspace mode';

  @override
  String get workspaceMoreMenuTooltip => 'More options';

  @override
  String get workspaceLanguageMenuTitle => 'Language';

  @override
  String get workspaceStageImport => 'Import';

  @override
  String get workspaceStageParse => 'Parse';

  @override
  String get workspaceStageAnalyze => 'Four-engine analysis';

  @override
  String get workspaceStageVerify => 'Verification';

  @override
  String get workspaceStageReport => 'Report';

  @override
  String get workspaceLiveFindings => 'Live findings';

  @override
  String get workspaceTelemetry => 'Analysis telemetry';

  @override
  String get workspaceDocument => 'Document workspace';

  @override
  String get workspaceOverallProgress => 'Overall progress';

  @override
  String workspaceProgressStatusSummary(
    Object current,
    Object stage,
    Object total,
  ) {
    return 'Step $current/$total · $stage';
  }

  @override
  String get workspaceWaiting => 'Waiting for a document';

  @override
  String get workspaceAnalyzing => 'Analysis in progress';

  @override
  String get workspaceAnalysisComplete => 'Analysis complete';

  @override
  String workspaceAnalysisActivity(
    Object done,
    Object engines,
    Object seconds,
    Object total,
  ) {
    return '$done/$total modules complete · ${seconds}s elapsed · Running: $engines';
  }

  @override
  String workspaceAnalysisSlow(Object seconds) {
    return 'Analysis is still running and the interface is responsive. No module completed in the last ${seconds}s; large documents or local models may take longer.';
  }

  @override
  String get workspaceAnalysisFailed =>
      'Analysis stopped unexpectedly. Please retry or check the model settings.';

  @override
  String get workspaceNewAnalysis => 'New analysis';

  @override
  String get workspaceStopAnalysis => 'Stop analysis';

  @override
  String get workspaceStopAnalysisTitle => 'Stop the current analysis?';

  @override
  String get workspaceStopAnalysisBody =>
      'The analysis is still running. The document text will be kept, but unfinished results will not be saved.';

  @override
  String get workspaceAnalysisStopped =>
      'Analysis stopped. The document text remains in the workspace.';

  @override
  String get workspaceSelectedEvidence => 'Selected evidence';

  @override
  String get workspaceNoEvidence =>
      'Sentence evidence appears here as each engine completes.';

  @override
  String workspacePreliminaryVerdict(int percent) {
    return 'Preliminary AI evidence index: $percent/100';
  }

  @override
  String get workspaceSentenceSignalTooltip =>
      'The percentage is this sentence\'s own model score, not the document verdict. Higher means the wording looks more AI-generated. A low score only means the model saw no AI traits in this sentence; it is not evidence of human writing. Numbers marked “not counted” come from an engine that did not reach its evidence threshold. The final report combines the engines with their weights.';

  @override
  String get workspaceSentenceSignalHeader => 'AI signal per sentence';

  @override
  String get workspaceSentenceColumnHeader => 'Sentence';

  @override
  String get workspaceAiEvidenceIndexShort => 'index';

  @override
  String reportEngineRelationshipNoEvidence(String engine, int weight) {
    return '$engine found no evidence this time, so it did not take part in the vote (role weight $weight%). This means it spotted no AI traces on its own axis — not that it considers the text human-written.';
  }

  @override
  String reportEngineRelationshipDirectionalOnly(String engine, int weight) {
    return '$engine found only a weak directional signal. It is discounted for screening and does not count as threshold-qualified evidence (role weight cap $weight%).';
  }

  @override
  String telemetrySummarySingleSource(String engine) {
    return 'Only $engine produced a usable direction; the other engines turned up nothing this time. The conclusion rests on a single analysis axis, so treat its confidence accordingly.';
  }

  @override
  String telemetrySummarySilentEngines(int count) {
    return '$count further engine(s) ran but formed no directional signal, and were excluded so that \'nothing to report\' is not miscounted as \'looks human-written\'.';
  }

  @override
  String get engineReasonPplUncalibratedLanguage =>
      'Perplexity was not used for this document: the perplexity model (DistilGPT2) was trained on English only, and on Chinese, Japanese or Korean text it measures byte predictability rather than language predictability. Measured on labelled data, it separates human from AI writing in those languages 0% of the time, so counting it would only manufacture false positives.';

  @override
  String settingsCalibrationByLanguage(String breakdown) {
    return 'Baseline by language: $breakdown';
  }

  @override
  String settingsCalibrationLegacySamples(int count) {
    return '$count earlier sample(s) carry no language tag and cannot join any language\'s baseline — the original text is not kept, so the language cannot be recovered after the fact. They will be replaced as new documents are analysed.';
  }

  @override
  String engineRoutedToBetterVariant(String variant, String language) {
    return 'Routed to “$variant” for this document: the variant you selected is not validated for $language, and this one is.';
  }

  @override
  String engineLanguageNotValidated(String variant, String language) {
    return '“$variant” is a multilingual model but has not been validated on $language, so treat its score as weaker evidence than a validated one.';
  }

  @override
  String engineLanguageUnsupported(String variant, String language) {
    return '“$variant” does not cover $language. Its score is shown for reference only and should not be read as evidence either way.';
  }

  @override
  String get engineReasonPplLanguageUndetermined =>
      'Perplexity was not used: the language of this document could not be determined, so there is no calibrated threshold to compare against. Guessing a language would mean applying the wrong scale — the mistake this check exists to prevent.';

  @override
  String engineReasonPplNoCalibrationForModel(String model, String language) {
    return 'Perplexity was not used: the model in use (“$model”) has no measured threshold for $language yet. Its raw value carries no meaning without a calibrated scale, so it is left out rather than guessed at.';
  }

  @override
  String engineReasonPplSkippedConstrainedWeb(int sizeMb) {
    return 'iOS browser memory limit: skipped the large perplexity model (~$sizeMb MB) and used local statistical features to avoid a reload during analysis.';
  }

  @override
  String get inputNoEditingRecordHint =>
      'This format carries no editing record. PDFs, images and pasted text hold no history of how they were written, so the analysis rests entirely on text statistics. If you can obtain the original .docx, .odt or .doc, its editing history is far stronger evidence — and unlike text statistics, it does not weaken as language models improve.';

  @override
  String get reportLowScoreNotProofOfHuman =>
      'A low score is not confirmation that a person wrote this. With no origin evidence available, this verdict rests only on text statistics, which reliably flag formulaic writing but not well-written output from current-generation models.';

  @override
  String get reportProvenanceContradictsLowScore =>
      'The file\'s own editing record contradicts this low score. Origin evidence does not weaken as language models improve, whereas text statistics cannot identify well-written output from current-generation models. Read the origin evidence below before drawing any conclusion from the score above.';

  @override
  String provenanceSignalConcentratedBatch(
    int paragraphs,
    int total,
    int percent,
  ) {
    return '$paragraphs of $total paragraphs share a single editing batch and carry $percent% of the words — consistent with that block being written or pasted in one sitting, even though the file has other editing batches.';
  }

  @override
  String provenanceSignalAiGenerator(String name) {
    return 'The file declares it was produced by an AI writing tool: “$name”. This is the file stating its own origin, not a guess from writing style.';
  }

  @override
  String provenanceSignalProgrammatic(int words) {
    return '$words words of content with no editing batches (RSID) and no editing time: the file was generated in one pass by a program or export, not typed in a word processor. Exports and converters do this too, so it is only supporting evidence.';
  }

  @override
  String findingEvasionDetected(int count) {
    return '$count character-level evasion marks were found (zero-width characters, look-alike letters, or direction controls). Ordinary writing tools do not produce these — someone processed the text to defeat detection.';
  }

  @override
  String findingCitationsNotFound(int notFound, int total) {
    return '$notFound of $total cited works could not be found in any of the reference databases checked. Fabricated citations are a behaviour of language models, and unlike writing style, whether a paper exists is a verifiable fact.';
  }

  @override
  String findingCitationsAllVerified(int total) {
    return 'All $total cited works were located in public reference databases.';
  }

  @override
  String findingEditingRecordNormal(int minutes, int revisions) {
    return 'The file records $minutes minutes of editing across $revisions saves, which is consistent with the text having been written in this document.';
  }

  @override
  String findingPublicationPredatesGenerativeAi(String doi, int year) {
    return 'Source DOI $doi matches this document and was registered in $year, before modern generative-AI writing systems.';
  }

  @override
  String findingPublicationIdentityMismatch(String doi) {
    return 'Source DOI $doi resolves, but its registered title does not match this document. Verify the document identity before relying on it.';
  }

  @override
  String get integratedStabilityUnavailable =>
      'Segment stability unavailable · no sentence-level evidence voted';

  @override
  String get integratedNeutralBaseline =>
      'No authorship-specific evidence strong enough for escalation was found. The result shown is the best directional screening available, not a claim that AI and human evidence are evenly split.';

  @override
  String get reportVerifiableFindingsTitle => 'What can be verified';

  @override
  String get reportVerifiableFindingsSubtitle =>
      'Each item below can be checked independently. Unlike a probability, these do not weaken as language models improve.';

  @override
  String get aiSignalInventoryTitle => 'AI signal inventory';

  @override
  String get aiSignalInventorySubtitle =>
      'Every AI-related signal captured in this analysis, listed one by one with its category, strength, role in the verdict and where it was found, so each item can be checked against the original file or text.';

  @override
  String get aiSignalInventoryEmpty =>
      'No AI signal was captured in this analysis. This does not mean the document was necessarily written by a person.';

  @override
  String aiSignalInventoryCount(int count) {
    return '$count signal(s)';
  }

  @override
  String get aiSignalColumnCategory => 'Category';

  @override
  String get aiSignalColumnSignal => 'Signal';

  @override
  String get aiSignalColumnStrength => 'Strength';

  @override
  String get aiSignalColumnRole => 'Role in verdict';

  @override
  String get aiSignalColumnLocation => 'Location';

  @override
  String get aiSignalLocationBody => 'Body text';

  @override
  String get aiSignalLocationSentences => 'Sentence analysis';

  @override
  String get aiSignalLocationReferences => 'References';

  @override
  String aiSignalEngineStatement(String engine, int percent, String reasons) {
    return '$engine scores $percent% AI. Reasons: $reasons';
  }

  @override
  String aiSignalSentencesFlagged(int count, int threshold, String sentences) {
    return '$count sentence(s) reach the $threshold% AI threshold in the neural models: sentence $sentences';
  }

  @override
  String aiSignalPatternStatement(String pattern, int count, String sentences) {
    return '$pattern: in $count sentence(s) (sentence $sentences)';
  }

  @override
  String get aiSignalCategoryFileNative => 'Native AI trace in the file';

  @override
  String get aiSignalCategoryConcealment => 'Laundering / forgery trace';

  @override
  String get aiSignalCategoryEvasion => 'Evasion characters';

  @override
  String get aiSignalCategoryTextEngine => 'Text engine';

  @override
  String get aiSignalCategorySentence => 'Sentence-level pattern';

  @override
  String get aiSignalCategoryProcess => 'Writing-process anomaly';

  @override
  String get aiSignalCategorySource => 'Source integrity';

  @override
  String get aiSignalCategoryInformational => 'Informational';

  @override
  String get aiSignalStrengthStrong => 'Strong';

  @override
  String get aiSignalStrengthNotable => 'Notable';

  @override
  String get aiSignalStrengthInfo => 'Info';

  @override
  String get aiSignalRoleIdentity =>
      'Authorship evidence: can establish the AI direction on its own';

  @override
  String get aiSignalRoleStrengthens => 'Strengthens an existing AI direction';

  @override
  String get aiSignalRoleConcealment =>
      'Strengthens the AI direction; the editing record no longer counts as evidence of human writing';

  @override
  String get aiSignalRoleVetoesHuman =>
      'The editing record no longer counts as evidence of human writing; does not push toward AI';

  @override
  String get aiSignalRoleTextInference =>
      'Statistical text inference, counted through evidence fusion';

  @override
  String get aiSignalRoleEvasion =>
      'Deliberate evasion; weak support only when the text engines already show AI signals';

  @override
  String get aiSignalRoleSourceQuality =>
      'Source quality; not counted in the authorship verdict';

  @override
  String get aiSignalRoleInformational => 'For reference only; not counted';

  @override
  String findingBulkPaste(int characters) {
    return 'A single paste of $characters characters was recorded while this text was being entered. A language model cannot fake how text arrives in an editor — this block was not typed here.';
  }

  @override
  String findingWrittenInApp(int minutes, int deleted) {
    return 'The text was typed in this app over $minutes minutes, with $deleted characters revised along the way. Writing that happens here leaves a record no language model can reproduce.';
  }

  @override
  String get evidenceMatrixTitle => 'Multi-evidence assessment';

  @override
  String get evidenceMatrixSubtitle =>
      'Six axes are shown separately. Only authorship-specific evidence affects the author verdict; coverage shows what could be examined.';

  @override
  String evidenceMatrixCoverage(int available, int total) {
    return 'Evidence coverage: $available of $total axes';
  }

  @override
  String get evidenceAxisText => 'Text-generation traces';

  @override
  String get evidenceAxisTextNote =>
      'Probabilistic patterns from the four local detectors';

  @override
  String get evidenceAxisProcess => 'Writing process';

  @override
  String get evidenceAxisProcessNote =>
      'Typing, revision and paste events recorded without storing their content';

  @override
  String get evidenceAxisOrigin => 'Document origin';

  @override
  String get evidenceAxisOriginNote =>
      'Editing time, saves and DOCX/ODT/RSID metadata';

  @override
  String get evidenceAxisSources => 'Claim and source integrity';

  @override
  String get evidenceAxisSourcesNote =>
      'Checkable claims, citation anchors and bibliographic verification';

  @override
  String get evidenceStateUnavailable => 'Unavailable';

  @override
  String get evidenceStateInconclusive => 'Inconclusive';

  @override
  String get evidenceStateReassuring => 'Consistent';

  @override
  String get evidenceStateConcern => 'Review';

  @override
  String get evidenceStrengthNone => 'No evidence';

  @override
  String get evidenceStrengthLimited => 'Limited';

  @override
  String get evidenceStrengthModerate => 'Moderate';

  @override
  String get evidenceStrengthStrong => 'Strong';

  @override
  String get evidenceMatrixTextOnlyWarning =>
      'Only the text-pattern axis was available. Current-generation AI can imitate human prose, so this report cannot establish authorship from the score alone.';

  @override
  String get evidenceMatrixStrongConcern =>
      'At least one independent axis contains a strong review signal. Inspect that evidence before relying on the text score.';

  @override
  String findingUnsupportedClaims(int unsupported, int total) {
    return '$unsupported of $total checkable claims contain numbers, comparisons or research attributions without a source anchor in the same sentence. This does not prove they are false, but identifies the claims that need verification first.';
  }

  @override
  String get integratedAssessmentTitle => 'Integrated authorship assessment';

  @override
  String get integratedInsufficientEvidence =>
      'No quantifiable authorship signal';

  @override
  String get integratedLikelyAi => 'More likely AI-generated';

  @override
  String get integratedLikelyMixed => 'More likely human-AI mixed';

  @override
  String get integratedLikelyHuman => 'More likely not AI-generated';

  @override
  String get integratedBalanced => 'No clear AI-dominant signal detected';

  @override
  String get integratedPreliminaryAi => 'Currently leans AI, near the boundary';

  @override
  String get integratedPreliminaryHuman =>
      'Currently leans human, near the boundary';

  @override
  String integratedLikelihoodLabel(int percent) {
    return 'AI evidence index: $percent/100';
  }

  @override
  String get integratedLikelihoodUnavailable =>
      'AI evidence index: not estimable';

  @override
  String integratedTextScoreLabel(int percent) {
    return 'Fused text-evidence score: $percent%';
  }

  @override
  String integratedConfidenceLabel(String confidence) {
    return 'Confidence: $confidence';
  }

  @override
  String get integratedConfidenceLow => 'Low';

  @override
  String get integratedConfidenceModerate => 'Moderate';

  @override
  String get integratedConfidenceHigh => 'High';

  @override
  String integratedEvidenceSufficiency(int percent, String tier) {
    return 'Evidence sufficiency: $percent/100 · $tier';
  }

  @override
  String get integratedIncompleteModelWarning =>
      'Core text engines did not fully participate. This is a low-coverage screening result and should not be compared directly with a complete model analysis. Complete the recommended analysis models in Model Management; if they are already installed, check tokenizer support, missing files, or Web/ONNX Runtime compatibility.';

  @override
  String get integratedEvidenceTierScreening => 'preliminary screening';

  @override
  String get integratedEvidenceTierReference => 'reference-level';

  @override
  String get integratedEvidenceTierStrong => 'well supported';

  @override
  String integratedBoundaryAi(int index, int gap) {
    return 'Index $index is only a weak AI-side direction and remains $gap points below the 60-point escalation line. It has not established AI authorship.';
  }

  @override
  String integratedBoundaryHuman(int index, int gap) {
    return 'Index $index leans human and remains $gap points below the 60-point AI escalation line, but the limited evidence cannot rule out AI assistance.';
  }

  @override
  String integratedEvidenceCoverage(int families, int coverage) {
    return 'Directional signal families: $families/4 · applicability coverage $coverage%';
  }

  @override
  String get integratedEvidenceGatePassed => 'AI evidence gate: passed';

  @override
  String get integratedEvidenceGateNotPassed =>
      'AI evidence gate: not passed · directional screening only';

  @override
  String integratedQualifiedWarning(String reason) {
    return '$reason The system still gives the most likely direction, but confidence is reduced; treat it as a screening result, not proof.';
  }

  @override
  String get integratedIndexCaveat =>
      'The separate AI evidence gate indicates whether independent support is strong enough for escalation. Citation quality, paste behavior, and suspicious metadata cannot independently produce an AI verdict. This is an evidence score, not a calibrated statistical probability.';

  @override
  String get reportTextEngineSignalExplanation =>
      'These bars show diagnostic signals from the four text engines. Related engines are merged by family, including conservatively discounted human-side classifier output, before language/domain applicability and calibration reliability are applied. The direction answers which explanation is better supported; the separate AI evidence gate answers whether support is strong enough for escalation.';

  @override
  String reportSynthesisTextScoreContext(int percent) {
    return 'Fused text-evidence score: $percent%. This is one input to the integrated assessment, not a second verdict.';
  }

  @override
  String reportSynthesisStrongestTextSignal(String label, int percent) {
    return 'Strongest text-engine signal: $label ($percent%). It can influence the text-model score but cannot override the integrated assessment by itself.';
  }

  @override
  String composerTextScoreThresholdReached(
    int aiPercent,
    int thresholdPercent,
  ) {
    return 'The fused text-evidence score is $aiPercent%, reaching the $thresholdPercent% diagnostic marker. This is a text-signal observation only; the integrated assessment above remains the report\'s authorship direction.';
  }

  @override
  String composerTextScoreThresholdNotReached(
    int aiPercent,
    int thresholdPercent,
  ) {
    return 'The fused text-evidence score is $aiPercent%, below the $thresholdPercent% diagnostic marker. Missing that marker is not evidence of human authorship; the integrated assessment above remains the report\'s authorship direction.';
  }

  @override
  String telemetryIntegratedVerdict(
    String direction,
    int percent,
    String confidence,
  ) {
    return 'After weighting the available evidence, the document is “$direction” (AI evidence index $percent/100, $confidence confidence).';
  }

  @override
  String telemetryIntegratedUnavailable(String direction, String confidence) {
    return 'The available modules did not produce a quantifiable authorship direction (“$direction”, $confidence confidence); no numeric index was issued.';
  }

  @override
  String integratedStabilityLabel(int percent, int lower, int upper) {
    return 'Segment stability $percent% · interval $lower–$upper%';
  }

  @override
  String integratedInputQualityLabel(int percent) {
    return 'Input extraction quality: $percent%';
  }

  @override
  String integratedCalibrationLabel(String value, int count) {
    return 'Matched local baseline: p=$value · n=$count';
  }

  @override
  String analysisReadinessLabel(String level) {
    return 'Pre-analysis confidence baseline: $level';
  }

  @override
  String get analysisReadinessShortText => 'more text needed';

  @override
  String get analysisReadinessFewSentences => 'too few segments';

  @override
  String get analysisReadinessCoreModel => 'core classifier unavailable';

  @override
  String get analysisReadinessFewEngines => 'fewer than two engines enabled';

  @override
  String get analysisReadinessExtraction => 'extraction quality is limited';

  @override
  String get analysisReadinessBaseline => 'no matched local baseline';

  @override
  String get ocrChipLocalVerified => 'Local OCR (verified)';

  @override
  String get ocrChipLocalUntested => 'Local OCR (untested)';

  @override
  String get ocrChipGeminiVerified => 'Gemini (verified)';

  @override
  String get ocrChipGeminiUntested => 'Gemini (untested)';

  @override
  String get ocrChipNone => 'OCR engine: not configured';

  @override
  String ocrErrorLocalServerReported(String detail) {
    return 'Local OCR server reported an error: $detail';
  }

  @override
  String get ocrErrorLocalServerFormat =>
      'The local OCR server returned an incompatible response format; expected an array of text blocks, results[].text, or text.';

  @override
  String get ocrErrorNoTextDetected =>
      'OCR finished, but no usable text was found in the image.';

  @override
  String ocrErrorLocalServerStatus(String status, String detail) {
    return 'Local OCR server returned HTTP $status: $detail';
  }

  @override
  String ocrErrorLocalUnreachable(String detail) {
    return 'Could not reach the local OCR server, or the request timed out: $detail';
  }

  @override
  String get ocrErrorNotConfigured =>
      'OCR is not set up yet. Add a Gemini API key in settings, or enter a local OCR server URL.';

  @override
  String get ocrErrorGeminiNoParsableText =>
      'Gemini responded, but the response contained no readable text.';

  @override
  String get ocrErrorGeminiRateLimited =>
      'Gemini OCR hit a rate or quota limit (429). Try again later, or switch to a local OCR server.';

  @override
  String ocrErrorGeminiBadRequest(String detail) {
    return 'Gemini OCR rejected the request (400): $detail';
  }

  @override
  String get ocrErrorGeminiUnauthorized =>
      'The Gemini API key is invalid or unauthorised (401). Please paste a valid key again.';

  @override
  String ocrErrorGeminiHttpFailed(String status, String detail) {
    return 'Gemini OCR failed (HTTP $status): $detail';
  }

  @override
  String ocrErrorGeminiException(String detail) {
    return 'Gemini OCR could not connect or parse the response: $detail';
  }

  @override
  String get ocrErrorNoImageData =>
      'No image data was received. Please pick the image again; if it still fails, the browser may not be providing file bytes.';

  @override
  String ocrErrorGeminiKeyInvalid(String status) {
    return 'The Gemini API key is invalid or unauthorised (HTTP $status).';
  }

  @override
  String ocrErrorGeminiTestFailed(String status) {
    return 'Gemini API connection test failed (HTTP $status).';
  }

  @override
  String ocrErrorGeminiTestException(String detail) {
    return 'Gemini API connection test failed: $detail';
  }

  @override
  String get ocrErrorNativePluginNoPing =>
      'The native OCR plugin on this platform did not respond to a ping.';

  @override
  String get ocrErrorNativePluginMissing =>
      'No native OCR plugin is registered on this platform.';

  @override
  String ocrErrorNativeCheckFailed(String detail) {
    return 'Checking the native OCR plugin failed: $detail';
  }

  @override
  String ocrErrorNativeFailed(String detail) {
    return 'Native OCR failed: $detail';
  }

  @override
  String get settingsEngineLlmTitle => 'Report-writing LLM';

  @override
  String get modelNameGemma2Llm => 'Gemma 2 · 2B Instruct (Q4_K_M)';

  @override
  String get firstRunModelListTitle => 'Models to download';

  @override
  String get firstRunModelOptionalReason =>
      'Optional — report wording only; does not affect detection results';

  @override
  String get firstRunModelStorageReason =>
      'May not fit in the browser’s available storage';

  @override
  String firstRunModelRamReason(String ramGb) {
    return 'Needs $ramGb GB RAM — more than this device reports';
  }

  @override
  String firstRunModelSelectionSummary(int count, String size) {
    return '$count selected · $size total';
  }

  @override
  String get firstRunModelConfirm => 'Download selected';

  @override
  String get firstRunModelCancel => 'Cancel';

  @override
  String get firstRunModelManualTitle => 'Downloading models later';

  @override
  String get firstRunModelManualBody =>
      'You can download models at any time: open Settings (the gear icon in the top bar) and choose “AI Model Management”. Until then OmniTrace keeps working with its statistical and stylistic engines.';

  @override
  String get commonGotIt => 'Got it';

  @override
  String get publicGuideMenuTitle => 'Public tools and guides';

  @override
  String get publicGuideFreeDetector => 'Free short-text detector';

  @override
  String get publicGuideZhDetector => 'Traditional Chinese detector';

  @override
  String get publicGuideLocalVsCloud => 'Local AI detection vs cloud upload';

  @override
  String get publicGuidePdfLimits => 'PDF AI detection limits';

  @override
  String get publicGuideDocxEvidence => 'DOCX editing history evidence';

  @override
  String get publicGuideLowBurstiness => 'Low burstiness in AI writing';

  @override
  String get publicGuideFakeCitations => 'Fake citations and reference checks';

  @override
  String get analysisPlanTitle => 'Analysis plan';

  @override
  String get analysisPlanSubtitle =>
      'Picks the best-suited model for each engine from the detected language and genre';

  @override
  String get analysisPlanAttention => 'Items need attention';

  @override
  String analysisPlanLanguageLabel(String language) {
    return 'Language: $language';
  }

  @override
  String get analysisPlanLanguageUnknown => 'Undetermined';

  @override
  String get languageNameZh => 'Chinese';

  @override
  String get languageNameEn => 'English';

  @override
  String get analysisPlanMixedScripts => 'Mixed Chinese/English';

  @override
  String get analysisDomainAcademic => 'Academic';

  @override
  String get analysisDomainNews => 'News';

  @override
  String get analysisDomainCreative => 'Creative';

  @override
  String get analysisDomainGeneral => 'General';

  @override
  String get analysisDomainCode => 'Code';

  @override
  String analysisPlanDomainLabel(String domain) {
    return 'Genre: $domain';
  }

  @override
  String analysisPlanFormatLabel(String format) {
    return 'Format: $format';
  }

  @override
  String get analysisPlanFormatPasted => 'Pasted or typed text';

  @override
  String analysisPlanWords(int count) {
    return '$count words';
  }

  @override
  String analysisPlanExtraction(int percent) {
    return 'Extraction quality $percent%';
  }

  @override
  String get routingBasisPinned => 'Model you pinned';

  @override
  String routingBasisMeasuredDomain(String domain, int recall) {
    return 'Chosen from measurements on $domain text (mean recall $recall%, false-positive upper bound ≤ 1%)';
  }

  @override
  String routingBasisMeasuredGeneral(String domain, int recall) {
    return 'No sufficient measurements for $domain text; chosen from general-corpus measurements (mean recall $recall%)';
  }

  @override
  String get routingBasisLanguageOnly =>
      'No comparable measurements; chosen by language coverage only';

  @override
  String get routingBasisLanguageUnknown =>
      'Language undetermined; using the default model';

  @override
  String get routingBasisMixedScripts =>
      'Mixed Chinese/English document; using a multilingual model';

  @override
  String get routingFitPlausible =>
      'Not validated for this language; weaker evidence';

  @override
  String get routingFitUnsupported =>
      'No installed model supports this language; this engine will contribute nothing';

  @override
  String get routingNoModel =>
      'No model installed; this engine will not take part';

  @override
  String routingDomainProbe(String domain, int count, int recall) {
    return 'Only $count probe document(s) for $domain text (recall $recall%); not enough to compare models';
  }

  @override
  String routingSuggestion(String name, String size) {
    return 'Download “$name” ($size): a better fit for this document’s language and genre';
  }

  @override
  String get routingSeeModelManager =>
      'Better-suited models are available in Model management';

  @override
  String get modelListAutoSelectTitle =>
      'Choose models automatically (recommended)';

  @override
  String get modelListAutoSelectSubtitle =>
      'Each document uses the model that fits its language, genre and measured performance; switch to manual to pin one';

  @override
  String get modelListAutoChip => 'Automatic';

  @override
  String get modelListPinnedChip => 'Pinned';

  @override
  String get modelListPinButton => 'Pin this model';

  @override
  String get modelListDefaultChip => 'Default';

  @override
  String provenanceSignalProgrammaticLibrary(String tool) {
    return 'The generator field shows the file was written by the library “$tool”: usually an automated pipeline or an AI service export, not editing in a word processor. Reporting systems and converters do this too, so it is supporting evidence only.';
  }

  @override
  String provenanceSignalGeneratorMismatch(String app) {
    return 'The file claims to come from “$app” but lacks the settings and font table that program always writes: the metadata may have been altered, or another tool borrowed the name.';
  }

  @override
  String provenanceSignalWebPaste(int count) {
    return '$count paragraph(s) or block(s) carry web-paste formatting (such as the “Normal (Web)” style, HTML blocks or web fonts): the content was pasted straight from a web page or chat interface. This does not mean AI, but the text was not typed in this document.';
  }

  @override
  String provenanceSignalChatFont(String font) {
    return 'The text declares the font “$font”, used by AI chat web interfaces; this usually comes from copying straight out of a chat window.';
  }

  @override
  String provenanceSignalChatCitation(int count) {
    return 'The text contains $count citation marker(s) produced by AI chat services (such as “【4†source】”, “citeturn0search3” or “[oaicite:2]”). Only a chat service’s citation system emits these markers, so the text was copied out of an AI conversation.';
  }

  @override
  String provenanceSignalAiReferral(int count) {
    return '$count link(s) carry the AI-search referral tag “utm_source=chatgpt.com”: these references were found through ChatGPT search. This shows how sources were gathered, not who wrote the text.';
  }

  @override
  String provenanceSignalUnregisteredRsids(int count, int total) {
    return '$count of the $total editing sessions (RSIDs) used in the body are missing from the session registry Word keeps in settings.xml: editing sessions appear to have been injected into the body after the fact.';
  }

  @override
  String provenanceSignalTimeExceedsLifetime(int minutes, int lifetime) {
    return 'The file claims $minutes minute(s) of editing, but only $lifetime minute(s) passed between its creation and last save. Editing time cannot exceed the file’s lifetime, so this field was rewritten.';
  }

  @override
  String provenanceSignalSessionsExceedRevisions(int sessions, int revisions) {
    return 'The body has $sessions editing sessions but the file was saved only $revisions time(s). Word starts a new session at each save, so one of the two figures was fabricated.';
  }

  @override
  String provenanceSignalForgedProducer(String producer) {
    return 'The PDF producer “$producer” claims to be macOS/iOS system output, but its format does not match what the system writes (missing build number, or a build number that does not belong to that version): the producer field was rewritten.';
  }

  @override
  String provenanceSignalHollowWordParts(String app) {
    return 'The file claims to be saved by “$app”, but its settings and font table are empty shells (no compatibility settings, no fonts), unlike anything Word writes: the parts were added to pass inspection.';
  }

  @override
  String provenanceSignalStatsMismatch(int declared, int actual) {
    return 'The file declares $declared words, but the body actually has $actual. Word recounts on every save, so the body was rewritten outside Word (for example by an automatic rewriting tool).';
  }

  @override
  String provenanceSignalRunFragmentation(int count, int runs) {
    return '$count of $runs text runs are split or tagged in ways Word never saves (identical adjacent runs, or a revision ID repeated on every run): the text was chopped up by a program to imitate character-by-character revisions.';
  }

  @override
  String provenanceSignalProducerRewritten(String history) {
    return 'An earlier revision kept inside this PDF shows a different producer: $history. The current producer only ever writes whole files, so it was written afterwards by an incremental update.';
  }

  @override
  String provenanceSignalInfoXmpConflict(String producer) {
    return 'The document info claims system or Word output, but the XMP metadata names “$producer” as the producer: one of the two was rewritten.';
  }

  @override
  String get provenanceSignalPdfStructureMismatch =>
      'The PDF claims to be macOS/iOS system output but uses compressed object structures the system never writes: the file was re-saved by another tool after the producer was set.';

  @override
  String provenanceSignalWebStyleResidue(int count) {
    return 'The style sheet defines $count web-paste style(s) (such as “Normal (Web)”) that the body no longer uses: content was pasted from a web page and later reformatted.';
  }

  @override
  String get provenanceConcealmentDetected =>
      'Signs of laundering detected: the file’s fields contradict each other in ways normal saving never produces. Someone tried to remove AI traces or fake an editing history, so this file’s editing record no longer counts as evidence of human writing.';

  @override
  String provenanceSignalC2pa(String generator) {
    return 'Embedded content carries a C2PA Content Credential naming “$generator” as the generator (signature not verified locally). It describes where the image or media came from, not who wrote the text.';
  }

  @override
  String get provenanceSignalC2paUnknown =>
      'Embedded content carries a C2PA Content Credential, but no generator could be read (signature not verified locally). It describes where the image or media came from, not who wrote the text.';

  @override
  String get evasionKindZeroWidth => 'zero-width characters';

  @override
  String get evasionKindHomoglyph => 'Cyrillic/Greek look-alike letters';

  @override
  String get evasionKindUnusualSpace => 'non-standard spaces';

  @override
  String get evasionKindBidiControl => 'bidirectional controls';

  @override
  String get evasionKindTagCharacter => 'hidden Tag characters';

  @override
  String get evasionKindVariationSelector => 'variation selectors';

  @override
  String get evasionKindSoftHyphen => 'in-word soft hyphens';

  @override
  String get evasionKindInvisibleFiller => 'invisible filler characters';

  @override
  String get evasionKindFullwidthLatin => 'full-width Latin letters';

  @override
  String get evasionKindMathAlphanumeric => 'mathematical letter symbols';

  @override
  String get evasionKindCjkRadical => 'Kangxi radical look-alikes';

  @override
  String get evasionKindCombiningStack => 'stacked combining marks';

  @override
  String evasionTechniqueCount(String technique, int count) {
    return '$technique: $count';
  }

  @override
  String findingEvasionTechniques(String techniques) {
    return 'Techniques found: $techniques.';
  }

  @override
  String get listSeparator => ', ';

  @override
  String get textDiscriminabilityTitle =>
      'The text engines cannot reliably tell on this kind of document';

  @override
  String gapDomainKnownMiss(String domain, int missed, int total) {
    return 'In measured probes of $domain text, the current classifier missed $missed/$total AI documents';
  }

  @override
  String gapDomainUnmeasured(String domain) {
    return 'There are no sufficient measurements for $domain text; the classifier’s performance here is unknown';
  }

  @override
  String get gapLanguageUnvalidated =>
      'The classifier has not been validated for this language';

  @override
  String get gapPerplexityOutdated =>
      'Perplexity thresholds were calibrated on early (2022) AI text and discriminate poorly on modern model output';

  @override
  String gapEnginesUnavailable(int count) {
    return '$count text engine(s) do not support this language or are not installed';
  }

  @override
  String get reportEngineResolutionLanguage =>
      'This engine\'s model does not support the document\'s language; re-downloading or updating will not fix it.';

  @override
  String get gapRemedyLabel => 'What helps: ';

  @override
  String get gapRemedyDomain =>
      'For this kind of document, rely on file provenance, reference checks and the writing process; treat the text score as reference only.';

  @override
  String get gapRemedyLanguageUnvalidated =>
      'Switch to a classifier validated for this language in Model management if one is available; otherwise treat the text score as reference only.';

  @override
  String get gapRemedyPerplexity =>
      'This is a limit of the method itself: the perplexity of modern AI long-form text overlaps with human writing, so no model or setting change will fix it. Rely on file provenance, reference checks and the writing process.';

  @override
  String get gapRemedyEngineLanguage =>
      'This is a limit of model coverage: the model catalog has no model of this kind for this language yet, so re-downloading or updating will not fix it.';

  @override
  String get gapRemedyEngineInstall =>
      'Re-download the model in Model management, then analyse again.';

  @override
  String gapEngineLanguageUnsupported(String engine, String language) {
    return '$engine: its model does not support $language';
  }

  @override
  String gapEngineNotInstalled(String engine) {
    return '$engine: not installed or failed to load';
  }

  @override
  String workspaceFindingsSummary(
    int measured,
    int total,
    int flagged,
    int threshold,
  ) {
    return '$measured/$total sentences scored by a model · $flagged at or above the $threshold% threshold';
  }

  @override
  String get workspaceFindingsSortScore => 'By score';

  @override
  String get workspaceFindingsSortOrder => 'Document order';

  @override
  String get workspaceFindingsMeasuredOnly => 'Scored only';

  @override
  String workspaceFindingsScreenedBanner(int measured, int total) {
    return 'Long-document fast screening: only $measured of $total sentences were sent to the model. The rest show “not sampled”.';
  }

  @override
  String get workspaceFindingsFullAnalysis => 'Analyse every sentence';

  @override
  String get sentenceScoreBelowEvidenceHint =>
      'The model\'s own score for this sentence. The engine did not reach its evidence threshold in this analysis, so this number is not counted in the verdict. A low score only means the model saw no AI traits here; it is not evidence of human writing.';

  @override
  String get sentenceScoreBelowEvidenceLabel => 'not counted';

  @override
  String get sentenceStatusScreenedOut => 'not sampled';

  @override
  String get sentenceStatusScreenedOutHint =>
      'Fast screening of long documents did not sample this sentence. Use “Analyse every sentence” to score it.';

  @override
  String get sentenceStatusNotSent => 'not sent';

  @override
  String get sentenceStatusNotSentHint =>
      'References, headings and similar lines are not sent to the model.';

  @override
  String get sentenceStatusNoModel => 'no model';

  @override
  String get sentenceStatusNoModelHint =>
      'No neural model for this language produced sentence scores in this analysis.';

  @override
  String get sentenceStatusNotAnalyzable => 'skipped';

  @override
  String get sentenceStatusNotAnalyzableHint =>
      'Too short or not a complete sentence, so it is not analysed.';

  @override
  String get textDiscriminabilityClosing =>
      'So “ran, no strong signal” means the tools cannot tell, not that the text reads as human. Rely on document origin and writing-process evidence instead.';

  @override
  String get textDiscriminabilityProvenance =>
      'This conclusion rests mainly on document-origin evidence, not on the text engines.';

  @override
  String engineReasonFastScreening(int measured, int total) {
    return 'Long-document fast screening: $measured of $total analysis units went through the model. Paragraphs whose sample showed no suspicious signal were estimated from that sample and are not marked sentence by sentence. Turn off fast screening in Settings for a full analysis.';
  }

  @override
  String get settingsFastScreeningTitle => 'Fast screening for long documents';

  @override
  String get settingsFastScreeningSubtitle =>
      'For documents with many sentences, sample each paragraph first and run every sentence only in suspicious paragraphs and their neighbors. Much faster; the report states how many sentences were analyzed. Turn off to analyze every sentence.';

  @override
  String get settingsPrivacyPolicyWebLink => 'Privacy Policy (website)';

  @override
  String get settingsSupportLink => 'Support';

  @override
  String get proTitle => 'OmniTrace Pro';

  @override
  String get proSubtitle =>
      'Buy once and keep every feature. No subscription, no account.';

  @override
  String proStatusTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Free trial: $days days left',
      one: 'Free trial: 1 day left',
    );
    return '$_temp0';
  }

  @override
  String get proStatusExpired => 'Your free trial has ended';

  @override
  String get proStatusPurchased => 'Pro unlocked. Thank you for your support!';

  @override
  String proLockedExplain(int days) {
    return 'The $days-day free trial includes every feature. After it ends, OmniTrace requires Pro to use. Your history stays safely on this device and is available again as soon as you buy or restore Pro.';
  }

  @override
  String get proFeatureAnalysis =>
      'Unlimited on-device analysis of text, images and documents';

  @override
  String get proFeatureReports =>
      'Explainable sentence-level reports and PDF export';

  @override
  String get proFeaturePrivacy =>
      'Everything stays on your device — documents are never uploaded';

  @override
  String proBuyButton(String price) {
    return 'Buy Pro · $price';
  }

  @override
  String get proBuyButtonNoPrice => 'Buy Pro';

  @override
  String get proRestoreButton => 'Restore Purchases';

  @override
  String get proStoreUnavailable =>
      'The App Store is unavailable right now. Check your connection and try again.';

  @override
  String get proPurchaseSuccess => 'Pro unlocked. Thank you for your support!';

  @override
  String get proPurchasePending =>
      'Your purchase is awaiting approval. Pro will unlock automatically once it is approved.';

  @override
  String get proPurchaseFailed =>
      'The purchase could not be completed. Please try again.';

  @override
  String get proRestoreSuccess => 'Purchase restored. Pro is unlocked.';

  @override
  String get proRestoreNone =>
      'No previous Pro purchase was found for this Apple ID.';

  @override
  String get proRestoreFailed =>
      'Could not restore purchases. Check your connection and Apple ID, then try again.';

  @override
  String get proOneTimeNote =>
      'One-time payment charged to your Apple ID. Not a subscription.';

  @override
  String modelAutoDownloadingBanner(int done, int total, String name) {
    return 'Downloading analysis models automatically ($done/$total): $name';
  }

  @override
  String get modelCellularPromptTitle => 'Download models over cellular?';

  @override
  String modelCellularPromptBody(String size) {
    return 'The app needs to download about $size of analysis models; after that it works offline. You are on a cellular connection. Download now, or wait for Wi‑Fi and download automatically?';
  }

  @override
  String get modelCellularPromptNow => 'Download now';

  @override
  String get modelCellularPromptWait => 'Wait for Wi‑Fi';

  @override
  String get modelOptionalPromptTitle => 'Download an enhanced model?';

  @override
  String modelOptionalPromptBody(String name, String size) {
    return '“$name” ($size) improves accuracy for documents like this one. It downloads in the background and does not delay this analysis. You can also download it later on the Models page.';
  }

  @override
  String get modelOptionalPromptDownload => 'Download';

  @override
  String get modelOptionalPromptSkip => 'Not now';

  @override
  String get modelListOptionalChip => 'Optional';

  @override
  String get modelListAutoPending => 'Will download automatically';

  @override
  String get modelListAutoIntro =>
      'Required models are installed, updated and chosen by the app automatically, based on your device and each document’s language. Models marked “Optional” are larger enhancements you can choose to download.';

  @override
  String engineSegmentRouted(String languages, int percent, String model) {
    return '$languages passages (about $percent% of the text) were read by $model.';
  }

  @override
  String engineSegmentUncovered(String languages, int count) {
    return '$languages passages ($count chunks) have no suitable model installed, so this engine did not score them.';
  }
}
