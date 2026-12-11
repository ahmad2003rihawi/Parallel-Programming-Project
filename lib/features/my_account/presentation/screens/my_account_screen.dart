import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/localization/language_switcher.dart';
import '../../../../core/styles/theme_cubit.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class MyAccountScreen extends StatelessWidget {
  const MyAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('my_account'.tr()),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          LanguageSwitchButton(),
          Divider(),
          ThemeSwitchButton(),
        ],
      ),
    );
  }
}