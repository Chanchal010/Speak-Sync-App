/// App Configuration
/// General app settings and constants
class AppConfig {
  // App Info
  static const String appName = 'Speak-Sync';
  static const String appTagline = 'AI-Powered Personal Assistant';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  // Environment
  static const bool isProduction = true;
  static const bool enableLogging = true;
  static const bool enableDebugBanner = false;

  // Features Flags
  static const bool enableVoiceFeatures = true;
  static const bool enableAIChat = true;
  static const bool enableHabitTracking = true;
  static const bool enableCalendar = true;
  static const bool enableOfflineMode = true;

  // UI Settings
  static const bool useDynamicColors = true;
  static const bool enableAnimations = true;
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration splashDuration = Duration(seconds: 2);

  // Voice Settings
  static const String defaultVoiceProfile = 'friendly';
  static const Duration maxRecordingDuration = Duration(minutes: 5);
  static const Duration minRecordingDuration = Duration(seconds: 1);

  // Task Settings
  static const List<String> taskPriorities = [
    'VI',  // Very Important & Urgent
    'VN',  // Very Important but Not Urgent
    'NI',  // Not Important but Urgent
    'NN',  // Not Important & Not Urgent
  ];

  static const Map<String, String> priorityLabels = {
    'VI': 'Do First',
    'VN': 'Schedule',
    'NI': 'Delegate',
    'NN': 'Eliminate',
  };

  static const Map<String, int> priorityColors = {
    'VI': 0xFFE53935, // Red 600
    'VN': 0xFFFB8C00, // Orange 600
    'NI': 0xFFFDD835, // Yellow 600
    'NN': 0xFF43A047, // Green 600
  };

  // Habit Settings
  static const List<String> exerciseTypes = [
    'running',
    'walking',
    'cycling',
    'swimming',
    'gym',
    'yoga',
    'sports',
    'other',
  ];

  static const List<String> foodCategories = [
    'breakfast',
    'lunch',
    'dinner',
    'snack',
    'drink',
  ];

  static const List<String> financeCategories = [
    'income',
    'groceries',
    'transport',
    'entertainment',
    'bills',
    'shopping',
    'health',
    'education',
    'other',
  ];

  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;
  static const int minNameLength = 2;
  static const int maxNameLength = 100;
  static const int maxTaskTitleLength = 200;
  static const int maxTaskDescriptionLength = 1000;

  // Date & Time Formats
  static const String dateFormat = 'MMM dd, yyyy';
  static const String timeFormat = 'hh:mm a';
  static const String dateTimeFormat = 'MMM dd, yyyy hh:mm a';
  static const String shortDateFormat = 'MM/dd/yyyy';
  static const String isoDateFormat = 'yyyy-MM-dd';
  static const String isoDateTimeFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'";

  // Error Messages
  static const String genericErrorMessage = 'Something went wrong. Please try again.';
  static const String networkErrorMessage = 'No internet connection. Please check your network.';
  static const String timeoutErrorMessage = 'Request timeout. Please try again.';
  static const String unauthorizedErrorMessage = 'Session expired. Please login again.';
  static const String notFoundErrorMessage = 'Resource not found.';
  static const String serverErrorMessage = 'Server error. Please try again later.';

  // Success Messages
  static const String loginSuccessMessage = 'Welcome back!';
  static const String registrationSuccessMessage = 'Account created successfully!';
  static const String taskCreatedMessage = 'Task created successfully';
  static const String taskUpdatedMessage = 'Task updated successfully';
  static const String taskDeletedMessage = 'Task deleted successfully';
  static const String habitLoggedMessage = 'Habit logged successfully';

  // Limits
  static const int maxFileSizeInBytes = 10 * 1024 * 1024; // 10 MB
  static const int maxImageSizeInBytes = 5 * 1024 * 1024; // 5 MB
  static const int maxAudioDurationInSeconds = 300; // 5 minutes
}
