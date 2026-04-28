import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

enum TaskPriority {
  @JsonValue('VI')
  veryImportant,
  @JsonValue('MI')
  moderatelyImportant,
  @JsonValue('NI')
  notImportant,
}

enum TaskStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('completed')
  completed,
  @JsonValue('cancelled')
  cancelled,
}

@freezed
class TaskModel with _$TaskModel {
  const factory TaskModel({
    required String id,
    required String title,
    String? description,
    String? categoryId,
    @Default(TaskPriority.moderatelyImportant) TaskPriority priority,
    @Default(TaskStatus.pending) TaskStatus status,
    DateTime? scheduledDate,
    DateTime? dueDate,
    DateTime? completedAt,
    String? colorHex,
    @Default([]) List<String> tags,
    int? timeEstimateMinutes,
    int? actualTimeMinutes,
    required String userId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);
}

@freezed
class CategoryModel with _$CategoryModel {
  const factory CategoryModel({
    required String id,
    required String name,
    String? icon,
    @Default('#00FF00') String color,
    @Default(0) int order,
    required String userId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);
}

@freezed
class CreateTaskDto with _$CreateTaskDto {
  const factory CreateTaskDto({
    required String title,
    String? description,
    String? categoryId,
    TaskPriority? priority,
    TaskStatus? status,
    DateTime? scheduledDate,
    DateTime? dueDate,
    String? colorHex,
    @Default([]) List<String> tags,
    int? timeEstimateMinutes,
  }) = _CreateTaskDto;

  factory CreateTaskDto.fromJson(Map<String, dynamic> json) =>
      _$CreateTaskDtoFromJson(json);
}

@freezed
class UpdateTaskDto with _$UpdateTaskDto {
  const factory UpdateTaskDto({
    String? title,
    String? description,
    String? categoryId,
    TaskPriority? priority,
    TaskStatus? status,
    DateTime? scheduledDate,
    DateTime? dueDate,
    String? colorHex,
    List<String>? tags,
    int? timeEstimateMinutes,
    int? actualTimeMinutes,
  }) = _UpdateTaskDto;

  factory UpdateTaskDto.fromJson(Map<String, dynamic> json) =>
      _$UpdateTaskDtoFromJson(json);
}
