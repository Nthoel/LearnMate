import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'app.dart';
import 'features/auth/data/auth_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!kIsWeb) {
    try {
      const authRepository = AuthRepository();
      await authRepository.seedMockUserIfNeeded();
      await authRepository.debugGetUsers();
    } catch (error, stackTrace) {
      debugPrint('[DEBUG][SQLite] seed failed: $error');
      debugPrint('$stackTrace');
    }
  }

  runApp(const MyApp());
}
