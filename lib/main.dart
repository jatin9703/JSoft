import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/themes/app_colors.dart';
import 'presentation/providers/invoice_provider.dart';
import 'presentation/providers/nav_provider.dart';
import 'presentation/screens/app_shell.dart';

void main() {
  runApp(const JSoftApp());
}

class JSoftApp extends StatelessWidget {
  const JSoftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => InvoiceProvider()),
        ChangeNotifierProvider(create: (_) => NavProvider()),
      ],
      child: MaterialApp(
        title: 'J Soft',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: const ColorScheme.light(
            primary: AppColors.accent,
            surface: AppColors.surface,
          ),
          scaffoldBackgroundColor: AppColors.scaffold,
          checkboxTheme: CheckboxThemeData(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        home: const AppShell(),
      ),
    );
  }
}