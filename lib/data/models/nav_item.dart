

import 'package:flutter/material.dart';

class NavItem {
  final String label;
  final IconData icon;
  final int? badge;

  const NavItem({
    required this.label,
    required this.icon,
    this.badge,
  });
}

class NavSection {
  final String title;
  final List<NavItem> items;

  const NavSection({required this.title, required this.items});
}

final List<NavSection> sidebarSections = [
  NavSection(
    title: 'Menu',
    items: [
      const NavItem(label: 'Dashboard', icon: Icons.grid_view_rounded),
      const NavItem(label: 'Orders', icon: Icons.inventory_2_outlined, badge: 32),
      const NavItem(label: 'Customers', icon: Icons.person_outline_rounded),
      const NavItem(label: 'Message', icon: Icons.chat_bubble_outline_rounded),
    ],
  ),
  NavSection(
    title: 'Tools',
    items: [
      const NavItem(label: 'Items', icon: Icons.crop_square_rounded),
      const NavItem(label: 'Integration', icon: Icons.sync_alt_rounded),
      const NavItem(label: 'Analytics', icon: Icons.bar_chart_rounded),
      const NavItem(label: 'Invoices', icon: Icons.receipt_outlined),
      const NavItem(label: 'Sales', icon: Icons.trending_up_rounded),
      const NavItem(label: 'Purchases', icon: Icons.shopping_bag_outlined),
    ],
  ),
  NavSection(
    title: 'Settings & Privacy',
    items: [
      const NavItem(label: 'Settings', icon: Icons.settings_outlined),
      const NavItem(label: 'Security', icon: Icons.shield_outlined),
      const NavItem(label: 'Get Help', icon: Icons.help_outline_rounded),
      const NavItem(label: 'Logout', icon: Icons.power_settings_new_rounded),
    ],
  ),
];