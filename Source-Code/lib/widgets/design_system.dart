import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Centers workspace content with responsive padding and readable max width
/// across mobile, tablet, and desktop viewports.
class ResponsiveContentContainer extends StatelessWidget {
  const ResponsiveContentContainer({
    super.key,
    required this.child,
    this.maxWidth = AppBreakpoints.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: child,
          ),
        );
      },
    );
  }
}

/// Reusable high-contrast bordered card for field surveying content.
class SurveyCard extends StatelessWidget {
  const SurveyCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.isHighlighted = false,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool isHighlighted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = AppRadii.card;
    final BorderSide side = isHighlighted ? AppBorders.active : AppBorders.subtle;

    return Material(
      color: AppColors.surface,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.fromBorderSide(side),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Reusable labeled form input styled for outdoor readability and touch targets.
class SurveyFormField extends StatelessWidget {
  const SurveyFormField({
    super.key,
    required this.label,
    this.controller,
    this.hintText,
    this.helperText,
    this.prefixIcon,
    this.keyboardType,
    this.validator,
    this.maxLines = 1,
    this.onChanged,
  });

  final String label;
  final TextEditingController? controller;
  final String? hintText;
  final String? helperText;
  final IconData? prefixIcon;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;
  final int maxLines;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.xs + 2),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          maxLines: maxLines,
          onChanged: onChanged,
          style: const TextStyle(
            fontSize: 15,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            helperText: helperText,
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, color: AppColors.primary, size: 20)
                : null,
          ),
        ),
      ],
    );
  }
}

/// Reusable responsive, horizontally scrollable data table for field records.
class SurveyDataTable extends StatelessWidget {
  const SurveyDataTable({
    super.key,
    required this.columns,
    required this.rows,
    this.emptyMessage = 'No records available yet.',
  });

  final List<String> columns;
  final List<List<String>> rows;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    return SurveyCard(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: AppRadii.card,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: MaterialStateProperty.all(AppColors.primarySoft),
            dataRowColor: MaterialStateProperty.resolveWith<Color?>(
              (Set<MaterialState> states) => AppColors.surface,
            ),
            horizontalMargin: AppSpacing.lg,
            columnSpacing: AppSpacing.xxl,
            dividerThickness: 1,
            headingTextStyle: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
              letterSpacing: 0.2,
            ),
            dataTextStyle: const TextStyle(
              fontSize: 14,
              color: AppColors.textPrimary,
            ),
            columns: columns
                .map(
                  (String col) => DataColumn(label: Text(col)),
                )
                .toList(),
            rows: rows.isEmpty
                ? <DataRow>[
                    DataRow(
                      cells: List<DataCell>.generate(
                        columns.length,
                        (int index) => DataCell(
                          index == 0
                              ? Text(
                                  emptyMessage,
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    fontStyle: FontStyle.italic,
                                  ),
                                )
                              : const Text('—'),
                        ),
                      ),
                    ),
                  ]
                : rows
                    .map(
                      (List<String> row) => DataRow(
                        cells: row
                            .map((String cell) => DataCell(Text(cell)))
                            .toList(),
                      ),
                    )
                    .toList(),
          ),
        ),
      ),
    );
  }
}

/// Reusable high-contrast modal dialog helpers for confirmations and forms.
class SurveyDialog {
  SurveyDialog._();

  static Future<bool?> confirm(
    BuildContext context, {
    required String title,
    required String message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    IconData icon = Icons.help_outline,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadii.hero,
            side: AppBorders.subtle,
          ),
          titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
          contentPadding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
          actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
          title: Row(
            children: <Widget>[
              Icon(icon, color: AppColors.primary, size: 24),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Text(
              message,
              style: const TextStyle(
                fontSize: 14,
                height: 1.45,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          actions: <Widget>[
            OutlinedButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(cancelLabel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(confirmLabel),
            ),
          ],
        );
      },
    );
  }
}
