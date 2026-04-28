// service_locator.dart
// Single GetIt instance shared across the whole app.
// All registrations have been consolidated into injection.dart (setupDI).
// This file re-exports 'getIt' for backwards-compatible imports.

import 'package:get_it/get_it.dart';
import 'package:speak_sync_app/core/di/injection.dart';

export 'package:speak_sync_app/core/di/injection.dart' show getIt;

/// No-op — kept so main.dart doesn't need changes.
/// All setup is done by setupDI() in injection.dart.
Future<void> setupServiceLocator() async {}
