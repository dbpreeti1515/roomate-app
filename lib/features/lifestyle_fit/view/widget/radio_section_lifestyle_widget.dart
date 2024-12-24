// Helper method to build radio button sections
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../theme/theme_helper.dart';

Widget BuildRadioSectionWidget({
  required String title,
  required List<String> options,
  required RxString selectedValue,
  required Function(String) onChanged,
  String? validationMessage,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      SizedBox(height: 8),
      Wrap(
        spacing: 8.0,
        runSpacing: 4.0,
        children: options.map((option) {
          return Obx(
                () => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Radio<String>(
                  value: option,
                  groupValue: selectedValue.value,
                  onChanged: (value) => onChanged(value!),
                ),
                Text(option, style: theme.textTheme.bodyMedium),
              ],
            ),
          );
        }).toList(),
      ),
      if (selectedValue.value.isEmpty && validationMessage != null)
        Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(
            validationMessage,
            style: TextStyle(color: Colors.red, fontSize: 12),
          ),
        ),
    ],
  );
}
