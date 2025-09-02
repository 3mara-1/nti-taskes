import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn6/featuer/home/view/screens/cart_screen.dart';
import 'package:learn6/featuer/home/view/screens/favorites_screen.dart';

import 'package:learn6/featuer/home/view/widget/home_cart.dart';
import 'package:learn6/featuer/states/cubit/cart_cubit.dart';
import 'package:learn6/featuer/states/cubit/product_cubit.dart';

// class Home extends StatelessWidget {
//   const Home({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => ProductCubit()..getfinalProducts(),
//       child: Scaffold(
//         appBar: AppBar(title: Text('Lap Shopping'), centerTitle: true),
//         body: HomeCard(),
//       ),
//     );
//   }
// }

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _MainScreenState();
}

class _MainScreenState extends State<Home> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeCard(),
    const CartScreen(),
    const FavoritesScreen(),
    // const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ProductCubit()..getfinalProducts()),
        BlocProvider(create: (context) => CartCubit()..getfinalCart()),
      ],
      child: Scaffold(
        body: IndexedStack(index: _currentIndex, children: _screens),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: Colors.blue.shade600,
              unselectedItemColor: Colors.grey.shade600,
              selectedLabelStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
              elevation: 0,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home),
                  label: 'products',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.shopping_cart_outlined),
                  activeIcon: Icon(Icons.shopping_cart),
                  label: 'Cart',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite_outline),
                  activeIcon: Icon(Icons.favorite),
                  label: 'Favorites',
                ),

                // BottomNavigationBarItem(
                //   icon: Icon(Icons.person_outline),
                //   activeIcon: Icon(Icons.person),
                //   label: 'Profile',
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
