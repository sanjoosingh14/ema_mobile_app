import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:ema_mobile_app/presentation/screens/home/home_screen.dart';
import 'package:ema_mobile_app/presentation/screens/products/product_list_screen.dart';
import 'package:ema_mobile_app/presentation/screens/products/product_detail_screen.dart';
import 'package:ema_mobile_app/presentation/screens/cart/cart_screen.dart';
import 'package:ema_mobile_app/presentation/screens/auth/login_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/products',
        name: 'products',
        builder: (context, state) => const ProductListScreen(),
      ),
      GoRoute(
        path: '/products/:id',
        name: 'product_detail',
        builder: (context, state) {
          final productId = state.pathParameters['id'] ?? '';
          return ProductDetailScreen(productId: productId);
        },
      ),
      GoRoute(
        path: '/cart',
        name: 'cart',
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
    ],
  );
}
