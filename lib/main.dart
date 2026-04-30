import 'package:rikod_dev/core/utilis/loading_page.dart';
import 'package:rikod_dev/data/provider/provider_course.dart';
import 'package:rikod_dev/data/provider/provider_customer.dart';
import 'package:rikod_dev/data/provider/provider_mesej_notifikasi.dart';
import 'package:rikod_dev/data/provider/provider_news.dart';
import 'package:rikod_dev/data/provider/provider_payment.dart';
import 'package:rikod_dev/data/provider/provider_product_category.dart';
import 'package:rikod_dev/data/provider/provider_renewal.dart';
import 'package:rikod_dev/data/provider/provider_rikod.dart';
import 'package:rikod_dev/data/provider/provider_sijil.dart';
import 'package:rikod_dev/presentation/pages/SplashScreen/SplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import 'core/utilis/ads_nav_helper.dart';
import 'core/utilis/nav_utils.dart';
import 'data/provider/provider_auth.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:firebase_core/firebase_core.dart';
import 'data/provider/provider_mybazzar.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await MobileAds.instance.initialize();
  // // Mengatur UI agar menjadi edge-to-edge
  // SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  //
  // // (Opsional tapi direkomendasikan) Membuat status bar & nav bar transparan
  // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
  //   statusBarColor: Colors.transparent, // Status bar transparan
  //   systemNavigationBarColor: Colors.transparent, // Nav bar transparan
  // ));
  AdsHelper.loadRewardedAd();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProviderAuth()),
        ChangeNotifierProvider(create: (_) => ProviderSijil()),
        ChangeNotifierProvider(create: (_) => ProviderPayment()),
        ChangeNotifierProvider(create: (_) => ProviderNews()),
        ChangeNotifierProvider(create: (_) => ProviderRikod()),
        ChangeNotifierProvider(create: (_) => ProviderCustomer()),
        ChangeNotifierProvider(create: (_) => ProviderProductCategory()),
        ChangeNotifierProvider(create: (_) => ProviderCourse()),
        ChangeNotifierProvider(create: (_) => ProviderMesejNotifikasi()),
        ChangeNotifierProvider(create: (_) => ProviderRenewal()),
        ChangeNotifierProvider(create: (_) => ProviderMyBazzar()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(

        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
      ),
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      home: const SplashScreen(),
    );
  }
}
