import 'dart:io';

import 'package:flutter/services.dart';

import 'model_catalog.dart';

/// 偵測裝置硬體能力，供 catalog 選出最適模型變體。
/// RAM 由原生端提供（iOS／macOS／Android／Windows 的 com.omnitrace/device）；取不到時以 CPU 核心數與平台估算。
class DeviceCapabilities {
  static const _channel = MethodChannel('com.omnitrace/device');

  final int totalRamMb;
  final int processors;
  final String platform;
  final bool ramMeasured; // false = 估算值

  /// 與 Web 版保持同一介面。原生端寫入一般檔案系統，沒有 origin 配額的概念，
  /// 也不會被自動回收，因此配額為未知、持久化恆為真。
  final int? storageQuotaBytes;
  final int? storageUsageBytes;
  final bool storagePersisted;
  final bool webGpuAvailable;

  const DeviceCapabilities({
    required this.totalRamMb,
    required this.processors,
    required this.platform,
    required this.ramMeasured,
    this.storageQuotaBytes,
    this.storageUsageBytes,
    this.storagePersisted = true,
    this.webGpuAvailable = false,
  });

  /// 把可重新下載的內容（模型檔）排除在 iCloud／裝置備份之外。
  /// App Store 審核準則 2.23：可重新取得的資料不得佔用使用者的 iCloud 備份空間。
  /// 對目錄設定即涵蓋其內容；僅 iOS／iPadOS／macOS 有此屬性，其他平台為 no-op。
  static Future<void> excludeFromBackup(String path) async {
    if (!Platform.isIOS && !Platform.isMacOS) return;
    try {
      await _channel.invokeMethod<bool>('excludeFromBackup', {'path': path});
    } catch (_) {
      // 原生端不可用時不影響模型使用。
    }
  }

  /// 與 Web 版同一套算法。原生端 detect() 不填配額（檔案系統沒有 origin
  /// 配額的概念），因此實務上恆為 null；但保留計算式，測試才能注入配額。
  int? get storageAvailableBytes {
    final quota = storageQuotaBytes;
    if (quota == null) return null;
    final free = quota - (storageUsageBytes ?? 0);
    return free > 0 ? free : 0;
  }

  static Future<DeviceCapabilities> detect() async {
    final processors = Platform.numberOfProcessors;
    final platform = Platform.operatingSystem;

    int? ram;
    try {
      ram = await _channel.invokeMethod<int>('physicalMemoryMb');
    } on MissingPluginException {
      ram = null;
    } catch (_) {
      ram = null;
    }

    return DeviceCapabilities(
      totalRamMb: ram ?? _estimateRamMb(processors, platform),
      processors: processors,
      platform: platform,
      ramMeasured: ram != null,
    );
  }

  /// 無原生 RAM 讀數時的保守估算（寧可低估以避免推薦過重的模型）
  static int _estimateRamMb(int processors, String platform) {
    if (platform == 'ios' || platform == 'android') {
      return processors >= 8 ? 6144 : 3072; // 行動裝置保守估
    }
    return processors >= 8 ? 16384 : 8192; // 桌面
  }

  PerformanceTier get tier {
    if (totalRamMb >= 8192 && processors >= 8) return PerformanceTier.high;
    if (totalRamMb >= 4096) return PerformanceTier.mid;
    return PerformanceTier.low;
  }

  String get summary =>
      '$platform · $processors 核 · '
      '${(totalRamMb / 1024).toStringAsFixed(totalRamMb % 1024 == 0 ? 0 : 1)}GB RAM'
      '${ramMeasured ? '' : '（估算）'} · ${tier.name} tier';
}
