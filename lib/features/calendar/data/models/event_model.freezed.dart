// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EventModel _$EventModelFromJson(Map<String, dynamic> json) {
  return _EventModel.fromJson(json);
}

/// @nodoc
mixin _$EventModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  DateTime get startTime => throw _privateConstructorUsedError;
  DateTime get endTime => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String get timezone => throw _privateConstructorUsedError;
  bool get isAllDay => throw _privateConstructorUsedError;
  String? get colorHex => throw _privateConstructorUsedError;
  List<AttendeeModel> get attendees => throw _privateConstructorUsedError;
  List<ReminderModel> get reminders => throw _privateConstructorUsedError;
  String? get eventType => throw _privateConstructorUsedError;
  int? get estimatedDuration => throw _privateConstructorUsedError;
  String? get recurrenceRule => throw _privateConstructorUsedError;
  DateTime? get recurrenceEnd => throw _privateConstructorUsedError;
  List<String> get exceptionDates => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this EventModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventModelCopyWith<EventModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventModelCopyWith<$Res> {
  factory $EventModelCopyWith(
    EventModel value,
    $Res Function(EventModel) then,
  ) = _$EventModelCopyWithImpl<$Res, EventModel>;
  @useResult
  $Res call({
    String id,
    String userId,
    String title,
    String? description,
    DateTime startTime,
    DateTime endTime,
    String? location,
    String timezone,
    bool isAllDay,
    String? colorHex,
    List<AttendeeModel> attendees,
    List<ReminderModel> reminders,
    String? eventType,
    int? estimatedDuration,
    String? recurrenceRule,
    DateTime? recurrenceEnd,
    List<String> exceptionDates,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$EventModelCopyWithImpl<$Res, $Val extends EventModel>
    implements $EventModelCopyWith<$Res> {
  _$EventModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? title = null,
    Object? description = freezed,
    Object? startTime = null,
    Object? endTime = null,
    Object? location = freezed,
    Object? timezone = null,
    Object? isAllDay = null,
    Object? colorHex = freezed,
    Object? attendees = null,
    Object? reminders = null,
    Object? eventType = freezed,
    Object? estimatedDuration = freezed,
    Object? recurrenceRule = freezed,
    Object? recurrenceEnd = freezed,
    Object? exceptionDates = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            startTime: null == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            endTime: null == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            timezone: null == timezone
                ? _value.timezone
                : timezone // ignore: cast_nullable_to_non_nullable
                      as String,
            isAllDay: null == isAllDay
                ? _value.isAllDay
                : isAllDay // ignore: cast_nullable_to_non_nullable
                      as bool,
            colorHex: freezed == colorHex
                ? _value.colorHex
                : colorHex // ignore: cast_nullable_to_non_nullable
                      as String?,
            attendees: null == attendees
                ? _value.attendees
                : attendees // ignore: cast_nullable_to_non_nullable
                      as List<AttendeeModel>,
            reminders: null == reminders
                ? _value.reminders
                : reminders // ignore: cast_nullable_to_non_nullable
                      as List<ReminderModel>,
            eventType: freezed == eventType
                ? _value.eventType
                : eventType // ignore: cast_nullable_to_non_nullable
                      as String?,
            estimatedDuration: freezed == estimatedDuration
                ? _value.estimatedDuration
                : estimatedDuration // ignore: cast_nullable_to_non_nullable
                      as int?,
            recurrenceRule: freezed == recurrenceRule
                ? _value.recurrenceRule
                : recurrenceRule // ignore: cast_nullable_to_non_nullable
                      as String?,
            recurrenceEnd: freezed == recurrenceEnd
                ? _value.recurrenceEnd
                : recurrenceEnd // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            exceptionDates: null == exceptionDates
                ? _value.exceptionDates
                : exceptionDates // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EventModelImplCopyWith<$Res>
    implements $EventModelCopyWith<$Res> {
  factory _$$EventModelImplCopyWith(
    _$EventModelImpl value,
    $Res Function(_$EventModelImpl) then,
  ) = __$$EventModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String title,
    String? description,
    DateTime startTime,
    DateTime endTime,
    String? location,
    String timezone,
    bool isAllDay,
    String? colorHex,
    List<AttendeeModel> attendees,
    List<ReminderModel> reminders,
    String? eventType,
    int? estimatedDuration,
    String? recurrenceRule,
    DateTime? recurrenceEnd,
    List<String> exceptionDates,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$EventModelImplCopyWithImpl<$Res>
    extends _$EventModelCopyWithImpl<$Res, _$EventModelImpl>
    implements _$$EventModelImplCopyWith<$Res> {
  __$$EventModelImplCopyWithImpl(
    _$EventModelImpl _value,
    $Res Function(_$EventModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? title = null,
    Object? description = freezed,
    Object? startTime = null,
    Object? endTime = null,
    Object? location = freezed,
    Object? timezone = null,
    Object? isAllDay = null,
    Object? colorHex = freezed,
    Object? attendees = null,
    Object? reminders = null,
    Object? eventType = freezed,
    Object? estimatedDuration = freezed,
    Object? recurrenceRule = freezed,
    Object? recurrenceEnd = freezed,
    Object? exceptionDates = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$EventModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        startTime: null == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endTime: null == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        timezone: null == timezone
            ? _value.timezone
            : timezone // ignore: cast_nullable_to_non_nullable
                  as String,
        isAllDay: null == isAllDay
            ? _value.isAllDay
            : isAllDay // ignore: cast_nullable_to_non_nullable
                  as bool,
        colorHex: freezed == colorHex
            ? _value.colorHex
            : colorHex // ignore: cast_nullable_to_non_nullable
                  as String?,
        attendees: null == attendees
            ? _value._attendees
            : attendees // ignore: cast_nullable_to_non_nullable
                  as List<AttendeeModel>,
        reminders: null == reminders
            ? _value._reminders
            : reminders // ignore: cast_nullable_to_non_nullable
                  as List<ReminderModel>,
        eventType: freezed == eventType
            ? _value.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String?,
        estimatedDuration: freezed == estimatedDuration
            ? _value.estimatedDuration
            : estimatedDuration // ignore: cast_nullable_to_non_nullable
                  as int?,
        recurrenceRule: freezed == recurrenceRule
            ? _value.recurrenceRule
            : recurrenceRule // ignore: cast_nullable_to_non_nullable
                  as String?,
        recurrenceEnd: freezed == recurrenceEnd
            ? _value.recurrenceEnd
            : recurrenceEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        exceptionDates: null == exceptionDates
            ? _value._exceptionDates
            : exceptionDates // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EventModelImpl implements _EventModel {
  const _$EventModelImpl({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    required this.startTime,
    required this.endTime,
    this.location,
    this.timezone = 'UTC',
    this.isAllDay = false,
    this.colorHex,
    final List<AttendeeModel> attendees = const [],
    final List<ReminderModel> reminders = const [],
    this.eventType,
    this.estimatedDuration,
    this.recurrenceRule,
    this.recurrenceEnd,
    final List<String> exceptionDates = const [],
    required this.createdAt,
    required this.updatedAt,
  }) : _attendees = attendees,
       _reminders = reminders,
       _exceptionDates = exceptionDates;

  factory _$EventModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String title;
  @override
  final String? description;
  @override
  final DateTime startTime;
  @override
  final DateTime endTime;
  @override
  final String? location;
  @override
  @JsonKey()
  final String timezone;
  @override
  @JsonKey()
  final bool isAllDay;
  @override
  final String? colorHex;
  final List<AttendeeModel> _attendees;
  @override
  @JsonKey()
  List<AttendeeModel> get attendees {
    if (_attendees is EqualUnmodifiableListView) return _attendees;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attendees);
  }

  final List<ReminderModel> _reminders;
  @override
  @JsonKey()
  List<ReminderModel> get reminders {
    if (_reminders is EqualUnmodifiableListView) return _reminders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reminders);
  }

  @override
  final String? eventType;
  @override
  final int? estimatedDuration;
  @override
  final String? recurrenceRule;
  @override
  final DateTime? recurrenceEnd;
  final List<String> _exceptionDates;
  @override
  @JsonKey()
  List<String> get exceptionDates {
    if (_exceptionDates is EqualUnmodifiableListView) return _exceptionDates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exceptionDates);
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'EventModel(id: $id, userId: $userId, title: $title, description: $description, startTime: $startTime, endTime: $endTime, location: $location, timezone: $timezone, isAllDay: $isAllDay, colorHex: $colorHex, attendees: $attendees, reminders: $reminders, eventType: $eventType, estimatedDuration: $estimatedDuration, recurrenceRule: $recurrenceRule, recurrenceEnd: $recurrenceEnd, exceptionDates: $exceptionDates, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.isAllDay, isAllDay) ||
                other.isAllDay == isAllDay) &&
            (identical(other.colorHex, colorHex) ||
                other.colorHex == colorHex) &&
            const DeepCollectionEquality().equals(
              other._attendees,
              _attendees,
            ) &&
            const DeepCollectionEquality().equals(
              other._reminders,
              _reminders,
            ) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.estimatedDuration, estimatedDuration) ||
                other.estimatedDuration == estimatedDuration) &&
            (identical(other.recurrenceRule, recurrenceRule) ||
                other.recurrenceRule == recurrenceRule) &&
            (identical(other.recurrenceEnd, recurrenceEnd) ||
                other.recurrenceEnd == recurrenceEnd) &&
            const DeepCollectionEquality().equals(
              other._exceptionDates,
              _exceptionDates,
            ) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    userId,
    title,
    description,
    startTime,
    endTime,
    location,
    timezone,
    isAllDay,
    colorHex,
    const DeepCollectionEquality().hash(_attendees),
    const DeepCollectionEquality().hash(_reminders),
    eventType,
    estimatedDuration,
    recurrenceRule,
    recurrenceEnd,
    const DeepCollectionEquality().hash(_exceptionDates),
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventModelImplCopyWith<_$EventModelImpl> get copyWith =>
      __$$EventModelImplCopyWithImpl<_$EventModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventModelImplToJson(this);
  }
}

abstract class _EventModel implements EventModel {
  const factory _EventModel({
    required final String id,
    required final String userId,
    required final String title,
    final String? description,
    required final DateTime startTime,
    required final DateTime endTime,
    final String? location,
    final String timezone,
    final bool isAllDay,
    final String? colorHex,
    final List<AttendeeModel> attendees,
    final List<ReminderModel> reminders,
    final String? eventType,
    final int? estimatedDuration,
    final String? recurrenceRule,
    final DateTime? recurrenceEnd,
    final List<String> exceptionDates,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _$EventModelImpl;

  factory _EventModel.fromJson(Map<String, dynamic> json) =
      _$EventModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get title;
  @override
  String? get description;
  @override
  DateTime get startTime;
  @override
  DateTime get endTime;
  @override
  String? get location;
  @override
  String get timezone;
  @override
  bool get isAllDay;
  @override
  String? get colorHex;
  @override
  List<AttendeeModel> get attendees;
  @override
  List<ReminderModel> get reminders;
  @override
  String? get eventType;
  @override
  int? get estimatedDuration;
  @override
  String? get recurrenceRule;
  @override
  DateTime? get recurrenceEnd;
  @override
  List<String> get exceptionDates;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventModelImplCopyWith<_$EventModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AttendeeModel _$AttendeeModelFromJson(Map<String, dynamic> json) {
  return _AttendeeModel.fromJson(json);
}

/// @nodoc
mixin _$AttendeeModel {
  String get email => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this AttendeeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendeeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendeeModelCopyWith<AttendeeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendeeModelCopyWith<$Res> {
  factory $AttendeeModelCopyWith(
    AttendeeModel value,
    $Res Function(AttendeeModel) then,
  ) = _$AttendeeModelCopyWithImpl<$Res, AttendeeModel>;
  @useResult
  $Res call({String email, String name, String status});
}

/// @nodoc
class _$AttendeeModelCopyWithImpl<$Res, $Val extends AttendeeModel>
    implements $AttendeeModelCopyWith<$Res> {
  _$AttendeeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendeeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? name = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttendeeModelImplCopyWith<$Res>
    implements $AttendeeModelCopyWith<$Res> {
  factory _$$AttendeeModelImplCopyWith(
    _$AttendeeModelImpl value,
    $Res Function(_$AttendeeModelImpl) then,
  ) = __$$AttendeeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String email, String name, String status});
}

/// @nodoc
class __$$AttendeeModelImplCopyWithImpl<$Res>
    extends _$AttendeeModelCopyWithImpl<$Res, _$AttendeeModelImpl>
    implements _$$AttendeeModelImplCopyWith<$Res> {
  __$$AttendeeModelImplCopyWithImpl(
    _$AttendeeModelImpl _value,
    $Res Function(_$AttendeeModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttendeeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? name = null,
    Object? status = null,
  }) {
    return _then(
      _$AttendeeModelImpl(
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendeeModelImpl implements _AttendeeModel {
  const _$AttendeeModelImpl({
    required this.email,
    required this.name,
    this.status = 'pending',
  });

  factory _$AttendeeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttendeeModelImplFromJson(json);

  @override
  final String email;
  @override
  final String name;
  @override
  @JsonKey()
  final String status;

  @override
  String toString() {
    return 'AttendeeModel(email: $email, name: $name, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendeeModelImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, name, status);

  /// Create a copy of AttendeeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendeeModelImplCopyWith<_$AttendeeModelImpl> get copyWith =>
      __$$AttendeeModelImplCopyWithImpl<_$AttendeeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendeeModelImplToJson(this);
  }
}

abstract class _AttendeeModel implements AttendeeModel {
  const factory _AttendeeModel({
    required final String email,
    required final String name,
    final String status,
  }) = _$AttendeeModelImpl;

  factory _AttendeeModel.fromJson(Map<String, dynamic> json) =
      _$AttendeeModelImpl.fromJson;

  @override
  String get email;
  @override
  String get name;
  @override
  String get status;

  /// Create a copy of AttendeeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendeeModelImplCopyWith<_$AttendeeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReminderModel _$ReminderModelFromJson(Map<String, dynamic> json) {
  return _ReminderModel.fromJson(json);
}

/// @nodoc
mixin _$ReminderModel {
  int get minutes => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;

  /// Serializes this ReminderModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReminderModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReminderModelCopyWith<ReminderModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReminderModelCopyWith<$Res> {
  factory $ReminderModelCopyWith(
    ReminderModel value,
    $Res Function(ReminderModel) then,
  ) = _$ReminderModelCopyWithImpl<$Res, ReminderModel>;
  @useResult
  $Res call({int minutes, String type});
}

/// @nodoc
class _$ReminderModelCopyWithImpl<$Res, $Val extends ReminderModel>
    implements $ReminderModelCopyWith<$Res> {
  _$ReminderModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReminderModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? minutes = null, Object? type = null}) {
    return _then(
      _value.copyWith(
            minutes: null == minutes
                ? _value.minutes
                : minutes // ignore: cast_nullable_to_non_nullable
                      as int,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReminderModelImplCopyWith<$Res>
    implements $ReminderModelCopyWith<$Res> {
  factory _$$ReminderModelImplCopyWith(
    _$ReminderModelImpl value,
    $Res Function(_$ReminderModelImpl) then,
  ) = __$$ReminderModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int minutes, String type});
}

/// @nodoc
class __$$ReminderModelImplCopyWithImpl<$Res>
    extends _$ReminderModelCopyWithImpl<$Res, _$ReminderModelImpl>
    implements _$$ReminderModelImplCopyWith<$Res> {
  __$$ReminderModelImplCopyWithImpl(
    _$ReminderModelImpl _value,
    $Res Function(_$ReminderModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReminderModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? minutes = null, Object? type = null}) {
    return _then(
      _$ReminderModelImpl(
        minutes: null == minutes
            ? _value.minutes
            : minutes // ignore: cast_nullable_to_non_nullable
                  as int,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReminderModelImpl implements _ReminderModel {
  const _$ReminderModelImpl({required this.minutes, required this.type});

  factory _$ReminderModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReminderModelImplFromJson(json);

  @override
  final int minutes;
  @override
  final String type;

  @override
  String toString() {
    return 'ReminderModel(minutes: $minutes, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderModelImpl &&
            (identical(other.minutes, minutes) || other.minutes == minutes) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, minutes, type);

  /// Create a copy of ReminderModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReminderModelImplCopyWith<_$ReminderModelImpl> get copyWith =>
      __$$ReminderModelImplCopyWithImpl<_$ReminderModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReminderModelImplToJson(this);
  }
}

abstract class _ReminderModel implements ReminderModel {
  const factory _ReminderModel({
    required final int minutes,
    required final String type,
  }) = _$ReminderModelImpl;

  factory _ReminderModel.fromJson(Map<String, dynamic> json) =
      _$ReminderModelImpl.fromJson;

  @override
  int get minutes;
  @override
  String get type;

  /// Create a copy of ReminderModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReminderModelImplCopyWith<_$ReminderModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateEventDto _$CreateEventDtoFromJson(Map<String, dynamic> json) {
  return _CreateEventDto.fromJson(json);
}

/// @nodoc
mixin _$CreateEventDto {
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  DateTime get startTime => throw _privateConstructorUsedError;
  DateTime get endTime => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String get timezone => throw _privateConstructorUsedError;
  bool get isAllDay => throw _privateConstructorUsedError;
  String? get colorHex => throw _privateConstructorUsedError;
  List<AttendeeModel> get attendees => throw _privateConstructorUsedError;
  List<ReminderModel> get reminders => throw _privateConstructorUsedError;
  String? get eventType => throw _privateConstructorUsedError;

  /// Serializes this CreateEventDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateEventDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateEventDtoCopyWith<CreateEventDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateEventDtoCopyWith<$Res> {
  factory $CreateEventDtoCopyWith(
    CreateEventDto value,
    $Res Function(CreateEventDto) then,
  ) = _$CreateEventDtoCopyWithImpl<$Res, CreateEventDto>;
  @useResult
  $Res call({
    String title,
    String? description,
    DateTime startTime,
    DateTime endTime,
    String? location,
    String timezone,
    bool isAllDay,
    String? colorHex,
    List<AttendeeModel> attendees,
    List<ReminderModel> reminders,
    String? eventType,
  });
}

/// @nodoc
class _$CreateEventDtoCopyWithImpl<$Res, $Val extends CreateEventDto>
    implements $CreateEventDtoCopyWith<$Res> {
  _$CreateEventDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateEventDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = freezed,
    Object? startTime = null,
    Object? endTime = null,
    Object? location = freezed,
    Object? timezone = null,
    Object? isAllDay = null,
    Object? colorHex = freezed,
    Object? attendees = null,
    Object? reminders = null,
    Object? eventType = freezed,
  }) {
    return _then(
      _value.copyWith(
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            startTime: null == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            endTime: null == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            timezone: null == timezone
                ? _value.timezone
                : timezone // ignore: cast_nullable_to_non_nullable
                      as String,
            isAllDay: null == isAllDay
                ? _value.isAllDay
                : isAllDay // ignore: cast_nullable_to_non_nullable
                      as bool,
            colorHex: freezed == colorHex
                ? _value.colorHex
                : colorHex // ignore: cast_nullable_to_non_nullable
                      as String?,
            attendees: null == attendees
                ? _value.attendees
                : attendees // ignore: cast_nullable_to_non_nullable
                      as List<AttendeeModel>,
            reminders: null == reminders
                ? _value.reminders
                : reminders // ignore: cast_nullable_to_non_nullable
                      as List<ReminderModel>,
            eventType: freezed == eventType
                ? _value.eventType
                : eventType // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateEventDtoImplCopyWith<$Res>
    implements $CreateEventDtoCopyWith<$Res> {
  factory _$$CreateEventDtoImplCopyWith(
    _$CreateEventDtoImpl value,
    $Res Function(_$CreateEventDtoImpl) then,
  ) = __$$CreateEventDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String title,
    String? description,
    DateTime startTime,
    DateTime endTime,
    String? location,
    String timezone,
    bool isAllDay,
    String? colorHex,
    List<AttendeeModel> attendees,
    List<ReminderModel> reminders,
    String? eventType,
  });
}

/// @nodoc
class __$$CreateEventDtoImplCopyWithImpl<$Res>
    extends _$CreateEventDtoCopyWithImpl<$Res, _$CreateEventDtoImpl>
    implements _$$CreateEventDtoImplCopyWith<$Res> {
  __$$CreateEventDtoImplCopyWithImpl(
    _$CreateEventDtoImpl _value,
    $Res Function(_$CreateEventDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateEventDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = freezed,
    Object? startTime = null,
    Object? endTime = null,
    Object? location = freezed,
    Object? timezone = null,
    Object? isAllDay = null,
    Object? colorHex = freezed,
    Object? attendees = null,
    Object? reminders = null,
    Object? eventType = freezed,
  }) {
    return _then(
      _$CreateEventDtoImpl(
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        startTime: null == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endTime: null == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        timezone: null == timezone
            ? _value.timezone
            : timezone // ignore: cast_nullable_to_non_nullable
                  as String,
        isAllDay: null == isAllDay
            ? _value.isAllDay
            : isAllDay // ignore: cast_nullable_to_non_nullable
                  as bool,
        colorHex: freezed == colorHex
            ? _value.colorHex
            : colorHex // ignore: cast_nullable_to_non_nullable
                  as String?,
        attendees: null == attendees
            ? _value._attendees
            : attendees // ignore: cast_nullable_to_non_nullable
                  as List<AttendeeModel>,
        reminders: null == reminders
            ? _value._reminders
            : reminders // ignore: cast_nullable_to_non_nullable
                  as List<ReminderModel>,
        eventType: freezed == eventType
            ? _value.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateEventDtoImpl implements _CreateEventDto {
  const _$CreateEventDtoImpl({
    required this.title,
    this.description,
    required this.startTime,
    required this.endTime,
    this.location,
    this.timezone = 'UTC',
    this.isAllDay = false,
    this.colorHex,
    final List<AttendeeModel> attendees = const [],
    final List<ReminderModel> reminders = const [],
    this.eventType,
  }) : _attendees = attendees,
       _reminders = reminders;

  factory _$CreateEventDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateEventDtoImplFromJson(json);

  @override
  final String title;
  @override
  final String? description;
  @override
  final DateTime startTime;
  @override
  final DateTime endTime;
  @override
  final String? location;
  @override
  @JsonKey()
  final String timezone;
  @override
  @JsonKey()
  final bool isAllDay;
  @override
  final String? colorHex;
  final List<AttendeeModel> _attendees;
  @override
  @JsonKey()
  List<AttendeeModel> get attendees {
    if (_attendees is EqualUnmodifiableListView) return _attendees;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attendees);
  }

  final List<ReminderModel> _reminders;
  @override
  @JsonKey()
  List<ReminderModel> get reminders {
    if (_reminders is EqualUnmodifiableListView) return _reminders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reminders);
  }

  @override
  final String? eventType;

  @override
  String toString() {
    return 'CreateEventDto(title: $title, description: $description, startTime: $startTime, endTime: $endTime, location: $location, timezone: $timezone, isAllDay: $isAllDay, colorHex: $colorHex, attendees: $attendees, reminders: $reminders, eventType: $eventType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateEventDtoImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.isAllDay, isAllDay) ||
                other.isAllDay == isAllDay) &&
            (identical(other.colorHex, colorHex) ||
                other.colorHex == colorHex) &&
            const DeepCollectionEquality().equals(
              other._attendees,
              _attendees,
            ) &&
            const DeepCollectionEquality().equals(
              other._reminders,
              _reminders,
            ) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    title,
    description,
    startTime,
    endTime,
    location,
    timezone,
    isAllDay,
    colorHex,
    const DeepCollectionEquality().hash(_attendees),
    const DeepCollectionEquality().hash(_reminders),
    eventType,
  );

  /// Create a copy of CreateEventDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateEventDtoImplCopyWith<_$CreateEventDtoImpl> get copyWith =>
      __$$CreateEventDtoImplCopyWithImpl<_$CreateEventDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateEventDtoImplToJson(this);
  }
}

abstract class _CreateEventDto implements CreateEventDto {
  const factory _CreateEventDto({
    required final String title,
    final String? description,
    required final DateTime startTime,
    required final DateTime endTime,
    final String? location,
    final String timezone,
    final bool isAllDay,
    final String? colorHex,
    final List<AttendeeModel> attendees,
    final List<ReminderModel> reminders,
    final String? eventType,
  }) = _$CreateEventDtoImpl;

  factory _CreateEventDto.fromJson(Map<String, dynamic> json) =
      _$CreateEventDtoImpl.fromJson;

  @override
  String get title;
  @override
  String? get description;
  @override
  DateTime get startTime;
  @override
  DateTime get endTime;
  @override
  String? get location;
  @override
  String get timezone;
  @override
  bool get isAllDay;
  @override
  String? get colorHex;
  @override
  List<AttendeeModel> get attendees;
  @override
  List<ReminderModel> get reminders;
  @override
  String? get eventType;

  /// Create a copy of CreateEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateEventDtoImplCopyWith<_$CreateEventDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateEventDto _$UpdateEventDtoFromJson(Map<String, dynamic> json) {
  return _UpdateEventDto.fromJson(json);
}

/// @nodoc
mixin _$UpdateEventDto {
  String? get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  DateTime? get startTime => throw _privateConstructorUsedError;
  DateTime? get endTime => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get timezone => throw _privateConstructorUsedError;
  bool? get isAllDay => throw _privateConstructorUsedError;
  String? get colorHex => throw _privateConstructorUsedError;
  List<AttendeeModel>? get attendees => throw _privateConstructorUsedError;
  List<ReminderModel>? get reminders => throw _privateConstructorUsedError;
  String? get eventType => throw _privateConstructorUsedError;

  /// Serializes this UpdateEventDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateEventDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateEventDtoCopyWith<UpdateEventDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateEventDtoCopyWith<$Res> {
  factory $UpdateEventDtoCopyWith(
    UpdateEventDto value,
    $Res Function(UpdateEventDto) then,
  ) = _$UpdateEventDtoCopyWithImpl<$Res, UpdateEventDto>;
  @useResult
  $Res call({
    String? title,
    String? description,
    DateTime? startTime,
    DateTime? endTime,
    String? location,
    String? timezone,
    bool? isAllDay,
    String? colorHex,
    List<AttendeeModel>? attendees,
    List<ReminderModel>? reminders,
    String? eventType,
  });
}

/// @nodoc
class _$UpdateEventDtoCopyWithImpl<$Res, $Val extends UpdateEventDto>
    implements $UpdateEventDtoCopyWith<$Res> {
  _$UpdateEventDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateEventDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? description = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? location = freezed,
    Object? timezone = freezed,
    Object? isAllDay = freezed,
    Object? colorHex = freezed,
    Object? attendees = freezed,
    Object? reminders = freezed,
    Object? eventType = freezed,
  }) {
    return _then(
      _value.copyWith(
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            startTime: freezed == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endTime: freezed == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            timezone: freezed == timezone
                ? _value.timezone
                : timezone // ignore: cast_nullable_to_non_nullable
                      as String?,
            isAllDay: freezed == isAllDay
                ? _value.isAllDay
                : isAllDay // ignore: cast_nullable_to_non_nullable
                      as bool?,
            colorHex: freezed == colorHex
                ? _value.colorHex
                : colorHex // ignore: cast_nullable_to_non_nullable
                      as String?,
            attendees: freezed == attendees
                ? _value.attendees
                : attendees // ignore: cast_nullable_to_non_nullable
                      as List<AttendeeModel>?,
            reminders: freezed == reminders
                ? _value.reminders
                : reminders // ignore: cast_nullable_to_non_nullable
                      as List<ReminderModel>?,
            eventType: freezed == eventType
                ? _value.eventType
                : eventType // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UpdateEventDtoImplCopyWith<$Res>
    implements $UpdateEventDtoCopyWith<$Res> {
  factory _$$UpdateEventDtoImplCopyWith(
    _$UpdateEventDtoImpl value,
    $Res Function(_$UpdateEventDtoImpl) then,
  ) = __$$UpdateEventDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? title,
    String? description,
    DateTime? startTime,
    DateTime? endTime,
    String? location,
    String? timezone,
    bool? isAllDay,
    String? colorHex,
    List<AttendeeModel>? attendees,
    List<ReminderModel>? reminders,
    String? eventType,
  });
}

/// @nodoc
class __$$UpdateEventDtoImplCopyWithImpl<$Res>
    extends _$UpdateEventDtoCopyWithImpl<$Res, _$UpdateEventDtoImpl>
    implements _$$UpdateEventDtoImplCopyWith<$Res> {
  __$$UpdateEventDtoImplCopyWithImpl(
    _$UpdateEventDtoImpl _value,
    $Res Function(_$UpdateEventDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UpdateEventDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? description = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? location = freezed,
    Object? timezone = freezed,
    Object? isAllDay = freezed,
    Object? colorHex = freezed,
    Object? attendees = freezed,
    Object? reminders = freezed,
    Object? eventType = freezed,
  }) {
    return _then(
      _$UpdateEventDtoImpl(
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        startTime: freezed == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endTime: freezed == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        timezone: freezed == timezone
            ? _value.timezone
            : timezone // ignore: cast_nullable_to_non_nullable
                  as String?,
        isAllDay: freezed == isAllDay
            ? _value.isAllDay
            : isAllDay // ignore: cast_nullable_to_non_nullable
                  as bool?,
        colorHex: freezed == colorHex
            ? _value.colorHex
            : colorHex // ignore: cast_nullable_to_non_nullable
                  as String?,
        attendees: freezed == attendees
            ? _value._attendees
            : attendees // ignore: cast_nullable_to_non_nullable
                  as List<AttendeeModel>?,
        reminders: freezed == reminders
            ? _value._reminders
            : reminders // ignore: cast_nullable_to_non_nullable
                  as List<ReminderModel>?,
        eventType: freezed == eventType
            ? _value.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateEventDtoImpl implements _UpdateEventDto {
  const _$UpdateEventDtoImpl({
    this.title,
    this.description,
    this.startTime,
    this.endTime,
    this.location,
    this.timezone,
    this.isAllDay,
    this.colorHex,
    final List<AttendeeModel>? attendees,
    final List<ReminderModel>? reminders,
    this.eventType,
  }) : _attendees = attendees,
       _reminders = reminders;

  factory _$UpdateEventDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateEventDtoImplFromJson(json);

  @override
  final String? title;
  @override
  final String? description;
  @override
  final DateTime? startTime;
  @override
  final DateTime? endTime;
  @override
  final String? location;
  @override
  final String? timezone;
  @override
  final bool? isAllDay;
  @override
  final String? colorHex;
  final List<AttendeeModel>? _attendees;
  @override
  List<AttendeeModel>? get attendees {
    final value = _attendees;
    if (value == null) return null;
    if (_attendees is EqualUnmodifiableListView) return _attendees;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<ReminderModel>? _reminders;
  @override
  List<ReminderModel>? get reminders {
    final value = _reminders;
    if (value == null) return null;
    if (_reminders is EqualUnmodifiableListView) return _reminders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? eventType;

  @override
  String toString() {
    return 'UpdateEventDto(title: $title, description: $description, startTime: $startTime, endTime: $endTime, location: $location, timezone: $timezone, isAllDay: $isAllDay, colorHex: $colorHex, attendees: $attendees, reminders: $reminders, eventType: $eventType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateEventDtoImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.isAllDay, isAllDay) ||
                other.isAllDay == isAllDay) &&
            (identical(other.colorHex, colorHex) ||
                other.colorHex == colorHex) &&
            const DeepCollectionEquality().equals(
              other._attendees,
              _attendees,
            ) &&
            const DeepCollectionEquality().equals(
              other._reminders,
              _reminders,
            ) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    title,
    description,
    startTime,
    endTime,
    location,
    timezone,
    isAllDay,
    colorHex,
    const DeepCollectionEquality().hash(_attendees),
    const DeepCollectionEquality().hash(_reminders),
    eventType,
  );

  /// Create a copy of UpdateEventDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateEventDtoImplCopyWith<_$UpdateEventDtoImpl> get copyWith =>
      __$$UpdateEventDtoImplCopyWithImpl<_$UpdateEventDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateEventDtoImplToJson(this);
  }
}

abstract class _UpdateEventDto implements UpdateEventDto {
  const factory _UpdateEventDto({
    final String? title,
    final String? description,
    final DateTime? startTime,
    final DateTime? endTime,
    final String? location,
    final String? timezone,
    final bool? isAllDay,
    final String? colorHex,
    final List<AttendeeModel>? attendees,
    final List<ReminderModel>? reminders,
    final String? eventType,
  }) = _$UpdateEventDtoImpl;

  factory _UpdateEventDto.fromJson(Map<String, dynamic> json) =
      _$UpdateEventDtoImpl.fromJson;

  @override
  String? get title;
  @override
  String? get description;
  @override
  DateTime? get startTime;
  @override
  DateTime? get endTime;
  @override
  String? get location;
  @override
  String? get timezone;
  @override
  bool? get isAllDay;
  @override
  String? get colorHex;
  @override
  List<AttendeeModel>? get attendees;
  @override
  List<ReminderModel>? get reminders;
  @override
  String? get eventType;

  /// Create a copy of UpdateEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateEventDtoImplCopyWith<_$UpdateEventDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
