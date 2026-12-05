import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/detection/model_auto_installer.dart';
import '../../core/detection/model_display_names.dart';
import '../../l10n/generated/app_localizations.dart';
import 'model_options_list.dart';

/// 行動網路下有必要模型待下載時詢問一次：現在下載，或等 Wi‑Fi 自動下載。
/// 回傳 true＝現在下載；false＝等 Wi‑Fi；null＝關閉對話框（下次啟動再問）。
Future<bool?> showCellularModelDownloadPrompt(
  BuildContext context,
  int totalBytes,
) {
  final l10n = AppLocalizations.of(context);
  return showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.modelCellularPromptTitle),
      content: Text(
        l10n.modelCellularPromptBody(ModelOptionsList.sizeLabel(totalBytes)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.modelCellularPromptWait),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.modelCellularPromptNow),
        ),
      ],
    ),
  );
}

/// 分析前檢查：有容量大但能提升這份文件判讀的選用模型時，詢問一次。
///
/// 同意就排進背景下載，不擋這次分析；婉拒會記住，不再詢問（之後仍可在模型頁
/// 下載）。必要模型不經過這裡，由 [ModelAutoInstaller] 自動處理。
Future<void> offerOptionalModelIfUseful(
  BuildContext context,
  String languageCode,
) async {
  final installer = context.read<ModelAutoInstaller?>();
  if (installer == null) return;
  final offers = installer.optionalOffers(languageCode);
  if (offers.isEmpty) return;
  final offer = offers.first;
  final l10n = AppLocalizations.of(context);
  final name = localizedModelName(offer.variant.id, offer.variant.name, l10n);
  final accepted = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.modelOptionalPromptTitle),
      content: Text(
        l10n.modelOptionalPromptBody(
          name,
          ModelOptionsList.sizeLabel(offer.variant.sizeBytes),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.modelOptionalPromptSkip),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.modelOptionalPromptDownload),
        ),
      ],
    ),
  );
  if (accepted == true) {
    // 不等下載完成：這次分析用現有模型，下次自動用上新模型
    installer.installOptional(offer);
  } else if (accepted == false) {
    await installer.declineOptional(offer);
  }
}
