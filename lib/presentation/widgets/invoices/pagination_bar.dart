

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/themes/app_colors.dart';
import '../../providers/invoice_provider.dart';

class PaginationBar extends StatelessWidget {
  const PaginationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InvoiceProvider>();
    final current = provider.currentPage;
    final total = provider.totalPages;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          // Previous
          _NavBtn(
            label: '← Previous',
            onTap: current > 1 ? () => provider.goToPage(current - 1) : null,
          ),
          const Spacer(),
          // Page numbers
          Row(
            children: List.generate(total.clamp(1, 6), (i) {
              final page = i + 1;
              final isActive = page == current;
              return _PageBtn(
                page: page,
                isActive: isActive,
                onTap: () => provider.goToPage(page),
              );
            }),
          ),
          const Spacer(),
          // Next
          _NavBtn(
            label: 'Next →',
            onTap: current < total ? () => provider.goToPage(current + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _NavBtn extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;

  const _NavBtn({required this.label, this.onTap});

  @override
  State<_NavBtn> createState() => _NavBtnState();
}

class _NavBtnState extends State<_NavBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: _hovered && enabled ? AppColors.divider : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: enabled ? AppColors.border : AppColors.divider),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: enabled ? AppColors.textPrimary : AppColors.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}

class _PageBtn extends StatefulWidget {
  final int page;
  final bool isActive;
  final VoidCallback onTap;

  const _PageBtn({required this.page, required this.isActive, required this.onTap});

  @override
  State<_PageBtn> createState() => _PageBtnState();
}

class _PageBtnState extends State<_PageBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: 36,
          height: 36,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: widget.isActive
                ? AppColors.textPrimary
                : _hovered
                    ? AppColors.divider
                    : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: widget.isActive
                ? null
                : Border(bottom: BorderSide(color: _hovered ? AppColors.border : Colors.transparent, width: 2)),
          ),
          child: Center(
            child: Text(
              '${widget.page}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: widget.isActive ? FontWeight.w700 : FontWeight.w500,
                color: widget.isActive ? Colors.white : AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}