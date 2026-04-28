import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:speak_sync_app/core/network/dio_client.dart';
import 'package:speak_sync_app/core/services/voice_service.dart';
import 'package:speak_sync_app/core/storage/secure_storage_service.dart';
import 'package:speak_sync_app/features/auth/data/repositories/auth_repository.dart';
import 'package:speak_sync_app/features/tasks/data/repositories/task_repository.dart';
import 'package:speak_sync_app/features/calendar/data/repositories/event_repository.dart';
import 'package:speak_sync_app/features/habits/data/repositories/habit_repository.dart';
import 'package:speak_sync_app/features/habits/data/repositories/food_log_repository.dart';
import 'package:speak_sync_app/features/habits/data/repositories/exercise_log_repository.dart';
import 'package:speak_sync_app/features/habits/data/repositories/sleep_log_repository.dart';
import 'package:speak_sync_app/features/habits/data/repositories/water_log_repository.dart';
import 'package:speak_sync_app/features/habits/data/repositories/financial_log_repository.dart';
import 'package:speak_sync_app/features/habits/data/repositories/study_log_repository.dart';

final getIt = GetIt.instance;

/// Setup dependency injection
Future<void> setupDI() async {
  // Core - Storage
  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(
      aOptions: AndroidOptions(
        encryptedSharedPreferences: true,
      ),
    ),
  );

  getIt.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(getIt<FlutterSecureStorage>()),
  );

  // Core - Network
  getIt.registerLazySingleton<DioClient>(
    () => DioClient(getIt<SecureStorageService>()),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      getIt<DioClient>(),
      getIt<SecureStorageService>(),
    ),
  );

  getIt.registerLazySingleton<TaskRepository>(
    () => TaskRepository(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<EventRepository>(
    () => EventRepository(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<HabitRepository>(
    () => HabitRepository(getIt<DioClient>()),
  );

  // Habit Log Repositories
  getIt.registerLazySingleton<FoodLogRepository>(
    () => FoodLogRepository(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<ExerciseLogRepository>(
    () => ExerciseLogRepository(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<SleepLogRepository>(
    () => SleepLogRepository(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<WaterLogRepository>(
    () => WaterLogRepository(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<FinancialLogRepository>(
    () => FinancialLogRepository(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<StudyLogRepository>(
    () => StudyLogRepository(getIt<DioClient>()),
  );

  // Core - Voice / AI
  getIt.registerLazySingleton<VoiceService>(
    () => VoiceService(getIt<DioClient>()),
  );
}
