import 'package:flutter/material.dart';
import '../models/subscription.dart';
import '../services/subscription_service.dart';

class SubscriptionProvider extends ChangeNotifier {
  final SubscriptionService _service;

  Subscription _subscription = Subscription(type: SubscriptionType.free);
  bool _onboardingSeen = false;

  SubscriptionProvider(this._service);

  Subscription get subscription => _subscription;
  bool get onboardingSeen => _onboardingSeen;

  Future<void> init() async {
    _subscription = await _service.getSubscription();
    _onboardingSeen = await _service.isOnboardingSeen();
    notifyListeners();
  }

  Future<void> purchaseSubscription(SubscriptionType type) async {
    await _service.purchaseSubscription(type);
    _subscription = await _service.getSubscription();
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    await _service.setOnboardingSeen();
    _onboardingSeen = true;
    notifyListeners();
  }

  Future<void> resetAll() async {
    await _service.resetAll();
    _subscription = Subscription(type: SubscriptionType.free);
    _onboardingSeen = false;
    notifyListeners();
  }
}
