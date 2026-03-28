import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:get_it/get_it.dart';
import 'services/subscription_service.dart';
import 'providers/subscription_provider.dart';
import 'screens/onboarding_screen.dart';
import 'screens/paywall_screen.dart';
import 'screens/main_screen.dart';

final getIt = GetIt.instance;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services
  final subscriptionService = SubscriptionService();
  await subscriptionService.init();
  getIt.registerSingleton<SubscriptionService>(subscriptionService);

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late SubscriptionProvider _subscriptionProvider;

  @override
  void initState() {
    super.initState();
    _subscriptionProvider =
        SubscriptionProvider(getIt<SubscriptionService>());
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    await _subscriptionProvider.init();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _subscriptionProvider,
      child: MaterialApp(
        title: 'Paywall App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: _buildHome(),
        routes: {
          '/': (context) => _buildHome(),
          '/paywall': (context) => const PaywallScreen(),
        },
      ),
    );
  }

  Widget _buildHome() {
    return Consumer<SubscriptionProvider>(
      builder: (context, provider, _) {
        // Show onboarding if not seen
        if (!provider.onboardingSeen) {
          return OnboardingScreen(
            onComplete: () {
              _handleOnboardingComplete(context, provider);
            },
          );
        }

        // Show paywall if no premium subscription
        if (!provider.subscription.isPremium) {
          return const PaywallScreen();
        }

        // Show main screen if premium
        return const MainScreen();
      },
    );
  }

  void _handleOnboardingComplete(BuildContext context, SubscriptionProvider provider) {
    provider.completeOnboarding().then((_) {
      // ignore: use_build_context_synchronously
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/paywall');
      }
    });
  }
}


