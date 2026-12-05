import 'dart:ui';

/// App 對外公開的網址（App Store 必填的隱私權政策網址與支援網址）。
///
/// 網頁另行託管於 universal-flow.net，與 App 程式碼分離；App 本身不再有網頁版。
/// 網址格式：`https://universal-flow.net/<產品代號>/<語系>/<頁面>`，
/// 例如 `https://universal-flow.net/Kairumo/zh-Hant/privacy`。
/// 正式名稱定案後只需修改 [productSlug]。
class AppLinks {
  const AppLinks._();

  static const origin = 'https://universal-flow.net';
  static const productSlug = 'Kairumo';

  /// 網站提供的語系路徑；其他語系回退英文。
  static const _siteLocales = {
    'zh-Hant',
    'zh-Hans',
    'en',
    'ja',
    'ko',
    'th',
    'ms',
    'es',
    'id',
    'ru',
    'de',
    'fr',
    'pt',
  };

  static Uri privacyPolicy(Locale locale) => _page(locale, 'privacy');

  static Uri support(Locale locale) => _page(locale, 'support');

  static Uri _page(Locale locale, String page) =>
      Uri.parse('$origin/$productSlug/${siteLocale(locale)}/$page');

  /// 將 App 語系對應到網站語系路徑。
  static String siteLocale(Locale locale) {
    if (locale.languageCode == 'zh') {
      final script = locale.scriptCode;
      if (script == 'Hans') return 'zh-Hans';
      if (script == 'Hant') return 'zh-Hant';
      // 未指定書寫系統：依地區推斷。
      return const {'CN', 'SG'}.contains(locale.countryCode)
          ? 'zh-Hans'
          : 'zh-Hant';
    }
    return _siteLocales.contains(locale.languageCode)
        ? locale.languageCode
        : 'en';
  }
}
