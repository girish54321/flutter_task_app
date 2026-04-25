import 'package:flutter/material.dart';

class ListItemHeader extends StatelessWidget {
  final String title;
  final Color? textColor;
  const ListItemHeader({super.key, this.textColor, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      overflow: TextOverflow.ellipsis,
      title,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: textColor,
      ),
    );
  }
}

class ListSubTitle extends StatelessWidget {
  final String title;
  const ListSubTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: TextStyle(fontSize: 14, color: Colors.grey));
  }
}
