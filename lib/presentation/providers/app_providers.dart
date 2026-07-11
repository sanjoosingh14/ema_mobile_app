import 'package:provider/provider.dart';
import 'package:ema_mobile_app/data/datasources/local/hive_service.dart';
import 'package:ema_mobile_app/data/datasources/remote/api_client.dart';
import 'package:ema_mobile_app/core/network/connectivity_service.dart';
import 'package:ema_mobile_app/data/repositories/product_repository.dart';
import 'package:ema_mobile_app/data/repositories/cart_repository.dart';
import 'package:ema_mobile_app/presentation/providers/product_provider.dart';
import 'package:ema_mobile_app/presentation/providers/cart_provider.dart';

class AppProviders {
  static List<ChangeNotifierProvider> providers(HiveService hiveService) {
    return [
      // Services
      Provider<HiveService>(create: (_) => hiveService),
      Provider<ApiClient>(create: (_) => ApiClient()),
      Provider<ConnectivityService>(create: (_) => ConnectivityService()),

      // Repositories
      ProxyProvider3<ApiClient, HiveService, ConnectivityService,
          ProductRepository>(
        create: (context) => ProductRepository(
          apiClient: context.read(),
          hiveService: context.read(),
          connectivityService: context.read(),
        ),
        update: (context, apiClient, hiveService, connectivityService, _) =>
            ProductRepository(
          apiClient: apiClient,
          hiveService: hiveService,
          connectivityService: connectivityService,
        ),
      ),
      ProxyProvider<HiveService, CartRepository>(
        create: (context) => CartRepository(hiveService: context.read()),
        update: (context, hiveService, _) =>
            CartRepository(hiveService: hiveService),
      ),

      // Providers (State Management)
      ChangeNotifierProvider<ProductProvider>(
        create: (context) => ProductProvider(context.read()),
      ),
      ChangeNotifierProvider<CartProvider>(
        create: (context) => CartProvider(context.read()),
      ),
    ];
  }
}
