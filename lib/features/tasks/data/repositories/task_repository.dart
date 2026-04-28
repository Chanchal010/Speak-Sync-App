import 'package:dio/dio.dart';
import 'package:speak_sync_app/core/network/dio_client.dart';
import 'package:speak_sync_app/features/tasks/data/models/task_model.dart';

class TaskRepository {
  final DioClient _dioClient;

  TaskRepository(this._dioClient);

  /// Get all tasks with optional filters
  Future<List<TaskModel>> getTasks({
    String? categoryId,
    TaskPriority? priority,
    TaskStatus? status,
    DateTime? dueDateFrom,
    DateTime? dueDateTo,
    String? search,
  }) async {
    try {
      final Map<String, dynamic> queryParams = {};
      
      if (categoryId != null) queryParams['categoryId'] = categoryId;
      if (priority != null) queryParams['priority'] = priority.name.toUpperCase();
      if (status != null) queryParams['status'] = _getStatusString(status);
      if (dueDateFrom != null) queryParams['dueDateFrom'] = dueDateFrom.toIso8601String();
      if (dueDateTo != null) queryParams['dueDateTo'] = dueDateTo.toIso8601String();
      if (search != null) queryParams['search'] = search;

      final response = await _dioClient.dio.get(
        '/api/scheduler/tasks',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );

      final List<dynamic> tasksJson = response.data['data']['tasks'] ?? [];
      return tasksJson.map((json) => TaskModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Get tasks by category
  Future<List<TaskModel>> getTasksByCategory(String categoryId) async {
    try {
      final response = await _dioClient.dio.get(
        '/api/scheduler/tasks',
        queryParameters: {'categoryId': categoryId},
      );

      final List<dynamic> tasksJson = response.data['data']['tasks'] ?? [];
      return tasksJson.map((json) => TaskModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Get single task by ID
  Future<TaskModel> getTaskById(String id) async {
    try {
      final response = await _dioClient.dio.get('/api/scheduler/tasks/$id');
      return TaskModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Create new task
  Future<TaskModel> createTask(CreateTaskDto dto) async {
    try {
      final Map<String, dynamic> data = {
        'title': dto.title,
      };

      if (dto.description != null) data['description'] = dto.description;
      if (dto.categoryId != null) data['categoryId'] = dto.categoryId;
      if (dto.priority != null) data['priority'] = _getPriorityString(dto.priority!);
      if (dto.status != null) data['status'] = _getStatusString(dto.status!);
      if (dto.scheduledDate != null) data['scheduledDate'] = dto.scheduledDate!.toUtc().toIso8601String();
      if (dto.dueDate != null) data['dueDate'] = dto.dueDate!.toUtc().toIso8601String();
      if (dto.colorHex != null) data['colorHex'] = dto.colorHex;
      if (dto.tags.isNotEmpty) data['tags'] = dto.tags;
      if (dto.timeEstimateMinutes != null) data['timeEstimateMinutes'] = dto.timeEstimateMinutes;

      final response = await _dioClient.dio.post(
        '/api/scheduler/tasks',
        data: data,
      );

      return TaskModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Update existing task
  Future<TaskModel> updateTask(String id, UpdateTaskDto dto) async {
    try {
      final Map<String, dynamic> data = {};

      if (dto.title != null) data['title'] = dto.title;
      if (dto.description != null) data['description'] = dto.description;
      if (dto.categoryId != null) data['categoryId'] = dto.categoryId;
      if (dto.priority != null) data['priority'] = _getPriorityString(dto.priority!);
      if (dto.status != null) data['status'] = _getStatusString(dto.status!);
      if (dto.scheduledDate != null) data['scheduledDate'] = dto.scheduledDate!.toUtc().toIso8601String();
      if (dto.dueDate != null) data['dueDate'] = dto.dueDate!.toUtc().toIso8601String();
      if (dto.colorHex != null) data['colorHex'] = dto.colorHex;
      if (dto.tags != null) data['tags'] = dto.tags;
      if (dto.timeEstimateMinutes != null) data['timeEstimateMinutes'] = dto.timeEstimateMinutes;
      if (dto.actualTimeMinutes != null) data['actualTimeMinutes'] = dto.actualTimeMinutes;

      final response = await _dioClient.dio.put(
        '/api/scheduler/tasks/$id',
        data: data,
      );

      return TaskModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Toggle task completion status
  Future<TaskModel> toggleCompletion(String id) async {
    try {
      final response = await _dioClient.dio.patch('/api/scheduler/tasks/$id/complete');
      return TaskModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Delete task
  Future<void> deleteTask(String id) async {
    try {
      await _dioClient.dio.delete('/api/scheduler/tasks/$id');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Get all categories
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _dioClient.dio.get('/api/scheduler/categories');
      final List<dynamic> categoriesJson = response.data['data'] ?? [];
      return categoriesJson.map((json) => CategoryModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _getPriorityString(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.veryImportant:
        return 'VI';
      case TaskPriority.moderatelyImportant:
        return 'MI';
      case TaskPriority.notImportant:
        return 'NI';
    }
  }

  String _getStatusString(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return 'pending';
      case TaskStatus.inProgress:
        return 'in_progress';
      case TaskStatus.completed:
        return 'completed';
      case TaskStatus.cancelled:
        return 'cancelled';
    }
  }

  String _handleError(DioException e) {
    if (e.response?.statusCode == 404) {
      return 'Task not found';
    } else if (e.response?.statusCode == 400) {
      return e.response?.data['error'] ?? 'Invalid request';
    }
    return e.message ?? 'An error occurred';
  }
}
