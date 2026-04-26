
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../core/themes/app_colors.dart';
import '../../../data/models/invoice.dart';
import '../../providers/invoice_provider.dart';
import 'status_badge.dart';
import 'customer_avatar.dart';

class InvoiceTable extends StatelessWidget {
  const InvoiceTable({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InvoiceProvider>();
    final invoices = provider.pagedInvoices;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _TableHeader(
            allSelected: provider.allOnPageSelected,
            onSelectAll: provider.toggleSelectAll,
          ),
          const Divider(height: 1, color: AppColors.border),
          if (invoices.isEmpty)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Text('No invoices found.', style: TextStyle(color: AppColors.textMuted)),
            )
          else
            ...invoices.map((inv) => _InvoiceRow(key: ValueKey(inv.id), invoice: inv)),
        ],
      ),
    );
  }
}

class _TableHeader extends StatelessWidget {
  final bool allSelected;
  final ValueChanged<bool?> onSelectAll;

  const _TableHeader({required this.allSelected, required this.onSelectAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          SizedBox(
            width: 36,
            child: Checkbox(
              value: allSelected,
              onChanged: onSelectAll,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              activeColor: AppColors.accent,
            ),
          ),
          const SizedBox(width: 200, child: Text('Invoices', style: AppTextStyles.tableHeader)),
          const SizedBox(width: 140, child: Text('Date', style: AppTextStyles.tableHeader)),
          const SizedBox(width: 160, child: Text('Status', style: AppTextStyles.tableHeader)),
          const Expanded(child: Text('Customer Name', style: AppTextStyles.tableHeader)),
          const SizedBox(width: 40),
        ],
      ),
    );
  }
}

class _InvoiceRow extends StatefulWidget {
  final Invoice invoice;
  const _InvoiceRow({super.key, required this.invoice});

  @override
  State<_InvoiceRow> createState() => _InvoiceRowState();
}

class _InvoiceRowState extends State<_InvoiceRow> {
  bool _hovered = false;
  final _dateFmt = DateFormat('MMM d, yyyy');

  @override
  Widget build(BuildContext context) {
    final inv = widget.invoice;
    final provider = context.read<InvoiceProvider>();

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        color: _hovered ? AppColors.rowHover : null,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                children: [
                  // Checkbox
                  SizedBox(
                    width: 36,
                    child: Checkbox(
                      value: inv.isSelected,
                      onChanged: (v) => provider.toggleSelect(inv.id, v),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      activeColor: AppColors.accent,
                    ),
                  ),
                  // Invoice number
                  SizedBox(
                    width: 200,
                    child: Text(
                      inv.invoiceNumber,
                      style: AppTextStyles.tableCell,
                    ),
                  ),
                  // Date
                  SizedBox(
                    width: 140,
                    child: Text(
                      _dateFmt.format(inv.date),
                      style: AppTextStyles.tableCell,
                    ),
                  ),
                  // Status
                  SizedBox(
                    width: 160,
                    child: 
                    Padding(padding:  const EdgeInsets.only(right: 20), 
                    child: StatusBadge(status: inv.status))
                   ,
                  ),
                  // Customer
                  Expanded(child: CustomerCell(customer: inv.customer)),
                  // More menu
                  SizedBox(
                    width: 40,
                    child: _MoreMenu(invoice: inv),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: AppColors.divider),
          ],
        ),
      ),
    );
  }
}

class _MoreMenu extends StatelessWidget {
  final Invoice invoice;
  const _MoreMenu({required this.invoice});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<InvoiceProvider>();

    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert_rounded, size: 18, color: AppColors.textSecondary),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 4,
      onSelected: (v) {
        if (v == 'delete') provider.deleteInvoice(invoice.id);
      },
      itemBuilder: (_) => [
        const PopupMenuItem(
          value: 'view',
          child: Row(
            children: [
              Icon(Icons.visibility_outlined, size: 16),
              SizedBox(width: 8),
              Text('View Details', style: TextStyle(fontSize: 13)),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit_outlined, size: 16),
              SizedBox(width: 8),
              Text('Edit', style: TextStyle(fontSize: 13)),
            ],
          ),
        ),
        const PopupMenuDivider(),
        const PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete_outline_rounded, size: 16, color: Colors.red),
              SizedBox(width: 8),
              Text('Delete', style: TextStyle(fontSize: 13, color: Colors.red)),
            ],
          ),
        ),
      ],
    );
  }
}