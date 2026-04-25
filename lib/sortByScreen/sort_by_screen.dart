import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_app/bloc/stock_data_bloc.dart';
import 'package:flutter_task_app/modal/api_data_modal.dart';

class SortByScreen extends StatefulWidget {
  const SortByScreen({super.key});

  @override
  State<SortByScreen> createState() => _SortByScreenState();
}

class _SortByScreenState extends State<SortByScreen> {
  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final Color draggableItemColor = colorScheme.secondary;

    Widget proxyDecorator(
      Widget child,
      int index,
      Animation<double> animation,
    ) {
      return AnimatedBuilder(
        animation: animation,
        builder: (BuildContext context, Widget? child) {
          final double animValue = Curves.easeInOut.transform(animation.value);
          final double elevation = lerpDouble(0, 6, animValue)!;
          return Material(
            elevation: elevation,
            color: draggableItemColor,
            shadowColor: draggableItemColor,
            child: child,
          );
        },
        child: child,
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Edit Watchlist 1")),
      body: BlocBuilder<StockDataBloc, ApiDataModal>(
        builder: (context, apiState) {
          return ReorderableListView(
            proxyDecorator: proxyDecorator,
            children: <Widget>[
              for (
                int index = 0;
                index < (apiState.watchlists?[0]?.instruments?.length ?? 0 + 1);
                index += 1
              )
                ListTile(
                  key: Key('$index'),
                  leading: Icon(Icons.menu),
                  title: Text(
                    apiState.watchlists?[0]?.instruments![index]?.name ?? "",
                  ),
                  trailing: Icon(Icons.delete),
                ),
            ],
            onReorder: (int oldIndex, int newIndex) {
              setState(() {
                if (oldIndex < newIndex) {
                  newIndex -= 1;
                }
                context.read<StockDataBloc>().add(
                  OnOrderChanged(oldIndex: oldIndex, newIndex: newIndex),
                );
              });
            },
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 12),
        height: 150,
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                style: ButtonStyle(
                  shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
                onPressed: () {
                  debugPrint('Received click');
                },
                child: const Text('Edit other Watchlist'),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ButtonStyle(
                  shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
                onPressed: () {},
                child: const Text('Click Me'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
