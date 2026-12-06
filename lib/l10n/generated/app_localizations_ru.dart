// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonDelete => 'Удалить';

  @override
  String get commonClose => 'Закрыть';

  @override
  String commonCopyrightNotice(Object year) {
    return '© $year B&B出版 · E-mail: dr.cobra.lin@gmail.com';
  }

  @override
  String get verdictHuman => 'Написано человеком';

  @override
  String get verdictLikelyHuman => 'Вероятно, человеком';

  @override
  String get verdictMixed => 'Смешанный контент';

  @override
  String get verdictLikelyAi => 'Вероятно, ИИ';

  @override
  String get verdictAi => 'Сгенерировано ИИ';

  @override
  String get inputSubtitle =>
      'Вставьте или введите текст для обнаружения контента, созданного ИИ';

  @override
  String get inputHint => 'Введите или вставьте текст для анализа…';

  @override
  String get inputHistoryTooltip => 'История';

  @override
  String get inputHelpTooltip => 'Руководство пользователя';

  @override
  String get inputPrivacyTooltip => 'Политика конфиденциальности';

  @override
  String get inputSettingsTooltip => 'Настройки';

  @override
  String get inputPasteButton => 'Вставить';

  @override
  String get inputOcrButton => 'OCR изображения';

  @override
  String get inputImportButton => 'Импорт файла';

  @override
  String get inputStartButton => 'Начать обнаружение';

  @override
  String get inputClearTooltip => 'Очистить содержимое';

  @override
  String get inputTooShortSnackbar =>
      'Введите не менее 40 символов для надёжного анализа';

  @override
  String get inputOcrUnsupported =>
      'Распознавание текста OCR не поддерживается на этой платформе';

  @override
  String get inputOcrRecognizing => 'Распознавание…';

  @override
  String get inputOcrNoText => 'На изображении не обнаружено текста';

  @override
  String inputOcrRecognized(int count) {
    return 'Успешно распознано $count символов';
  }

  @override
  String inputImportNoText(String fileName) {
    return '\"$fileName\" не содержит читаемого текста';
  }

  @override
  String inputImportSuccess(String fileName, int count) {
    return '\"$fileName\" импортирован ($count символов)';
  }

  @override
  String inputPdfOcrProgress(int page, int total) {
    return 'Текстовый слой PDF недоступен; распознаётся страница $page из $total с помощью OCR…';
  }

  @override
  String inputPdfOcrSuccess(String fileName, int count) {
    return 'Файл «$fileName» импортирован с помощью OCR PDF ($count символов)';
  }

  @override
  String inputPdfNeedsOcr(String fileName) {
    return 'В файле «$fileName» нет надёжного текстового слоя. Настройте веб-OCR или используйте установленное приложение с нативным OCR, затем импортируйте файл повторно.';
  }

  @override
  String inputPdfTooManyPages(String fileName, int max) {
    return 'Файлу «$fileName» требуется OCR, но он превышает лимит безопасности в $max страниц. Разделите PDF и импортируйте каждую часть.';
  }

  @override
  String inputPdfUnreadable(String fileName) {
    return 'Не удалось надёжно прочитать файл «$fileName». Возможно, он повреждён, защищён паролем или не поддерживается настроенной службой OCR.';
  }

  @override
  String inputDocLegacyUnreadable(Object fileName) {
    return '«$fileName» — это файл в устаревшем формате .doc, текст которого не удалось надёжно извлечь. Сохраните его как .docx в Word или экспортируйте в PDF, затем импортируйте снова.';
  }

  @override
  String inputActiveModel(String modelId) {
    return 'Модель: $modelId';
  }

  @override
  String get inputNoModel =>
      'Модель не установлена (только статистический/стилометрический анализ)';

  @override
  String inputCharCount(int count) {
    return '$count символов';
  }

  @override
  String get analysisAppBarTitle => 'Анализ';

  @override
  String get analysisEngineTransformer => 'Классификатор Transformer';

  @override
  String get analysisEngineStatistical => 'Статистический анализ';

  @override
  String get analysisEngineStylometry => 'Стилометрический анализ';

  @override
  String get analysisEngineAdversarial => 'Состязательная защита';

  @override
  String analysisProgressSemantics(int done, int total) {
    return 'Анализ выполняется, завершено $done из $total модулей';
  }

  @override
  String get analysisDoneSemantics => 'Готово';

  @override
  String analysisPreliminaryResult(int percent) {
    return 'Предварительный результат: вероятность ИИ $percent%';
  }

  @override
  String analysisPreliminaryResultRefining(int percent) {
    return 'Предварительный результат: вероятность ИИ $percent% (уточняется…)';
  }

  @override
  String get engineNameAdversarialFull =>
      'Состязательная защита (обнаружение перефразирования)';

  @override
  String get modelNecessityText =>
      'Без загрузки модели обнаружения на основе нейронной сети OmniTrace по-прежнему работает, но использует только статистический и стилометрический анализ с ограниченной точностью и поддержкой языков. После загрузки модели многоязычный классификатор Transformer присоединится к ансамблевому голосованию, значительно повышая точность и надёжность. Модель работает на устройстве; после загрузки она не отправляет никакого контента.';

  @override
  String get modelPromptTitle =>
      'Рекомендуется загрузить модель обнаружения для полного анализа';

  @override
  String get modelPromptDontRemind => 'Больше не напоминать';

  @override
  String get modelPromptSkip => 'Пропустить пока';

  @override
  String get modelPromptDownload => 'Загрузить';

  @override
  String get firstRunModelPromptTitle => 'Добавить модель обнаружения?';

  @override
  String get firstRunModelPromptBody =>
      'OmniTrace уже работает: статистический и стилистический движки готовы прямо сейчас. Если добавить локальную нейросетевую модель, к общему голосованию подключится многоязычный классификатор, что заметно повысит точность и охват языков. Модель выполняется полностью в вашем браузере и никогда не загружает ваши документы. Решить можно и позже — в разделе «Настройки → Управление моделями ИИ».';

  @override
  String get firstRunModelPromptLater => 'Не сейчас';

  @override
  String get firstRunModelPromptGo => 'Выбрать модель';

  @override
  String get modernChineseModelPromptTitle =>
      'Улучшить распознавание китайского';

  @override
  String get modernChineseModelPromptBody =>
      'Для этого документа на китайском сейчас не хватает современного детектора китайского языка (около 98 МБ). Прежняя многоязычная модель откалибрована на текстах ранних поколений и может пропускать современное китайское письмо в стиле DeepSeek, Gemini и GPT. Загрузите специализированную локальную модель, чтобы получить более точно откалиброванный результат, или продолжите с более слабым межъязыковым запасным вариантом.';

  @override
  String get onboardingWelcomeTitle => 'Добро пожаловать в OmniTrace';

  @override
  String get onboardingHeadline => 'Обнаружение контента ИИ на устройстве';

  @override
  String get onboardingDetectedDevice => 'Обнаружено устройство';

  @override
  String get onboardingChooseModel => 'Выберите модель для загрузки';

  @override
  String get onboardingRecommendHint =>
      'Отметка «Рекомендуется» основана на вашем оборудовании; вы также можете выбрать другой вариант.';

  @override
  String get onboardingBundleTitle => 'Рекомендация для этого устройства';

  @override
  String onboardingBundleSummary(int count, String size) {
    return 'Моделей: $count · всего $size МБ';
  }

  @override
  String onboardingBundleStorage(String available, String remaining) {
    return 'Хранилище браузера: доступно $available МБ, после загрузки останется примерно $remaining МБ';
  }

  @override
  String get onboardingStorageNotPersisted =>
      'Загруженные модели пока не защищены от автоматической очистки. При нехватке места на диске браузер может их удалить, и загружать придётся заново. Если установить OmniTrace как приложение, вероятность того, что браузер их сохранит, значительно возрастает.';

  @override
  String get onboardingInstallAppButton => 'Установить как приложение';

  @override
  String get onboardingSkipButton =>
      'Решить позже (использовать статистический/стилометрический анализ без модели)';

  @override
  String get onboardingSkipHint =>
      'Вы всегда можете загрузить модель позже в разделе «Настройки → Управление моделями ИИ»; вам напомнят снова при использовании анализа, требующего модель.';

  @override
  String get modelListCustomImportedLabel =>
      'Импортированная пользовательская модель:';

  @override
  String get modelListActiveChip => 'Используется';

  @override
  String get modelListRecommendedChip => 'Рекомендуется';

  @override
  String get modelListCustomChip => 'Пользовательская';

  @override
  String modelListSizeLangRam(
    String size,
    String langs,
    int ram,
    String version,
  ) {
    return '$size · $langs · Требуется $ram ГБ ОЗУ · v$version';
  }

  @override
  String modelListSizeTokenizerLabel(String size, String tokenizer, int index) {
    return 'Размер: $size · Токенизатор: $tokenizer · Индекс метки ИИ: $index';
  }

  @override
  String modelListDownloadingProgress(
    int percent,
    String downloaded,
    String total,
  ) {
    return 'Загрузка… $percent% ($downloaded / $total)';
  }

  @override
  String modelListDownloadButton(String size) {
    return 'Загрузить ($size)';
  }

  @override
  String get modelListComingSoonChip => 'Скоро';

  @override
  String get modelListSetActiveButton => 'Сделать активной';

  @override
  String get modelListUpdateButton => 'Обновить';

  @override
  String get modelListDeleteTooltip => 'Удалить';

  @override
  String get modelListPageButton => 'Страница модели';

  @override
  String get modelListMayExceedMemory =>
      'Может превысить объём памяти устройства';

  @override
  String modelListFailedPrefix(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get modelCatalogLoadFailed => 'Не удалось загрузить каталог моделей';

  @override
  String get modelCatalogEmpty => 'Нет доступных моделей';

  @override
  String modelDownloadPathChip(String label) {
    return 'Путь загрузки $label';
  }

  @override
  String get modelDownloadPathModelFile => 'Файл модели';

  @override
  String get modelDownloadPathCopied => 'Путь загрузки скопирован';

  @override
  String settingsSaveFailed(String error) {
    return 'Не удалось сохранить настройки: $error';
  }

  @override
  String get modelListDeleteConfirmTitle => 'Удалить модель?';

  @override
  String modelListDeleteConfirmBody(String name, String size) {
    return 'Это удалит \"$name\" ($size). Вам придётся скачать её снова, чтобы использовать.';
  }

  @override
  String modelListDeleteCustomConfirmBody(String name, String size) {
    return 'Это удалит импортированную пользовательскую модель \"$name\" ($size). Вам придётся импортировать её снова, чтобы использовать.';
  }

  @override
  String get modelImportAppBarTitle => 'Импорт пользовательской модели ONNX';

  @override
  String get modelImportStep1Title => '1. Выберите файл модели ONNX';

  @override
  String modelImportSelectedFile(String name) {
    return 'Выбрано: $name';
  }

  @override
  String get modelImportNoFileSelected => 'Файл модели не выбран (.onnx)';

  @override
  String get modelImportBrowseButton => 'Обзор';

  @override
  String get modelImportCheckingDuplicate =>
      'Проверка, не был ли уже импортирован идентичный файл…';

  @override
  String get modelImportDuplicateTitle =>
      'Модель с идентичным содержимым уже импортирована';

  @override
  String modelImportDuplicateBody(String name, String role) {
    return 'Этот файл имеет полностью идентичное содержимое с \"$name\" (роль: $role). Если вы просто хотите переключить активную модель, перейдите в «Управление моделями ИИ» и сделайте её активной напрямую — повторный импорт не требуется. Вы всё же можете продолжить шаги ниже.';
  }

  @override
  String get modelImportStep2Title => '2. Настройка';

  @override
  String get modelImportNameLabel => 'Отображаемое имя модели';

  @override
  String get modelImportNameRequired => 'Имя не может быть пустым';

  @override
  String get modelImportRoleLabel => 'Роль целевого модуля';

  @override
  String get modelImportTokenizerTypeLabel => 'Тип токенизатора';

  @override
  String get modelImportTokenizerBert => 'BERT (WordPiece)';

  @override
  String get modelImportTokenizerRoberta => 'RoBERTa (BPE)';

  @override
  String get modelImportTokenizerNone => 'Нет (без токенизатора/посимвольно)';

  @override
  String get modelImportNoTokenizerSelected =>
      'Файл токенизатора не выбран (.json)';

  @override
  String modelImportTokenizerSelected(String name) {
    return 'Выбрано: $name';
  }

  @override
  String get modelImportAiLabelIndexLabel => 'Индекс вывода метки ИИ';

  @override
  String get modelImportIndex0 => 'Индекс 0 (например, RoBERTa)';

  @override
  String get modelImportIndex1 => 'Индекс 1 (например, DistilBERT)';

  @override
  String get modelImportStep3Title => '3. Тест и проверка';

  @override
  String get modelImportTestInputLabel => 'Тестовый входной текст';

  @override
  String get modelImportRunTestButton => 'Запустить тестовый вывод';

  @override
  String get modelImportResultLabel => 'Результат вывода (вероятность ИИ):';

  @override
  String modelImportTestFailed(String error) {
    return 'Тест не пройден: $error';
  }

  @override
  String get modelImportConfirmButton =>
      'Подтвердить импорт и активировать модель';

  @override
  String get modelImportSelectTokenizerFirst =>
      'Сначала выберите файл токенизатора';

  @override
  String get modelImportSelectTokenizer => 'Выберите файл токенизатора';

  @override
  String get modelImportSuccessSnackbar =>
      'Модель успешно импортирована! Автоматически установлена как активная.';

  @override
  String get modelImportFailedSnackbar =>
      'Не удалось импортировать модель. Проверьте разрешения или журналы';

  @override
  String get settingsAppBarTitle => 'Настройки';

  @override
  String get settingsEslTitle => 'Коррекция смещения ESL (неносители языка)';

  @override
  String get settingsEslSubtitle =>
      'Автоматически снижает вес статистической модели при обнаружении стиля письма неносителя языка';

  @override
  String get settingsEngineSectionTitle =>
      'Настройки подмодулей обнаружения (ансамбль)';

  @override
  String get settingsEngineTransformerTitle =>
      'Многоязычный классификатор ИИ (Transformer)';

  @override
  String get settingsEngineTransformerSubtitle =>
      'Использует модель нейронной сети Transformer для прогнозирования вероятности ИИ на устройстве';

  @override
  String get settingsEngineStatisticalTitle =>
      'Модуль статистического анализа (Statistical)';

  @override
  String get settingsEngineStatisticalSubtitle =>
      'Определяет регулярность языка через вариацию длины предложений, Burstiness и PPL';

  @override
  String get settingsEngineStylometryTitle =>
      'Стилометрический анализ (Stylometry)';

  @override
  String get settingsEngineStylometrySubtitle =>
      'Анализирует семантическую плавность, повторяющиеся шаблоны предложений и использование связок';

  @override
  String get settingsEngineAdversarialTitle =>
      'Обнаружение состязательного перефразирования (Adversarial)';

  @override
  String get settingsEngineAdversarialSubtitle =>
      'Обнаруживает, был ли текст перефразирован машиной или обработан для удаления следов ИИ';

  @override
  String get settingsEngineWeightsTitle => 'Веса моделей ИИ';

  @override
  String get settingsEngineWeightsSubtitle =>
      'Задайте влияние каждого движка на общий результат. Перед сохранением сумма должна составлять ровно 100%.';

  @override
  String get settingsEngineInfoTooltip => 'Назначение этого движка';

  @override
  String get settingsEngineTransformerHelp =>
      'Оценивает сохраняющие контекст блоки абзацев многоязычной моделью Transformer, затем сопоставляет оценки блоков с предложениями для подробного отчёта. Вес задаёт влияние, а сигнал ИИ определяет фактический вклад.';

  @override
  String get settingsEngineStatisticalHelp =>
      'Измеряет перплексию, предсказуемость, вариативность и длину предложений. Коррекция ESL может уменьшить эффективный вес.';

  @override
  String get settingsEngineStylometryHelp =>
      'Проверяет объяснимые признаки стиля: повторяющиеся начала, шаблонные переходы и избыток списков. Без признаков сигнал равен 0%.';

  @override
  String get settingsEngineAdversarialHelp =>
      'Ищет перефразированный текст ИИ или удалённые следы ИИ. Низкий балл означает лишь слабый остаточный сигнал, а не положительное обнаружение.';

  @override
  String settingsEngineWeightsTotalValid(int total) {
    return 'Сумма: $total% — можно сохранить';
  }

  @override
  String settingsEngineWeightsTotalInvalid(int total) {
    return 'Сумма: $total% — установите ровно 100%';
  }

  @override
  String get settingsEngineWeightsSave => 'Сохранить веса';

  @override
  String get settingsEngineWeightsSaved =>
      'Веса моделей ИИ сохранены на устройстве';

  @override
  String get settingsEngineWeightsRestoreDefaults => 'Вернуть значения';

  @override
  String get engineReasonDisabledByUser =>
      'Пользователь отключил этот модуль в Настройках';

  @override
  String engineReasonTransformerNoStrongSentence(
    String model,
    int total,
    int percent,
  ) {
    return '$model: ни одно из $total предложений не превысило строгий порог ИИ; откалиброванный слабый сигнал — $percent%';
  }

  @override
  String reportEngineSignalLabel(int percent) {
    return 'Сигнал ИИ $percent%';
  }

  @override
  String reportEngineDirectionalIndex(int percent) {
    return 'Слабое направление $percent/100';
  }

  @override
  String get reportEngineNoDirectionalSignal =>
      'Направленный сигнал отсутствует';

  @override
  String get reportEngineExecutedNoStrongSignal =>
      'Выполнено, сильного сигнала нет';

  @override
  String get reportEngineSignalExplanation =>
      'Сигнал ИИ — это вероятность, назначенная модулем этому документу. Заданный вес определяет его влияние, а баллы вклада распределяются так, чтобы их отображаемая сумма точно совпадала с общей вероятностью ИИ. «Не обнаружено» означает значение ниже порога сильного сигнала 60%, а не обязательно ноль.';

  @override
  String engineReasonAdversarialNoStrongSentence(int total, int percent) {
    return 'Ни одно из $total предложений не превысило порог сильного сигнала перефразирования; откалиброванный слабый сигнал составляет $percent%';
  }

  @override
  String engineReasonAdversarialStrongSentences(
    int count,
    int total,
    int percent,
  ) {
    return '$count из $total предложений превысили порог сильного сигнала перефразирования; откалиброванный сигнал документа составляет $percent%';
  }

  @override
  String get settingsLinkVerificationTitle =>
      'Проверка гиперссылок и библиографии';

  @override
  String get settingsLinkVerificationSubtitle =>
      'Отчёт подключится для проверки, действительно ли существуют URL-адреса и библиографические записи, обнаруженные в документе (контент, созданный ИИ, часто содержит правдоподобные, но вымышленные ссылки). Академические ссылки в формате DOI и ссылки в формате «автор—год» без гиперссылки проверяются по публичному реестру Crossref. Основная модель обнаружения ИИ по-прежнему работает полностью на устройстве и никогда не отправляет содержимое документа; подключение используется только для этой проверки и проверки обновлений модели, и его можно отключить здесь.';

  @override
  String get settingsThemeTitle => 'Тема оформления';

  @override
  String get settingsLanguageTitle => 'Язык';

  @override
  String get settingsLanguageSubtitle => 'Выберите язык отображения приложения';

  @override
  String get settingsModelManagementTitle => 'Управление моделями ИИ';

  @override
  String get settingsModelManagementSubtitle =>
      'Загрузите модели обнаружения и LLM для составления отчётов, чтобы включить полные возможности вывода';

  @override
  String get settingsModelManagementUpdateSubtitle =>
      'Обнаружено обновление модели — рекомендуется проверить';

  @override
  String get settingsOpenButton => 'Открыть';

  @override
  String get settingsCustomImportTitle =>
      'Импорт и тестирование пользовательской модели ONNX';

  @override
  String get settingsCustomImportSubtitle =>
      'Импортируйте локальную пользовательскую модель ONNX, настройте токенизатор и запустите тестовый вывод';

  @override
  String get modelImportWebUnsupported =>
      'Импорт пользовательских моделей пока не поддерживается в веб-версии. Используйте версию приложения.';

  @override
  String get settingsModelManagerAppBarTitle => 'Управление моделями ИИ';

  @override
  String get settingsImportTooltip => 'Импортировать локальную модель ONNX';

  @override
  String settingsDeviceLabel(String summary) {
    return 'Устройство: $summary';
  }

  @override
  String get historyAppBarTitle => 'История';

  @override
  String get historyClearAllTooltip => 'Очистить всё';

  @override
  String get historySearchHint => 'Поиск по истории…';

  @override
  String get historyUntitledDocument => 'Документ без названия';

  @override
  String get historyDeletedSnackbar => 'Запись удалена';

  @override
  String get historyClearAllTitle => 'Очистить всю историю?';

  @override
  String historyClearAllBody(int count) {
    return 'Это удалит все $count записей. Это действие нельзя отменить.';
  }

  @override
  String get historyClearButton => 'Очистить';

  @override
  String get historyDeleteEntryTitle => 'Удалить эту запись?';

  @override
  String get historyReanalyzeTooltip => 'Повторный анализ';

  @override
  String get historyEmptyDefault => 'Пока нет истории обнаружения';

  @override
  String historyEmptySearch(String query) {
    return 'Нет записей, соответствующих \"$query\"';
  }

  @override
  String historyEntrySemantics(
    String verdict,
    int percent,
    String time,
    String text,
  ) {
    return '$verdict, вероятность ИИ $percent%, $time. $text';
  }

  @override
  String get reportAppBarTitle => 'Отчёт обнаружения';

  @override
  String get reportExportTooltip => 'Экспортировать отчёт';

  @override
  String get reportHomeTooltip => 'Вернуться на главную';

  @override
  String get reportGeneratingTitle => 'Создание отчёта…';

  @override
  String get reportSourceLlm => 'Отчёт создан ИИ';

  @override
  String get reportSourceTemplate => 'Отчёт создан по шаблону';

  @override
  String reportSentenceSummary(int total, int ai, int human, String seconds) {
    return '$total предложений · $ai вероятно ИИ · $human вероятно человек · прошло $seconds с';
  }

  @override
  String get reportExportPdf => 'Экспорт отчёта в PDF';

  @override
  String get reportExportCsv => 'Экспорт данных в CSV';

  @override
  String get reportExportJson => 'Экспорт в JSON (интеграция систем)';

  @override
  String get reportExportPng => 'Экспорт карточки сводки (PNG)';

  @override
  String reportExported(String path) {
    return 'Экспортировано: $path';
  }

  @override
  String reportExportFailed(String error) {
    return 'Ошибка экспорта: $error';
  }

  @override
  String get reportEngineWeightLabel => 'Вес';

  @override
  String get privacySealNoticeText =>
      'Уведомление об анализе на устройстве: все оценки ИИ в этом отчёте вычислены на вашем устройстве; документ не загружался ни на один сервер.';

  @override
  String get reportModelCalibrationTitle => 'Автокалибровка бенчмарка моделей';

  @override
  String get reportCommunityDiscoveredTag => 'Сообщество (HuggingFace)';

  @override
  String get reportEngineBreakdownTitle => 'Детализация движков';

  @override
  String get reportEngineNotInstalled => 'Не установлено';

  @override
  String get reportEngineLoadFailedBadge => 'Ошибка загрузки';

  @override
  String get reportEngineAnalysisLevelTitle => 'Уровни анализа движков';

  @override
  String get reportVerdictAiLikelihood => 'Склонность к ИИ';

  @override
  String get reportVerdictHumanLikelihood => 'Человеческое письмо';

  @override
  String get reportRadarRoleTransformer => 'Классификатор Transformer';

  @override
  String get reportRadarRoleStatistical => 'Статистический анализ';

  @override
  String get reportRadarRoleStylometry => 'Стилометрический анализ';

  @override
  String get reportRadarRoleAdversarial => 'Состязательная защита';

  @override
  String get reportRadarAxisTransformer => 'Классификатор предложений';

  @override
  String get reportRadarAxisStatistical => 'Языковая регулярность';

  @override
  String get reportRadarAxisStylometry => 'Стиль письма';

  @override
  String get reportRadarAxisAdversarial => 'Защита от перефразирования';

  @override
  String get reportVerdictBadgeTitle => 'Общий вердикт';

  @override
  String reportVerdictBadgeProbability(int percent) {
    return 'Общая вероятность ИИ $percent%';
  }

  @override
  String get reportVerdictHintHuman =>
      'Большинство сигналов движков указывают на естественное человеческое письмо.';

  @override
  String get reportVerdictHintLikelyHuman =>
      'В целом текст ближе к человеческому, с небольшой остаточной неопределённостью модели.';

  @override
  String get reportVerdictHintMixed =>
      'Сигналы движков неоднозначны; ознакомьтесь с подробным анализом вместе с этим результатом.';

  @override
  String get reportVerdictHintLikelyAi =>
      'Несколько показателей указывают на ИИ; проверьте фрагменты с высокой оценкой.';

  @override
  String get reportVerdictHintAi =>
      'Общие сигналы сильно указывают на текст, сгенерированный или переписанный ИИ.';

  @override
  String reportSynthesisOverall(String verdict, int percent) {
    return 'Общий вердикт: $verdict; общая вероятность ИИ $percent%.';
  }

  @override
  String reportSynthesisStrongestSignal(String label, int percent) {
    return 'Самый сильный отдельный сигнал: $label ($percent%), но итоговый результат объединяет веса всех движков и не является заключением одного движка.';
  }

  @override
  String reportSynthesisStrongestContribution(String label, int points) {
    return 'Наибольший взвешенный вклад в настоящее время вносит $label (около $points процентных пунктов).';
  }

  @override
  String get reportSynthesisStyleCaveat =>
      '«Явный стиль письма ИИ не обнаружен» означает лишь то, что стилевой движок не нашёл фиксированных структур предложений или переходных слов; другие модели всё же могут повысить общий балл за счёт языковой регулярности, классификации предложений или сигналов перефразирования.';

  @override
  String get reportSynthesisModelGap =>
      'Если некоторые движки не участвовали, сначала используйте «Дополнить рекомендуемые модели анализа» в «Управление моделями»; если проблема сохраняется, подробный анализ укажет, вызвана ли она отсутствующей моделью, неподдерживаемым токенизатором, отсутствующим файлом или ограничением совместимости Web/ONNX Runtime.';

  @override
  String reportEngineRelationshipUnavailable(String label, String hint) {
    return '$label не участвовал в этом взвешенном голосовании, поэтому данный показатель отображается как 0%. $hint';
  }

  @override
  String reportEngineRelationshipAvailable(
    int weight,
    int points,
    String variantText,
  ) {
    return 'Вес роли $weight%, вклад в общий балл — около $points процентных пунктов$variantText.';
  }

  @override
  String reportEngineVariantMerged(int count) {
    return ' (объединено вариантов модели: $count)';
  }

  @override
  String reportEngineFallbackUnavailable(String label) {
    return '$label не участвовал в этом голосовании.';
  }

  @override
  String reportEngineFallbackAvailable(String label) {
    return '$label не вернул дополнительного текстового объяснения.';
  }

  @override
  String get reportEngineResolutionTransformer =>
      'Решение: загрузите и активируйте многоязычный Transformer в «Управление моделями»; если он уже загружен, загрузите модель и токенизатор повторно.';

  @override
  String get reportEngineResolutionAdversarial =>
      'Решение: повторно загрузите модель обнаружения перефразирования и токенизатор в «Управление моделями»; в веб-версии обновитесь до версии с исправлением совместимости BigInt и проанализируйте снова.';

  @override
  String reportEngineReasonBigInt(String reason) {
    return '$reason. Причина: веб-ONNX Runtime вернул тензор BigInt, который старый мост не смог преобразовать; обновитесь до исправленной версии и проанализируйте снова.';
  }

  @override
  String reportEngineReasonTokenizer(String reason) {
    return '$reason. Решение: переключитесь на модель из каталога или загрузите модель и токенизатор повторно.';
  }

  @override
  String reportEngineReasonNoActiveTransformer(String reason) {
    return '$reason. Решение: откройте «Управление моделями», нажмите «Дополнить рекомендуемые модели анализа» и убедитесь, что многоязычный Transformer отмечен как активный.';
  }

  @override
  String get reportDetailAnalysisTitle => 'Подробный анализ';

  @override
  String get reportNoEngineData => 'Нет данных движков';

  @override
  String get ocrGeminiKeyRequired => 'Сначала введите ключ API Gemini.';

  @override
  String get ocrGeminiKeyValid => 'Ключ API Gemini действителен и доступен.';

  @override
  String get ocrGeminiKeyUnreachable =>
      'Не удалось связаться с API Gemini. Проверьте ключ.';

  @override
  String get ocrStatusLocalUnset => 'Локальный OCR: конечная точка не задана';

  @override
  String get ocrStatusLocalUntested =>
      'Локальный OCR: точка задана, не проверена';

  @override
  String get ocrStatusLocalTesting => 'Локальный OCR: проверка соединения';

  @override
  String get ocrStatusLocalReady => 'Локальный OCR: готов';

  @override
  String get ocrStatusLocalUnreachable => 'Локальный OCR: недоступен';

  @override
  String get ocrStatusGeminiUnset => 'Gemini: ключ не задан';

  @override
  String get ocrStatusGeminiUntested => 'Gemini: ключ задан, не проверен';

  @override
  String get ocrStatusGeminiVerifying => 'Gemini: проверка ключа';

  @override
  String get ocrStatusGeminiValid => 'Gemini: ключ действителен';

  @override
  String get ocrStatusGeminiInvalid => 'Gemini: недействителен или недоступен';

  @override
  String get ocrActiveLocalVerified =>
      'Активный движок: локальный сервер OCR (проверен)';

  @override
  String get ocrActiveLocalUntested =>
      'Активный движок: локальный сервер OCR (не проверен)';

  @override
  String get ocrActiveGeminiVerified =>
      'Активный движок: API Gemini (проверен)';

  @override
  String get ocrActiveGeminiUntested =>
      'Активный движок: API Gemini (не проверен)';

  @override
  String get ocrActiveNone => 'Движок OCR ещё не настроен';

  @override
  String get ocrDetectAndDownload => 'Определить систему и скачать установщик';

  @override
  String get ocrAutoInstallUnavailable => 'Автоматическая установка недоступна';

  @override
  String get ocrUnsupportedPlatformBody =>
      'Текущая платформа не поддерживает установку в один клик. Веб-браузер не может установить и запустить локальную службу OCR в iOS, Android, Linux или неизвестной системе.\n\nВарианты:\n1. Откройте этот мастер в настольном браузере macOS или Windows.\n2. Используйте ключ API Gemini как запасной вариант веб-OCR.\n3. Опытные пользователи могут открыть проект OCR, поднять совместимую конечную точку /ocr и указать её URL здесь.';

  @override
  String ocrInstallerReady(String osName) {
    return 'Установщик для $osName готов';
  }

  @override
  String get ocrRunInstructionMac => 'bash ~/Downloads/setup_and_run_ocr.sh';

  @override
  String get ocrRunInstructionWindows =>
      'дважды щёлкните setup_and_run_ocr.bat в папке «Загрузки»';

  @override
  String ocrAssistantDownloadedBody(
    String osName,
    String endpoint,
    String fileName,
    String runInstruction,
    String testButton,
  ) {
    return 'Обнаружена система $osName, локальная конечная точка заполнена автоматически:\n$endpoint\n\nБраузер начал загрузку $fileName. Из соображений безопасности OmniTrace Web не может сам запустить установщик или изменить параметры автозапуска.\n\nДальнейшие шаги:\n1. Запустите загруженный установщик: $runInstruction\n2. Дождитесь сообщения в терминале или окне о готовности службы OCR.\n3. Вернитесь сюда и выберите «$testButton».\n\nПосле успешной проверки OCR изображений будет использовать эту локальную службу. Изображения не отправляются в Gemini, если вы не настроите ключ API Gemini как запасной вариант.';
  }

  @override
  String get reportEngineNotParticipated => 'Не участвовал';

  @override
  String get reportAiContentReportTitle => 'Отчёт об обнаружении ИИ-контента';

  @override
  String reportAnalysisTimeLabel(String time) {
    return 'Время анализа: $time';
  }

  @override
  String get reportDownloadPdfButton => 'Скачать PDF';

  @override
  String get reportSuspiciousLocationsTitle => 'Места подозрительного контента';

  @override
  String reportSentenceCount(int count) {
    return '$count предложений';
  }

  @override
  String get reportAiProbabilityPrefix => 'Вероятность ИИ: ';

  @override
  String get helpAdvantage5 =>
      'Экспертиза происхождения документа: читает запись правок внутри файлов .docx / .odt / .doc — затраченное время, число сохранений, разброс сеансов правки. Это свидетельство независимо от вердикта по тексту и показывается отдельно от вероятности ИИ. У PDF и изображений собственной истории правок нет, поэтому предоставить её они не могут.';

  @override
  String get helpAdvantage6 =>
      'При нехватке данных он честно отказывается от вывода: менее 5 пригодных предложений, менее 100 слов, менее 2 участвующих движков или расхождение движков более чем на 60 процентных пунктов дают «недостаточно данных для вывода». Большинство ложных обвинений начинается с уверенного числа, выданного на слишком слабый ввод.';

  @override
  String get settingsAiSampleTitle => 'Добавить ИИ-образец';

  @override
  String get settingsAiSampleSubtitle =>
      'Фоновая калибровка сама по себе собирает только человеческие образцы. Чтобы включить выученные веса, нужны и тексты, о которых точно известно, что их создал ИИ: вставьте или импортируйте такой текст — он будет сразу проанализирован и помечен как ИИ-образец.';

  @override
  String get settingsAiSampleFromClipboard => 'Вставить из буфера обмена';

  @override
  String get settingsAiSampleFromFile => 'Импортировать документ';

  @override
  String get settingsAiSampleAnalyzing => 'Анализ…';

  @override
  String settingsAiSampleAdded(int count) {
    return 'ИИ-образец добавлен — всего $count';
  }

  @override
  String get settingsAiSampleTooShort =>
      'Слишком короткий для образца (нужно минимум 100 слов)';

  @override
  String get settingsAiSampleFailed => 'Пригодного содержимого не найдено';

  @override
  String get helpFormatCoverageTitle =>
      '2a. Ограничения форматов для свидетельств происхождения';

  @override
  String get helpFormatCoverage =>
      '**Важное ограничение: запись правок несут только .docx и .odt.**\n\n| Источник | Запись правок |\n|---|---|\n| .docx / .odt | ✅ есть |\n| .pdf | ❌ формат вообще не хранит историю |\n| .doc (старый) | ✅ есть (OLE2 SummaryInformation) |\n| .txt / .md | ❌ нет контейнера |\n| OCR изображения | ❌ остаются лишь пиксели |\n| Вставленный текст | ❌ файла нет вовсе |\n\nЭто напрямую касается опоры 3: **в эталон со статистической гарантией автоматически попадают только документы с записью правок.** Если вы получаете исключительно PDF, такой эталон не вырастет никогда — накопятся лишь справочные образцы без гарантии.\n\nЧтобы свидетельства происхождения и автоматическая калибровка действительно работали, собирайте оригиналы .docx, .odt или .doc, а не распечатанные либо выгруженные PDF. Это требование к процессу, а не ограничение, которое можно обойти программно: PDF — формат вывода и попросту не фиксирует, как текст создавался.';

  @override
  String provenanceUnsupportedFormat(String format) {
    return 'Формат $format вообще не несёт истории правок, так что запись не «стёрли» — её никогда не было. Время правки, число сохранений и метки сеансов фиксируют только .docx и .odt.';
  }

  @override
  String get provenanceStripped =>
      'Формат поддерживается, но записи правок в файле нет. Обычно это значит, что его пересохранили, сконвертировали онлайн или выгрузили из Google Документов — любое из этих действий обнуляет запись.';

  @override
  String get provenanceHowToGetRecord =>
      'Чтобы свидетельства происхождения приносили пользу, получите **исходный файл .docx, .odt или .doc**, а не распечатанный либо выгруженный PDF. История правок сохраняется только в оригинале, и только он может автоматически попасть в эталон со статистической гарантией.';

  @override
  String get calibrationAutoTitle => 'Сбор в фоновом режиме';

  @override
  String get calibrationAutoSubtitle =>
      'Проанализированные документы попадают в эталон автоматически — размечать вручную не нужно.';

  @override
  String calibrationAutoStatus(int auto, int observed) {
    return 'Подтверждено записью правок как написанное человеком: $auto; только для справки: $observed';
  }

  @override
  String get calibrationAutoWhy =>
      'В эталон со статистической гарантией попадают лишь документы с записью правок (затраченное время, число сохранений, разброс сеансов), поскольку это свидетельство **независимо от вердикта по тексту**. Размечать по собственному вердикту инструмента — всё равно что проверять свою же работу: ошибочно помеченные тексты никогда не попадут в эталон, порог будет ужесточаться с каждым проходом, и в итоге пометят больше подлинных работ, написанных людьми. У вставленного текста записи правок нет, поэтому он учитывается только в справочном процентиле ниже.';

  @override
  String calibrationObservedPercentile(int percentile, int count) {
    return 'Для справки: эта оценка находится в $percentile-м процентиле среди $count проанализированных вами документов (без статистической гарантии)';
  }

  @override
  String get settingsAutoCollectTitle =>
      'Собирать калибровочные образцы в фоне';

  @override
  String get settingsAutoCollectSubtitle =>
      'Автоматически добавляет проанализированные документы в эталон. Метки берутся из записи правок, а не из вердикта инструмента.';

  @override
  String get settingsStoreTextTitle => 'Сохранять текст для офлайн-проверки';

  @override
  String get settingsStoreTextSubtitle =>
      'Когда включено, добавленные в эталон работы сохраняются на устройстве вместе с полным текстом, чтобы позже выгрузить их как корпус для офлайн-оценки.';

  @override
  String get settingsStoreTextWarning =>
      'Эти тексты, как правило, чужие работы, то есть чувствительные данные. Включайте только на время реального сбора корпуса и сразу после выгрузки используйте «Удалить сохранённые тексты». Удаление не влияет на конформное предсказание — ему нужны лишь оценки.';

  @override
  String get settingsExportCorpusTitle => 'Выгрузить калибровочный корпус';

  @override
  String settingsExportCorpusSubtitle(int human, int ai, int required) {
    return 'Готово к выгрузке: человеческих $human, ИИ $ai (для офлайн-оценки нужно по $required)';
  }

  @override
  String get settingsExportCorpusButton => 'Выгрузить в JSONL';

  @override
  String get settingsExportCorpusEmpty =>
      'Выгружать нечего — сначала включите «сохранять текст», затем накапливайте эталон';

  @override
  String settingsExportCorpusDone(int count, int skipped) {
    return 'Выгружено $count; пропущено $skipped без сохранённого текста';
  }

  @override
  String get settingsClearStoredText => 'Удалить сохранённые тексты';

  @override
  String get settingsClearStoredTextDone =>
      'Все сохранённые тексты удалены. Оценки и калибровка не затронуты.';

  @override
  String get helpDesignTitle =>
      'Принципы проектирования и известные ограничения';

  @override
  String get helpShiftTitle =>
      '1. Смена подхода: мы не соревнуемся в точности оценки';

  @override
  String get helpShiftBody =>
      'Почти все детекторы на рынке отвечают на один и тот же вопрос: похоже ли, что этот текст написал ИИ?\n\nЭто заведомо проигранная гонка вооружений. Чем сильнее модель, тем ближе её вывод к человеческому письму статистически, а инструменты перефразирования совершенствуются намного быстрее детекторов. На этом пути крупная серверная модель просто проигрывает медленнее.\n\nOmniTrace задаёт другой вопрос: какие свидетельства у нас на руках о том, как появился этот документ, и насколько весомо каждое из них?\n\nЭто переход от догадок о стиле к взвешиванию свидетельств происхождения вместе со статистически честными выводами. Поэтому инструмент намеренно не гонится за местом в рейтингах точности одной оценки, а раскладывает каждое свидетельство отдельно и прямо говорит, когда не знает. Настоящее преимущество работы в браузере — не скорость, а возможность видеть то, чего сервер не увидит никогда: файл целиком и эталон, собранный вами самими.';

  @override
  String get helpPillarsTitle => '2. Пять опор';

  @override
  String get helpPillarsBody =>
      '1. Экспертиза происхождения документа (работает)\nЧитает запись правок внутри контейнеров DOCX и ODT: общее время правки, число сохранений, даты создания и изменения, а также метки сеансов правки (RSID) в основном тексте. Одна-две метки RSID на всю работу обычно означают, что текст попал туда целиком за один раз; 3000 слов при четырёх минутах правки — свидетельство более твёрдое, чем любая оценка перплексии. Это относится к свидетельствам происхождения и показывается отдельно от вероятности ИИ — намеренно никогда не смешивается с оценкой.\n\n2. Локальная калибровка по эталону и конформное предсказание (работает)\nДобавьте работы, о которых точно известно, что их писали сами авторы, и система будет судить по распределению именно этой группы, а не по единому порогу. Конформное предсказание даёт гарантию, не зависящую от распределения: если эталон и проверяемый образец обмениваемы, доля ложных срабатываний остаётся ниже заданной вами альфы. Это ключ к снижению ошибок на текстах неносителей языка и то, чего коммерческие продукты сделать не могут: у них нет эталонных работ тех, кого вы проверяете.\n\n3. Выученные веса движков (работает)\nКогда в эталоне накоплены и человеческие, и ИИ-образцы, система измеряет, насколько хорошо каждый движок разделяет две группы (размер эффекта, d Коэна), и предлагает соответствующие веса взамен заданных вручную фиксированных долей. Ничего не меняется, пока вы не нажмёте «Применить» — настройки никогда не правятся молча.\n\n4. Перекрёстная перплексия Binoculars (ядро расчёта готово, ещё не включено)\nГолая перплексия трактует предсказуемость текста так, будто это и есть мера «похожести на ИИ» — именно отсюда её систематические ложные срабатывания на простых по слогу текстах неносителей языка. Binoculars измеряет предсказуемость относительно того, насколько сильно расходятся две модели. Математика реализована и покрыта тестами, но для включения нужны ещё пара небольших языковых моделей, работающих в браузере, и проверка на размеченных данных.\n\n5. Обнаружение водяного знака (проверено, неосуществимо, не реализовано)\nОбнаружение SynthID-Text привязано к ключам: детектор должен считать теми же ключами, что использовались при генерации, а рабочие ключи Google не опубликованы. В браузере это никогда не сработало бы на реальном выводе ChatGPT, Claude или Gemini — получилась бы функция, которая не срабатывает никогда, но оставляет вас в уверенности, что водяные знаки проверяются. Поэтому от неё сознательно отказались.';

  @override
  String get helpCascadeTitle => '3. Многоуровневый каскад и отказ от вывода';

  @override
  String get helpCascadeBody =>
      'Чтобы оставаться быстрым в рамках скромного вычислительного бюджета браузера, анализ идёт по уровням: сначала дешёвые сигналы, дорогие — только при необходимости.\n\nУровень 0  Свидетельства происхождения документа (почти без затрат)\nУровень 1  Статистические и стилометрические признаки (имеющиеся движки, дёшево)\nУровень 2  Классификатор Transformer на уровне предложений\nУровень 3  Перекрёстная перплексия (самый дорогой, только если картина всё ещё неясна)\n\nЗатем результат уходит в локальную калибровку, которая выдаёт вывод с гарантией по ложным срабатываниям — либо явный отказ.\n\n[Почему отказ важен]\nБольшинство ложных обвинений рождается из уверенного числа, выданного на слишком короткий или слишком слабый ввод. Этот инструмент прямо показывает «Недостаточно данных для вывода», а не выжимает оценку, когда:\n\n- пригодных для анализа предложений меньше 5\n- слов меньше 100\n- участвовало меньше 2 движков\n- движки расходятся более чем на 60 процентных пунктов (усреднение потеряло смысл)\n\nПри отказе полная оценка и пословные свидетельства остаются ниже для справки, но не считайте их выводом. Система, готовая сказать «я не знаю», заслуживает большего доверия, чем та, что всегда выдаёт число.';

  @override
  String get helpRisksTitle => '4. Риски, которые стоит признать честно';

  @override
  String get helpRisksBody =>
      'Каждый пункт ниже — реальное ограничение этого инструмента. Взвесьте их, прежде чем действовать по его отчёту.\n\n1. Свидетельства происхождения можно стереть или подделать\nСохранение под новым именем, онлайн-конвертация, экспорт из Google Документов, копирование в новый файл — всё это обнуляет запись правок. Сигнал здесь лишь вспомогательное свидетельство, а его отсутствие уж точно не доказывает, что писал человек.\n\n2. Конформная гарантия опирается на обмениваемость\nОна верна, только если эталонные образцы и проверяемый текст принадлежат одной группе людей и одному типу задания. Если письмо автора заметно улучшилось или тип задания полностью сменился, предпосылка рушится и эталон нужно собрать заново.\n\n3. Сам эталонный набор может быть загрязнён\nЕсли работы, взятые за эталон, на деле написаны ИИ, вся калибровка смещается. Эталонные образцы нужно собирать в контролируемых условиях — например, работы, выполненные под наблюдением.\n\n4. Небольшие модели в браузере уступают в точности крупным серверным\nЭто неизбежная цена, которую решение «только веб» платит за приватность. Ценность инструмента не в более точной единственной оценке, а в объяснимости, возможности калибровки и честности отказаться от вывода.\n\n5. Никакая оценка не должна в одиночку служить основанием для обвинения\nВсегда читайте её вместе с пословными свидетельствами, происхождением документа и тем, что вы уже знаете об этом конкретном авторе. Инструмент создан поддерживать разговор, который ведёте вы, а не выносить приговор вместо вас.';

  @override
  String get calibrationAddHuman => 'Добавить как эталон, написанный человеком';

  @override
  String get calibrationAddAi => 'Добавить как заведомо ИИ-образец';

  @override
  String calibrationCounts(int human, int ai) {
    return 'Эталон: $human человеческих, $ai ИИ';
  }

  @override
  String get learnedWeightsTitle => 'Выученные веса движков';

  @override
  String learnedWeightsNeedMore(int human, int ai, int required) {
    return 'Сейчас $human человеческих и $ai ИИ-образцов. Для надёжного обучения весов нужно минимум $required в каждом классе; до тех пор действуют ваши ручные веса.';
  }

  @override
  String learnedWeightsReady(int human, int ai) {
    return 'Веса уже можно выучить по вашим $human человеческим и $ai ИИ-образцам.';
  }

  @override
  String learnedWeightsRow(String engine, int weight, String effect) {
    return '$engine: рекомендуемый вес $weight% (разделение $effect)';
  }

  @override
  String learnedWeightsReversed(String engine) {
    return 'Внимание: $engine перепутал группы — ИИ-образцы получили более низкие оценки, а не более высокие — поэтому его вес обнуляется. Обычно это значит, что движок не подходит для такого типа текстов.';
  }

  @override
  String get learnedWeightsApply => 'Применить выученные веса';

  @override
  String get learnedWeightsApplied => 'Выученные веса применены';

  @override
  String get learnedWeightsExplain =>
      'Веса выводятся из того, насколько хорошо каждый движок разделяет ваши человеческие и ИИ-образцы (размер эффекта, d Коэна): чем дальше группы друг от друга и чем устойчивее каждая, тем больше веса получает движок. Это заменяет заданные вручную фиксированные веса, чтобы ансамбль подходил к тому типу текстов, с которым вы действительно работаете.';

  @override
  String get calibrationTitle => 'Локальная калибровка по эталону';

  @override
  String get calibrationEmpty =>
      'Эталонного набора пока нет. Добавьте несколько работ, о которых точно известно, что их писали сами авторы — например, выполненные в классе, — и система будет судить по распределению именно этой группы, а не по единому для всех порогу. Именно это снижает ложные срабатывания на текстах неносителей языка.';

  @override
  String calibrationNotEnough(int count, int required, int alpha) {
    return 'В эталонном наборе $count образц(ов); чтобы предел ложных срабатываний в $alpha% действительно соблюдался, нужно минимум $required. До тех пор цифры показываются лишь для справки и ничего по ним не помечается.';
  }

  @override
  String calibrationFlagged(int alpha) {
    return 'При пределе ложных срабатываний $alpha% этот текст **помечен**.';
  }

  @override
  String calibrationNotFlagged(int alpha) {
    return 'При пределе ложных срабатываний $alpha% этот текст **не помечен**.';
  }

  @override
  String calibrationPValue(String value, int count) {
    return 'Консервативное p-значение $value (против $count эталонных образцов)';
  }

  @override
  String calibrationPercentile(int percentile) {
    return 'Оценка находится в $percentile-м процентиле эталонного набора';
  }

  @override
  String get calibrationCaveat =>
      'Гарантия опирается на обмениваемость эталонных образцов и проверяемого текста — та же группа людей, тот же тип задания. Если письмо автора заметно улучшилось или тип задания полностью сменился, предпосылка рушится и набор нужно собрать заново. И ещё: если сами эталонные работы написаны ИИ, вся калибровка смещается — собирайте их в контролируемых условиях.';

  @override
  String get calibrationAddButton => 'Добавить этот текст в эталон';

  @override
  String calibrationAdded(int count) {
    return 'Добавлено в эталонный набор — теперь $count образц(ов)';
  }

  @override
  String get settingsCalibrationTitle => 'Локальный эталонный набор';

  @override
  String settingsCalibrationSubtitle(int count, int required) {
    return 'Хранится $count образц(ов) (при этом α нужно $required)';
  }

  @override
  String get settingsCalibrationClear => 'Очистить эталонный набор';

  @override
  String get settingsCalibrationCleared => 'Эталонный набор очищен';

  @override
  String get settingsAlphaTitle => 'Предел ложных срабатываний (α)';

  @override
  String settingsAlphaSubtitle(int alpha, int required) {
    return 'Сейчас $alpha% — ниже строже, но требует больше эталонных образцов (минимум $required)';
  }

  @override
  String get abstentionHeadline => 'Недостаточно данных для вывода';

  @override
  String abstentionTooFewSentences(int count, int required) {
    return 'Всего $count пригодн(ое/ых) для анализа предложени(е/й), а нужно минимум $required. На такой длине статистические и пословные сигналы ничего не значат, а выжатая из них оценка только введёт в заблуждение.';
  }

  @override
  String abstentionTooFewWords(int count, int required) {
    return 'В тексте $count слов, а нужно минимум $required. Ниже этого порога любая особенность письма может оказаться случайностью.';
  }

  @override
  String abstentionTooFewEngines(int available, int total) {
    return 'Участвовали лишь $available из $total движков — перепроверить с другой стороны нечем. Дозагрузите недостающие модели в управлении моделями и запустите заново.';
  }

  @override
  String abstentionEnginesConflict(int spread) {
    return 'Движки расходятся на $spread процентных пунктов — достаточно, чтобы усреднение потеряло смысл. Опирайтесь на пословные свидетельства и происхождение документа и судите сами.';
  }

  @override
  String get abstentionNoEvidenceFound =>
      'Все движки отработали, но ни один не нашёл пригодных доказательств. Низкая запасная оценка — это диагностический вывод, а не доказательство того, что текст написал человек.';

  @override
  String abstentionSingleWeakEvidenceSource(int count) {
    return 'Пригодные доказательства нашёл только $count движок, а общая оценка по-прежнему ниже порога ИИ. Считайте это слабым охватом, а не доказательством авторства человека.';
  }

  @override
  String get abstentionScoreStillShown =>
      'Полная оценка и пословные свидетельства остаются ниже для справки. Не считайте их выводом.';

  @override
  String get provenanceTitle => 'Свидетельства о происхождении документа';

  @override
  String get provenanceRiskHigh => 'История правок явно необычна';

  @override
  String get provenanceRiskMedium => 'В истории правок есть странности';

  @override
  String get provenanceRiskLow => 'В истории правок аномалий не найдено';

  @override
  String get provenanceRiskUnknown => 'История правок недоступна';

  @override
  String get provenanceNoMetadata =>
      'Во входных данных нет истории правок — вставленный текст, PDF или файл с очищенной записью. Судить о происхождении здесь не по чему, остаётся только анализ текста.';

  @override
  String provenanceEditingDuration(int minutes) {
    return 'Время правки, записанное в файле: $minutes мин';
  }

  @override
  String provenanceRevisionCount(int count) {
    return 'Число сохранений: $count';
  }

  @override
  String provenanceApplication(String name) {
    return 'Создано в: $name';
  }

  @override
  String provenanceSignalSingleSession(int count, int words) {
    return 'В основном тексте всего $count метк(а/и) сеанса правки на $words слов. При обычном письме их остаются десятки; такая концентрация обычно означает, что текст попал целиком за один раз — например, вставкой.';
  }

  @override
  String provenanceSignalTypingSpeed(int words, int minutes, int wpm) {
    return '$words слов при $minutes мин записанной правки — это $wpm слов в минуту, намного выше того, что удаётся удерживать при реальном письме.';
  }

  @override
  String provenanceSignalNoEditingTime(int words) {
    return 'Файл почти не фиксирует время правки, хотя в тексте $words слов.';
  }

  @override
  String provenanceSignalFewRevisions(int count, int words) {
    return '$words слов текста сохранялись всего $count раз.';
  }

  @override
  String get provenanceCaveat =>
      'Важно: эти записи можно стереть или обнулить — сохранение под новым именем, онлайн-конвертация, экспорт из Google Документов или копирование в новый файл сбрасывают их. Поэтому сигнал здесь — вспомогательное свидетельство, а не самостоятельный вывод; его отсутствие тоже не доказывает, что писал человек.';

  @override
  String get telemetrySummaryTitle => 'Что в итоге';

  @override
  String telemetrySummaryVerdict(
    int engines,
    int total,
    int percent,
    String verdict,
  ) {
    return 'Отработали $engines из $total движков. Общая вероятность ИИ — $percent%, это даёт «$verdict».';
  }

  @override
  String telemetrySummaryAgreement(int high, int low) {
    return 'Движки в целом сходятся (максимум $high%, минимум $low%), так что вывод вполне надёжен.';
  }

  @override
  String telemetrySummaryDisagreement(
    String highLabel,
    int high,
    String lowLabel,
    int low,
  ) {
    return 'Движки расходятся: $highLabel даёт $high%, а $lowLabel — всего $low%. В таком случае не опирайтесь на общий балл: разбор по предложениям ниже скажет намного больше.';
  }

  @override
  String telemetrySummaryDriver(String label, int points) {
    return 'Балл тянет вверх в основном $label — около $points процентных пунктов.';
  }

  @override
  String telemetrySummarySentencesNone(int total) {
    return 'Из всех $total предложений ни одно не пересекло порог сильного ИИ-сигнала.';
  }

  @override
  String telemetrySummarySentencesSome(int count, int total) {
    return 'Из $total предложений $count пересекли порог сильного ИИ-сигнала — их стоит просмотреть по одному.';
  }

  @override
  String get telemetrySummaryAdviceHuman =>
      'Читается как написанное человеком; копать тут особо нечего.';

  @override
  String get telemetrySummaryAdviceMixed =>
      'Текст в серой зоне. Судить только по баллу рискованно — смотрите вместе с разбором по предложениям и тем, что знаете об источнике документа.';

  @override
  String get telemetrySummaryAdviceAi =>
      'Сигналы чётко указывают на генерацию или переписывание ИИ. Проверьте отмеченные предложения по одному, прежде чем решать.';

  @override
  String telemetrySummaryModelGap(int count) {
    return 'Кроме того, $count движок(ов) в этот раз не голосовали, так что уверенность стоит немного снизить. Дозагрузите их в управлении моделями и запустите заново — будет точнее.';
  }

  @override
  String reportVerdictRangeBelow(int value) {
    return 'Вероятность ИИ < $value%';
  }

  @override
  String reportVerdictRangeBetween(int low, int high) {
    return 'Вероятность ИИ $low%–$high%';
  }

  @override
  String reportVerdictRangeAbove(int value) {
    return 'Вероятность ИИ ≥ $value%';
  }

  @override
  String reportConfidenceLowTooltip(int threshold, int available, int total) {
    return 'Низкая достоверность: доступный вес модели ниже 60% (порог $threshold%). Участвовало $available/$total движков. Ознакомьтесь с подробным анализом движков.';
  }

  @override
  String reportConfidenceHighTooltip(int available, int total, int threshold) {
    return 'Высокая достоверность: $available/$total моделей обнаружения достигли консенсуса ($threshold% или больше веса согласны с этим вердиктом).';
  }

  @override
  String reportConfidenceLowBadge(int available, int total) {
    return 'Низкая достоверность ($available/$total)';
  }

  @override
  String reportConfidenceHighBadge(int available, int total) {
    return 'Высокая достоверность ($available/$total)';
  }

  @override
  String get reportMetricAiSentenceRatio =>
      'Доля предложений с сильным сигналом ИИ';

  @override
  String reportStrongAiSentenceCount(int count, int total) {
    return '$count из $total превысили порог сильного сигнала 60%';
  }

  @override
  String get reportMetricElapsed => 'Время анализа';

  @override
  String get reportMetricElapsedNormal => '0,5-5 с — норма';

  @override
  String get reportMetricElapsedSlow => 'Выше цели в 5 с';

  @override
  String get reportMetricReliability => 'Надёжность';

  @override
  String get reportReliabilityLow => 'Низкая';

  @override
  String get reportReliabilityHigh => 'Высокая';

  @override
  String get reportReliabilityNeedsReview => 'Требуется проверка';

  @override
  String get reportReliabilityHighTrust => 'Очень надёжно';

  @override
  String get reportSentenceAnalysisTitle => 'Анализ на уровне предложений';

  @override
  String get suspiciousFilterAll => 'Подозрительно';

  @override
  String get suspiciousFilterHigh => 'Высокий';

  @override
  String get suspiciousFilterMedium => 'Средний';

  @override
  String get suspiciousExcludedTooltip =>
      'Отдельные буквы, номера страниц, номера разделов и слишком короткие фрагменты OCR/PDF были исключены.';

  @override
  String suspiciousCount(int count) {
    return '$count элементов';
  }

  @override
  String get suspiciousEmpty => 'Подозрительный контент отсутствует';

  @override
  String get suspiciousRiskHigh => 'Высокий';

  @override
  String get suspiciousRiskMedium => 'Средний';

  @override
  String get suspiciousReasonHighModelSignals =>
      'Несколько сигналов моделей сильно склоняются к ИИ';

  @override
  String get suspiciousReasonSentenceSignal =>
      'Сигнал модели на уровне предложения повышен';

  @override
  String suspiciousOriginalLocation(String location) {
    return 'Исходное расположение $location';
  }

  @override
  String suspiciousOriginalLocationWithReason(String location, String reason) {
    return 'Исходное расположение $location · $reason';
  }

  @override
  String suspiciousSentenceNumber(int number) {
    return 'Предложение №$number';
  }

  @override
  String get suspiciousEvidenceLabel => 'Доказательство:';

  @override
  String reportSentenceTooltip(String text, int percent, String patterns) {
    return '$text. Вероятность ИИ $percent%$patterns';
  }

  @override
  String get reportLinkAuthenticityTitle => 'Подлинность гиперссылок';

  @override
  String get reportLinkNoneDetected =>
      'В этом документе гиперссылки не обнаружены.';

  @override
  String get reportLinkCheckingProgress => 'Проверка ссылок…';

  @override
  String reportLinkDetectedPending(int count) {
    return 'Обнаружено $count гиперссылок; ещё не проверено';
  }

  @override
  String get reportLinkDisabledHint =>
      'Контент, созданный ИИ, часто содержит правдоподобные, но вымышленные ссылки. Вы отключили проверку гиперссылок в Настройках; вы можете снова включить её для автоматической проверки или нажать ниже для однократной проверки.';

  @override
  String get reportVerifyNowButton => 'Проверить сейчас (требуется сеть)';

  @override
  String get reportLinkReachable => 'Доступно — URL существует';

  @override
  String get reportLinkNotFound =>
      'URL не существует (404) — возможно, вымышленная ссылка';

  @override
  String get reportLinkUnreachable =>
      'Не удалось проверить (тайм-аут или нет ответа сервера)';

  @override
  String reportLinkCitationVerified(String journal, String title) {
    return 'Подтверждено в реестре журналов: зарегистрировано в $journal$title';
  }

  @override
  String get reportLinkCitationNotFound =>
      'Соответствующая регистрация DOI не найдена — возможно, вымышленная ссылка';

  @override
  String get reportLinkCitationUnreachable =>
      'Не удалось проверить (тайм-аут или нет ответа от Crossref)';

  @override
  String reportLinkTruncated(int max, int count) {
    return 'Проверены только первые $max ссылок (всего обнаружено $count)';
  }

  @override
  String get reportBibAuthenticityTitle => 'Подлинность цитирования';

  @override
  String get reportBibNoneDetected =>
      'В этом документе библиографические записи не обнаружены.';

  @override
  String get reportBibCheckingProgress => 'Проверка библиографии…';

  @override
  String reportBibDetectedPending(int count) {
    return 'Обнаружена библиография ($count записей); ещё не проверено';
  }

  @override
  String get reportBibDisabledHint =>
      'Контент, созданный ИИ, часто содержит правдоподобные, но вымышленные ссылки. Вы отключили проверку гиперссылок в Настройках; вы можете снова включить её для автоматической проверки или нажать ниже для однократной проверки.';

  @override
  String get reportVerifyNowBibButton => 'Проверить сейчас (требуется сеть)';

  @override
  String get reportBibRecheckAllUnreliableButton =>
      'Перепроверить все неподтверждённые цитаты';

  @override
  String get reportBibRecheckOneTooltip => 'Перепроверить эту цитату';

  @override
  String get reportBibResultHint =>
      'Сопоставлено с публичным реестром Crossref по сходству автора, года и названия. Не является абсолютной гарантией — при статусе «неопределённо» проверьте вручную.';

  @override
  String reportBibVerificationSource(String source) {
    return 'Источник проверки: $source';
  }

  @override
  String get reportBibGoogleScholarManualLookup =>
      'Проверить вручную в Google Scholar';

  @override
  String reportBibHighConfidence(String journal) {
    return 'Высокая уверенность: вероятно, существует$journal';
  }

  @override
  String reportBibJournalSuffix(String journal) {
    return ' (зарегистрировано в $journal)';
  }

  @override
  String reportBibJournalMismatch(String reported, String registered) {
    return 'Несоответствие названия журнала: в документе указано «$reported», а в проверенном реестре — «$registered». Пожалуйста, проверьте эту цитату.';
  }

  @override
  String get reportBibNotFound =>
      'Близкое совпадение не найдено — возможно, вымышленная ссылка';

  @override
  String get reportBibUncertain =>
      'Подозрительно: не подтверждено сопоставлением с реестром';

  @override
  String reportBibTruncated(int max, int count) {
    return 'Проверены только первые $max записей (всего обнаружено $count)';
  }

  @override
  String reportBibCompletedPreview(int count) {
    return 'Завершено $count; результаты будут продолжать обновляться.';
  }

  @override
  String reportBibProgress(int completed, int total, String current) {
    return 'Прогресс $completed/$total, $current';
  }

  @override
  String reportBibProgressCurrent(String text) {
    return 'Текущий: $text';
  }

  @override
  String get reportBibProgressFinalizing => 'Завершение результатов';

  @override
  String reportBibUncertainWithCandidate(String base, String candidate) {
    return '$base: найден похожий кандидат «$candidate», но автор, год или название не достигли порога надёжного совпадения.';
  }

  @override
  String reportBibUncertainNoReliableResponse(String base) {
    return '$base: источники проверки не дали надёжного ответа, или записи недостаточно информации; OmniTrace не считает эту цитату подтверждённой.';
  }

  @override
  String get reportNetworkWarningTitle => 'Слабое сетевое соединение';

  @override
  String get reportNetworkWarningBody =>
      'Это приложение по умолчанию предполагает наличие сетевого соединения; для анализа подлинности гиперссылок и цитирования требуется доступ к сети, чтобы получить результаты. Не удалось установить соединение — проверьте вашу сеть и попробуйте снова.';

  @override
  String get reportRetryConnectionButton => 'Повторить подключение';

  @override
  String get reportAiProbabilityLabel => 'Вероятность ИИ';

  @override
  String summaryCardStats(int total, int ai, int human) {
    return '$total предложений\n$ai вероятно ИИ\n$human вероятно человек';
  }

  @override
  String get summaryCardFooter =>
      'Основной вывод ИИ полностью выполняется на устройстве';

  @override
  String get exportReportTitle => 'Отчёт обнаружения OmniTrace';

  @override
  String pdfPageFooter(int page, int total) {
    return 'OmniTrace · Страница $page из $total';
  }

  @override
  String pdfAnalyzedAtElapsed(String datetime, String seconds) {
    return 'Проанализировано: $datetime · прошло $seconds с';
  }

  @override
  String reportOverallVerdictLabel(String verdict) {
    return 'Общий вердикт: $verdict';
  }

  @override
  String get pdfEslAppliedSuffix => ' (применена коррекция ESL)';

  @override
  String pdfSentenceCounts(int total, int ai, int human) {
    return '$total предложений · $ai вероятно ИИ · $human вероятно человек';
  }

  @override
  String pdfTruncationNotice(
    int max,
    int count,
    String csvLabel,
    String jsonLabel,
  ) {
    return 'Для сохранения читаемости PDF отображаются только первые $max предложений (из $count всего); для полных данных по каждому предложению используйте вместо этого \"$csvLabel\" или \"$jsonLabel\".';
  }

  @override
  String get pdfSentenceColumnHeader =>
      'Предложение (с совпадающими шаблонами)';

  @override
  String composerHeadlineAi(int percent) {
    return 'Этот текст, скорее всего, создан ИИ (вероятность ИИ $percent%)';
  }

  @override
  String composerHeadlineLikelyAi(int percent) {
    return 'Этот текст, вероятно, создан ИИ; рекомендуется дополнительная проверка (вероятность ИИ $percent%)';
  }

  @override
  String composerHeadlineMixed(int percent) {
    return 'Этот текст демонстрирует смешанные характеристики человека и ИИ (вероятность ИИ $percent%)';
  }

  @override
  String composerHeadlineLikelyHuman(int percent) {
    return 'Этот текст, вероятно, написан человеком (вероятность ИИ $percent%)';
  }

  @override
  String composerHeadlineHuman(int percent) {
    return 'Этот текст, скорее всего, написан человеком (вероятность ИИ $percent%)';
  }

  @override
  String composerThresholdFlagged(int percent) {
    return 'Общая вероятность ИИ превышает фиксированный порог $percent% и помечена как ИИ.';
  }

  @override
  String composerThresholdNotFlagged(int percent) {
    return 'Общая вероятность ИИ ниже фиксированного порога маркировки $percent%.';
  }

  @override
  String composerThresholdFlaggedDetailed(int aiPercent, int thresholdPercent) {
    return 'Общая вероятность ИИ составляет $aiPercent%, что достигает фиксированного порога маркировки ИИ $thresholdPercent%, поэтому отчёт помечает этот текст как ИИ. Перед принятием окончательного решения ознакомьтесь с доказательствами на уровне предложений и обоснованиями движков.';
  }

  @override
  String composerThresholdNotFlaggedDetailed(
    int aiPercent,
    int thresholdPercent,
  ) {
    return 'Общая вероятность ИИ составляет $aiPercent%, что ниже фиксированного порога маркировки ИИ $thresholdPercent%, поэтому отчёт официально не помечает этот текст как ИИ. Вероятность и доказательства по-прежнему отображаются для проверки.';
  }

  @override
  String get composerNarrativeTitle => 'Интерпретация анализа';

  @override
  String get composerParaphraseTitle => 'Обнаружены следы перефразирования';

  @override
  String get composerParaphraseBody =>
      'Этот текст, возможно, был обработан инструментом перефразирования (например, QuillBot, Undetectable.ai) для обхода обнаружения. Хотя предложение за предложением он выглядит естественно, его общий статистический след всё же отличается от подлинного человеческого письма — обратите на это особое внимание.';

  @override
  String get composerPatternListTitle => 'Основные шаблоны письма ИИ';

  @override
  String get composerEslTitle => 'Коррекция смещения ESL (неносители языка)';

  @override
  String get composerEslBody =>
      'Этот текст может принадлежать автору, для которого язык не родной. Низкая перплексия и регулярные шаблоны предложений, характерные для неносителей языка, сами по себе не являются признаком ИИ, поэтому система снизила вес статистической модели, чтобы избежать ошибочной оценки.';

  @override
  String composerNarrativeIntro(int total, int ai, int human) {
    return 'В этом тексте всего $total предложений, из которых $ai демонстрируют сильные характеристики ИИ, а $human склонны к написанию человеком.';
  }

  @override
  String get composerNarrativeAiPattern =>
      'Большинство предложений очень регулярны по ритму, выбору слов и использованию связок — обычный след текста, созданного ИИ.';

  @override
  String get composerNarrativeMixedPattern =>
      'Текст содержит как регулярные, так и естественно вариативные части, что указывает на человеческий черновик, отшлифованный ИИ, или на сотрудничество человека с ИИ.';

  @override
  String get composerNarrativeHumanPattern =>
      'Длина предложений и выбор слов демонстрируют естественную вариативность и личный стиль, без явных признаков регулярности ИИ.';

  @override
  String engineReasonPplLow(String ppl) {
    return 'Низкая перплексия языковой модели ($ppl) — текст очень предсказуем, индикатор генерации ИИ';
  }

  @override
  String engineReasonPplHigh(String ppl) {
    return 'Высокая перплексия языковой модели ($ppl), что соответствует непредсказуемой природе человеческого письма';
  }

  @override
  String engineReasonPplMid(String ppl) {
    return 'Умеренная перплексия языковой модели ($ppl)';
  }

  @override
  String engineReasonBurstinessLow(String value) {
    return 'Очень однородная длина предложений (burstiness $value) — ровный ритм является распространённым статистическим следом текста, созданного ИИ';
  }

  @override
  String engineReasonBurstinessHigh(String value) {
    return 'Заметная вариация длины предложений (burstiness $value); не считается признаком человеческого авторства, так как современные ИИ-тексты и вёрстка документа дают похожие значения';
  }

  @override
  String engineReasonBurstinessMid(String value) {
    return 'Разброс длины предложений (пачечность $value) остался в нейтральном диапазоне 0,30–0,55';
  }

  @override
  String engineReasonTtrLow(String value) {
    return 'Низкое разнообразие словаря (TTR $value) — высокая повторяемость слов';
  }

  @override
  String engineReasonTtrHigh(String value) {
    return 'Высокое разнообразие словаря (TTR $value)';
  }

  @override
  String engineReasonMattrNoAiSignal(String value, String cut) {
    return 'Лексическое разнообразие (MATTR $value) не превысило откалиброванный порог сигнала ИИ $cut';
  }

  @override
  String engineReasonStatisticalSummaryAi(String percent) {
    return 'Общая статистическая сводка: склоняется к признакам, сгенерированным ИИ (вероятность ИИ $percent%)';
  }

  @override
  String engineReasonStatisticalSummaryHuman(String percent) {
    return 'Общая статистическая сводка: склоняется к естественному человеческому письму (вероятность ИИ $percent%)';
  }

  @override
  String engineReasonStatisticalSummaryNeutral(String percent) {
    return 'Общая статистическая сводка: показатели уравновешивают друг друга, демонстрируя нейтральные признаки (вероятность ИИ $percent%)';
  }

  @override
  String get reportFormulaTitle =>
      'Прозрачность взвешенного расчёта и разбивка параметров';

  @override
  String get reportFormulaExplanation =>
      'Общая вероятность ИИ рассчитывается как взвешенное среднее вероятностей всех активных движков:';

  @override
  String get reportFormulaActiveEngines => 'Активные движки и назначенные веса';

  @override
  String get reportFormulaCalculation => 'Расчёт взвешенной формулы';

  @override
  String get reportFormulaFinalResult => 'Итоговая взвешенная вероятность ИИ';

  @override
  String get reportFormulaEslApplied =>
      'Применена корректировка для неносителей языка ESL (вес статистической модели уменьшен вдвое)';

  @override
  String get engineReasonNeutral =>
      'Статистические показатели не демонстрируют явной тенденции — сохраняется нейтральный вердикт';

  @override
  String engineReasonTransitionWords(String words, String density) {
    return 'Частое использование общих связок ($words), в среднем $density на предложение — плотность, редкая для человеческого письма';
  }

  @override
  String engineReasonRepeatedOpeners(int count) {
    return 'Несколько подряд идущих предложений начинаются с одного и того же слова ($count раз) — повторяющаяся структура предложений';
  }

  @override
  String get engineReasonNoStyleMarkers =>
      'Заметных шаблонов письма ИИ не обнаружено';

  @override
  String get engineStatisticalPerplexityModule => 'Перплексия языковой модели';

  @override
  String get engineStatisticalLexicalModule => 'Лексический отпечаток';

  @override
  String get engineStatisticalHeuristicModule => 'Эвристическая статистика';

  @override
  String get engineStylometryRulesModule => 'Стилевые признаки по правилам';

  @override
  String get engineStylometryPan25Module => 'Лексический отпечаток PAN 2025';

  @override
  String get engineStylometryDetectRlModule =>
      'Символьный отпечаток DetectRL-ZH';

  @override
  String get modelNameMbertMultilingual =>
      'Многоязычный детектор (EN+ZH · INT8)';

  @override
  String get modelNameTruthlensZh =>
      'Китайский детектор OmniTrace (генераторы 2026 · INT8)';

  @override
  String get modelNameAigcZhv3 =>
      'Современный китайский детектор (DeepSeek/GPT-4 · INT8)';

  @override
  String get modelNameRobertaEn => 'Детектор RoBERTa (английский · ChatGPT)';

  @override
  String get modelNameQwenPpl =>
      'Многоязычная модель перплексии (Qwen2.5-0.5B · INT8)';

  @override
  String get modelNameDistilgpt2Ppl => 'Модель перплексии DistilGPT2 (INT8)';

  @override
  String get modelNameAdversarial => 'Детектор переписывания (INT8)';

  @override
  String get modelNameEnDetector =>
      'Английский детектор (данные для коммерческого использования · INT8)';

  @override
  String get modelNameMultilingualDetector =>
      'Многоязычный детектор (арабский, немецкий, испанский, французский, португальский, русский · INT8)';

  @override
  String get modelErrorNoSource =>
      'Для этого варианта пока нет источника загрузки.';

  @override
  String modelErrorStorageShort(String mb) {
    return 'Недостаточно места в хранилище браузера — не хватает около $mb МБ. Удалите ненужные модели или освободите место на диске.';
  }

  @override
  String get modelErrorChecksum =>
      'Контрольная сумма не совпадает — файл может быть повреждён.';

  @override
  String get modelErrorTokenizerIncomplete =>
      'Загруженный JSON токенизатора неполон или соединение прервалось.';

  @override
  String modelErrorSizeMismatch(String got, String expected) {
    return 'Загрузка неполная: получено $got МБ, ожидалось около $expected МБ.';
  }

  @override
  String get modelErrorChunkAborted =>
      'Загрузка прервалась посреди блока, повторные попытки не удались.';

  @override
  String get modelErrorTokenizerInvalid => 'Недопустимый JSON токенизатора.';

  @override
  String deviceCapabilitySummary(
    String platform,
    int cpu,
    String ram,
    String estimated,
    String tier,
  ) {
    return '$platform · $cpu ЦП · $ram ГБ ОЗУ$estimated · $tier';
  }

  @override
  String get deviceCapabilityEstimated => ' (оценка)';

  @override
  String engineReasonPan25LexicalAi(int percent) {
    return 'Лексический отпечаток PAN 2025 склоняется к ИИ ($percent/100); эта независимая англоязычная база выявляет распределения слов и словосочетаний, отличные от её человеческого корпуса';
  }

  @override
  String engineReasonPan25LexicalHuman(int percent) {
    return 'Лексический отпечаток PAN 2025 склоняется к человеку ($percent/100); это остаётся модельным свидетельством, а не доказательством авторства';
  }

  @override
  String engineReasonPan25LexicalNeutral(int percent) {
    return 'Лексический отпечаток PAN 2025 нейтрален ($percent/100) и не задаёт направления';
  }

  @override
  String engineReasonDetectRlZhAi(int percent) {
    return 'Отпечаток китайских символов DetectRL-ZH превысил консервативный порог доказательства ИИ ($percent/100); он независимо проверен на DeepSeek-V3, смешанных текстах, обратном переводе, возмущении символов и разной длине';
  }

  @override
  String engineReasonDetectRlZhNoAiSignal(int percent) {
    return 'Отпечаток китайских символов DetectRL-ZH не превысил консервативный порог доказательства ИИ ($percent/100); это воздержание, а не доказательство того, что текст написал человек';
  }

  @override
  String engineReasonCompressionCoherence(String value) {
    return 'Согласованность сжатия через границы ($value) превышает отсечку 95-го процентиля человеческих текстов PAN 2025 [слабый сигнал со стороны ИИ]';
  }

  @override
  String engineReasonAssistantResponseArtifact(int count) {
    return 'Обнаружено артефактов ответа диалогового ассистента: $count — например, обращение к заказчику или предложение доработать запрошенный текст';
  }

  @override
  String get engineReasonAdversarialNotInstalled =>
      'Модель обнаружения перефразирования не установлена; не участвовала в этом голосовании';

  @override
  String get engineReasonTransformerNotInstalled =>
      'Модель не установлена или активная модель не поддерживается; не участвовала в этом голосовании';

  @override
  String get modelRepairNoActiveVariant =>
      'Активная модель не найдена; загрузите рекомендуемую модель в разделе «Управление моделями».';

  @override
  String get modelRepairCustomRemoved =>
      'Пользовательская модель, которую не удалось загрузить, была удалена. Пользовательские модели нельзя автоматически загрузить повторно; повторно импортируйте модель и токенизатор.';

  @override
  String get modelRepairNoSource =>
      'Файл модели, который не удалось загрузить, был удалён, но источник каталога для повторной загрузки в данный момент недоступен; повторно загрузите рекомендуемую модель в разделе «Управление моделями».';

  @override
  String modelRepairRedownloaded(Object name) {
    return 'Обнаружено, что файл модели может быть повреждён или несовместим; $name был автоматически загружен повторно. Пожалуйста, запустите анализ снова.';
  }

  @override
  String modelRepairRedownloadFailed(Object name) {
    return 'Файл модели, который не удалось загрузить, был удалён, но автоматическая повторная загрузка не завершилась; проверьте подключение к сети и повторно загрузите $name в разделе «Управление моделями».';
  }

  @override
  String get engineTransformerNoActiveVariant =>
      'Активная модель Transformer не найдена; загрузите или активируйте её в разделе «Управление моделями»';

  @override
  String engineTransformerUnsupportedTokenizer(Object tokenizer) {
    return 'Тип токенизатора активной модели не поддерживается ($tokenizer); переключитесь на модель с поддержкой bert-wordpiece или roberta-bpe';
  }

  @override
  String get engineTransformerMissingPaths =>
      'Путь к модели Transformer или токенизатору отсутствует; загрузите повторно в разделе «Управление моделями»';

  @override
  String get engineTransformerMissingFiles =>
      'Файл модели Transformer или токенизатора не существует; загрузите повторно в разделе «Управление моделями»';

  @override
  String engineTransformerOpsetUnsupported(Object variantId) {
    return 'Версия ONNX opset не поддерживается (эта версия модели слишком новая; обновите приложение): $variantId';
  }

  @override
  String engineTransformerTokenizerCorrupt(Object message) {
    return 'Формат токенизатора повреждён: $message';
  }

  @override
  String get engineTransformerRepairFailed =>
      'Не удалось загрузить модель или выполнить вывод, автоматическое восстановление не завершилось; повторно загрузите активную модель Transformer и токенизатор в разделе «Управление моделями».';

  @override
  String get engineAdversarialNoActiveVariant =>
      'Активная модель обнаружения перефразирования не найдена';

  @override
  String get engineAdversarialMissingFiles =>
      'Файл модели или токенизатора не существует; загрузите повторно в разделе «Управление моделями»';

  @override
  String get engineAdversarialRepairFailed =>
      'Не удалось загрузить модель или выполнить вывод, автоматическое восстановление не завершилось; повторно загрузите модель обнаружения перефразирования и токенизатор в разделе «Управление моделями».';

  @override
  String engineReasonNotParticipatedWithError(Object error) {
    return 'Модель не участвовала в этом голосовании. $error';
  }

  @override
  String get patternNotAnalyzable =>
      'Фрагмент слишком короткий или похож на шум PDF/OCR; оценка ИИ на уровне предложения не выполнялась';

  @override
  String engineReasonTransformerLoadFailed(String error) {
    return 'Не удалось загрузить модель, она не участвовала в этом голосовании ($error)';
  }

  @override
  String engineReasonTransformerResult(String model, int aiCount, int total) {
    return '$model оценила, что $aiCount из $total предложений демонстрируют характеристики ИИ';
  }

  @override
  String get engineReasonAdversarialDetected =>
      'Состязательная модель обнаружила возможные следы ИИ, удалённые с помощью инструмента перефразирования (например, QuillBot / Undetectable.ai)';

  @override
  String get engineReasonAdversarialClean =>
      'Явных следов обхода через перефразирование не обнаружено';

  @override
  String get engineReasonGenericNotInstalled =>
      'Модель не установлена; не участвовала в этом голосовании';

  @override
  String patternGenericTransition(String word) {
    return 'общая связка «$word»';
  }

  @override
  String get helpAppBarTitle => 'Руководство пользователя';

  @override
  String get helpAboutTitle => 'О OmniTrace';

  @override
  String get helpAboutBody =>
      'OmniTrace — детектор ИИ-контента, работающий **полностью внутри вашего браузера**. Четыре независимых движка — нейросетевой классификатор Transformer, статистический анализ признаков, стилометрия и обнаружение состязательного переписывания — голосуют с весами о том, создан ли текст ИИ, и ваш документ никогда не покидает устройство.\n\nОтчёт выражает вывод как вероятность ИИ, отнесённую к одной из пяти фиксированных полос (ниже 20 %, 20–40 %, 40–60 %, 60–80 %, 80 % и выше), а также приводит свидетельства по предложениям, вклад каждого движка, свидетельства происхождения документа и имя файла при импорте. Границы не настраиваются, поэтому один и тот же документ всегда попадает в одну и ту же полосу. Если данных мало — слишком мало предложений или слов, либо движки слишком расходятся — он прямо об этом говорит, а не выжимает оценку.';

  @override
  String get helpComparisonTitle => 'Сравнение с ведущими инструментами';

  @override
  String get helpComparisonDisclaimer =>
      'Это сравнение составлено на основе публичной информации о каждом инструменте и общего восприятия рынка, только для справки по функциональному позиционированию — не проверенные третьей стороной эталонные данные.';

  @override
  String get helpVsGptZeroTitle => 'против GPTZero';

  @override
  String get helpVsGptZero1 =>
      'GPTZero выполняет основную работу в облаке и требует загрузки документа; все четыре движка OmniTrace работают в вашем собственном браузере, а содержимое никуда не отправляется.';

  @override
  String get helpVsGptZero2 =>
      'GPTZero стал пионером метрик Perplexity/Burstiness и выделения предложений — OmniTrace объединяет их и добавляет классификатор Transformer, стилометрический анализ и состязательную защиту, формируя ансамблевое голосование четырёх моделей вместо одной метрики.';

  @override
  String get helpVsGptZero3 =>
      'GPTZero работает по подписке; OmniTrace не требует подписки и не имеет ограничений использования.';

  @override
  String get helpVsTurnitinTitle => 'против Turnitin';

  @override
  String get helpVsTurnitin1 =>
      'Turnitin продаётся только учреждениям; частные лица не могут купить его напрямую. Любой может установить и использовать OmniTrace.';

  @override
  String get helpVsTurnitin2 =>
      'Процесс принятия решений Turnitin почти как чёрный ящик; OmniTrace предоставляет вероятность ИИ для каждого предложения, совпадающие шаблоны письма, а также разбивку баллов и причин по каждому модулю.';

  @override
  String get helpVsTurnitin3 =>
      'Turnitin в основном даёт бинарный результат «является ли это ИИ»; OmniTrace поддерживает маркировку человек/ИИ/смешанное на уровне абзаца/предложения.';

  @override
  String get helpVsOriginalityTitle => 'против Originality.ai';

  @override
  String get helpVsOriginality1 =>
      'Originality.ai берёт плату за текст по подписке и требует загрузки в облако; OmniTrace выполняет основную работу в браузере — без подписки и без ограничений по числу проверок.';

  @override
  String get helpVsOriginality2 =>
      'Originality.ai предлагает концепции проверки фактов и анализа читабельности; OmniTrace отвечает на это модулем стилевых характеристик на устройстве и может выполнять базовый анализ даже офлайн.';

  @override
  String get helpVsCopyleaksTitle => 'против Copyleaks';

  @override
  String get helpVsCopyleaks1 =>
      'Copyleaks в основном представляет собой облачный API, известный низким уровнем ложных срабатываний и надёжной многоязычной поддержкой; OmniTrace разделяет эту философию с многоязычной базовой моделью XLM-RoBERTa и ансамблевым голосованием нескольких моделей, но содержимое вашего документа никогда не загружается ни на какой сервер.';

  @override
  String get helpVsCopyleaks2 =>
      'У Copyleaks есть ограничения использования API в зависимости от тарифа; у OmniTrace ограничений использования нет.';

  @override
  String get helpVsWinstonTitle => 'против Winston AI';

  @override
  String get helpVsWinston1 =>
      'OCR изображений у Winston AI отправляет картинку в облако; OCR в OmniTrace предпочитает локальный OCR-сервер, который вы настраиваете, и обращается к облаку только если вы сами укажете ключ Gemini API — участвует ли облако вообще, решаете вы.';

  @override
  String get helpVsWinston2 =>
      'Winston AI известен аккуратными, готовыми для печати отчётами; OmniTrace динамически создаёт макет отчёта с помощью ИИ (возвращаясь к шаблону, если LLM не установлена), с возможностью экспорта в PDF/CSV/JSON/PNG.';

  @override
  String get helpAdvantagesTitle => 'Эксклюзивные преимущества OmniTrace';

  @override
  String get helpAdvantage1 =>
      'Проверка подлинности гиперссылок: автоматически проверяет, действительно ли доступны URL-адреса, найденные в документе; академические ссылки в формате DOI дополнительно проверяются по публичному реестру Crossref для подтверждения того, что журнал действительно индексирует эту работу.';

  @override
  String get helpAdvantage2 =>
      'Проверка подлинности цитирования: даже ссылки без каких-либо гиперссылок (обычный стиль «автор—год») можно проверить по библиографическим реестрам для обнаружения возможно вымышленных цитат — распространённый признак галлюцинаций ИИ.';

  @override
  String get helpAdvantage3 =>
      'Коррекция смещения ESL (неносители языка): автоматически обнаруживает характеристики письма неносителей языка и снижает вес статистической модели, избегая ошибочной оценки естественного письма неносителей как ИИ.';

  @override
  String get helpAdvantage4 =>
      'Импорт пользовательских моделей: продвинутые пользователи могут импортировать собственные локальные модели ONNX для замены или дополнения встроенных модулей обнаружения.';

  @override
  String get helpWorkflowTitle => 'Полный рабочий процесс';

  @override
  String helpWorkflowStepLabel(int step) {
    return 'Шаг $step';
  }

  @override
  String get helpWorkflowStep1Title => 'Загрузка и обновление моделей';

  @override
  String get helpWorkflowStep1Body =>
      'Приложение всегда открывается на главном экране. При первом запуске, если ни одна модель обнаружения ещё не установлена, появится запрос: хотите ли вы выбрать модель. Если отказаться, анализ можно начать сразу — его выполнят статистический и стилистический движки. Проверить, загрузить, обновить или удалить модели можно в любой момент через «Настройки → Управление моделями ИИ». При запуске приложение само проверяет наличие новой версии и отмечает значок настроек и пункт «Управление моделями ИИ», если доступно обновление.';

  @override
  String get helpWorkflowStep2Title => 'Выбор моделей (назначение и влияние)';

  @override
  String get helpWorkflowStep2Bullet1 =>
      'Многоязычный ИИ-классификатор (вес 40 %): анализирует ограниченные блоки абзацев, чтобы сохранить контекст, а затем переносит вероятности обратно на предложения для детальных доказательств. Если установлено несколько вариантов классификатора, для каждого анализа выбирается тот, который проверен для языка документа: китайским документам нужен отдельный современный детектор китайского, и приложение сообщает, когда этой модели нет.';

  @override
  String get helpWorkflowStep2Bullet2 =>
      'Модуль статистического анализа (вес 25%): анализ скользящего окна перплексии и burstiness, улавливающий регулярный ритм и предсказуемый выбор слов текста ИИ.';

  @override
  String get helpWorkflowStep2Bullet3 =>
      'Стилометрический анализ (вес 20%): семантическая плавность, повторяющиеся шаблоны предложений, использование связок — наиболее объяснимый, легче всего понять «почему».';

  @override
  String get helpWorkflowStep2Bullet4 =>
      'Состязательная защита (вес 15%): обнаруживает текст, который был «очищен» с помощью инструментов перефразирования (например, QuillBot, Undetectable.ai).';

  @override
  String get helpWorkflowStep2Bullet5 =>
      'LLM для составления отчётов (опционально): после установки текст отчёта динамически составляется LLM на устройстве; без неё приложение возвращается к фиксированному шаблону — сам анализ не страдает.';

  @override
  String get helpWorkflowStep2Bullet6 =>
      'Вы можете включать/отключать движки по отдельности и настраивать их веса в Настройках. Пять полос вывода используют фиксированные границы (20 % / 40 % / 60 % / 80 %) и не изменяются, поэтому один и тот же документ даёт одинаковый вывод для всех.';

  @override
  String get helpWorkflowStep3Title => 'Загрузка документа';

  @override
  String get helpWorkflowStep3Body =>
      'Три способа ввода: вставить текст, распознать изображение через OCR или импортировать документ (txt / md / pdf / docx / doc / odt). При импорте PDF сравниваются два разборщика текстового слоя, а нечитаемый вывод отбрасывается; отсканированные PDF распознаются постранично, если доступен OCR. При импорте имя файла появляется под заголовком ввода и отдельной строкой в заголовке отчёта; при вставке или наборе оно остаётся пустым.\n\nOCR предпочитает настроенный вами локальный сервер и использует облако, только если вы сами укажете ключ Gemini API.';

  @override
  String get helpWorkflowStep4Title => 'Запуск анализа';

  @override
  String get helpWorkflowStep4Body =>
      'Tap \"Start Detection\" and the enabled engines run with live progress shown on screen. Desktop browsers may run more work in parallel; iOS Web uses sequential execution and model release to avoid tab reloads. If non-native writing characteristics are detected, ESL bias correction is applied automatically (can be turned off in Settings). You can stop a running analysis at any time from the toolbar; the document text is kept, but unfinished results are not saved.';

  @override
  String get helpWorkflowStep5Title => 'Просмотр и экспорт результатов';

  @override
  String get helpWorkflowStep5Body =>
      'Страница отчёта включает: общий индикатор вероятности ИИ, тепловую карту на уровне предложений, разбивку баллов и причин по каждому модулю, подлинность гиперссылок и подлинность цитирования. Вы можете экспортировать полный отчёт в PDF, данные по каждому предложению в CSV, JSON (для интеграции систем) или карточку сводки в PNG (для обмена). Каждый анализ автоматически сохраняется в «Истории» для последующего просмотра.';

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
  String get helpWorkflowStep1ChipOnboarding => 'Первый запуск';

  @override
  String get helpWorkflowStep1ChipModelManager => 'Управление моделями';

  @override
  String get helpWorkflowStep1ChipUpdateCheck => 'Автопроверка обновлений';

  @override
  String get helpWorkflowStep2ChipTransformer => 'Transformer (40%)';

  @override
  String get helpWorkflowStep2ChipStatistics => 'Статистический анализ (25%)';

  @override
  String get helpWorkflowStep2ChipStylometry => 'Стилометрия (20%)';

  @override
  String get helpWorkflowStep2ChipAdversarial => 'Adversarial defense (15%)';

  @override
  String get helpWorkflowStep2ChipReportLlm => 'LLM отчёта (опционально)';

  @override
  String get helpWorkflowStep3ChipPaste => 'Вставить текст';

  @override
  String get helpWorkflowStep3ChipImageOcr => 'OCR изображения';

  @override
  String get helpWorkflowStep3ChipImportFormats =>
      'PDF / DOCX / DOC / ODT / TXT / MD';

  @override
  String get helpWorkflowStep3ChipCodeFormulaIsolation =>
      'Исключить код/формулы';

  @override
  String get helpWorkflowStep4ChipEnsemble => 'Ансамбль 4 движков';

  @override
  String get helpWorkflowStep4ChipLiveProgress => 'Прогресс в реальном времени';

  @override
  String get helpWorkflowStep4ChipEslCorrection => 'Коррекция ESL';

  @override
  String get helpWorkflowStep4ChipStoppable =>
      'Можно остановить в любой момент';

  @override
  String get helpWorkflowStep5ChipOverviewGauge => 'Общий индикатор ИИ';

  @override
  String get helpWorkflowStep5ChipSentenceHeatmap => 'Теплокарта предложений';

  @override
  String get helpWorkflowStep5ChipCitationVerification =>
      'Проверка цитирований';

  @override
  String get helpWorkflowStep5ChipExportFormats =>
      'Экспорт PDF / CSV / JSON / PNG';

  @override
  String get helpTuningTitle =>
      'Руководство по загрузке и настройке моделей (опыт не требуется)';

  @override
  String get helpTuningStep1Title => 'Откройте управление моделями';

  @override
  String get helpTuningStep1Body =>
      'На главном экране нажмите значок шестерёнки, чтобы открыть «Настройки», затем нажмите «Открыть» рядом с «Управление моделями ИИ».';

  @override
  String get helpTuningStep2Title => 'Выберите модель для вашего устройства';

  @override
  String get helpTuningStep2Body =>
      'Экран автоматически предлагает подходящий уровень модели на основе возможностей вашего устройства (ОЗУ, ядра ЦП) и перечисляет каждый доступный вариант для каждой роли (многоязычный классификатор / статистический анализ / состязательная защита / LLM для отчётов).';

  @override
  String get helpTuningStep3Title => 'Загрузка и использование';

  @override
  String get helpTuningStep3Body =>
      'Нажмите «Загрузить» рядом с нужной моделью и дождитесь завершения — первая загруженная вами модель автоматически станет активной. Если у вас установлено несколько вариантов, нажмите «Сделать активной», чтобы переключиться в любое время; нажмите значок корзины, чтобы удалить ненужные модели и освободить место.';

  @override
  String get helpTuningStep4Title => 'Обновление моделей';

  @override
  String get helpTuningStep4Body =>
      'Когда доступна новая версия, «Управление моделями ИИ» и значок шестерёнки настроек показывают значок — вернитесь на этот экран, чтобы увидеть и загрузить обновление (ранее установленные версии сохраняются, если вы не удалите их вручную).';

  @override
  String get helpTuningStep5Title =>
      'Расширенно: импорт пользовательских моделей';

  @override
  String get helpTuningStep5Body =>
      'Если у вас уже есть или вы настроили совместимую модель .onnx в другом месте, вы можете импортировать её через «Настройки → Импорт и тестирование пользовательской модели ONNX» — вам нужно предоставить файл модели, соответствующую конфигурацию токенизатора (или выбрать «нет») и индекс класса ИИ. Перед импортом приложение автоматически проверяет, не был ли этот же файл уже импортирован, чтобы избежать случайного дублирования.';

  @override
  String get helpOfficialLinksTitle =>
      'Официальные ссылки для загрузки моделей';

  @override
  String get helpOfficialLinksHint =>
      'Нажатие на элемент откроет официальную страницу этой модели в системном браузере.';

  @override
  String get helpLinkRoleTransformer =>
      'Многоязычный классификатор ИИ (Transformer, вес 40%)';

  @override
  String get helpLinkRoleStatistical =>
      'Статистическая модель перплексии (Statistical, вес 25%)';

  @override
  String get helpLinkRoleAdversarial =>
      'Модель обнаружения состязательного перефразирования (Adversarial, вес 15%)';

  @override
  String get helpLinkRoleLlm => 'LLM для составления отчётов (опционально)';

  @override
  String get privacyAppBarTitle => 'Политика конфиденциальности';

  @override
  String privacyPlatformTitle(String platform) {
    return 'Политика конфиденциальности $platform';
  }

  @override
  String privacyLastUpdated(String date) {
    return 'Последнее обновление: $date';
  }

  @override
  String get privacyIosOverview1 =>
      'OmniTrace не собирает никаких данных, связанных с вашей личностью, и не использует никакие данные для отслеживания, поэтому не требует разрешения App Tracking Transparency (ATT).';

  @override
  String get privacyIosOverview2 =>
      'Это приложение использует системный выбор файлов для доступа к файлам или изображениям, которые вы активно выбираете; оно не может получить доступ к файлам, которые вы не выбрали (это обеспечивается App Sandbox iOS).';

  @override
  String get privacyAndroidOverview1 =>
      'OmniTrace не собирает личные данные и не передаёт данные пользователя каким-либо третьим лицам.';

  @override
  String get privacyAndroidOverview2 =>
      'Это приложение обращается к хранилищу только тогда, когда вы активно выбираете импорт файла или изображения; оно не сканирует и не обращается к другим файлам в фоновом режиме.';

  @override
  String get privacyMacosOverview1 =>
      'OmniTrace работает в App Sandbox macOS и может получать доступ только к файлам, которые вы активно выбираете через системный диалог файлов (files.user-selected.read-write) — оно не может самостоятельно просматривать или обращаться к каким-либо другим файлам или папкам.';

  @override
  String get privacyMacosOverview2 =>
      'Доступ к сети (network.client) используется только для функций, перечисленных в разделе «Требуемое поведение подключения» ниже.';

  @override
  String get privacyWindowsOverview1 =>
      'OmniTrace — это автономное настольное приложение; данные хранятся в вашей локальной папке пользователя (например, AppData/Documents) и никогда не синхронизируются с облаком.';

  @override
  String get privacyWindowsOverview2 =>
      'Это приложение обращается только к файлам, которые вы активно выбираете для импорта; оно не сканирует другие файлы в фоновом режиме.';

  @override
  String get privacyDataHandling1 =>
      'У OmniTrace нет учётных записей пользователей, не требуется вход в систему, и оно не содержит никаких рекламных или отслеживающих SDK третьих лиц в какой-либо форме.';

  @override
  String get privacyDataHandling2 =>
      'Любое содержимое документа, которое вы вводите, вставляете или импортируете, полностью анализируется моделями ИИ на вашем собственном устройстве — оно никогда не загружается на серверы OmniTrace или какие-либо серверы третьих лиц.';

  @override
  String get privacyDataHandling3 =>
      'Результаты анализа и история хранятся только в собственной папке приложения на вашем устройстве; запись содержит проанализированный текст, оценки, время и имя исходного файла, если документ был импортирован. Очистка истории в приложении или удаление приложения удаляет эти данные. OmniTrace не хранит никаких копий.';

  @override
  String get privacyNetworkIntro =>
      'Основное обнаружение ИИ в этом приложении полностью выполняется на устройстве, но следующие три функции требуют доступа к сети:';

  @override
  String get privacyNetwork1 =>
      '1. Каталог и загрузка моделей: подключение к GitHub Releases / Hugging Face для загрузки выбранных вами моделей обнаружения. Только загрузка — данные пользователя никогда не отправляются. Поскольку загруженные модели можно получить повторно в любой момент, они исключены из резервных копий iCloud и устройства.';

  @override
  String get privacyNetwork2 =>
      '2. Проверка обновлений модели: при запуске приложение подключается только для сравнения номеров версий, что используется для отображения доступности новой версии.';

  @override
  String get privacyNetwork3 =>
      '3. Проверка подлинности гиперссылок и цитирования: включена по умолчанию, можно отключить в Настройках. При включении URL-адрес или библиографический текст, обнаруженный в документе, отправляется напрямую на этот URL или в публичный API Crossref, отправляя только текст URL/DOI/цитирования — никогда остальное содержимое документа.';

  @override
  String get privacyNetwork4 =>
      '4. Распознавание текста (OCR): используется встроенный механизм операционной системы (Apple Vision в iOS / iPadOS / macOS, Google ML Kit в Android, Windows.Media.Ocr в Windows). Изображения и распознанный текст обрабатываются на устройстве и никуда не отправляются. В Android ML Kit может отправлять статистику использования без содержимого изображений и текста в соответствии с условиями Google.';

  @override
  String get privacyRightsIntro =>
      'Вы можете в любое время очистить свою локальную историю анализа в разделе «История», отключить проверку гиперссылок/цитирования в «Настройках» или удалить все локальные данные, выполнив';

  @override
  String get privacyRemoveIos => 'удаление приложения';

  @override
  String get privacyRemoveAndroid => 'удаление приложения';

  @override
  String get privacyRemoveMacos => 'перемещение приложения в Корзину';

  @override
  String get privacyRemoveWindows => 'удаление приложения';

  @override
  String get privacyDisclaimer =>
      'Эта страница представляет собой объяснение конфиденциальности, написанное OmniTrace для отражения фактического функционального поведения, а не формальный юридический документ, проверенный юристом; для формальной проверки соответствия законам вашего региона обратитесь к независимому юристу.';

  @override
  String get privacyPurchaseApple =>
      'Покупки и пробный период: на iPhone, iPad и Mac 7-дневный пробный период и разовая покупка версии Pro обрабатываются App Store. Платёжными данными управляет Apple; OmniTrace не получает ваше имя, Apple ID или платёжные данные и лишь проверяет статус покупки на устройстве.';

  @override
  String get privacySectionOverviewIos =>
      'Обзор (эквивалент «Меток конфиденциальности» App Store)';

  @override
  String get privacySectionOverviewAndroid =>
      'Обзор (эквивалент раскрытия «Безопасность данных» Google Play)';

  @override
  String get privacySectionOverviewMacos => 'Обзор (разрешения App Sandbox)';

  @override
  String get privacySectionOverviewWindows => 'Обзор';

  @override
  String get privacySectionDataHandling => 'Как мы обрабатываем ваши данные';

  @override
  String get privacySectionNetwork => 'Необходимые сетевые подключения';

  @override
  String get privacySectionRights => 'Ваши права';

  @override
  String get privacyGenericPlatformName => 'Эта платформа';

  @override
  String settingsVersionSubtitle(String version, String build) {
    return 'Версия $version (Build $build) · Конфиденциальный локальный движок';
  }

  @override
  String get webOcrSettingsTitle => 'Настройки Web OCR';

  @override
  String get webOcrPurpose =>
      'Распознаёт печатный или рукописный текст на изображении до анализа.';

  @override
  String get webOcrGeminiKeyTitle => 'Ключ API Gemini (необязательно)';

  @override
  String get webOcrGetKeyButton => 'Получить ключ';

  @override
  String get webOcrGeminiDescription =>
      'Используется только при недоступности локального OCR-сервера. Ключ хранится в этом браузере.';

  @override
  String get webOcrLocalServerTitle => 'Локальный OCR-сервер (рекомендуется)';

  @override
  String get webOcrLocalServerDescription =>
      'Запускает OCR на компьютере через Apple Vision в macOS или Windows OCR в Windows. Укажите локальную конечную точку ниже.';

  @override
  String get webOcrSetupGuideButton => 'Руководство по настройке';

  @override
  String get webOcrPriorityTitle => 'Порядок распознавания';

  @override
  String get webOcrPriorityDescription =>
      '1. Локальный OCR-сервер при заданном URL\n2. Gemini при заданном ключе API\n3. Точная диагностика при сбое обоих способов';

  @override
  String get webOcrSetupGuideTitle => 'Настройка локального OCR-сервера';

  @override
  String get webOcrSetupGuideBody =>
      '1. Нажмите Открыть проект OCR ниже.\n2. macOS: загрузите setup_and_run_ocr.sh, откройте Терминал и выполните: bash ~/Downloads/setup_and_run_ocr.sh\n3. Windows: загрузите setup_and_run_ocr.bat, дважды щёлкните и разрешите установку.\n4. Дождитесь сообщения о готовности OCR; автозапуск также будет настроен.\n5. Введите http://127.0.0.1:5001/ocr и нажмите Проверить соединение.\n6. Откройте OCR изображения и выберите чёткое изображение.\n\nДля 127.0.0.1 браузер и сервер должны работать на одном компьютере. При сбое проверьте установку, порт 5001 и окончание /ocr.';

  @override
  String get webOcrOpenProjectButton => 'Открыть проект OCR';

  @override
  String get webOcrTestServerButton => 'Проверить соединение';

  @override
  String get webOcrTestServerMissingUrl =>
      'Сначала введите URL локального OCR-сервера.';

  @override
  String get webOcrTestServerSuccess => 'Локальный OCR-сервер запущен и готов.';

  @override
  String get webOcrTestServerFailure =>
      'Не удалось подключиться к локальному OCR-серверу. Проверьте руководство, брандмауэр и URL.';

  @override
  String get workspaceModeSectionTitle => 'Режим рабочего пространства';

  @override
  String get workspaceModeSectionSubtitle =>
      'Выберите размещение источника, анализа в реальном времени и итоговых доказательств.';

  @override
  String get workspaceModeOriginal => 'Исходный макет';

  @override
  String get workspaceModeCommandGrid => 'Командная сетка';

  @override
  String get workspaceModeTimeline => 'Хронология миссии';

  @override
  String get workspaceModeEvidence => 'Полотно доказательств';

  @override
  String get workspaceModeTooltip => 'Сменить режим рабочего пространства';

  @override
  String get workspaceMoreMenuTooltip => 'Дополнительные параметры';

  @override
  String get workspaceLanguageMenuTitle => 'Язык';

  @override
  String get workspaceStageImport => 'Импорт';

  @override
  String get workspaceStageParse => 'Разбор';

  @override
  String get workspaceStageAnalyze => 'Анализ четырьмя модулями';

  @override
  String get workspaceStageVerify => 'Проверка';

  @override
  String get workspaceStageReport => 'Отчёт';

  @override
  String get workspaceLiveFindings => 'Текущие результаты';

  @override
  String get workspaceTelemetry => 'Телеметрия анализа';

  @override
  String get workspaceDocument => 'Рабочая область документа';

  @override
  String get workspaceOverallProgress => 'Общий прогресс';

  @override
  String workspaceProgressStatusSummary(
    Object current,
    Object stage,
    Object total,
  ) {
    return 'Шаг $current/$total · $stage';
  }

  @override
  String get workspaceWaiting => 'Ожидание документа';

  @override
  String get workspaceAnalyzing => 'Идёт анализ';

  @override
  String get workspaceAnalysisComplete => 'Анализ завершён';

  @override
  String workspaceAnalysisActivity(
    Object done,
    Object engines,
    Object seconds,
    Object total,
  ) {
    return 'Завершено модулей: $done/$total · Прошло $seconds с · Выполняется: $engines';
  }

  @override
  String workspaceAnalysisSlow(Object seconds) {
    return 'Анализ продолжается, интерфейс отвечает. За последние $seconds с ни один модуль не завершился; большим документам или локальным моделям может требоваться больше времени.';
  }

  @override
  String get workspaceAnalysisFailed =>
      'Анализ неожиданно остановился. Повторите попытку или проверьте настройки модели.';

  @override
  String get workspaceNewAnalysis => 'Новый анализ';

  @override
  String get workspaceStopAnalysis => 'Остановить анализ';

  @override
  String get workspaceStopAnalysisTitle => 'Остановить текущий анализ?';

  @override
  String get workspaceStopAnalysisBody =>
      'Анализ всё ещё выполняется. Текст документа сохранится, но незавершённые результаты не будут записаны.';

  @override
  String get workspaceAnalysisStopped =>
      'Анализ остановлен. Текст документа остался в рабочем пространстве.';

  @override
  String get workspaceSelectedEvidence => 'Выбранное доказательство';

  @override
  String get workspaceNoEvidence =>
      'Доказательства по предложениям появятся после завершения модулей.';

  @override
  String workspacePreliminaryVerdict(int percent) {
    return 'Предварительная вероятность ИИ: $percent%';
  }

  @override
  String get workspaceSentenceSignalTooltip =>
      'Процент — это собственная оценка модели для этого предложения, а не заключение по документу. Чем выше, тем больше формулировка похожа на текст ИИ. Низкая оценка лишь означает, что модель не увидела в этом предложении признаков ИИ; это не доказательство написания человеком. Числа с пометкой «не учитывается» получены от движка, не достигшего порога доказательности. Итоговый отчёт объединяет движки с учётом их весов.';

  @override
  String get workspaceSentenceSignalHeader => 'Сигнал ИИ по предложению';

  @override
  String get workspaceSentenceColumnHeader => 'Предложение';

  @override
  String get workspaceAiEvidenceIndexShort => 'индекс';

  @override
  String reportEngineRelationshipNoEvidence(String engine, int weight) {
    return '$engine в этот раз не нашёл свидетельств и потому не участвовал в голосовании (вес роли $weight %). Это значит, что по своей оси он не обнаружил следов ИИ, а не что он считает текст написанным человеком.';
  }

  @override
  String reportEngineRelationshipDirectionalOnly(String engine, int weight) {
    return '$engine обнаружил только слабый направленный сигнал. При скрининге он дисконтируется и не засчитывается как доказательство, прошедшее порог (предел веса роли $weight %).';
  }

  @override
  String telemetrySummarySingleSource(String engine) {
    return 'В этот раз что-то нашёл только $engine; остальные движки не обнаружили ничего. Вывод опирается на единственную линию свидетельств — соответственно оценивайте уверенность.';
  }

  @override
  String telemetrySummarySilentEngines(int count) {
    return 'Ещё $count движк(ов) отработали, но не нашли свидетельств и были исключены из голосования, чтобы «нечего сообщить» не засчиталось как «похоже на написанное человеком».';
  }

  @override
  String get engineReasonPplUncalibratedLanguage =>
      'Перплексия не учитывалась для этого документа: модель перплексии (DistilGPT2) обучена только на английском, а на китайском, японском или корейском тексте она измеряет предсказуемость байтов, а не языка. По размеченным данным она разделяет человеческое и ИИ-письмо в этих языках в 0 % случаев, поэтому её учёт лишь порождал бы ложные срабатывания.';

  @override
  String settingsCalibrationByLanguage(String breakdown) {
    return 'База по языкам: $breakdown';
  }

  @override
  String settingsCalibrationLegacySamples(int count) {
    return 'Есть $count более ранних образцов без языковой метки — их нельзя отнести ни к одной языковой базе: исходный текст не сохраняется, поэтому язык уже не восстановить. Они будут вытеснены новыми анализами.';
  }

  @override
  String engineRoutedToBetterVariant(String variant, String language) {
    return 'Для этого документа выбран «$variant»: выбранный вами вариант не проверен для $language, а этот проверен.';
  }

  @override
  String engineLanguageNotValidated(String variant, String language) {
    return '«$variant» — многоязычная модель, но она не проверена на $language; считайте её оценку более слабым свидетельством, чем для проверенного языка.';
  }

  @override
  String engineLanguageUnsupported(String variant, String language) {
    return '«$variant» не охватывает $language. Оценка приводится только для справки и не является свидетельством в любую сторону.';
  }

  @override
  String get engineReasonPplLanguageUndetermined =>
      'Перплексия не учитывалась: язык этого документа определить не удалось, поэтому нет калиброванного порога для сравнения. Угадывать язык означало бы применить неверную шкалу — именно ту ошибку, которую эта проверка и предотвращает.';

  @override
  String engineReasonPplNoCalibrationForModel(String model, String language) {
    return 'Перплексия не учитывалась: для используемой модели «$model» порог для $language ещё не измерен. Без калиброванной шкалы исходное значение ничего не означает, поэтому оно исключено, а не угадано.';
  }

  @override
  String engineReasonPplSkippedConstrainedWeb(int sizeMb) {
    return 'iOS browser memory limit: skipped the large perplexity model (~$sizeMb MB) and used local statistical features to avoid a reload during analysis.';
  }

  @override
  String get inputNoEditingRecordHint =>
      'Этот формат не содержит истории правок. PDF, изображения и вставленный текст не сохраняют сведений о том, как они создавались, поэтому анализ опирается только на текстовую статистику. Если удастся получить исходный .docx, .odt или .doc, его история правок — гораздо более веское свидетельство, и в отличие от статистики она не слабеет по мере развития языковых моделей.';

  @override
  String get reportLowScoreNotProofOfHuman =>
      'Низкая оценка не подтверждает, что текст написал человек. Свидетельств происхождения нет, поэтому вывод опирается лишь на текстовую статистику, которая надёжно выявляет шаблонное письмо, но не хорошо написанные тексты современных моделей.';

  @override
  String get reportProvenanceContradictsLowScore =>
      'Собственная история правок файла противоречит этой низкой оценке. Свидетельства происхождения не слабеют по мере развития языковых моделей, тогда как текстовая статистика не распознаёт хорошо написанные тексты современных моделей. Сначала изучите свидетельства происхождения ниже, а затем делайте выводы из оценки выше.';

  @override
  String provenanceSignalConcentratedBatch(
    int paragraphs,
    int total,
    int percent,
  ) {
    return '$paragraphs из $total абзацев относятся к одному сеансу правки и содержат $percent % слов — это согласуется с тем, что данный блок написан или вставлен за один раз, даже если в файле есть другие сеансы правки.';
  }

  @override
  String provenanceSignalAiGenerator(String name) {
    return 'Файл указывает, что создан инструментом ИИ-письма: «$name». Это происхождение, заявленное самим файлом, а не догадка по стилю.';
  }

  @override
  String provenanceSignalProgrammatic(int words) {
    return '$words слов без пакетов правок (RSID) и без времени редактирования: файл создан за один проход программой или экспортом, а не набран в текстовом редакторе. Конвертеры делают так же, поэтому это лишь косвенное свидетельство.';
  }

  @override
  String findingEvasionDetected(int count) {
    return 'Обнаружено $count следов обхода на уровне символов (символы нулевой ширины, визуально идентичные буквы, управляющие символы направления). Обычные текстовые редакторы такого не создают — текст обрабатывали, чтобы обойти проверку.';
  }

  @override
  String findingCitationsNotFound(int notFound, int total) {
    return 'Из $total процитированных работ $notFound не найдены ни в одной из проверенных библиографических баз. Выдуманные ссылки — это поведение языковых моделей, и в отличие от стиля, существование статьи есть проверяемый факт.';
  }

  @override
  String findingCitationsAllVerified(int total) {
    return 'Все $total процитированных работ найдены в публичных базах.';
  }

  @override
  String findingEditingRecordNormal(int minutes, int revisions) {
    return 'В файле записано $minutes минут правки за $revisions сохранений, что согласуется с тем, что текст создавался в этом документе.';
  }

  @override
  String findingPublicationPredatesGenerativeAi(String doi, int year) {
    return 'Исходный DOI $doi соответствует этому документу и зарегистрирован в $year году — до появления современных генеративных систем письма на базе ИИ.';
  }

  @override
  String findingPublicationIdentityMismatch(String doi) {
    return 'Исходный DOI $doi разрешается, но зарегистрированное по нему название не совпадает с этим документом. Проверьте идентичность документа, прежде чем на него опираться.';
  }

  @override
  String get integratedStabilityUnavailable =>
      'Стабильность по сегментам недоступна · ни одно доказательство на уровне предложений не проголосовало';

  @override
  String get integratedNeutralBaseline =>
      'Не найдено характерных для авторства доказательств, достаточно сильных для повышения уровня. Показанный результат — лучший доступный направленный скрининг, а не утверждение, что доказательства ИИ и человека равны.';

  @override
  String get reportVerifiableFindingsTitle => 'Что можно проверить';

  @override
  String get reportVerifiableFindingsSubtitle =>
      'Каждый пункт ниже можно проверить независимо. В отличие от вероятности, они не слабеют по мере развития языковых моделей.';

  @override
  String get aiSignalInventoryTitle => 'Перечень сигналов ИИ';

  @override
  String get aiSignalInventorySubtitle =>
      'Каждый связанный с ИИ сигнал, обнаруженный в этом анализе, перечислен по отдельности с категорией, силой, ролью в заключении и местом обнаружения, чтобы каждый пункт можно было сверить с исходным файлом или текстом.';

  @override
  String get aiSignalInventoryEmpty =>
      'В этом анализе не обнаружено ни одного сигнала ИИ. Это не обязательно означает, что документ написан человеком.';

  @override
  String aiSignalInventoryCount(int count) {
    return 'Сигналов: $count';
  }

  @override
  String get aiSignalColumnCategory => 'Категория';

  @override
  String get aiSignalColumnSignal => 'Сигнал';

  @override
  String get aiSignalColumnStrength => 'Сила';

  @override
  String get aiSignalColumnRole => 'Роль в заключении';

  @override
  String get aiSignalColumnLocation => 'Где найдено';

  @override
  String get aiSignalLocationBody => 'Основной текст';

  @override
  String get aiSignalLocationSentences => 'Анализ по предложениям';

  @override
  String get aiSignalLocationReferences => 'Список литературы';

  @override
  String aiSignalEngineStatement(String engine, int percent, String reasons) {
    return '$engine: сигнал ИИ $percent%. Причины: $reasons';
  }

  @override
  String aiSignalSentencesFlagged(int count, int threshold, String sentences) {
    return 'Предложений, достигших порога ИИ $threshold% в нейросетевых моделях: $count — предложения $sentences';
  }

  @override
  String aiSignalPatternStatement(String pattern, int count, String sentences) {
    return '$pattern: в $count предлож. (предложения $sentences)';
  }

  @override
  String get aiSignalCategoryFileNative => 'Собственный след ИИ в файле';

  @override
  String get aiSignalCategoryConcealment => 'След «отмывания» / подделки';

  @override
  String get aiSignalCategoryEvasion => 'Символы обхода';

  @override
  String get aiSignalCategoryTextEngine => 'Текстовый движок';

  @override
  String get aiSignalCategorySentence => 'Шаблон по предложениям';

  @override
  String get aiSignalCategoryProcess => 'Аномалия процесса написания';

  @override
  String get aiSignalCategorySource => 'Целостность источников';

  @override
  String get aiSignalCategoryInformational => 'Справочно';

  @override
  String get aiSignalStrengthStrong => 'Сильный';

  @override
  String get aiSignalStrengthNotable => 'Заметный';

  @override
  String get aiSignalStrengthInfo => 'Справочно';

  @override
  String get aiSignalRoleIdentity =>
      'Доказательство авторства: может само по себе задать направление «ИИ»';

  @override
  String get aiSignalRoleStrengthens =>
      'Усиливает уже имеющееся направление «ИИ»';

  @override
  String get aiSignalRoleConcealment =>
      'Усиливает направление «ИИ»; история правки больше не считается доказательством написания человеком';

  @override
  String get aiSignalRoleVetoesHuman =>
      'История правки больше не считается доказательством написания человеком; не сдвигает к ИИ';

  @override
  String get aiSignalRoleTextInference =>
      'Статистический вывод по тексту, учитывается через объединение доказательств';

  @override
  String get aiSignalRoleEvasion =>
      'Намеренный обход; лишь слабая поддержка, если текстовые движки уже показывают сигналы ИИ';

  @override
  String get aiSignalRoleSourceQuality =>
      'Качество источников; не учитывается в заключении об авторстве';

  @override
  String get aiSignalRoleInformational => 'Только для справки; не учитывается';

  @override
  String findingBulkPaste(int characters) {
    return 'Во время ввода зафиксирована одна вставка объёмом $characters символов. Языковая модель не может подделать то, как текст появляется в редакторе — этот блок здесь не набирали.';
  }

  @override
  String findingWrittenInApp(int minutes, int deleted) {
    return 'Текст набирался в этом приложении $minutes минут, при этом было исправлено $deleted символов. Написание, происходящее здесь, оставляет след, который не воспроизведёт ни одна языковая модель.';
  }

  @override
  String get evidenceMatrixTitle => 'Оценка по нескольким видам доказательств';

  @override
  String get evidenceMatrixSubtitle =>
      'Шесть осей показаны отдельно. На вердикт влияют только характерные для авторства доказательства; охват показывает, что вообще удалось проверить.';

  @override
  String evidenceMatrixCoverage(int available, int total) {
    return 'Охват доказательств: $available из $total осей';
  }

  @override
  String get evidenceAxisText => 'Следы генерации текста';

  @override
  String get evidenceAxisTextNote =>
      'Вероятностные закономерности от четырёх локальных детекторов';

  @override
  String get evidenceAxisProcess => 'Процесс написания';

  @override
  String get evidenceAxisProcessNote =>
      'События набора, правки и вставки, зафиксированные без сохранения их содержимого';

  @override
  String get evidenceAxisOrigin => 'Происхождение документа';

  @override
  String get evidenceAxisOriginNote =>
      'Время редактирования, число сохранений и метаданные DOCX/ODT/RSID';

  @override
  String get evidenceAxisSources => 'Достоверность утверждений и источников';

  @override
  String get evidenceAxisSourcesNote =>
      'Проверяемые утверждения, привязки цитат и библиографическая сверка';

  @override
  String get evidenceStateUnavailable => 'Недоступно';

  @override
  String get evidenceStateInconclusive => 'Неоднозначно';

  @override
  String get evidenceStateReassuring => 'Согласуется';

  @override
  String get evidenceStateConcern => 'Проверить';

  @override
  String get evidenceStrengthNone => 'Доказательств нет';

  @override
  String get evidenceStrengthLimited => 'Ограниченные';

  @override
  String get evidenceStrengthModerate => 'Умеренные';

  @override
  String get evidenceStrengthStrong => 'Сильные';

  @override
  String get evidenceMatrixTextOnlyWarning =>
      'Доступна была только ось текстовых закономерностей. Современный ИИ умеет имитировать человеческую прозу, поэтому этот отчёт не может установить авторство по одной лишь оценке.';

  @override
  String get evidenceMatrixStrongConcern =>
      'По меньшей мере одна независимая ось содержит сильный сигнал к проверке. Изучите это доказательство, прежде чем полагаться на текстовую оценку.';

  @override
  String findingUnsupportedClaims(int unsupported, int total) {
    return '$unsupported из $total проверяемых утверждений содержат числа, сравнения или ссылки на исследования без привязки к источнику в том же предложении. Это не доказывает их ложность, но указывает, какие утверждения стоит проверить в первую очередь.';
  }

  @override
  String get integratedAssessmentTitle => 'Сводная оценка авторства';

  @override
  String get integratedInsufficientEvidence =>
      'Измеримый сигнал авторства отсутствует';

  @override
  String get integratedLikelyAi => 'Скорее сгенерировано ИИ';

  @override
  String get integratedLikelyMixed => 'Скорее смешанное: человек и ИИ';

  @override
  String get integratedLikelyHuman => 'Скорее не сгенерировано ИИ';

  @override
  String get integratedBalanced =>
      'Явного преобладания сигнала ИИ не обнаружено';

  @override
  String get integratedPreliminaryAi =>
      'Сейчас склоняется к ИИ, вблизи границы';

  @override
  String get integratedPreliminaryHuman =>
      'Сейчас склоняется к человеку, вблизи границы';

  @override
  String integratedLikelihoodLabel(int percent) {
    return 'Индекс доказательств ИИ: $percent/100';
  }

  @override
  String get integratedLikelihoodUnavailable =>
      'Индекс доказательств ИИ: оценить невозможно';

  @override
  String integratedTextScoreLabel(int percent) {
    return 'Оценка текстовой модели: $percent %';
  }

  @override
  String integratedConfidenceLabel(String confidence) {
    return 'Уверенность: $confidence';
  }

  @override
  String get integratedConfidenceLow => 'Низкая';

  @override
  String get integratedConfidenceModerate => 'Средняя';

  @override
  String get integratedConfidenceHigh => 'Высокая';

  @override
  String integratedEvidenceSufficiency(int percent, String tier) {
    return 'Достаточность доказательств: $percent/100 · $tier';
  }

  @override
  String get integratedIncompleteModelWarning =>
      'Core text engines did not fully participate. This is a low-coverage screening result and should not be compared directly with a complete model analysis. Complete the recommended analysis models in Model Management; if they are already installed, check tokenizer support, missing files, or Web/ONNX Runtime compatibility.';

  @override
  String get integratedEvidenceTierScreening => 'предварительный скрининг';

  @override
  String get integratedEvidenceTierReference => 'справочный уровень';

  @override
  String get integratedEvidenceTierStrong => 'хорошо обосновано';

  @override
  String integratedBoundaryAi(int index, int gap) {
    return 'Индекс $index — лишь слабое направление в сторону ИИ, он по-прежнему на $gap пунктов ниже линии повышения в 60 пунктов. Авторство ИИ не установлено.';
  }

  @override
  String integratedBoundaryHuman(int index, int gap) {
    return 'Индекс $index склоняется к человеку и по-прежнему на $gap пунктов ниже линии повышения ИИ в 60 пунктов, но ограниченные доказательства не позволяют исключить помощь ИИ.';
  }

  @override
  String integratedEvidenceCoverage(int families, int coverage) {
    return 'Семейства направленных сигналов: $families/4 · охват применимости $coverage %';
  }

  @override
  String get integratedEvidenceGatePassed => 'Порог доказательств ИИ: пройден';

  @override
  String get integratedEvidenceGateNotPassed =>
      'Порог доказательств ИИ: не пройден · только направленный скрининг';

  @override
  String integratedQualifiedWarning(String reason) {
    return '$reason Система по-прежнему указывает наиболее вероятное направление, но уверенность снижена; воспринимайте это как результат скрининга, а не доказательство.';
  }

  @override
  String get integratedIndexCaveat =>
      'Отдельный порог доказательств ИИ показывает, достаточно ли независимого подтверждения для повышения уровня. Качество цитирования, поведение при вставке и подозрительные метаданные сами по себе не могут дать вердикт об ИИ. Это оценка доказательности, а не откалиброванная статистическая вероятность.';

  @override
  String get reportTextEngineSignalExplanation =>
      'Эти полосы показывают диагностические сигналы четырёх текстовых движков. Родственные движки объединяются по семействам — включая консервативно дисконтированный вывод классификатора на стороне человека — прежде чем применяются языковая и доменная применимость и надёжность калибровки. Направление отвечает на вопрос, какое объяснение лучше подкреплено; отдельный порог доказательств ИИ отвечает, достаточно ли этого подкрепления для повышения уровня.';

  @override
  String reportSynthesisTextScoreContext(int percent) {
    return 'Исходная оценка текстовой модели по четырём движкам: $percent %. Это один из входов сводной оценки, а не второй вердикт.';
  }

  @override
  String reportSynthesisStrongestTextSignal(String label, int percent) {
    return 'Самый сильный сигнал текстовых движков: $label ($percent %). Он может влиять на оценку текстовой модели, но сам по себе не отменяет сводную оценку.';
  }

  @override
  String composerTextScoreThresholdReached(
    int aiPercent,
    int thresholdPercent,
  ) {
    return 'Исходная оценка текстовой модели — $aiPercent %, она достигает диагностической отметки $thresholdPercent %. Это лишь наблюдение за текстовым сигналом; направление авторства в отчёте по-прежнему задаёт сводная оценка выше.';
  }

  @override
  String composerTextScoreThresholdNotReached(
    int aiPercent,
    int thresholdPercent,
  ) {
    return 'Исходная оценка текстовой модели — $aiPercent %, что ниже диагностической отметки $thresholdPercent %. Недостижение этой отметки не является доказательством авторства человека; направление авторства в отчёте по-прежнему задаёт сводная оценка выше.';
  }

  @override
  String telemetryIntegratedVerdict(
    String direction,
    int percent,
    String confidence,
  ) {
    return 'После взвешивания доступных доказательств документ оценивается как «$direction» (индекс доказательств ИИ $percent/100, уверенность $confidence).';
  }

  @override
  String telemetryIntegratedUnavailable(String direction, String confidence) {
    return 'Доступные модули не дали измеримого направления авторства («$direction», уверенность $confidence); числовой индекс не выдан.';
  }

  @override
  String integratedStabilityLabel(int percent, int lower, int upper) {
    return 'Стабильность по сегментам $percent % · интервал $lower–$upper %';
  }

  @override
  String integratedInputQualityLabel(int percent) {
    return 'Качество извлечения входных данных: $percent %';
  }

  @override
  String integratedCalibrationLabel(String value, int count) {
    return 'Подходящая локальная база: p=$value · n=$count';
  }

  @override
  String analysisReadinessLabel(String level) {
    return 'Базовая уверенность до анализа: $level';
  }

  @override
  String get analysisReadinessShortText => 'нужно больше текста';

  @override
  String get analysisReadinessFewSentences => 'слишком мало сегментов';

  @override
  String get analysisReadinessCoreModel => 'основной классификатор недоступен';

  @override
  String get analysisReadinessFewEngines => 'включено менее двух движков';

  @override
  String get analysisReadinessExtraction => 'качество извлечения ограничено';

  @override
  String get analysisReadinessBaseline => 'подходящей локальной базы нет';

  @override
  String get ocrChipLocalVerified => 'Локальный OCR (проверен)';

  @override
  String get ocrChipLocalUntested => 'Локальный OCR (не проверен)';

  @override
  String get ocrChipGeminiVerified => 'Gemini (проверен)';

  @override
  String get ocrChipGeminiUntested => 'Gemini (не проверен)';

  @override
  String get ocrChipNone => 'Движок OCR: не настроен';

  @override
  String ocrErrorLocalServerReported(String detail) {
    return 'Локальный сервер OCR сообщил об ошибке: $detail';
  }

  @override
  String get ocrErrorLocalServerFormat =>
      'Локальный сервер OCR вернул несовместимый формат ответа; ожидался массив текстовых блоков, results[].text или text.';

  @override
  String get ocrErrorNoTextDetected =>
      'OCR завершён, но в изображении не найдено пригодного текста.';

  @override
  String ocrErrorLocalServerStatus(String status, String detail) {
    return 'Локальный сервер OCR вернул HTTP $status: $detail';
  }

  @override
  String ocrErrorLocalUnreachable(String detail) {
    return 'Не удалось связаться с локальным сервером OCR либо истекло время ожидания: $detail';
  }

  @override
  String get ocrErrorNotConfigured =>
      'OCR ещё не настроен. Укажите ключ API Gemini в настройках или адрес локального сервера OCR.';

  @override
  String get ocrErrorGeminiNoParsableText =>
      'Gemini ответил, но в ответе нет пригодного для разбора текста.';

  @override
  String get ocrErrorGeminiRateLimited =>
      'Gemini OCR достиг предела частоты или квоты (429). Повторите попытку позже или используйте локальный сервер OCR.';

  @override
  String ocrErrorGeminiBadRequest(String detail) {
    return 'Gemini OCR отклонил запрос (400): $detail';
  }

  @override
  String get ocrErrorGeminiUnauthorized =>
      'Ключ API Gemini недействителен или не авторизован (401). Вставьте действительный ключ ещё раз.';

  @override
  String ocrErrorGeminiHttpFailed(String status, String detail) {
    return 'Сбой Gemini OCR (HTTP $status): $detail';
  }

  @override
  String ocrErrorGeminiException(String detail) {
    return 'Gemini OCR не смог подключиться или разобрать ответ: $detail';
  }

  @override
  String get ocrErrorNoImageData =>
      'Данные изображения не получены. Выберите изображение заново; если ошибка повторяется, браузер, возможно, не передаёт байты файла.';

  @override
  String ocrErrorGeminiKeyInvalid(String status) {
    return 'Ключ API Gemini недействителен или не авторизован (HTTP $status).';
  }

  @override
  String ocrErrorGeminiTestFailed(String status) {
    return 'Проверка подключения к API Gemini не удалась (HTTP $status).';
  }

  @override
  String ocrErrorGeminiTestException(String detail) {
    return 'Проверка подключения к API Gemini не удалась: $detail';
  }

  @override
  String get ocrErrorNativePluginNoPing =>
      'Нативный плагин OCR на этой платформе не ответил на ping.';

  @override
  String get ocrErrorNativePluginMissing =>
      'На этой платформе не зарегистрирован нативный плагин OCR.';

  @override
  String ocrErrorNativeCheckFailed(String detail) {
    return 'Не удалось проверить нативный плагин OCR: $detail';
  }

  @override
  String ocrErrorNativeFailed(String detail) {
    return 'Сбой нативного OCR: $detail';
  }

  @override
  String get settingsEngineLlmTitle => 'LLM для составления отчётов';

  @override
  String get modelNameGemma2Llm => 'Gemma 2 · 2B Instruct (Q4_K_M)';

  @override
  String get firstRunModelListTitle => 'Модели для загрузки';

  @override
  String get firstRunModelOptionalReason =>
      'Необязательно — влияет только на текст отчёта, но не на результат анализа';

  @override
  String get firstRunModelStorageReason =>
      'Может не поместиться в доступном хранилище браузера';

  @override
  String firstRunModelRamReason(String ramGb) {
    return 'Требуется $ramGb ГБ ОЗУ — больше, чем сообщает это устройство';
  }

  @override
  String firstRunModelSelectionSummary(int count, String size) {
    return 'Выбрано: $count · всего $size';
  }

  @override
  String get firstRunModelConfirm => 'Загрузить выбранное';

  @override
  String get firstRunModelCancel => 'Отмена';

  @override
  String get firstRunModelManualTitle => 'Загрузить модели позже';

  @override
  String get firstRunModelManualBody =>
      'Вы можете загрузить их в любой момент: откройте «Настройки» (значок шестерёнки на верхней панели) и выберите «Управление моделями ИИ». До этого OmniTrace продолжит работать со статистическим и стилистическим движками.';

  @override
  String get commonGotIt => 'Понятно';

  @override
  String get publicGuideMenuTitle => 'Открытые инструменты и руководства';

  @override
  String get publicGuideFreeDetector => 'Бесплатный детектор коротких текстов';

  @override
  String get publicGuideZhDetector => 'Детектор традиционного китайского';

  @override
  String get publicGuideLocalVsCloud =>
      'Локальная AI-проверка и облачная загрузка';

  @override
  String get publicGuidePdfLimits => 'Ограничения AI-проверки PDF';

  @override
  String get publicGuideDocxEvidence =>
      'Доказательства из истории редактирования DOCX';

  @override
  String get publicGuideLowBurstiness => 'Низкая burstiness в AI-тексте';

  @override
  String get publicGuideFakeCitations =>
      'Фальшивые цитаты и проверка источников';

  @override
  String get analysisPlanTitle => 'План анализа';

  @override
  String get analysisPlanSubtitle =>
      'Подбирает для каждого движка наиболее подходящую модель по языку и жанру';

  @override
  String get analysisPlanAttention => 'Есть пункты, требующие внимания';

  @override
  String analysisPlanLanguageLabel(String language) {
    return 'Язык: $language';
  }

  @override
  String get analysisPlanLanguageUnknown => 'Не определён';

  @override
  String get languageNameZh => 'Китайский';

  @override
  String get languageNameEn => 'Английский';

  @override
  String get analysisPlanMixedScripts => 'Смесь китайского и английского';

  @override
  String get analysisDomainAcademic => 'Научный';

  @override
  String get analysisDomainNews => 'Новости';

  @override
  String get analysisDomainCreative => 'Художественный';

  @override
  String get analysisDomainGeneral => 'Общий';

  @override
  String get analysisDomainCode => 'Код';

  @override
  String analysisPlanDomainLabel(String domain) {
    return 'Жанр: $domain';
  }

  @override
  String analysisPlanFormatLabel(String format) {
    return 'Формат: $format';
  }

  @override
  String get analysisPlanFormatPasted => 'Вставленный или набранный текст';

  @override
  String analysisPlanWords(int count) {
    return '$count слов';
  }

  @override
  String analysisPlanExtraction(int percent) {
    return 'Качество извлечения $percent%';
  }

  @override
  String get routingBasisPinned => 'Закреплённая вами модель';

  @override
  String routingBasisMeasuredDomain(String domain, int recall) {
    return 'Выбрана по замерам на текстах «$domain» (средняя полнота $recall%, верхняя граница ложных срабатываний ≤ 1%)';
  }

  @override
  String routingBasisMeasuredGeneral(String domain, int recall) {
    return 'Для «$domain» замеров недостаточно; выбрана по общим корпусам (средняя полнота $recall%)';
  }

  @override
  String get routingBasisLanguageOnly =>
      'Нет сопоставимых замеров; выбрана только по поддержке языка';

  @override
  String get routingBasisLanguageUnknown =>
      'Язык не определён; используется модель по умолчанию';

  @override
  String get routingBasisMixedScripts =>
      'Смешанный китайско-английский документ; используется многоязычная модель';

  @override
  String get routingFitPlausible =>
      'Для этого языка не проверена; доказательная сила ниже';

  @override
  String get routingFitUnsupported =>
      'Ни одна установленная модель не поддерживает этот язык; движок ничего не даст';

  @override
  String get routingNoModel => 'Модель не установлена; движок не участвует';

  @override
  String routingDomainProbe(String domain, int count, int recall) {
    return 'Для «$domain» только $count пробных документ(ов) (полнота $recall%); недостаточно для сравнения моделей';
  }

  @override
  String routingSuggestion(String name, String size) {
    return 'Скачайте «$name» ($size): лучше подходит к языку и жанру этого документа';
  }

  @override
  String get routingSeeModelManager =>
      'Более подходящие модели доступны в управлении моделями';

  @override
  String get modelListAutoSelectTitle =>
      'Выбирать модели автоматически (рекомендуется)';

  @override
  String get modelListAutoSelectSubtitle =>
      'Для каждого документа выбирается модель по языку, жанру и измеренной точности; в ручном режиме можно закрепить одну';

  @override
  String get modelListAutoChip => 'Автоматически';

  @override
  String get modelListPinnedChip => 'Закреплено';

  @override
  String get modelListPinButton => 'Закрепить эту модель';

  @override
  String get modelListDefaultChip => 'По умолчанию';

  @override
  String provenanceSignalProgrammaticLibrary(String tool) {
    return 'Поле генератора показывает, что файл записан библиотекой «$tool»: обычно это автоматизированный конвейер или экспорт ИИ-сервиса, а не правка в текстовом редакторе. Так делают и системы отчётов, и конвертеры, поэтому это лишь косвенное свидетельство.';
  }

  @override
  String provenanceSignalGeneratorMismatch(String app) {
    return 'Файл указывает источником «$app», но в нём нет настроек и таблицы шрифтов, которые эта программа записывает всегда: метаданные могли изменить, или другой инструмент присвоил это имя.';
  }

  @override
  String provenanceSignalWebPaste(int count) {
    return '$count абзац(ев) или блок(ов) несут форматирование вставки из веба (стиль «Normal (Web)», HTML-блоки или веб-шрифты): содержимое вставлено прямо со страницы или из чат-интерфейса. Это не означает ИИ, но текст набран не в этом документе.';
  }

  @override
  String provenanceSignalChatFont(String font) {
    return 'В тексте объявлен шрифт «$font», используемый веб-интерфейсами ИИ-чатов; обычно это результат прямого копирования из окна чата.';
  }

  @override
  String provenanceSignalChatCitation(int count) {
    return 'В тексте $count маркер(ов) цитирования, созданных ИИ-чатами (например, «【4†source】», «citeturn0search3» или «[oaicite:2]»). Такие маркеры создаёт только система цитирования чат-сервиса: содержимое скопировано из диалога с ИИ.';
  }

  @override
  String provenanceSignalAiReferral(int count) {
    return '$count ссылка(ок) содержат метку перехода из ИИ-поиска «utm_source=chatgpt.com»: эти источники найдены через поиск ChatGPT. Это говорит о том, как собраны источники, а не о том, кто написал текст.';
  }

  @override
  String provenanceSignalUnregisteredRsids(int count, int total) {
    return '$count из $total сеансов правки (RSID), используемых в тексте, отсутствуют в реестре сеансов, который Word ведёт в settings.xml: сеансы правки, по-видимому, внедрены в текст задним числом.';
  }

  @override
  String provenanceSignalTimeExceedsLifetime(int minutes, int lifetime) {
    return 'Файл заявляет $minutes мин. правки, но между созданием и последним сохранением прошло лишь $lifetime мин. Время правки не может превышать срок существования файла; это поле было переписано.';
  }

  @override
  String provenanceSignalSessionsExceedRevisions(int sessions, int revisions) {
    return 'В тексте $sessions сеансов правки, но файл сохранялся лишь $revisions раз(а). Word начинает новый сеанс при каждом сохранении; одно из двух чисел подделано.';
  }

  @override
  String provenanceSignalForgedProducer(String producer) {
    return 'Производитель PDF «$producer» выдаёт себя за системный вывод macOS/iOS, но формат не совпадает с тем, что записывает система (нет номера сборки или он не относится к этой версии): поле производителя переписано.';
  }

  @override
  String provenanceSignalHollowWordParts(String app) {
    return 'Файл утверждает, что сохранён в «$app», но его настройки и таблица шрифтов — пустые оболочки (нет параметров совместимости, нет шрифтов), в отличие от того, что пишет Word: эти части добавлены, чтобы пройти проверку.';
  }

  @override
  String provenanceSignalStatsMismatch(int declared, int actual) {
    return 'Файл объявляет $declared слов, а в тексте фактически $actual. Word пересчитывает при каждом сохранении; текст переписан вне Word (например, инструментом автоматического переписывания).';
  }

  @override
  String provenanceSignalRunFragmentation(int count, int runs) {
    return '$count из $runs текстовых фрагментов (run) разбиты или помечены так, как Word никогда не сохраняет (одинаковые соседние фрагменты или идентификатор правки, повторённый на каждом): программа нарезала текст, имитируя посимвольную правку.';
  }

  @override
  String provenanceSignalProducerRewritten(String history) {
    return 'Более ранняя редакция, сохранившаяся в этом PDF, указывает другого производителя: $history. Текущий производитель записывает только целые файлы, значит, он вписан позже инкрементным обновлением.';
  }

  @override
  String provenanceSignalInfoXmpConflict(String producer) {
    return 'Сведения о документе указывают на вывод системы или Word, а метаданные XMP называют производителем «$producer»: одно из двух было переписано.';
  }

  @override
  String get provenanceSignalPdfStructureMismatch =>
      'PDF выдаёт себя за системный вывод macOS/iOS, но использует сжатые объектные структуры, которые система никогда не пишет: после указания производителя файл пересохранён другим инструментом.';

  @override
  String provenanceSignalWebStyleResidue(int count) {
    return 'Таблица стилей определяет $count стил(ей) веб-вставки (например, «Обычный (веб)»), которые текст больше не использует: содержимое было вставлено с веб-страницы и затем переформатировано.';
  }

  @override
  String get provenanceConcealmentDetected =>
      'Обнаружены следы «отмывания»: поля файла противоречат друг другу так, как при обычном сохранении не бывает. Кто-то пытался удалить следы ИИ или подделать историю правки, поэтому история правки этого файла больше не считается доказательством написания человеком.';

  @override
  String provenanceSignalC2pa(String generator) {
    return 'Встроенное содержимое несёт учётные данные контента C2PA с генератором «$generator» (подпись локально не проверена). Это говорит о происхождении изображения или медиа, а не об авторе текста.';
  }

  @override
  String get provenanceSignalC2paUnknown =>
      'Встроенное содержимое несёт учётные данные контента C2PA, но генератор прочитать не удалось (подпись локально не проверена). Это говорит о происхождении изображения или медиа, а не об авторе текста.';

  @override
  String get evasionKindZeroWidth => 'символы нулевой ширины';

  @override
  String get evasionKindHomoglyph => 'кириллические/греческие двойники';

  @override
  String get evasionKindUnusualSpace => 'нестандартные пробелы';

  @override
  String get evasionKindBidiControl => 'символы управления направлением';

  @override
  String get evasionKindTagCharacter => 'скрытые символы Tag';

  @override
  String get evasionKindVariationSelector => 'селекторы вариантов';

  @override
  String get evasionKindSoftHyphen => 'мягкие переносы внутри слов';

  @override
  String get evasionKindInvisibleFiller => 'невидимые символы-заполнители';

  @override
  String get evasionKindFullwidthLatin => 'полноширинные латинские буквы';

  @override
  String get evasionKindMathAlphanumeric => 'математические буквенные символы';

  @override
  String get evasionKindCjkRadical => 'двойники ключей Канси';

  @override
  String get evasionKindCombiningStack => 'нагромождённые комбинируемые знаки';

  @override
  String evasionTechniqueCount(String technique, int count) {
    return '$technique: $count';
  }

  @override
  String findingEvasionTechniques(String techniques) {
    return 'Найденные приёмы: $techniques.';
  }

  @override
  String get listSeparator => ', ';

  @override
  String get textDiscriminabilityTitle =>
      'Текстовые движки плохо различают документы такого типа';

  @override
  String gapDomainKnownMiss(String domain, int missed, int total) {
    return 'На проверочных документах жанра «$domain» текущий классификатор пропустил $missed/$total ИИ-документов';
  }

  @override
  String gapDomainUnmeasured(String domain) {
    return 'Для жанра «$domain» нет достаточных замеров; эффективность классификатора здесь неизвестна';
  }

  @override
  String get gapLanguageUnvalidated =>
      'Классификатор не проверен для этого языка';

  @override
  String get gapPerplexityOutdated =>
      'Пороги перплексии откалиброваны на ранних ИИ-текстах (2022) и плохо различают вывод современных моделей';

  @override
  String gapEnginesUnavailable(int count) {
    return '$count текстовых движков не поддерживают этот язык или не установлены';
  }

  @override
  String get reportEngineResolutionLanguage =>
      'Модель этого движка не поддерживает язык документа; повторная загрузка или обновление не помогут.';

  @override
  String get gapRemedyLabel => 'Что поможет: ';

  @override
  String get gapRemedyDomain =>
      'Для такого документа опирайтесь на происхождение файла, проверку литературы и процесс написания; текстовую оценку используйте только как ориентир.';

  @override
  String get gapRemedyLanguageUnvalidated =>
      'Переключитесь в «Управлении моделями» на классификатор, проверенный для этого языка, если он есть; иначе текстовая оценка — только ориентир.';

  @override
  String get gapRemedyPerplexity =>
      'Это ограничение самого метода: перплексия длинных текстов современного ИИ пересекается с человеческим письмом, и смена модели или настроек этого не исправит. Опирайтесь на происхождение файла, проверку литературы и процесс написания.';

  @override
  String get gapRemedyEngineLanguage =>
      'Это ограничение охвата моделей: в каталоге пока нет модели такого типа для этого языка, поэтому повторная загрузка или обновление не помогут.';

  @override
  String get gapRemedyEngineInstall =>
      'Повторно загрузите модель в «Управлении моделями» и выполните анализ снова.';

  @override
  String gapEngineLanguageUnsupported(String engine, String language) {
    return '$engine: модель не поддерживает $language';
  }

  @override
  String gapEngineNotInstalled(String engine) {
    return '$engine: не установлен или не загрузился';
  }

  @override
  String workspaceFindingsSummary(
    int measured,
    int total,
    int flagged,
    int threshold,
  ) {
    return 'Модель оценила $measured/$total предложений · $flagged на пороге $threshold% или выше';
  }

  @override
  String get workspaceFindingsSortScore => 'По оценке';

  @override
  String get workspaceFindingsSortOrder => 'По порядку текста';

  @override
  String get workspaceFindingsMeasuredOnly => 'Только оценённые';

  @override
  String workspaceFindingsScreenedBanner(int measured, int total) {
    return 'Быстрый отбор длинных документов: модели отправлено только $measured из $total предложений. Остальные помечены «не в выборке».';
  }

  @override
  String get workspaceFindingsFullAnalysis =>
      'Проанализировать каждое предложение';

  @override
  String get sentenceScoreBelowEvidenceHint =>
      'Собственная оценка модели для этого предложения. В этом анализе движок не достиг своего порога доказательности, поэтому число не учитывается в заключении. Низкая оценка лишь означает, что модель не увидела здесь признаков ИИ; это не доказательство написания человеком.';

  @override
  String get sentenceScoreBelowEvidenceLabel => 'не учитывается';

  @override
  String get sentenceStatusScreenedOut => 'не в выборке';

  @override
  String get sentenceStatusScreenedOutHint =>
      'Быстрый отбор длинных документов не включил это предложение. Нажмите «Проанализировать каждое предложение», чтобы получить оценку.';

  @override
  String get sentenceStatusNotSent => 'не отправлено';

  @override
  String get sentenceStatusNotSentHint =>
      'Список литературы, заголовки и подобные строки не отправляются модели.';

  @override
  String get sentenceStatusNoModel => 'нет модели';

  @override
  String get sentenceStatusNoModelHint =>
      'В этом анализе ни одна нейросетевая модель для этого языка не выдала оценок по предложениям.';

  @override
  String get sentenceStatusNotAnalyzable => 'пропущено';

  @override
  String get sentenceStatusNotAnalyzableHint =>
      'Слишком короткое или неполное предложение, поэтому не анализируется.';

  @override
  String get textDiscriminabilityClosing =>
      'Поэтому «выполнено, сильного сигнала нет» означает, что инструменты не могут различить, а не что текст похож на человеческий. Опирайтесь на данные о происхождении и процессе написания.';

  @override
  String get textDiscriminabilityProvenance =>
      'Этот вывод основан главным образом на данных о происхождении документа, а не на текстовых движках.';

  @override
  String engineReasonFastScreening(int measured, int total) {
    return 'Быстрый отбор для длинных документов: моделью проверено $measured из $total единиц анализа. Абзацы, в выборке которых не было подозрительных сигналов, оценены по выборке и не размечены по предложениям. Для полного анализа отключите быстрый отбор в настройках.';
  }

  @override
  String get settingsFastScreeningTitle =>
      'Быстрый отбор для длинных документов';

  @override
  String get settingsFastScreeningSubtitle =>
      'В документах с большим числом предложений сначала проверяется выборка из каждого абзаца, а по предложениям анализируются только подозрительные абзацы и соседние с ними. Значительно быстрее; в отчёте указано, сколько предложений проанализировано. Отключите, чтобы анализировать каждое предложение.';

  @override
  String get settingsPrivacyPolicyWebLink =>
      'Политика конфиденциальности (сайт)';

  @override
  String get settingsSupportLink => 'Поддержка';

  @override
  String get proTitle => 'OmniTrace Pro';

  @override
  String get proSubtitle =>
      'Купите один раз и пользуйтесь всеми функциями. Без подписки и аккаунта.';

  @override
  String proStatusTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Бесплатный период: осталось $days дня',
      many: 'Бесплатный период: осталось $days дней',
      few: 'Бесплатный период: осталось $days дня',
      one: 'Бесплатный период: остался $days день',
    );
    return '$_temp0';
  }

  @override
  String get proStatusExpired => 'Бесплатный пробный период закончился';

  @override
  String get proStatusPurchased => 'Pro разблокирован. Спасибо за поддержку!';

  @override
  String proLockedExplain(int days) {
    return 'Бесплатный пробный период ($days дн.) включает все функции. После него для дальнейшего использования нужен Pro. История надёжно хранится на этом устройстве и снова станет доступна сразу после покупки или восстановления Pro.';
  }

  @override
  String get proFeatureAnalysis =>
      'Неограниченный анализ текстов, изображений и документов на устройстве';

  @override
  String get proFeatureReports =>
      'Объяснимые отчёты по каждому предложению и экспорт в PDF';

  @override
  String get proFeaturePrivacy =>
      'Всё остаётся на вашем устройстве — документы никогда не загружаются';

  @override
  String proBuyButton(String price) {
    return 'Купить Pro · $price';
  }

  @override
  String get proBuyButtonNoPrice => 'Купить Pro';

  @override
  String get proRestoreButton => 'Восстановить покупки';

  @override
  String get proStoreUnavailable =>
      'App Store сейчас недоступен. Проверьте подключение и повторите попытку.';

  @override
  String get proPurchaseSuccess => 'Pro разблокирован. Спасибо за поддержку!';

  @override
  String get proPurchasePending =>
      'Покупка ожидает одобрения. Pro разблокируется автоматически после одобрения.';

  @override
  String get proPurchaseFailed =>
      'Не удалось завершить покупку. Повторите попытку.';

  @override
  String get proRestoreSuccess => 'Покупка восстановлена. Pro разблокирован.';

  @override
  String get proRestoreNone =>
      'Для этого Apple ID не найдено предыдущих покупок Pro.';

  @override
  String get proRestoreFailed =>
      'Не удалось восстановить покупки. Проверьте подключение и Apple ID и повторите попытку.';

  @override
  String get proOneTimeNote => 'Разовый платёж с вашего Apple ID. Не подписка.';

  @override
  String modelAutoDownloadingBanner(int done, int total, String name) {
    return 'Автоматическая загрузка моделей анализа ($done/$total): $name';
  }

  @override
  String get modelCellularPromptTitle =>
      'Загрузить модели через мобильную сеть?';

  @override
  String modelCellularPromptBody(String size) {
    return 'Приложению нужно загрузить около $size моделей анализа, после этого оно работает офлайн. Сейчас используется мобильная сеть. Загрузить сейчас или дождаться Wi‑Fi и загрузить автоматически?';
  }

  @override
  String get modelCellularPromptNow => 'Загрузить сейчас';

  @override
  String get modelCellularPromptWait => 'Дождаться Wi‑Fi';

  @override
  String get modelOptionalPromptTitle => 'Загрузить расширенную модель?';

  @override
  String modelOptionalPromptBody(String name, String size) {
    return '«$name» ($size) повышает точность для подобных документов. Загрузка идёт в фоне и не задерживает этот анализ. Позже модель можно загрузить и на странице моделей.';
  }

  @override
  String get modelOptionalPromptDownload => 'Загрузить';

  @override
  String get modelOptionalPromptSkip => 'Не сейчас';

  @override
  String get modelListOptionalChip => 'Необязательно';

  @override
  String get modelListAutoPending => 'Будет загружено автоматически';

  @override
  String get modelListAutoIntro =>
      'Необходимые модели приложение устанавливает, обновляет и выбирает автоматически — с учётом устройства и языка документа. Модели с пометкой «Необязательно» — более крупные улучшения, которые можно загрузить по желанию.';

  @override
  String engineSegmentRouted(String languages, int percent, String model) {
    return 'Фрагменты на языке $languages (около $percent% текста) проанализированы моделью $model.';
  }

  @override
  String engineSegmentUncovered(String languages, int count) {
    return 'Для фрагментов на языке $languages ($count блоков) нет подходящей модели, поэтому этот модуль их не оценивал.';
  }
}
