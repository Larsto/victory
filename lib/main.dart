import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:victory/views/homeView.dart';

void main() {
  // Lock orientation to portrait mode only (disable widescreen/landscape)
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    // Wrap the entire app with ProviderScope for Riverpod
    const ProviderScope(child: VictoryApp()),
  );
}
