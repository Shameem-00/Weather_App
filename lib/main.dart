import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import 'provider/weather_app_provider.dart';
import 'features/home/presentation/screens/weather_home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherAppProvider(),

      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        builder: BotToastInit(),

        navigatorObservers: [BotToastNavigatorObserver()],

        home: const WeatherHomeScreen(),
      ),
    );
  }
}
