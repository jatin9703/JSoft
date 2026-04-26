
import 'package:flutter/material.dart';

enum InvoiceStatus { paid, canceled, outstanding, refunded }

extension InvoiceStatusX on InvoiceStatus {
  String get label {
    switch (this) {
      case InvoiceStatus.paid:
        return 'Paid';
      case InvoiceStatus.canceled:
        return 'Canceled';
      case InvoiceStatus.outstanding:
        return 'Outstanding';
      case InvoiceStatus.refunded:
        return 'Refunded';
    }
  }

  Color get color {
    switch (this) {
      case InvoiceStatus.paid:
        return const Color(0xFF16A34A);
      case InvoiceStatus.canceled:
        return const Color(0xFFDC2626);
      case InvoiceStatus.outstanding:
        return const Color(0xFFD97706);
      case InvoiceStatus.refunded:
        return const Color(0xFF0891B2);
    }
  }

  Color get bgColor {
    switch (this) {
      case InvoiceStatus.paid:
        return const Color(0xFFDCFCE7);
      case InvoiceStatus.canceled:
        return const Color(0xFFFEE2E2);
      case InvoiceStatus.outstanding:
        return const Color(0xFFFEF3C7);
      case InvoiceStatus.refunded:
        return const Color(0xFFE0F2FE);
    }
  }
}

class Customer {
  final String name;
  final String email;
  final String? avatarUrl; // null = use initials

  const Customer({
    required this.name,
    required this.email,
    this.avatarUrl,
  });

  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}';
    return parts[0][0];
  }
}

class Invoice {
  final String id;
  final String invoiceNumber;
  final DateTime date;
  final InvoiceStatus status;
  final String category;
  final Customer customer;
  bool isSelected;

  Invoice({
    required this.id,
    required this.invoiceNumber,
    required this.date,
    required this.status,
    required this.category,
    required this.customer,
    this.isSelected = false,
  });

  Invoice copyWith({bool? isSelected}) => Invoice(
        id: id,
        invoiceNumber: invoiceNumber,
        date: date,
        status: status,
        category: category,
        customer: customer,
        isSelected: isSelected ?? this.isSelected,
      );

  static List<Invoice> dummyData() {
    final now = DateTime.now();
    return [
      Invoice(
        id: '1',
        invoiceNumber: 'INV-4500',
        date: now.subtract(const Duration(days: 2)),
        status: InvoiceStatus.paid,
        category: 'Services',
        customer: Customer(name: 'Andrew White', email: 'andrew@tracko.com'),
        isSelected: true,
      ),
      Invoice(
        id: '2',
        invoiceNumber: 'INV-4501',
        date: now.subtract(const Duration(days: 5)),
        status: InvoiceStatus.canceled,
        category: 'Products',
        customer: Customer(name: 'Rebecca Torres', email: 'rebs@tracko.com'),
      ),
      Invoice(
        id: '3',
        invoiceNumber: 'INV-4502',
        date: now.subtract(const Duration(days: 1)),
        status: InvoiceStatus.outstanding,
        category: 'Services',
        customer: Customer(name: 'Ashley Barrett', email: 'ashley@tracko.com'),
      ),
      Invoice(
        id: '4',
        invoiceNumber: 'INV-4503',
        date: now.subtract(const Duration(days: 10)),
        status: InvoiceStatus.paid,
        category: 'Products',
        customer: Customer(name: 'Billy Butcher', email: 'bills@tracko.com'),
        isSelected: true,
      ),
      Invoice(
        id: '5',
        invoiceNumber: 'INV-4504',
        date: now.subtract(const Duration(days: 15)),
        status: InvoiceStatus.refunded,
        category: 'Services',
        customer: Customer(name: 'Tony Stark', email: 'tony@tracko.com'),
      ),
      Invoice(
        id: '6',
        invoiceNumber: 'INV-4505',
        date: now.subtract(const Duration(days: 20)),
        status: InvoiceStatus.canceled,
        category: 'Products',
        customer: Customer(name: 'Hughie Campbell', email: 'hughie@tracko.com'),
      ),
      Invoice(
        id: '7',
        invoiceNumber: 'INV-4506',
        date: now.subtract(const Duration(days: 25)),
        status: InvoiceStatus.paid,
        category: 'Services',
        customer: Customer(name: 'Keith Jr.', email: 'keith@tracko.com'),
      ),
      Invoice(
        id: '8',
        invoiceNumber: 'INV-4507',
        date: now.subtract(const Duration(days: 45)),
        status: InvoiceStatus.paid,
        category: 'Products',
        customer: Customer(name: 'Bruno Mars', email: 'brunoo@tracko.com'),
      ),
      Invoice(
        id: '9',
        invoiceNumber: 'INV-4508',
        date: now.subtract(const Duration(days: 60)),
        status: InvoiceStatus.refunded,
        category: 'Services',
        customer: Customer(name: 'Julie Wilder', email: 'julie@tracko.com'),
      ),
    ];
  }
}