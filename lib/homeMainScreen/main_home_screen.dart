import 'package:flutter/material.dart';
import 'package:flutter_task_app/widget/header_view.dart';
import 'package:flutter_task_app/wishListScreen/wish_list_screen.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int currentPageIndex = 0;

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
            title: SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      HeaderView(),
                      Container(
                        width: 1,
                        height: 60,
                        margin: EdgeInsets.symmetric(horizontal: 12),
                        child: Expanded(child: VerticalDivider()),
                      ),
                      HeaderView(),
                    ],
                  ),
                  SizedBox(height: 12),
                  TextField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      labelText: 'Search for instuments',
                      filled: true,
                    ),
                  ),
                ],
              ),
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
                label: 'Portfollo',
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
