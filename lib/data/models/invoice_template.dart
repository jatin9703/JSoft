import 'package:flutter/material.dart';

enum InvoiceLayout { a4, thermal }

enum FieldType { text, number, date, dropdown, checkbox }

class InvoiceField {
  final String id;
  final String label;
  final FieldType type;
  final String? defaultValue;
  final bool isRequired;
  final bool isVisible;
  final int order;

  const InvoiceField({
    required this.id,
    required this.label,
    required this.type,
    this.defaultValue,
    this.isRequired = false,
    this.isVisible = true,
    required this.order,
  });

  InvoiceField copyWith({
    String? id,
    String? label,
    FieldType? type,
    String? defaultValue,
    bool? isRequired,
    bool? isVisible,
    int? order,
  }) {
    return InvoiceField(
      id: id ?? this.id,
      label: label ?? this.label,
      type: type ?? this.type,
      defaultValue: defaultValue ?? this.defaultValue,
      isRequired: isRequired ?? this.isRequired,
      isVisible: isVisible ?? this.isVisible,
      order: order ?? this.order,
    );
  }
}

class GstField {
  final String id;
  final String label;
  final double rate;
  final bool isEnabled;

  const GstField({
    required this.id,
    required this.label,
    required this.rate,
    this.isEnabled = true,
  });

  GstField copyWith({
    String? id,
    String? label,
    double? rate,
    bool? isEnabled,
  }) {
    return GstField(
      id: id ?? this.id,
      label: label ?? this.label,
      rate: rate ?? this.rate,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}

class InvoiceTemplate {
  final String id;
  final String name;
  final InvoiceLayout layout;
  final List<InvoiceField> fields;
  final List<GstField> gstFields;
  final Color primaryColor;
  final Color secondaryColor;
  final String fontFamily;
  final DateTime createdAt;
  final DateTime updatedAt;

  const InvoiceTemplate({
    required this.id,
    required this.name,
    required this.layout,
    required this.fields,
    required this.gstFields,
    required this.primaryColor,
    required this.secondaryColor,
    required this.fontFamily,
    required this.createdAt,
    required this.updatedAt,
  });

  InvoiceTemplate copyWith({
    String? id,
    String? name,
    InvoiceLayout? layout,
    List<InvoiceField>? fields,
    List<GstField>? gstFields,
    Color? primaryColor,
    Color? secondaryColor,
    String? fontFamily,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return InvoiceTemplate(
      id: id ?? this.id,
      name: name ?? this.name,
      layout: layout ?? this.layout,
      fields: fields ?? this.fields,
      gstFields: gstFields ?? this.gstFields,
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      fontFamily: fontFamily ?? this.fontFamily,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static InvoiceTemplate defaultTemplate() {
    return InvoiceTemplate(
      id: 'default',
      name: 'Default Template',
      layout: InvoiceLayout.a4,
      fields: [
        InvoiceField(
          id: 'invoice_number',
          label: 'Invoice Number',
          type: FieldType.text,
          isRequired: true,
          order: 1,
        ),
        InvoiceField(
          id: 'date',
          label: 'Date',
          type: FieldType.date,
          isRequired: true,
          order: 2,
        ),
        InvoiceField(
          id: 'customer_name',
          label: 'Customer Name',
          type: FieldType.text,
          isRequired: true,
          order: 3,
        ),
        InvoiceField(
          id: 'customer_email',
          label: 'Customer Email',
          type: FieldType.text,
          order: 4,
        ),
        InvoiceField(
          id: 'amount',
          label: 'Amount',
          type: FieldType.number,
          isRequired: true,
          order: 5,
        ),
      ],
      gstFields: [
        GstField(
          id: 'cgst',
          label: 'CGST',
          rate: 9.0,
        ),
        GstField(
          id: 'sgst',
          label: 'SGST',
          rate: 9.0,
        ),
      ],
      primaryColor: const Color(0xFF1F2937),
      secondaryColor: const Color(0xFF6B7280),
      fontFamily: 'Inter',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}