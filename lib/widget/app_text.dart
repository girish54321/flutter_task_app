import 'package:flutter/material.dart';

class ListItemHeader extends StatelessWidget {
  final Color? textColor;
  const ListItemHeader({super.key, this.textColor});

  @override
  Widget build(BuildContext context) {
    return Text(
      overflow: TextOverflow.ellipsis,
      "HDFCBANK",
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: textColor,
      ),
    );
  }
}

class ListSubTitle extends StatelessWidget {
  const ListSubTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "BENES | EQ",
      style: TextStyle(fontSize: 14, color: Colors.grey),
    );
  }
}
