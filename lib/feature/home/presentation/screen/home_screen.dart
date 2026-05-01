import 'package:bazar_app/core/di/app_get_it.dart' as di;
import 'package:bazar_app/core/routing/routes.dart';
import 'package:bazar_app/feature/home/presentation/cubit/home_cubit.dart';
import 'package:bazar_app/feature/home/presentation/cubit/home_state.dart';
import 'package:bazar_app/feature/home/presentation/widget/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (_) => di.AppGetIt.homeCubit..fetchHomeData(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading || state is HomeInitial) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (state is HomeError) {
            return Scaffold(
              body: Center(
                child: Text(state.message, textAlign: TextAlign.center),
              ),
            );
          }

          if (state is HomeLoaded) {
            final tabs = ['All', ...state.categories.map((c) => c.name)];
            return DefaultTabController(
              length: tabs.length,
              child: Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  elevation: 0,
                  backgroundColor: Colors.white,
                  title: const Text(
                    'Home',
                    style: TextStyle(color: Colors.black),
                  ),
                  centerTitle: true,
                  leading: const Icon(Icons.search, color: Colors.black),
                  actions: const [
                    Padding(
                      padding: EdgeInsets.only(right: 16),
                      child: Icon(
                        Icons.notifications_none,
                        color: Colors.black,
                      ),
                    ),
                  ],
                  bottom: TabBar(
                    isScrollable: true,
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Colors.blue,
                    tabs: tabs.map((label) => Tab(text: label)).toList(),
                  ),
                ),
                body: Padding(
                  padding: const EdgeInsets.all(12),
                  child: TabBarView(
                    children: List.generate(tabs.length, (index) {
                      final products = index == 0
                          ? state.products
                          : state.products
                                .where(
                                  (product) =>
                                      product.category.id ==
                                      state.categories[index - 1].id,
                                )
                                .toList();
                      if (products.isEmpty) {
                        return const Center(child: Text('No products found.'));
                      }
                      return ListView.separated(
                        itemCount: products.length,
                        separatorBuilder: (context, index) =>
                            const Divider(height: 1),
                        itemBuilder: (context, productIndex) {
                          final product = products[productIndex];
                          return ProductItem(product: product);
                        },
                      );
                    }),
                  ),
                ),
                bottomNavigationBar: BottomNavigationBar(
                  currentIndex: 0,
                  onTap: (index) {
                    if (index == 1) {
                      Navigator.pushNamed(context, Routes.profile);
                    }
                  },
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person),
                      label: 'Profile',
                    ),
                  ],
                ),
              ),
            );
          }

          return const Scaffold(body: SizedBox.shrink());
        },
      ),
    );
  }
}
