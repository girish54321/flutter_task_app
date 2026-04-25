import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_app/bloc/stock_data_bloc.dart';
import 'package:flutter_task_app/modal/api_data_modal.dart';
import 'package:flutter_task_app/widget/header_view.dart';
import 'package:flutter_task_app/wishListScreen/wish_list_screen.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int currentPageIndex = 0;

  ApiDataModalIndices? _getIndex(ApiDataModal state, int position) {
    if (state.indices == null || state.indices!.length <= position) return null;
    return state.indices![position];
  }

  Widget _buildHeader(ApiDataModal state) {
    final index0 = _getIndex(state, 0);
    final index1 = _getIndex(state, 1);

    if (index0 == null && index1 == null) {
      return const SizedBox.shrink();
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (index0 != null)
          Expanded(
            child: HeaderView(
              header: index0.name ?? "—",
              exchange: index0.exchange ?? "—",
              value: index0.value?.toString() ?? "—",
              change:
                  "${index0.value ?? "—"} | (${index0.percentChange ?? "—"})%",
            ),
          ),
        if (index0 != null && index1 != null)
          Container(
            width: 1,
            height: 60,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            color: Colors.grey.shade300,
          ),
        if (index1 != null)
          Expanded(
            child: HeaderView(
              header: index1.name ?? "—",
              exchange: index1.exchange ?? "—",
              value: index1.value?.toString() ?? "—",
              change:
                  "${index1.value ?? "—"} | (${index1.percentChange ?? "—"})%",
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            toolbarHeight: 130,
            bottom: const TabBar(
              tabs: [
                Tab(text: "Watchlist 1"),
                Tab(text: "Watchlist 5"),
                Tab(text: "Watchlist 6"),
              ],
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<StockDataBloc, ApiDataModal>(
                  builder: (context, state) {
                    if (state.indices == null) {
                      return const SizedBox(
                        height: 40,
                        child: Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      );
                    }

                    if (state.indices!.isEmpty) {
                      return const Text(
                        "No market data available",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      );
                    }
                    return _buildHeader(state);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    labelText: 'Search for instruments',
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: const TabBarView(
            children: [WishListScreen(), WishListScreen(), WishListScreen()],
          ),
          bottomNavigationBar: NavigationBar(
            onDestinationSelected: (int index) {
              setState(() {
                currentPageIndex = index;
              });
            },
            selectedIndex: currentPageIndex,
            destinations: const <Widget>[
              NavigationDestination(
                icon: Icon(Icons.bookmark_outline),
                label: 'Watchlist',
              ),
              NavigationDestination(
                icon: Icon(Icons.shopping_cart_checkout_outlined),
                label: 'Orders',
              ),
              NavigationDestination(
                icon: Icon(Icons.flash_auto_outlined),
                label: 'GTT+',
              ),
              NavigationDestination(
                icon: Icon(Icons.cases_outlined),
                label: 'Portfolio',
              ),
              NavigationDestination(
                icon: Icon(Icons.wallet_outlined),
                label: 'Funds',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
