// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'db.dart';

// ignore_for_file: type=lint
class $TasksTable extends Tasks with TableInfo<$TasksTable, Task> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outcomeMeta = const VerificationMeta(
    'outcome',
  );
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
    'outcome',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('open'),
  );
  static const VerificationMeta _importantMeta = const VerificationMeta(
    'important',
  );
  @override
  late final GeneratedColumn<bool> important = GeneratedColumn<bool>(
    'important',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("important" IN (0, 1))',
    ),
  );
  static const VerificationMeta _urgentMeta = const VerificationMeta('urgent');
  @override
  late final GeneratedColumn<bool> urgent = GeneratedColumn<bool>(
    'urgent',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("urgent" IN (0, 1))',
    ),
  );
  static const VerificationMeta _topDateMeta = const VerificationMeta(
    'topDate',
  );
  @override
  late final GeneratedColumn<String> topDate = GeneratedColumn<String>(
    'top_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isFrogMeta = const VerificationMeta('isFrog');
  @override
  late final GeneratedColumn<bool> isFrog = GeneratedColumn<bool>(
    'is_frog',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_frog" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _ifWhenMeta = const VerificationMeta('ifWhen');
  @override
  late final GeneratedColumn<String> ifWhen = GeneratedColumn<String>(
    'if_when',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _thenActionMeta = const VerificationMeta(
    'thenAction',
  );
  @override
  late final GeneratedColumn<String> thenAction = GeneratedColumn<String>(
    'then_action',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remindAtMeta = const VerificationMeta(
    'remindAt',
  );
  @override
  late final GeneratedColumn<DateTime> remindAt = GeneratedColumn<DateTime>(
    'remind_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doneAtMeta = const VerificationMeta('doneAt');
  @override
  late final GeneratedColumn<DateTime> doneAt = GeneratedColumn<DateTime>(
    'done_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _detailMeta = const VerificationMeta('detail');
  @override
  late final GeneratedColumn<String> detail = GeneratedColumn<String>(
    'detail',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduledAtMeta = const VerificationMeta(
    'scheduledAt',
  );
  @override
  late final GeneratedColumn<DateTime> scheduledAt = GeneratedColumn<DateTime>(
    'scheduled_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduleHasTimeMeta = const VerificationMeta(
    'scheduleHasTime',
  );
  @override
  late final GeneratedColumn<bool> scheduleHasTime = GeneratedColumn<bool>(
    'schedule_has_time',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("schedule_has_time" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    outcome,
    status,
    important,
    urgent,
    topDate,
    isFrog,
    ifWhen,
    thenAction,
    remindAt,
    createdAt,
    doneAt,
    detail,
    scheduledAt,
    scheduleHasTime,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Task> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('outcome')) {
      context.handle(
        _outcomeMeta,
        outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('important')) {
      context.handle(
        _importantMeta,
        important.isAcceptableOrUnknown(data['important']!, _importantMeta),
      );
    }
    if (data.containsKey('urgent')) {
      context.handle(
        _urgentMeta,
        urgent.isAcceptableOrUnknown(data['urgent']!, _urgentMeta),
      );
    }
    if (data.containsKey('top_date')) {
      context.handle(
        _topDateMeta,
        topDate.isAcceptableOrUnknown(data['top_date']!, _topDateMeta),
      );
    }
    if (data.containsKey('is_frog')) {
      context.handle(
        _isFrogMeta,
        isFrog.isAcceptableOrUnknown(data['is_frog']!, _isFrogMeta),
      );
    }
    if (data.containsKey('if_when')) {
      context.handle(
        _ifWhenMeta,
        ifWhen.isAcceptableOrUnknown(data['if_when']!, _ifWhenMeta),
      );
    }
    if (data.containsKey('then_action')) {
      context.handle(
        _thenActionMeta,
        thenAction.isAcceptableOrUnknown(data['then_action']!, _thenActionMeta),
      );
    }
    if (data.containsKey('remind_at')) {
      context.handle(
        _remindAtMeta,
        remindAt.isAcceptableOrUnknown(data['remind_at']!, _remindAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('done_at')) {
      context.handle(
        _doneAtMeta,
        doneAt.isAcceptableOrUnknown(data['done_at']!, _doneAtMeta),
      );
    }
    if (data.containsKey('detail')) {
      context.handle(
        _detailMeta,
        detail.isAcceptableOrUnknown(data['detail']!, _detailMeta),
      );
    }
    if (data.containsKey('scheduled_at')) {
      context.handle(
        _scheduledAtMeta,
        scheduledAt.isAcceptableOrUnknown(
          data['scheduled_at']!,
          _scheduledAtMeta,
        ),
      );
    }
    if (data.containsKey('schedule_has_time')) {
      context.handle(
        _scheduleHasTimeMeta,
        scheduleHasTime.isAcceptableOrUnknown(
          data['schedule_has_time']!,
          _scheduleHasTimeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Task map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Task(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      outcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outcome'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      important: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}important'],
      ),
      urgent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}urgent'],
      ),
      topDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}top_date'],
      ),
      isFrog: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_frog'],
      )!,
      ifWhen: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}if_when'],
      ),
      thenAction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}then_action'],
      ),
      remindAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}remind_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      doneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}done_at'],
      ),
      detail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detail'],
      ),
      scheduledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_at'],
      ),
      scheduleHasTime: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}schedule_has_time'],
      )!,
    );
  }

  @override
  $TasksTable createAlias(String alias) {
    return $TasksTable(attachedDatabase, alias);
  }
}

class Task extends DataClass implements Insertable<Task> {
  final int id;
  final String title;
  final String? outcome;
  final String status;
  final bool? important;
  final bool? urgent;
  final String? topDate;
  final bool isFrog;
  final String? ifWhen;
  final String? thenAction;
  final DateTime? remindAt;
  final DateTime createdAt;
  final DateTime? doneAt;

  /// Sub title shown when the note is opened (schema v2).
  final String? detail;

  /// Date for a scheduled note (Eisenhower "schedule"). When
  /// [scheduleHasTime] is false only the date part matters (schema v2).
  final DateTime? scheduledAt;
  final bool scheduleHasTime;
  const Task({
    required this.id,
    required this.title,
    this.outcome,
    required this.status,
    this.important,
    this.urgent,
    this.topDate,
    required this.isFrog,
    this.ifWhen,
    this.thenAction,
    this.remindAt,
    required this.createdAt,
    this.doneAt,
    this.detail,
    this.scheduledAt,
    required this.scheduleHasTime,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || outcome != null) {
      map['outcome'] = Variable<String>(outcome);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || important != null) {
      map['important'] = Variable<bool>(important);
    }
    if (!nullToAbsent || urgent != null) {
      map['urgent'] = Variable<bool>(urgent);
    }
    if (!nullToAbsent || topDate != null) {
      map['top_date'] = Variable<String>(topDate);
    }
    map['is_frog'] = Variable<bool>(isFrog);
    if (!nullToAbsent || ifWhen != null) {
      map['if_when'] = Variable<String>(ifWhen);
    }
    if (!nullToAbsent || thenAction != null) {
      map['then_action'] = Variable<String>(thenAction);
    }
    if (!nullToAbsent || remindAt != null) {
      map['remind_at'] = Variable<DateTime>(remindAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || doneAt != null) {
      map['done_at'] = Variable<DateTime>(doneAt);
    }
    if (!nullToAbsent || detail != null) {
      map['detail'] = Variable<String>(detail);
    }
    if (!nullToAbsent || scheduledAt != null) {
      map['scheduled_at'] = Variable<DateTime>(scheduledAt);
    }
    map['schedule_has_time'] = Variable<bool>(scheduleHasTime);
    return map;
  }

  TasksCompanion toCompanion(bool nullToAbsent) {
    return TasksCompanion(
      id: Value(id),
      title: Value(title),
      outcome: outcome == null && nullToAbsent
          ? const Value.absent()
          : Value(outcome),
      status: Value(status),
      important: important == null && nullToAbsent
          ? const Value.absent()
          : Value(important),
      urgent: urgent == null && nullToAbsent
          ? const Value.absent()
          : Value(urgent),
      topDate: topDate == null && nullToAbsent
          ? const Value.absent()
          : Value(topDate),
      isFrog: Value(isFrog),
      ifWhen: ifWhen == null && nullToAbsent
          ? const Value.absent()
          : Value(ifWhen),
      thenAction: thenAction == null && nullToAbsent
          ? const Value.absent()
          : Value(thenAction),
      remindAt: remindAt == null && nullToAbsent
          ? const Value.absent()
          : Value(remindAt),
      createdAt: Value(createdAt),
      doneAt: doneAt == null && nullToAbsent
          ? const Value.absent()
          : Value(doneAt),
      detail: detail == null && nullToAbsent
          ? const Value.absent()
          : Value(detail),
      scheduledAt: scheduledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduledAt),
      scheduleHasTime: Value(scheduleHasTime),
    );
  }

  factory Task.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Task(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      outcome: serializer.fromJson<String?>(json['outcome']),
      status: serializer.fromJson<String>(json['status']),
      important: serializer.fromJson<bool?>(json['important']),
      urgent: serializer.fromJson<bool?>(json['urgent']),
      topDate: serializer.fromJson<String?>(json['topDate']),
      isFrog: serializer.fromJson<bool>(json['isFrog']),
      ifWhen: serializer.fromJson<String?>(json['ifWhen']),
      thenAction: serializer.fromJson<String?>(json['thenAction']),
      remindAt: serializer.fromJson<DateTime?>(json['remindAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      doneAt: serializer.fromJson<DateTime?>(json['doneAt']),
      detail: serializer.fromJson<String?>(json['detail']),
      scheduledAt: serializer.fromJson<DateTime?>(json['scheduledAt']),
      scheduleHasTime: serializer.fromJson<bool>(json['scheduleHasTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'outcome': serializer.toJson<String?>(outcome),
      'status': serializer.toJson<String>(status),
      'important': serializer.toJson<bool?>(important),
      'urgent': serializer.toJson<bool?>(urgent),
      'topDate': serializer.toJson<String?>(topDate),
      'isFrog': serializer.toJson<bool>(isFrog),
      'ifWhen': serializer.toJson<String?>(ifWhen),
      'thenAction': serializer.toJson<String?>(thenAction),
      'remindAt': serializer.toJson<DateTime?>(remindAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'doneAt': serializer.toJson<DateTime?>(doneAt),
      'detail': serializer.toJson<String?>(detail),
      'scheduledAt': serializer.toJson<DateTime?>(scheduledAt),
      'scheduleHasTime': serializer.toJson<bool>(scheduleHasTime),
    };
  }

  Task copyWith({
    int? id,
    String? title,
    Value<String?> outcome = const Value.absent(),
    String? status,
    Value<bool?> important = const Value.absent(),
    Value<bool?> urgent = const Value.absent(),
    Value<String?> topDate = const Value.absent(),
    bool? isFrog,
    Value<String?> ifWhen = const Value.absent(),
    Value<String?> thenAction = const Value.absent(),
    Value<DateTime?> remindAt = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> doneAt = const Value.absent(),
    Value<String?> detail = const Value.absent(),
    Value<DateTime?> scheduledAt = const Value.absent(),
    bool? scheduleHasTime,
  }) => Task(
    id: id ?? this.id,
    title: title ?? this.title,
    outcome: outcome.present ? outcome.value : this.outcome,
    status: status ?? this.status,
    important: important.present ? important.value : this.important,
    urgent: urgent.present ? urgent.value : this.urgent,
    topDate: topDate.present ? topDate.value : this.topDate,
    isFrog: isFrog ?? this.isFrog,
    ifWhen: ifWhen.present ? ifWhen.value : this.ifWhen,
    thenAction: thenAction.present ? thenAction.value : this.thenAction,
    remindAt: remindAt.present ? remindAt.value : this.remindAt,
    createdAt: createdAt ?? this.createdAt,
    doneAt: doneAt.present ? doneAt.value : this.doneAt,
    detail: detail.present ? detail.value : this.detail,
    scheduledAt: scheduledAt.present ? scheduledAt.value : this.scheduledAt,
    scheduleHasTime: scheduleHasTime ?? this.scheduleHasTime,
  );
  Task copyWithCompanion(TasksCompanion data) {
    return Task(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      status: data.status.present ? data.status.value : this.status,
      important: data.important.present ? data.important.value : this.important,
      urgent: data.urgent.present ? data.urgent.value : this.urgent,
      topDate: data.topDate.present ? data.topDate.value : this.topDate,
      isFrog: data.isFrog.present ? data.isFrog.value : this.isFrog,
      ifWhen: data.ifWhen.present ? data.ifWhen.value : this.ifWhen,
      thenAction: data.thenAction.present
          ? data.thenAction.value
          : this.thenAction,
      remindAt: data.remindAt.present ? data.remindAt.value : this.remindAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      doneAt: data.doneAt.present ? data.doneAt.value : this.doneAt,
      detail: data.detail.present ? data.detail.value : this.detail,
      scheduledAt: data.scheduledAt.present
          ? data.scheduledAt.value
          : this.scheduledAt,
      scheduleHasTime: data.scheduleHasTime.present
          ? data.scheduleHasTime.value
          : this.scheduleHasTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Task(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('outcome: $outcome, ')
          ..write('status: $status, ')
          ..write('important: $important, ')
          ..write('urgent: $urgent, ')
          ..write('topDate: $topDate, ')
          ..write('isFrog: $isFrog, ')
          ..write('ifWhen: $ifWhen, ')
          ..write('thenAction: $thenAction, ')
          ..write('remindAt: $remindAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('doneAt: $doneAt, ')
          ..write('detail: $detail, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('scheduleHasTime: $scheduleHasTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    outcome,
    status,
    important,
    urgent,
    topDate,
    isFrog,
    ifWhen,
    thenAction,
    remindAt,
    createdAt,
    doneAt,
    detail,
    scheduledAt,
    scheduleHasTime,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Task &&
          other.id == this.id &&
          other.title == this.title &&
          other.outcome == this.outcome &&
          other.status == this.status &&
          other.important == this.important &&
          other.urgent == this.urgent &&
          other.topDate == this.topDate &&
          other.isFrog == this.isFrog &&
          other.ifWhen == this.ifWhen &&
          other.thenAction == this.thenAction &&
          other.remindAt == this.remindAt &&
          other.createdAt == this.createdAt &&
          other.doneAt == this.doneAt &&
          other.detail == this.detail &&
          other.scheduledAt == this.scheduledAt &&
          other.scheduleHasTime == this.scheduleHasTime);
}

class TasksCompanion extends UpdateCompanion<Task> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> outcome;
  final Value<String> status;
  final Value<bool?> important;
  final Value<bool?> urgent;
  final Value<String?> topDate;
  final Value<bool> isFrog;
  final Value<String?> ifWhen;
  final Value<String?> thenAction;
  final Value<DateTime?> remindAt;
  final Value<DateTime> createdAt;
  final Value<DateTime?> doneAt;
  final Value<String?> detail;
  final Value<DateTime?> scheduledAt;
  final Value<bool> scheduleHasTime;
  const TasksCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.outcome = const Value.absent(),
    this.status = const Value.absent(),
    this.important = const Value.absent(),
    this.urgent = const Value.absent(),
    this.topDate = const Value.absent(),
    this.isFrog = const Value.absent(),
    this.ifWhen = const Value.absent(),
    this.thenAction = const Value.absent(),
    this.remindAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.detail = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.scheduleHasTime = const Value.absent(),
  });
  TasksCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.outcome = const Value.absent(),
    this.status = const Value.absent(),
    this.important = const Value.absent(),
    this.urgent = const Value.absent(),
    this.topDate = const Value.absent(),
    this.isFrog = const Value.absent(),
    this.ifWhen = const Value.absent(),
    this.thenAction = const Value.absent(),
    this.remindAt = const Value.absent(),
    required DateTime createdAt,
    this.doneAt = const Value.absent(),
    this.detail = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.scheduleHasTime = const Value.absent(),
  }) : title = Value(title),
       createdAt = Value(createdAt);
  static Insertable<Task> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? outcome,
    Expression<String>? status,
    Expression<bool>? important,
    Expression<bool>? urgent,
    Expression<String>? topDate,
    Expression<bool>? isFrog,
    Expression<String>? ifWhen,
    Expression<String>? thenAction,
    Expression<DateTime>? remindAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? doneAt,
    Expression<String>? detail,
    Expression<DateTime>? scheduledAt,
    Expression<bool>? scheduleHasTime,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (outcome != null) 'outcome': outcome,
      if (status != null) 'status': status,
      if (important != null) 'important': important,
      if (urgent != null) 'urgent': urgent,
      if (topDate != null) 'top_date': topDate,
      if (isFrog != null) 'is_frog': isFrog,
      if (ifWhen != null) 'if_when': ifWhen,
      if (thenAction != null) 'then_action': thenAction,
      if (remindAt != null) 'remind_at': remindAt,
      if (createdAt != null) 'created_at': createdAt,
      if (doneAt != null) 'done_at': doneAt,
      if (detail != null) 'detail': detail,
      if (scheduledAt != null) 'scheduled_at': scheduledAt,
      if (scheduleHasTime != null) 'schedule_has_time': scheduleHasTime,
    });
  }

  TasksCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String?>? outcome,
    Value<String>? status,
    Value<bool?>? important,
    Value<bool?>? urgent,
    Value<String?>? topDate,
    Value<bool>? isFrog,
    Value<String?>? ifWhen,
    Value<String?>? thenAction,
    Value<DateTime?>? remindAt,
    Value<DateTime>? createdAt,
    Value<DateTime?>? doneAt,
    Value<String?>? detail,
    Value<DateTime?>? scheduledAt,
    Value<bool>? scheduleHasTime,
  }) {
    return TasksCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      outcome: outcome ?? this.outcome,
      status: status ?? this.status,
      important: important ?? this.important,
      urgent: urgent ?? this.urgent,
      topDate: topDate ?? this.topDate,
      isFrog: isFrog ?? this.isFrog,
      ifWhen: ifWhen ?? this.ifWhen,
      thenAction: thenAction ?? this.thenAction,
      remindAt: remindAt ?? this.remindAt,
      createdAt: createdAt ?? this.createdAt,
      doneAt: doneAt ?? this.doneAt,
      detail: detail ?? this.detail,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      scheduleHasTime: scheduleHasTime ?? this.scheduleHasTime,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (important.present) {
      map['important'] = Variable<bool>(important.value);
    }
    if (urgent.present) {
      map['urgent'] = Variable<bool>(urgent.value);
    }
    if (topDate.present) {
      map['top_date'] = Variable<String>(topDate.value);
    }
    if (isFrog.present) {
      map['is_frog'] = Variable<bool>(isFrog.value);
    }
    if (ifWhen.present) {
      map['if_when'] = Variable<String>(ifWhen.value);
    }
    if (thenAction.present) {
      map['then_action'] = Variable<String>(thenAction.value);
    }
    if (remindAt.present) {
      map['remind_at'] = Variable<DateTime>(remindAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (doneAt.present) {
      map['done_at'] = Variable<DateTime>(doneAt.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    if (scheduledAt.present) {
      map['scheduled_at'] = Variable<DateTime>(scheduledAt.value);
    }
    if (scheduleHasTime.present) {
      map['schedule_has_time'] = Variable<bool>(scheduleHasTime.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TasksCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('outcome: $outcome, ')
          ..write('status: $status, ')
          ..write('important: $important, ')
          ..write('urgent: $urgent, ')
          ..write('topDate: $topDate, ')
          ..write('isFrog: $isFrog, ')
          ..write('ifWhen: $ifWhen, ')
          ..write('thenAction: $thenAction, ')
          ..write('remindAt: $remindAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('doneAt: $doneAt, ')
          ..write('detail: $detail, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('scheduleHasTime: $scheduleHasTime')
          ..write(')'))
        .toString();
  }
}

class $FocusSessionsTable extends FocusSessions
    with TableInfo<$FocusSessionsTable, FocusSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FocusSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<int> taskId = GeneratedColumn<int>(
    'task_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _plannedMinMeta = const VerificationMeta(
    'plannedMin',
  );
  @override
  late final GeneratedColumn<int> plannedMin = GeneratedColumn<int>(
    'planned_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _breakMinMeta = const VerificationMeta(
    'breakMin',
  );
  @override
  late final GeneratedColumn<int> breakMin = GeneratedColumn<int>(
    'break_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _emergencyUnlockMeta = const VerificationMeta(
    'emergencyUnlock',
  );
  @override
  late final GeneratedColumn<bool> emergencyUnlock = GeneratedColumn<bool>(
    'emergency_unlock',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("emergency_unlock" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    taskId,
    plannedMin,
    breakMin,
    startedAt,
    endedAt,
    completed,
    emergencyUnlock,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FocusSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    }
    if (data.containsKey('planned_min')) {
      context.handle(
        _plannedMinMeta,
        plannedMin.isAcceptableOrUnknown(data['planned_min']!, _plannedMinMeta),
      );
    } else if (isInserting) {
      context.missing(_plannedMinMeta);
    }
    if (data.containsKey('break_min')) {
      context.handle(
        _breakMinMeta,
        breakMin.isAcceptableOrUnknown(data['break_min']!, _breakMinMeta),
      );
    } else if (isInserting) {
      context.missing(_breakMinMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    }
    if (data.containsKey('emergency_unlock')) {
      context.handle(
        _emergencyUnlockMeta,
        emergencyUnlock.isAcceptableOrUnknown(
          data['emergency_unlock']!,
          _emergencyUnlockMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FocusSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}task_id'],
      ),
      plannedMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}planned_min'],
      )!,
      breakMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}break_min'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
      emergencyUnlock: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}emergency_unlock'],
      )!,
    );
  }

  @override
  $FocusSessionsTable createAlias(String alias) {
    return $FocusSessionsTable(attachedDatabase, alias);
  }
}

class FocusSession extends DataClass implements Insertable<FocusSession> {
  final int id;
  final int? taskId;
  final int plannedMin;
  final int breakMin;
  final DateTime startedAt;
  final DateTime? endedAt;
  final bool completed;
  final bool emergencyUnlock;
  const FocusSession({
    required this.id,
    this.taskId,
    required this.plannedMin,
    required this.breakMin,
    required this.startedAt,
    this.endedAt,
    required this.completed,
    required this.emergencyUnlock,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || taskId != null) {
      map['task_id'] = Variable<int>(taskId);
    }
    map['planned_min'] = Variable<int>(plannedMin);
    map['break_min'] = Variable<int>(breakMin);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['completed'] = Variable<bool>(completed);
    map['emergency_unlock'] = Variable<bool>(emergencyUnlock);
    return map;
  }

  FocusSessionsCompanion toCompanion(bool nullToAbsent) {
    return FocusSessionsCompanion(
      id: Value(id),
      taskId: taskId == null && nullToAbsent
          ? const Value.absent()
          : Value(taskId),
      plannedMin: Value(plannedMin),
      breakMin: Value(breakMin),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      completed: Value(completed),
      emergencyUnlock: Value(emergencyUnlock),
    );
  }

  factory FocusSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusSession(
      id: serializer.fromJson<int>(json['id']),
      taskId: serializer.fromJson<int?>(json['taskId']),
      plannedMin: serializer.fromJson<int>(json['plannedMin']),
      breakMin: serializer.fromJson<int>(json['breakMin']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      completed: serializer.fromJson<bool>(json['completed']),
      emergencyUnlock: serializer.fromJson<bool>(json['emergencyUnlock']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'taskId': serializer.toJson<int?>(taskId),
      'plannedMin': serializer.toJson<int>(plannedMin),
      'breakMin': serializer.toJson<int>(breakMin),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'completed': serializer.toJson<bool>(completed),
      'emergencyUnlock': serializer.toJson<bool>(emergencyUnlock),
    };
  }

  FocusSession copyWith({
    int? id,
    Value<int?> taskId = const Value.absent(),
    int? plannedMin,
    int? breakMin,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    bool? completed,
    bool? emergencyUnlock,
  }) => FocusSession(
    id: id ?? this.id,
    taskId: taskId.present ? taskId.value : this.taskId,
    plannedMin: plannedMin ?? this.plannedMin,
    breakMin: breakMin ?? this.breakMin,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    completed: completed ?? this.completed,
    emergencyUnlock: emergencyUnlock ?? this.emergencyUnlock,
  );
  FocusSession copyWithCompanion(FocusSessionsCompanion data) {
    return FocusSession(
      id: data.id.present ? data.id.value : this.id,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      plannedMin: data.plannedMin.present
          ? data.plannedMin.value
          : this.plannedMin,
      breakMin: data.breakMin.present ? data.breakMin.value : this.breakMin,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      completed: data.completed.present ? data.completed.value : this.completed,
      emergencyUnlock: data.emergencyUnlock.present
          ? data.emergencyUnlock.value
          : this.emergencyUnlock,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusSession(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('plannedMin: $plannedMin, ')
          ..write('breakMin: $breakMin, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('completed: $completed, ')
          ..write('emergencyUnlock: $emergencyUnlock')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    taskId,
    plannedMin,
    breakMin,
    startedAt,
    endedAt,
    completed,
    emergencyUnlock,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusSession &&
          other.id == this.id &&
          other.taskId == this.taskId &&
          other.plannedMin == this.plannedMin &&
          other.breakMin == this.breakMin &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.completed == this.completed &&
          other.emergencyUnlock == this.emergencyUnlock);
}

class FocusSessionsCompanion extends UpdateCompanion<FocusSession> {
  final Value<int> id;
  final Value<int?> taskId;
  final Value<int> plannedMin;
  final Value<int> breakMin;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<bool> completed;
  final Value<bool> emergencyUnlock;
  const FocusSessionsCompanion({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    this.plannedMin = const Value.absent(),
    this.breakMin = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.completed = const Value.absent(),
    this.emergencyUnlock = const Value.absent(),
  });
  FocusSessionsCompanion.insert({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    required int plannedMin,
    required int breakMin,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.completed = const Value.absent(),
    this.emergencyUnlock = const Value.absent(),
  }) : plannedMin = Value(plannedMin),
       breakMin = Value(breakMin),
       startedAt = Value(startedAt);
  static Insertable<FocusSession> custom({
    Expression<int>? id,
    Expression<int>? taskId,
    Expression<int>? plannedMin,
    Expression<int>? breakMin,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<bool>? completed,
    Expression<bool>? emergencyUnlock,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskId != null) 'task_id': taskId,
      if (plannedMin != null) 'planned_min': plannedMin,
      if (breakMin != null) 'break_min': breakMin,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (completed != null) 'completed': completed,
      if (emergencyUnlock != null) 'emergency_unlock': emergencyUnlock,
    });
  }

  FocusSessionsCompanion copyWith({
    Value<int>? id,
    Value<int?>? taskId,
    Value<int>? plannedMin,
    Value<int>? breakMin,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<bool>? completed,
    Value<bool>? emergencyUnlock,
  }) {
    return FocusSessionsCompanion(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      plannedMin: plannedMin ?? this.plannedMin,
      breakMin: breakMin ?? this.breakMin,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      completed: completed ?? this.completed,
      emergencyUnlock: emergencyUnlock ?? this.emergencyUnlock,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<int>(taskId.value);
    }
    if (plannedMin.present) {
      map['planned_min'] = Variable<int>(plannedMin.value);
    }
    if (breakMin.present) {
      map['break_min'] = Variable<int>(breakMin.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (emergencyUnlock.present) {
      map['emergency_unlock'] = Variable<bool>(emergencyUnlock.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionsCompanion(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('plannedMin: $plannedMin, ')
          ..write('breakMin: $breakMin, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('completed: $completed, ')
          ..write('emergencyUnlock: $emergencyUnlock')
          ..write(')'))
        .toString();
  }
}

class $ReflectionsTable extends Reflections
    with TableInfo<$ReflectionsTable, Reflection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReflectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _topDoneMeta = const VerificationMeta(
    'topDone',
  );
  @override
  late final GeneratedColumn<int> topDone = GeneratedColumn<int>(
    'top_done',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _topChosenMeta = const VerificationMeta(
    'topChosen',
  );
  @override
  late final GeneratedColumn<int> topChosen = GeneratedColumn<int>(
    'top_chosen',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _focusMinMeta = const VerificationMeta(
    'focusMin',
  );
  @override
  late final GeneratedColumn<int> focusMin = GeneratedColumn<int>(
    'focus_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionsDoneMeta = const VerificationMeta(
    'sessionsDone',
  );
  @override
  late final GeneratedColumn<int> sessionsDone = GeneratedColumn<int>(
    'sessions_done',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionsStartedMeta = const VerificationMeta(
    'sessionsStarted',
  );
  @override
  late final GeneratedColumn<int> sessionsStarted = GeneratedColumn<int>(
    'sessions_started',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _improveNoteMeta = const VerificationMeta(
    'improveNote',
  );
  @override
  late final GeneratedColumn<String> improveNote = GeneratedColumn<String>(
    'improve_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    date,
    topDone,
    topChosen,
    focusMin,
    sessionsDone,
    sessionsStarted,
    improveNote,
    savedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reflections';
  @override
  VerificationContext validateIntegrity(
    Insertable<Reflection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('top_done')) {
      context.handle(
        _topDoneMeta,
        topDone.isAcceptableOrUnknown(data['top_done']!, _topDoneMeta),
      );
    } else if (isInserting) {
      context.missing(_topDoneMeta);
    }
    if (data.containsKey('top_chosen')) {
      context.handle(
        _topChosenMeta,
        topChosen.isAcceptableOrUnknown(data['top_chosen']!, _topChosenMeta),
      );
    } else if (isInserting) {
      context.missing(_topChosenMeta);
    }
    if (data.containsKey('focus_min')) {
      context.handle(
        _focusMinMeta,
        focusMin.isAcceptableOrUnknown(data['focus_min']!, _focusMinMeta),
      );
    } else if (isInserting) {
      context.missing(_focusMinMeta);
    }
    if (data.containsKey('sessions_done')) {
      context.handle(
        _sessionsDoneMeta,
        sessionsDone.isAcceptableOrUnknown(
          data['sessions_done']!,
          _sessionsDoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionsDoneMeta);
    }
    if (data.containsKey('sessions_started')) {
      context.handle(
        _sessionsStartedMeta,
        sessionsStarted.isAcceptableOrUnknown(
          data['sessions_started']!,
          _sessionsStartedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionsStartedMeta);
    }
    if (data.containsKey('improve_note')) {
      context.handle(
        _improveNoteMeta,
        improveNote.isAcceptableOrUnknown(
          data['improve_note']!,
          _improveNoteMeta,
        ),
      );
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {date};
  @override
  Reflection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reflection(
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      topDone: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}top_done'],
      )!,
      topChosen: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}top_chosen'],
      )!,
      focusMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}focus_min'],
      )!,
      sessionsDone: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sessions_done'],
      )!,
      sessionsStarted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sessions_started'],
      )!,
      improveNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}improve_note'],
      )!,
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
    );
  }

  @override
  $ReflectionsTable createAlias(String alias) {
    return $ReflectionsTable(attachedDatabase, alias);
  }
}

class Reflection extends DataClass implements Insertable<Reflection> {
  final String date;
  final int topDone;
  final int topChosen;
  final int focusMin;
  final int sessionsDone;
  final int sessionsStarted;
  final String improveNote;
  final DateTime savedAt;
  const Reflection({
    required this.date,
    required this.topDone,
    required this.topChosen,
    required this.focusMin,
    required this.sessionsDone,
    required this.sessionsStarted,
    required this.improveNote,
    required this.savedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date'] = Variable<String>(date);
    map['top_done'] = Variable<int>(topDone);
    map['top_chosen'] = Variable<int>(topChosen);
    map['focus_min'] = Variable<int>(focusMin);
    map['sessions_done'] = Variable<int>(sessionsDone);
    map['sessions_started'] = Variable<int>(sessionsStarted);
    map['improve_note'] = Variable<String>(improveNote);
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  ReflectionsCompanion toCompanion(bool nullToAbsent) {
    return ReflectionsCompanion(
      date: Value(date),
      topDone: Value(topDone),
      topChosen: Value(topChosen),
      focusMin: Value(focusMin),
      sessionsDone: Value(sessionsDone),
      sessionsStarted: Value(sessionsStarted),
      improveNote: Value(improveNote),
      savedAt: Value(savedAt),
    );
  }

  factory Reflection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Reflection(
      date: serializer.fromJson<String>(json['date']),
      topDone: serializer.fromJson<int>(json['topDone']),
      topChosen: serializer.fromJson<int>(json['topChosen']),
      focusMin: serializer.fromJson<int>(json['focusMin']),
      sessionsDone: serializer.fromJson<int>(json['sessionsDone']),
      sessionsStarted: serializer.fromJson<int>(json['sessionsStarted']),
      improveNote: serializer.fromJson<String>(json['improveNote']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'date': serializer.toJson<String>(date),
      'topDone': serializer.toJson<int>(topDone),
      'topChosen': serializer.toJson<int>(topChosen),
      'focusMin': serializer.toJson<int>(focusMin),
      'sessionsDone': serializer.toJson<int>(sessionsDone),
      'sessionsStarted': serializer.toJson<int>(sessionsStarted),
      'improveNote': serializer.toJson<String>(improveNote),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  Reflection copyWith({
    String? date,
    int? topDone,
    int? topChosen,
    int? focusMin,
    int? sessionsDone,
    int? sessionsStarted,
    String? improveNote,
    DateTime? savedAt,
  }) => Reflection(
    date: date ?? this.date,
    topDone: topDone ?? this.topDone,
    topChosen: topChosen ?? this.topChosen,
    focusMin: focusMin ?? this.focusMin,
    sessionsDone: sessionsDone ?? this.sessionsDone,
    sessionsStarted: sessionsStarted ?? this.sessionsStarted,
    improveNote: improveNote ?? this.improveNote,
    savedAt: savedAt ?? this.savedAt,
  );
  Reflection copyWithCompanion(ReflectionsCompanion data) {
    return Reflection(
      date: data.date.present ? data.date.value : this.date,
      topDone: data.topDone.present ? data.topDone.value : this.topDone,
      topChosen: data.topChosen.present ? data.topChosen.value : this.topChosen,
      focusMin: data.focusMin.present ? data.focusMin.value : this.focusMin,
      sessionsDone: data.sessionsDone.present
          ? data.sessionsDone.value
          : this.sessionsDone,
      sessionsStarted: data.sessionsStarted.present
          ? data.sessionsStarted.value
          : this.sessionsStarted,
      improveNote: data.improveNote.present
          ? data.improveNote.value
          : this.improveNote,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Reflection(')
          ..write('date: $date, ')
          ..write('topDone: $topDone, ')
          ..write('topChosen: $topChosen, ')
          ..write('focusMin: $focusMin, ')
          ..write('sessionsDone: $sessionsDone, ')
          ..write('sessionsStarted: $sessionsStarted, ')
          ..write('improveNote: $improveNote, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    date,
    topDone,
    topChosen,
    focusMin,
    sessionsDone,
    sessionsStarted,
    improveNote,
    savedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Reflection &&
          other.date == this.date &&
          other.topDone == this.topDone &&
          other.topChosen == this.topChosen &&
          other.focusMin == this.focusMin &&
          other.sessionsDone == this.sessionsDone &&
          other.sessionsStarted == this.sessionsStarted &&
          other.improveNote == this.improveNote &&
          other.savedAt == this.savedAt);
}

class ReflectionsCompanion extends UpdateCompanion<Reflection> {
  final Value<String> date;
  final Value<int> topDone;
  final Value<int> topChosen;
  final Value<int> focusMin;
  final Value<int> sessionsDone;
  final Value<int> sessionsStarted;
  final Value<String> improveNote;
  final Value<DateTime> savedAt;
  final Value<int> rowid;
  const ReflectionsCompanion({
    this.date = const Value.absent(),
    this.topDone = const Value.absent(),
    this.topChosen = const Value.absent(),
    this.focusMin = const Value.absent(),
    this.sessionsDone = const Value.absent(),
    this.sessionsStarted = const Value.absent(),
    this.improveNote = const Value.absent(),
    this.savedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReflectionsCompanion.insert({
    required String date,
    required int topDone,
    required int topChosen,
    required int focusMin,
    required int sessionsDone,
    required int sessionsStarted,
    this.improveNote = const Value.absent(),
    required DateTime savedAt,
    this.rowid = const Value.absent(),
  }) : date = Value(date),
       topDone = Value(topDone),
       topChosen = Value(topChosen),
       focusMin = Value(focusMin),
       sessionsDone = Value(sessionsDone),
       sessionsStarted = Value(sessionsStarted),
       savedAt = Value(savedAt);
  static Insertable<Reflection> custom({
    Expression<String>? date,
    Expression<int>? topDone,
    Expression<int>? topChosen,
    Expression<int>? focusMin,
    Expression<int>? sessionsDone,
    Expression<int>? sessionsStarted,
    Expression<String>? improveNote,
    Expression<DateTime>? savedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (date != null) 'date': date,
      if (topDone != null) 'top_done': topDone,
      if (topChosen != null) 'top_chosen': topChosen,
      if (focusMin != null) 'focus_min': focusMin,
      if (sessionsDone != null) 'sessions_done': sessionsDone,
      if (sessionsStarted != null) 'sessions_started': sessionsStarted,
      if (improveNote != null) 'improve_note': improveNote,
      if (savedAt != null) 'saved_at': savedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReflectionsCompanion copyWith({
    Value<String>? date,
    Value<int>? topDone,
    Value<int>? topChosen,
    Value<int>? focusMin,
    Value<int>? sessionsDone,
    Value<int>? sessionsStarted,
    Value<String>? improveNote,
    Value<DateTime>? savedAt,
    Value<int>? rowid,
  }) {
    return ReflectionsCompanion(
      date: date ?? this.date,
      topDone: topDone ?? this.topDone,
      topChosen: topChosen ?? this.topChosen,
      focusMin: focusMin ?? this.focusMin,
      sessionsDone: sessionsDone ?? this.sessionsDone,
      sessionsStarted: sessionsStarted ?? this.sessionsStarted,
      improveNote: improveNote ?? this.improveNote,
      savedAt: savedAt ?? this.savedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (topDone.present) {
      map['top_done'] = Variable<int>(topDone.value);
    }
    if (topChosen.present) {
      map['top_chosen'] = Variable<int>(topChosen.value);
    }
    if (focusMin.present) {
      map['focus_min'] = Variable<int>(focusMin.value);
    }
    if (sessionsDone.present) {
      map['sessions_done'] = Variable<int>(sessionsDone.value);
    }
    if (sessionsStarted.present) {
      map['sessions_started'] = Variable<int>(sessionsStarted.value);
    }
    if (improveNote.present) {
      map['improve_note'] = Variable<String>(improveNote.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReflectionsCompanion(')
          ..write('date: $date, ')
          ..write('topDone: $topDone, ')
          ..write('topChosen: $topChosen, ')
          ..write('focusMin: $focusMin, ')
          ..write('sessionsDone: $sessionsDone, ')
          ..write('sessionsStarted: $sessionsStarted, ')
          ..write('improveNote: $improveNote, ')
          ..write('savedAt: $savedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TasksTable tasks = $TasksTable(this);
  late final $FocusSessionsTable focusSessions = $FocusSessionsTable(this);
  late final $ReflectionsTable reflections = $ReflectionsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tasks,
    focusSessions,
    reflections,
  ];
}

typedef $$TasksTableCreateCompanionBuilder = TasksCompanion Function({
  Value<int> id,
  required String title,
  Value<String?> outcome,
  Value<String> status,
  Value<bool?> important,
  Value<bool?> urgent,
  Value<String?> topDate,
  Value<bool> isFrog,
  Value<String?> ifWhen,
  Value<String?> thenAction,
  Value<DateTime?> remindAt,
  required DateTime createdAt,
  Value<DateTime?> doneAt,
  Value<String?> detail,
  Value<DateTime?> scheduledAt,
  Value<bool> scheduleHasTime,
});
typedef $$TasksTableUpdateCompanionBuilder = TasksCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String?> outcome,
  Value<String> status,
  Value<bool?> important,
  Value<bool?> urgent,
  Value<String?> topDate,
  Value<bool> isFrog,
  Value<String?> ifWhen,
  Value<String?> thenAction,
  Value<DateTime?> remindAt,
  Value<DateTime> createdAt,
  Value<DateTime?> doneAt,
  Value<String?> detail,
  Value<DateTime?> scheduledAt,
  Value<bool> scheduleHasTime,
});

class $$TasksTableFilterComposer extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get important => $composableBuilder(
    column: $table.important,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get urgent => $composableBuilder(
    column: $table.urgent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topDate => $composableBuilder(
    column: $table.topDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFrog => $composableBuilder(
    column: $table.isFrog,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ifWhen => $composableBuilder(
    column: $table.ifWhen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thenAction => $composableBuilder(
    column: $table.thenAction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get remindAt => $composableBuilder(
    column: $table.remindAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get scheduleHasTime => $composableBuilder(
    column: $table.scheduleHasTime,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TasksTableOrderingComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get important => $composableBuilder(
    column: $table.important,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get urgent => $composableBuilder(
    column: $table.urgent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topDate => $composableBuilder(
    column: $table.topDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFrog => $composableBuilder(
    column: $table.isFrog,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ifWhen => $composableBuilder(
    column: $table.ifWhen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thenAction => $composableBuilder(
    column: $table.thenAction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get remindAt => $composableBuilder(
    column: $table.remindAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get scheduleHasTime => $composableBuilder(
    column: $table.scheduleHasTime,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get important =>
      $composableBuilder(column: $table.important, builder: (column) => column);

  GeneratedColumn<bool> get urgent =>
      $composableBuilder(column: $table.urgent, builder: (column) => column);

  GeneratedColumn<String> get topDate =>
      $composableBuilder(column: $table.topDate, builder: (column) => column);

  GeneratedColumn<bool> get isFrog =>
      $composableBuilder(column: $table.isFrog, builder: (column) => column);

  GeneratedColumn<String> get ifWhen =>
      $composableBuilder(column: $table.ifWhen, builder: (column) => column);

  GeneratedColumn<String> get thenAction => $composableBuilder(
    column: $table.thenAction,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get remindAt =>
      $composableBuilder(column: $table.remindAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);

  GeneratedColumn<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get scheduleHasTime => $composableBuilder(
    column: $table.scheduleHasTime,
    builder: (column) => column,
  );
}

class $$TasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TasksTable,
          Task,
          $$TasksTableFilterComposer,
          $$TasksTableOrderingComposer,
          $$TasksTableAnnotationComposer,
          $$TasksTableCreateCompanionBuilder,
          $$TasksTableUpdateCompanionBuilder,
          (Task, BaseReferences<_$AppDatabase, $TasksTable, Task>),
          Task,
          PrefetchHooks Function()
        > {
  $$TasksTableTableManager(_$AppDatabase db, $TasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> outcome = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool?> important = const Value.absent(),
                Value<bool?> urgent = const Value.absent(),
                Value<String?> topDate = const Value.absent(),
                Value<bool> isFrog = const Value.absent(),
                Value<String?> ifWhen = const Value.absent(),
                Value<String?> thenAction = const Value.absent(),
                Value<DateTime?> remindAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> doneAt = const Value.absent(),
                Value<String?> detail = const Value.absent(),
                Value<DateTime?> scheduledAt = const Value.absent(),
                Value<bool> scheduleHasTime = const Value.absent(),
              }) => TasksCompanion(
                id: id,
                title: title,
                outcome: outcome,
                status: status,
                important: important,
                urgent: urgent,
                topDate: topDate,
                isFrog: isFrog,
                ifWhen: ifWhen,
                thenAction: thenAction,
                remindAt: remindAt,
                createdAt: createdAt,
                doneAt: doneAt,
                detail: detail,
                scheduledAt: scheduledAt,
                scheduleHasTime: scheduleHasTime,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String?> outcome = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool?> important = const Value.absent(),
                Value<bool?> urgent = const Value.absent(),
                Value<String?> topDate = const Value.absent(),
                Value<bool> isFrog = const Value.absent(),
                Value<String?> ifWhen = const Value.absent(),
                Value<String?> thenAction = const Value.absent(),
                Value<DateTime?> remindAt = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> doneAt = const Value.absent(),
                Value<String?> detail = const Value.absent(),
                Value<DateTime?> scheduledAt = const Value.absent(),
                Value<bool> scheduleHasTime = const Value.absent(),
              }) => TasksCompanion.insert(
                id: id,
                title: title,
                outcome: outcome,
                status: status,
                important: important,
                urgent: urgent,
                topDate: topDate,
                isFrog: isFrog,
                ifWhen: ifWhen,
                thenAction: thenAction,
                remindAt: remindAt,
                createdAt: createdAt,
                doneAt: doneAt,
                detail: detail,
                scheduledAt: scheduledAt,
                scheduleHasTime: scheduleHasTime,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TasksTable, Task>(table),
                  BaseReferences<_$AppDatabase, $TasksTable, Task>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TasksTable,
      Task,
      $$TasksTableFilterComposer,
      $$TasksTableOrderingComposer,
      $$TasksTableAnnotationComposer,
      $$TasksTableCreateCompanionBuilder,
      $$TasksTableUpdateCompanionBuilder,
      (Task, BaseReferences<_$AppDatabase, $TasksTable, Task>),
      Task,
      PrefetchHooks Function()
    >;
typedef $$FocusSessionsTableCreateCompanionBuilder =
    FocusSessionsCompanion Function({
      Value<int> id,
      Value<int?> taskId,
      required int plannedMin,
      required int breakMin,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      Value<bool> completed,
      Value<bool> emergencyUnlock,
    });
typedef $$FocusSessionsTableUpdateCompanionBuilder =
    FocusSessionsCompanion Function({
      Value<int> id,
      Value<int?> taskId,
      Value<int> plannedMin,
      Value<int> breakMin,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<bool> completed,
      Value<bool> emergencyUnlock,
    });

class $$FocusSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plannedMin => $composableBuilder(
    column: $table.plannedMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get breakMin => $composableBuilder(
    column: $table.breakMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get emergencyUnlock => $composableBuilder(
    column: $table.emergencyUnlock,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FocusSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plannedMin => $composableBuilder(
    column: $table.plannedMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get breakMin => $composableBuilder(
    column: $table.breakMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get emergencyUnlock => $composableBuilder(
    column: $table.emergencyUnlock,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FocusSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get taskId =>
      $composableBuilder(column: $table.taskId, builder: (column) => column);

  GeneratedColumn<int> get plannedMin => $composableBuilder(
    column: $table.plannedMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get breakMin =>
      $composableBuilder(column: $table.breakMin, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  GeneratedColumn<bool> get emergencyUnlock => $composableBuilder(
    column: $table.emergencyUnlock,
    builder: (column) => column,
  );
}

class $$FocusSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FocusSessionsTable,
          FocusSession,
          $$FocusSessionsTableFilterComposer,
          $$FocusSessionsTableOrderingComposer,
          $$FocusSessionsTableAnnotationComposer,
          $$FocusSessionsTableCreateCompanionBuilder,
          $$FocusSessionsTableUpdateCompanionBuilder,
          (
            FocusSession,
            BaseReferences<_$AppDatabase, $FocusSessionsTable, FocusSession>,
          ),
          FocusSession,
          PrefetchHooks Function()
        > {
  $$FocusSessionsTableTableManager(_$AppDatabase db, $FocusSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FocusSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FocusSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FocusSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> taskId = const Value.absent(),
                Value<int> plannedMin = const Value.absent(),
                Value<int> breakMin = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<bool> emergencyUnlock = const Value.absent(),
              }) => FocusSessionsCompanion(
                id: id,
                taskId: taskId,
                plannedMin: plannedMin,
                breakMin: breakMin,
                startedAt: startedAt,
                endedAt: endedAt,
                completed: completed,
                emergencyUnlock: emergencyUnlock,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> taskId = const Value.absent(),
                required int plannedMin,
                required int breakMin,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<bool> emergencyUnlock = const Value.absent(),
              }) => FocusSessionsCompanion.insert(
                id: id,
                taskId: taskId,
                plannedMin: plannedMin,
                breakMin: breakMin,
                startedAt: startedAt,
                endedAt: endedAt,
                completed: completed,
                emergencyUnlock: emergencyUnlock,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FocusSessionsTable, FocusSession>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FocusSessionsTable,
                    FocusSession
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FocusSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FocusSessionsTable,
      FocusSession,
      $$FocusSessionsTableFilterComposer,
      $$FocusSessionsTableOrderingComposer,
      $$FocusSessionsTableAnnotationComposer,
      $$FocusSessionsTableCreateCompanionBuilder,
      $$FocusSessionsTableUpdateCompanionBuilder,
      (
        FocusSession,
        BaseReferences<_$AppDatabase, $FocusSessionsTable, FocusSession>,
      ),
      FocusSession,
      PrefetchHooks Function()
    >;
typedef $$ReflectionsTableCreateCompanionBuilder =
    ReflectionsCompanion Function({
      required String date,
      required int topDone,
      required int topChosen,
      required int focusMin,
      required int sessionsDone,
      required int sessionsStarted,
      Value<String> improveNote,
      required DateTime savedAt,
      Value<int> rowid,
    });
typedef $$ReflectionsTableUpdateCompanionBuilder =
    ReflectionsCompanion Function({
      Value<String> date,
      Value<int> topDone,
      Value<int> topChosen,
      Value<int> focusMin,
      Value<int> sessionsDone,
      Value<int> sessionsStarted,
      Value<String> improveNote,
      Value<DateTime> savedAt,
      Value<int> rowid,
    });

class $$ReflectionsTableFilterComposer
    extends Composer<_$AppDatabase, $ReflectionsTable> {
  $$ReflectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get topDone => $composableBuilder(
    column: $table.topDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get topChosen => $composableBuilder(
    column: $table.topChosen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get focusMin => $composableBuilder(
    column: $table.focusMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionsDone => $composableBuilder(
    column: $table.sessionsDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionsStarted => $composableBuilder(
    column: $table.sessionsStarted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get improveNote => $composableBuilder(
    column: $table.improveNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReflectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReflectionsTable> {
  $$ReflectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get topDone => $composableBuilder(
    column: $table.topDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get topChosen => $composableBuilder(
    column: $table.topChosen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get focusMin => $composableBuilder(
    column: $table.focusMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionsDone => $composableBuilder(
    column: $table.sessionsDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionsStarted => $composableBuilder(
    column: $table.sessionsStarted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get improveNote => $composableBuilder(
    column: $table.improveNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReflectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReflectionsTable> {
  $$ReflectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get topDone =>
      $composableBuilder(column: $table.topDone, builder: (column) => column);

  GeneratedColumn<int> get topChosen =>
      $composableBuilder(column: $table.topChosen, builder: (column) => column);

  GeneratedColumn<int> get focusMin =>
      $composableBuilder(column: $table.focusMin, builder: (column) => column);

  GeneratedColumn<int> get sessionsDone => $composableBuilder(
    column: $table.sessionsDone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessionsStarted => $composableBuilder(
    column: $table.sessionsStarted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get improveNote => $composableBuilder(
    column: $table.improveNote,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$ReflectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReflectionsTable,
          Reflection,
          $$ReflectionsTableFilterComposer,
          $$ReflectionsTableOrderingComposer,
          $$ReflectionsTableAnnotationComposer,
          $$ReflectionsTableCreateCompanionBuilder,
          $$ReflectionsTableUpdateCompanionBuilder,
          (
            Reflection,
            BaseReferences<_$AppDatabase, $ReflectionsTable, Reflection>,
          ),
          Reflection,
          PrefetchHooks Function()
        > {
  $$ReflectionsTableTableManager(_$AppDatabase db, $ReflectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReflectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReflectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReflectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> date = const Value.absent(),
                Value<int> topDone = const Value.absent(),
                Value<int> topChosen = const Value.absent(),
                Value<int> focusMin = const Value.absent(),
                Value<int> sessionsDone = const Value.absent(),
                Value<int> sessionsStarted = const Value.absent(),
                Value<String> improveNote = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReflectionsCompanion(
                date: date,
                topDone: topDone,
                topChosen: topChosen,
                focusMin: focusMin,
                sessionsDone: sessionsDone,
                sessionsStarted: sessionsStarted,
                improveNote: improveNote,
                savedAt: savedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String date,
                required int topDone,
                required int topChosen,
                required int focusMin,
                required int sessionsDone,
                required int sessionsStarted,
                Value<String> improveNote = const Value.absent(),
                required DateTime savedAt,
                Value<int> rowid = const Value.absent(),
              }) => ReflectionsCompanion.insert(
                date: date,
                topDone: topDone,
                topChosen: topChosen,
                focusMin: focusMin,
                sessionsDone: sessionsDone,
                sessionsStarted: sessionsStarted,
                improveNote: improveNote,
                savedAt: savedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReflectionsTable, Reflection>(table),
                  BaseReferences<_$AppDatabase, $ReflectionsTable, Reflection>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReflectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReflectionsTable,
      Reflection,
      $$ReflectionsTableFilterComposer,
      $$ReflectionsTableOrderingComposer,
      $$ReflectionsTableAnnotationComposer,
      $$ReflectionsTableCreateCompanionBuilder,
      $$ReflectionsTableUpdateCompanionBuilder,
      (
        Reflection,
        BaseReferences<_$AppDatabase, $ReflectionsTable, Reflection>,
      ),
      Reflection,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TasksTableTableManager get tasks =>
      $$TasksTableTableManager(_db, _db.tasks);
  $$FocusSessionsTableTableManager get focusSessions =>
      $$FocusSessionsTableTableManager(_db, _db.focusSessions);
  $$ReflectionsTableTableManager get reflections =>
      $$ReflectionsTableTableManager(_db, _db.reflections);
}
