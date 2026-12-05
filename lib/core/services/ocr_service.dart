import 'dart:io';

import 'package:flutter/services.dart';

import '../utils/ocr_post_processor.dart';
import 'ocr_failure.dart';

/// 系統內建 OCR 服務（全部 on-device、離線、免費，影像不離開裝置）。
///
/// 透過 MethodChannel `com.omnitrace/ocr` 呼叫各平台系統文字辨識：
///   iOS／iPadOS／macOS → Vision（VNRecognizeTextRequest）
///   Android            → ML Kit Text Recognition（拉丁／中文／日文）
///   Windows            → Windows.Media.Ocr（需安裝對應語言的 OCR 語言套件）
///
/// 原生端不可用時捕捉 [MissingPluginException] 回傳 null，UI 顯示不支援訊息。
class OcrService {
  static const _channel = MethodChannel('com.omnitrace/ocr');

  static OcrFailure? _lastFailure;

  /// 服務層只回報成因，字串由顯示端依語系產生。
  static OcrFailure? get lastFailure => _lastFailure;

  Future<bool> get isSupported async {
    try {
      final ok = await _channel.invokeMethod<bool>('ping');
      if (ok != true) {
        _lastFailure = const OcrFailure(OcrFailureKind.nativePluginNoPing);
      }
      return ok ?? false;
    } on MissingPluginException {
      _lastFailure = const OcrFailure(OcrFailureKind.nativePluginMissing);
      return false;
    } catch (e) {
      _lastFailure = OcrFailure(OcrFailureKind.nativeCheckFailed, detail: '$e');
      return false;
    }
  }

  Future<bool> get isReadyForPdfOcr => isSupported;

  /// 辨識圖片檔中的文字。回傳 null 表示平台不支援或辨識失敗。
  /// [languages] 為 BCP-47 語言提示（如 ['zh-Hant','en-US']），部分平台會參考。
  Future<String?> recognize(String imagePath, {List<String>? languages}) async {
    _lastFailure = null;
    try {
      final text = await _channel.invokeMethod<String>('recognize', {
        'path': imagePath,
        'languages': languages ?? const ['zh-Hant', 'zh-Hans', 'en-US'],
      });
      if (text == null || text.trim().isEmpty) {
        _lastFailure = const OcrFailure(OcrFailureKind.noTextDetected);
      }
      return text == null ? null : OcrPostProcessor.clean(text);
    } on MissingPluginException {
      _lastFailure = const OcrFailure(OcrFailureKind.nativePluginMissing);
      return null;
    } on PlatformException catch (e) {
      _lastFailure = OcrFailure(
        OcrFailureKind.nativeFailed,
        detail: e.message == null ? e.code : '${e.code}: ${e.message}',
      );
      return null;
    }
  }

  Future<String?> recognizeBytes(
    Uint8List bytes, {
    String mimeType = 'image/png',
    List<String>? languages,
  }) async {
    final extension = mimeType == 'image/jpeg' ? 'jpg' : 'png';
    final file = File(
      '${Directory.systemTemp.path}/omnitrace_pdf_ocr_${DateTime.now().microsecondsSinceEpoch}.$extension',
    );
    try {
      await file.writeAsBytes(bytes, flush: true);
      return await recognize(file.path, languages: languages);
    } finally {
      try {
        if (await file.exists()) await file.delete();
      } catch (_) {}
    }
  }
}
