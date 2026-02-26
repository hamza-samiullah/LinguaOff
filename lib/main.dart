import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'core/app.dart';
import 'features/translation/presentation/widgets/interstitial_ad_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  InterstitialAdManager.instance.initialize();
  runApp(const ProviderScope(child: LinguaOffApp()));
}
