import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/components/appbar/inner_app_bar.dart';

class AppBarTellUsWidget extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  AppBarTellUsWidget({required this.height});

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(height * 0.08),
      child: InnerAppBar(
        title: 'Tell Me About Yourself',
        isBack: false,
        centerTitle: true,
        onTap: () => context.go('/home?index=4'),
      ),
    );
  }
//
  @override
  Size get preferredSize => Size.fromHeight(height * 0.08);
}
