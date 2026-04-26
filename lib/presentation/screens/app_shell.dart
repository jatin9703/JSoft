

import 'package:flutter/material.dart';
import '../../../core/themes/app_colors.dart';
import '../widgets/sidebar/app_sidebar.dart';
import '../widgets/topbar/app_top_bar.dart';
import 'invoices_screen.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: Column(
        children: [
          // Top bar spans full width
          const AppTopBar(),
          const Divider(height: 1, color: AppColors.border),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Sidebar
                const AppSidebar(),
                const VerticalDivider(width: 1, color: AppColors.border),
                // Main content
                const Expanded(
                  child: InvoicesScreen(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}