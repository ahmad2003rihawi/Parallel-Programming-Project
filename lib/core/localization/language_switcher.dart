import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LanguageController {
  const LanguageController._();

  static const Locale arabicLocale = Locale('ar');
  static const Locale englishLocale = Locale('en');

  static bool isArabic(BuildContext context) {
    return context.locale.languageCode == arabicLocale.languageCode;
  }

  static Future<void> toggleLanguage(BuildContext context) async {
    final nextLocale = isArabic(context) ? englishLocale : arabicLocale;
    await context.setLocale(nextLocale);
  }
}

class LanguageSwitchButton extends StatelessWidget {
  const LanguageSwitchButton({super.key});

  @override
  Widget build(BuildContext context) {
    final arabic = LanguageController.isArabic(context);

    return ListTile(
      leading: const Icon(Icons.language),
      title: Text('change_language'.tr()),
      subtitle: Text(arabic ? 'العربية' : 'English'),
      trailing: Text(
        arabic ? 'EN' : 'العربية',
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      onTap: () async {
        await LanguageController.toggleLanguage(context);
      },
    );
  }
}