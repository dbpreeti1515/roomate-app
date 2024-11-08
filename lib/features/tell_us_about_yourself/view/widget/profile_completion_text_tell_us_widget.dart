import 'package:flutter/cupertino.dart';

import '../../../../theme/theme_helper.dart';

class ProfileCompletionTextTellUsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40),
      child: Text(
        "Complete Your Profile to help others know you better",
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyLarge?.copyWith(color: Color(0xff555555)),
      ),
    );
  }
}
