/// API Configuration
/// Central configuration for all API endpoints and settings
class ApiConfig {
  // ─── Base URLs ────────────────────────────────────────────────────────────
  // Production server (ExCloud). All services route through the Gateway.
  static const String _productionServer = 'http://210.79.128.219';

  // For local dev with a physical device connected via USB use:
  //   adb reverse tcp:3000 tcp:3000
  //   then set _devServer = 'http://localhost'
  // For Android emulator use:  'http://10.0.2.2'
  static const bool _useProduction = false;
  static const String _server = _useProduction ? _productionServer : 'http://localhost';

  static const String gatewayUrl    = '$_server:3000';
  static const String schedulerUrl  = '$_server:3001';
  static const String aiBrainUrl    = '$_server:8000';
  static const String lifestyleUrl  = '$_server:8001';

  // Primary API Base URL (Gateway handles auth & routing)
  static const String baseUrl = gatewayUrl;

  // Default headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // API Endpoints - Authentication
  static const String authRegister = '/api/auth/register';
  static const String authLogin = '/api/auth/login';
  static const String authRefresh = '/api/auth/refresh';
  static const String authLogout = '/api/auth/logout';
  static const String authMe = '/api/auth/me';

  // Convenience getters for auth endpoints
  static String get registerEndpoint => authRegister;
  static String get loginEndpoint => authLogin;
  static String get refreshTokenEndpoint => authRefresh;
  static String get logoutEndpoint => authLogout;
  static String get meEndpoint => authMe;

  // API Endpoints - Tasks (via Scheduler)
  static const String tasks = '/api/scheduler/tasks';
  static const String tasksByCategory = '/api/scheduler/tasks/by-category';
  static const String tasksStats = '/api/scheduler/tasks/stats';
  static String taskById(String id) => '/api/scheduler/tasks/$id';
  static String taskComplete(String id) => '/api/scheduler/tasks/$id/complete';
  static const String tasksBulkUpdate = '/api/scheduler/tasks/bulk-update';

  // API Endpoints - Categories
  static const String categories = '/api/scheduler/categories';
  static String categoryById(String id) => '/api/scheduler/categories/$id';
  static const String categoriesReorder = '/api/scheduler/categories/reorder';

  // API Endpoints - Calendar Events
  static const String events = '/api/scheduler/events';
  static String eventById(String id) => '/api/scheduler/events/$id';

  // API Endpoints - AI Chat (via Gateway)
  static const String aiChat = '/api/gateway/ai/chat';
  static const String aiChatHistory = '/api/gateway/ai/chat/history';
  static const String aiChatIntent = '/api/gateway/ai/chat/detect-intent';
  static const String aiChatSentiment = '/api/gateway/ai/chat/sentiment';

  // API Endpoints - Voice (via Gateway)
  static const String voiceTranscribe = '/api/gateway/ai/voice/transcribe';
  static const String voiceSynthesize = '/api/gateway/ai/voice/synthesize';
  static const String voiceVoices = '/api/gateway/ai/voice/voices';
  static const String conversationVoice = '/api/gateway/ai/conversation/voice';
  static const String conversationText = '/api/gateway/ai/conversation/text';

  // API Endpoints - Memory (via Gateway)
  static const String memoryStore = '/api/gateway/memory/store-conversation';
  static const String memorySearch = '/api/gateway/memory/search';
  static String memoryStats(String userId) => '/api/gateway/memory/stats/$userId';
  static String memoryClear(String userId) => '/api/gateway/memory/clear/$userId';

  // API Endpoints - Habits (via Gateway)
  static const String habitsAnalyze = '/api/gateway/habits/analyze-patterns';
  static const String habitsPredict = '/api/gateway/habits/predict-streak';

  // API Endpoints - Lifestyle - Exercise
  static const String exercise = '/api/lifestyle/exercise';
  static String exerciseById(String id) => '/api/lifestyle/exercise/$id';

  // API Endpoints - Lifestyle - Food
  static const String food = '/api/lifestyle/food';
  static String foodById(String id) => '/api/lifestyle/food/$id';

  // API Endpoints - Lifestyle - Finance
  static const String finance = '/api/lifestyle/finance';
  static String financeById(String id) => '/api/lifestyle/finance/$id';

  // API Endpoints - Lifestyle - Habits
  static const String habits = '/api/lifestyle/habits';
  static String habitById(String id) => '/api/lifestyle/habits/$id';

  // API Endpoints - Scheduling AI (via Gateway)
  static const String schedulingConflicts = '/api/gateway/scheduling/analyze-conflicts';
  static const String schedulingSuggestSlot = '/api/gateway/scheduling/suggest-time-slot';
  static const String schedulingOptimize = '/api/gateway/scheduling/optimize-schedule';
  static const String schedulingSuggestions = '/api/gateway/scheduling/smart-suggestions';
  static String schedulingPatterns(String userId) => '/api/gateway/scheduling/patterns/$userId';

  // API Settings
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 90);  // AI pipeline needs more time
  static const Duration sendTimeout = Duration(seconds: 60);     // Audio uploads can be large

  // Headers
  static const String contentTypeJson = 'application/json';
  static const String authHeaderKey = 'Authorization';
  static String authHeaderValue(String token) => 'Bearer $token';

  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';
  static const String userEmailKey = 'user_email';
  static const String userNameKey = 'user_name';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Cache
  static const Duration cacheMaxAge = Duration(minutes: 5);
  static const int maxCacheSize = 50 * 1024 * 1024; // 50 MB
}
