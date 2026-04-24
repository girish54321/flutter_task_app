import 'package:flutter/material.dart';
import 'package:flutter_task_app/sortByScreen/sort_by_screen.dart';
import 'package:flutter_task_app/widget/app_text.dart';

class WishListScreen extends StatefulWidget {
  const WishListScreen({super.key});

  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 20,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Row(
            children: [
              Container(
                margin: EdgeInsets.only(top: 8, left: 12),
                width: 124,
                child: ElevatedButton(
                  style: ButtonStyle(
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => const SortByScreen(),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.sort),
                      SizedBox(width: 6),
                      Text('Sort By'),
                    ],
                  ),
                ),
              ),
            ],
          );
        }
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListItemHeader(),
                  SizedBox(height: 3),
                  ListSubTitle(),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ListItemHeader(textColor: Colors.red),
                  SizedBox(height: 3),
                  ListSubTitle(),
                ],
              ),
            ],
          ),
        );
      },
      separatorBuilder: (context, index) {
        return const Divider();
      },
    );
  }
}
