import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'data/currency_rate_source.dart';
import 'pages/category_page/category_page.dart';

class PekabeApp extends StatefulWidget {
  const PekabeApp({super.key, this.rateSource});

  final CurrencyRateSource? rateSource;

  @override
  State<PekabeApp> createState() => _PekabeAppState();
}

class _PekabeAppState extends State<PekabeApp> {
  bool _dark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LillUziVert • Mobile Converter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
      home: CategoryPage(
        onToggleTheme: () => setState(() => _dark = !_dark),
        // Tes mengirim sumber kurs tetap lewat jalur navigasi yang sama.
        rateSource: widget.rateSource,
      ),
    );
  }
}
