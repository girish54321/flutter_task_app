import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_app/bloc/stock_data_bloc.dart';
import 'package:flutter_task_app/modal/api_data_modal.dart';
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
    final stockDataBloc = BlocProvider.of<StockDataBloc>(context);

    return BlocBuilder<StockDataBloc, ApiDataModal>(
      builder: (context, apiState) {
        if (apiState.watchlists!.isEmpty) {
          return Center(
            child: ElevatedButton(
              style: ButtonStyle(
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
              onPressed: () {
                stockDataBloc.add(OnDataSaved());
              },
              child: Text('Load Watchlist'),
            ),
          );
        }
        return ListView.separated(
          itemCount: apiState.watchlists?[0]?.instruments?.length ?? 0 + 1,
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

            ApiDataModalWatchlistsInstruments? item =
                apiState.watchlists?[0]?.instruments![index - 1];

            return Container(
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListItemHeader(title: item?.name ?? ""),
                      SizedBox(height: 3),
                      ListSubTitle(
                        title: "${item?.exchange ?? ""} | ${item?.type ?? ""}",
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      ListItemHeader(
                        title: item?.price?.toString() ?? "",
                        textColor: Colors.red,
                      ),
                      SizedBox(height: 3),
                      ListSubTitle(
                        title:
                            "${item?.change ?? ""} | (${item?.percentChange ?? ""})%",
                      ),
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
      },
    );
  }
}
