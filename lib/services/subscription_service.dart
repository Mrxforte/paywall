import 'package:shared_preferences/shared_preferences.dart';
import '../models/subscription.dart';
import 'dart:convert';

class SubscriptionService {
  static const String _subscriptionKey = 'subscription_data';
  static const String _onboardingSeenKey = 'onboarding_seen';

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<Subscription> getSubscription() async {
    final jsonString = _prefs.getString(_subscriptionKey);
    if (jsonString != null) {
      return Subscription.fromJson(jsonDecode(jsonString));
    }
    return Subscription(type: SubscriptionType.free);
  }

  Future<void> purchaseSubscription(SubscriptionType type) async {
    final subscription = Subscription(
      type: type,
      purchaseDate: DateTime.now(),
    );
    final jsonString = jsonEncode(subscription.toJson());
    await _prefs.setString(_subscriptionKey, jsonString);
  }

  Future<bool> isOnboardingSeen() async {
    return _prefs.getBool(_onboardingSeenKey) ?? false;
  }

  Future<void> setOnboardingSeen() async {
    await _prefs.setBool(_onboardingSeenKey, true);
  }

  Future<void> resetAll() async {
    await _prefs.remove(_subscriptionKey);
    await _prefs.remove(_onboardingSeenKey);
  }
}
