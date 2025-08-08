import 'package:flutter/material.dart';

class AccessibleAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const AccessibleAppBar({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, semanticsLabel: '$title page'),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
