
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/themes/app_colors.dart';
import '../providers/invoice_provider.dart';
import '../widgets/invoices/invoice_filter_bar.dart';
import '../widgets/invoices/invoice_table.dart';
import '../widgets/invoices/pagination_bar.dart';

class InvoicesScreen extends StatelessWidget {
  const InvoicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InvoiceProvider>();

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ─────────────────────────────────────────
            Row(
              children: [
                const Text('Invoices', style: AppTextStyles.pageTitle),
                const Spacer(),
              ],
            ),
            const SizedBox(height: 24),

            // ── Filter bar ─────────────────────────────────────
            const InvoiceFilterBar(),
            const SizedBox(height: 20),

            // ── Table ──────────────────────────────────────────
            const InvoiceTable(),
            const SizedBox(height: 8),

            // ── Pagination ─────────────────────────────────────
            const PaginationBar(),
          ],
        ),
      ),
    );
  }
}