import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../theme/theme_helper.dart';
import 'text_form_field.dart';

class DobTellUsWidget extends StatefulWidget {
  final double width;
  const DobTellUsWidget({required this.width, Key? key}) : super(key: key);

  @override
  _DobTellUsWidgetState createState() => _DobTellUsWidgetState();
}

class _DobTellUsWidgetState extends State<DobTellUsWidget> {
  final TextEditingController _dayController = TextEditingController();
  final TextEditingController _monthController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();

  final FocusNode _dayFocusNode = FocusNode();
  final FocusNode _monthFocusNode = FocusNode();
  final FocusNode _yearFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _dayController.addListener(_onDayChanged);
    _monthController.addListener(_onMonthChanged);
  }

  @override
  void dispose() {
    _dayController.dispose();
    _monthController.dispose();
    _yearController.dispose();
    _dayFocusNode.dispose();
    _monthFocusNode.dispose();
    _yearFocusNode.dispose();
    super.dispose();
  }

  void _onDayChanged() {
    if (_dayController.text.length == 2) {
      FocusScope.of(context).requestFocus(_monthFocusNode);
    }
  }

  void _onMonthChanged() {
    if (_monthController.text.length == 2) {
      FocusScope.of(context).requestFocus(_yearFocusNode);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          'Date Of Birth : ',
          style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8),
        Row(
          children: [
            TextFormFieldWithContainer.buildTextFieldDayMonthYear(
              label: "Day",
              hintText: "DD",
              isKeyboardNum: true,
              context: context,
              controller: _dayController,
              focusNode: _dayFocusNode,
              screenSize: widget.width * 0.125,
              maxLength: 2,
              style: theme.textTheme.bodyLarge,
            ),
            SizedBox(width: widget.width * 0.02),
            TextFormFieldWithContainer.buildTextFieldDayMonthYear(
              label: "Month",
              hintText: "MM",
              isKeyboardNum: true,
              context: context,
              controller: _monthController,
              focusNode: _monthFocusNode,
              screenSize: widget.width * 0.125,
              maxLength: 2,
              style: theme.textTheme.bodyLarge,
            ),
            SizedBox(width: widget.width * 0.02),
            TextFormFieldWithContainer.buildTextFieldDayMonthYear(
              label: "Year",
              hintText: "YYYY",
              isKeyboardNum: true,
              context: context,
              controller: _yearController,
              focusNode: _yearFocusNode,
              screenSize: widget.width * 0.165,
              maxLength: 4,
              style: theme.textTheme.bodyLarge,
            ),
          ],
        ),
      ],
    );
  }
}
