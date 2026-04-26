// lib/providers/invoice_provider.dart

import 'package:flutter/foundation.dart';
import '../../../data/models/invoice.dart';

class InvoiceProvider extends ChangeNotifier {
  List<Invoice> _invoices = Invoice.dummyData();
  String _searchQuery = '';
  String _categoryFilter = 'View all';
  String _statusFilter = 'View all';
  String _customerFilter = '';
  late DateTime _startDate;
  late DateTime _endDate;
  int _currentPage = 1;
  final int _itemsPerPage = 9;

  InvoiceProvider() {
    final now = DateTime.now();
    _endDate = now;
    _startDate = now.subtract(const Duration(days: 7));
  }

  // ── Getters ────────────────────────────────────────────────────
  String get searchQuery => _searchQuery;
  String get categoryFilter => _categoryFilter;
  String get statusFilter => _statusFilter;
  String get customerFilter => _customerFilter;
  DateTime get startDate => _startDate;
  DateTime get endDate => _endDate;
  int get currentPage => _currentPage;
  int get totalPages => (filteredInvoices.length / _itemsPerPage).ceil().clamp(1, 999);

  List<Invoice> get filteredInvoices {
    return _invoices.where((inv) {
      final query = _searchQuery.toLowerCase();
      final matchSearch = query.isEmpty ||
          inv.invoiceNumber.toLowerCase().contains(query) ||
          inv.customer.name.toLowerCase().contains(query) ||
          inv.customer.email.toLowerCase().contains(query);

      final matchCategory = _categoryFilter == 'View all' ||
          inv.category == _categoryFilter;

      final matchStatus = _statusFilter == 'View all' ||
          inv.status.label.toLowerCase() == _statusFilter.toLowerCase();

      final invDate = DateTime(inv.date.year, inv.date.month, inv.date.day);
      final startDateOnly = DateTime(_startDate.year, _startDate.month, _startDate.day);
      final endDateOnly = DateTime(_endDate.year, _endDate.month, _endDate.day);
      final matchDateRange = (invDate.isAfter(startDateOnly.subtract(const Duration(days: 1))) &&
          invDate.isBefore(endDateOnly.add(const Duration(days: 1))));

      return matchSearch && matchCategory && matchStatus && matchDateRange;
    }).toList();
  }

  List<Invoice> get pagedInvoices {
    final all = filteredInvoices;
    final start = (_currentPage - 1) * _itemsPerPage;
    final end = (start + _itemsPerPage).clamp(0, all.length);
    if (start >= all.length) return [];
    return all.sublist(start, end);
  }

  bool get allOnPageSelected {
    final paged = pagedInvoices;
    if (paged.isEmpty) return false;
    return paged.every((i) => i.isSelected);
  }

  int get selectedCount => _invoices.where((i) => i.isSelected).length;

  int get totalInvoices => filteredInvoices.length;

  int get totalPending => filteredInvoices.where((i) => i.status == InvoiceStatus.outstanding).length;

  int get totalPaid => filteredInvoices.where((i) => i.status == InvoiceStatus.paid).length;

  int get totalCanceled => filteredInvoices.where((i) => i.status == InvoiceStatus.canceled).length;

  // ── Mutations ──────────────────────────────────────────────────
  void setSearch(String q) {
    _searchQuery = q;
    _currentPage = 1;
    notifyListeners();
  }

  void setCategoryFilter(String v) {
    _categoryFilter = v;
    _currentPage = 1;
    notifyListeners();
  }

  void setStatusFilter(String v) {
    _statusFilter = v;
    _currentPage = 1;
    notifyListeners();
  }

  void setCustomerFilter(String v) {
    _customerFilter = v;
    _currentPage = 1;
    notifyListeners();
  }

  void setDateRange(DateTime start, DateTime end) {
    _startDate = start;
    _endDate = end;
    _currentPage = 1;
    notifyListeners();
  }

  void goToPage(int page) {
    if (page < 1 || page > totalPages) return;
    _currentPage = page;
    notifyListeners();
  }

  void toggleSelectAll(bool? value) {
    final paged = pagedInvoices;
    final ids = paged.map((i) => i.id).toSet();
    _invoices = _invoices.map((inv) {
      if (ids.contains(inv.id)) return inv.copyWith(isSelected: value ?? false);
      return inv;
    }).toList();
    notifyListeners();
  }

  void toggleSelect(String id, bool? value) {
    _invoices = _invoices.map((inv) {
      if (inv.id == id) return inv.copyWith(isSelected: value ?? false);
      return inv;
    }).toList();
    notifyListeners();
  }

  void deleteInvoice(String id) {
    _invoices = _invoices.where((i) => i.id != id).toList();
    notifyListeners();
  }
}