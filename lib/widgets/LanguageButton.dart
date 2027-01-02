import 'package:flutter/material.dart';

import '../l10n/language.dart';

/// Ana sayfadaki dil seçme düğmesi.
class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  CheckedPopupMenuItem<AppLanguage> _item(AppLanguage? value, String label) {
    return CheckedPopupMenuItem<AppLanguage>(
      checked: language.chosen == value,
      // Menü kapandıktan sonra değişsin.
      onTap: () =>
          Future<void>.delayed(Duration.zero, () => language.choose(value)),
      child: Text(label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<AppLanguage>(
      tooltip: 'Dil'.tr,
      icon: const Icon(Icons.language, color: Colors.white),
      itemBuilder: (context) => [
        for (final l in AppLanguage.values) _item(l, l.label),
        _item(null, 'Telefonun dili'.tr),
      ],
    );
  }
}
