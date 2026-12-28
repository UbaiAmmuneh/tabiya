// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CardsTable extends Cards with TableInfo<$CardsTable, Card> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta('courseId');
  @override
  late final GeneratedColumn<String> courseId = GeneratedColumn<String>(
    'course_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueMeta = const VerificationMeta('due');
  @override
  late final GeneratedColumn<DateTime> due = GeneratedColumn<DateTime>(
    'due',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, courseId, state, due];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cards';
  @override
  VerificationContext validateIntegrity(Insertable<Card> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('state')) {
      context.handle(_stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('due')) {
      context.handle(_dueMeta, due.isAcceptableOrUnknown(data['due']!, _dueMeta));
    } else if (isInserting) {
      context.missing(_dueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Card map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Card(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_id'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      due: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}due'])!,
    );
  }

  @override
  $CardsTable createAlias(String alias) {
    return $CardsTable(attachedDatabase, alias);
  }
}

class Card extends DataClass implements Insertable<Card> {
  final String id;
  final String courseId;

  /// The scheduler's state as JSON.
  final String state;
  final DateTime due;
  const Card({required this.id, required this.courseId, required this.state, required this.due});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['course_id'] = Variable<String>(courseId);
    map['state'] = Variable<String>(state);
    map['due'] = Variable<DateTime>(due);
    return map;
  }

  CardsCompanion toCompanion(bool nullToAbsent) {
    return CardsCompanion(
      id: Value(id),
      courseId: Value(courseId),
      state: Value(state),
      due: Value(due),
    );
  }

  factory Card.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Card(
      id: serializer.fromJson<String>(json['id']),
      courseId: serializer.fromJson<String>(json['courseId']),
      state: serializer.fromJson<String>(json['state']),
      due: serializer.fromJson<DateTime>(json['due']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'courseId': serializer.toJson<String>(courseId),
      'state': serializer.toJson<String>(state),
      'due': serializer.toJson<DateTime>(due),
    };
  }

  Card copyWith({String? id, String? courseId, String? state, DateTime? due}) => Card(
    id: id ?? this.id,
    courseId: courseId ?? this.courseId,
    state: state ?? this.state,
    due: due ?? this.due,
  );
  Card copyWithCompanion(CardsCompanion data) {
    return Card(
      id: data.id.present ? data.id.value : this.id,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      state: data.state.present ? data.state.value : this.state,
      due: data.due.present ? data.due.value : this.due,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Card(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('state: $state, ')
          ..write('due: $due')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, courseId, state, due);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Card &&
          other.id == this.id &&
          other.courseId == this.courseId &&
          other.state == this.state &&
          other.due == this.due);
}

class CardsCompanion extends UpdateCompanion<Card> {
  final Value<String> id;
  final Value<String> courseId;
  final Value<String> state;
  final Value<DateTime> due;
  final Value<int> rowid;
  const CardsCompanion({
    this.id = const Value.absent(),
    this.courseId = const Value.absent(),
    this.state = const Value.absent(),
    this.due = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CardsCompanion.insert({
    required String id,
    required String courseId,
    required String state,
    required DateTime due,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       courseId = Value(courseId),
       state = Value(state),
       due = Value(due);
  static Insertable<Card> custom({
    Expression<String>? id,
    Expression<String>? courseId,
    Expression<String>? state,
    Expression<DateTime>? due,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseId != null) 'course_id': courseId,
      if (state != null) 'state': state,
      if (due != null) 'due': due,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CardsCompanion copyWith({
    Value<String>? id,
    Value<String>? courseId,
    Value<String>? state,
    Value<DateTime>? due,
    Value<int>? rowid,
  }) {
    return CardsCompanion(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      state: state ?? this.state,
      due: due ?? this.due,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<String>(courseId.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (due.present) {
      map['due'] = Variable<DateTime>(due.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CardsCompanion(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('state: $state, ')
          ..write('due: $due, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReviewsTable extends Reviews with TableInfo<$ReviewsTable, Review> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
    'card_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wrongTriesMeta = const VerificationMeta('wrongTries');
  @override
  late final GeneratedColumn<int> wrongTries = GeneratedColumn<int>(
    'wrong_tries',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usedHintMeta = const VerificationMeta('usedHint');
  @override
  late final GeneratedColumn<bool> usedHint = GeneratedColumn<bool>(
    'used_hint',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("used_hint" IN (0, 1))'),
  );
  static const VerificationMeta _tookMsMeta = const VerificationMeta('tookMs');
  @override
  late final GeneratedColumn<int> tookMs = GeneratedColumn<int>(
    'took_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, cardId, at, wrongTries, usedHint, tookMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reviews';
  @override
  VerificationContext validateIntegrity(Insertable<Review> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('card_id')) {
      context.handle(_cardIdMeta, cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta));
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('wrong_tries')) {
      context.handle(
        _wrongTriesMeta,
        wrongTries.isAcceptableOrUnknown(data['wrong_tries']!, _wrongTriesMeta),
      );
    } else if (isInserting) {
      context.missing(_wrongTriesMeta);
    }
    if (data.containsKey('used_hint')) {
      context.handle(
        _usedHintMeta,
        usedHint.isAcceptableOrUnknown(data['used_hint']!, _usedHintMeta),
      );
    } else if (isInserting) {
      context.missing(_usedHintMeta);
    }
    if (data.containsKey('took_ms')) {
      context.handle(_tookMsMeta, tookMs.isAcceptableOrUnknown(data['took_ms']!, _tookMsMeta));
    } else if (isInserting) {
      context.missing(_tookMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Review map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Review(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_id'],
      )!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      wrongTries: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wrong_tries'],
      )!,
      usedHint: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}used_hint'],
      )!,
      tookMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}took_ms'],
      )!,
    );
  }

  @override
  $ReviewsTable createAlias(String alias) {
    return $ReviewsTable(attachedDatabase, alias);
  }
}

class Review extends DataClass implements Insertable<Review> {
  final int id;
  final String cardId;
  final DateTime at;
  final int wrongTries;
  final bool usedHint;
  final int tookMs;
  const Review({
    required this.id,
    required this.cardId,
    required this.at,
    required this.wrongTries,
    required this.usedHint,
    required this.tookMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['card_id'] = Variable<String>(cardId);
    map['at'] = Variable<DateTime>(at);
    map['wrong_tries'] = Variable<int>(wrongTries);
    map['used_hint'] = Variable<bool>(usedHint);
    map['took_ms'] = Variable<int>(tookMs);
    return map;
  }

  ReviewsCompanion toCompanion(bool nullToAbsent) {
    return ReviewsCompanion(
      id: Value(id),
      cardId: Value(cardId),
      at: Value(at),
      wrongTries: Value(wrongTries),
      usedHint: Value(usedHint),
      tookMs: Value(tookMs),
    );
  }

  factory Review.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Review(
      id: serializer.fromJson<int>(json['id']),
      cardId: serializer.fromJson<String>(json['cardId']),
      at: serializer.fromJson<DateTime>(json['at']),
      wrongTries: serializer.fromJson<int>(json['wrongTries']),
      usedHint: serializer.fromJson<bool>(json['usedHint']),
      tookMs: serializer.fromJson<int>(json['tookMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cardId': serializer.toJson<String>(cardId),
      'at': serializer.toJson<DateTime>(at),
      'wrongTries': serializer.toJson<int>(wrongTries),
      'usedHint': serializer.toJson<bool>(usedHint),
      'tookMs': serializer.toJson<int>(tookMs),
    };
  }

  Review copyWith({
    int? id,
    String? cardId,
    DateTime? at,
    int? wrongTries,
    bool? usedHint,
    int? tookMs,
  }) => Review(
    id: id ?? this.id,
    cardId: cardId ?? this.cardId,
    at: at ?? this.at,
    wrongTries: wrongTries ?? this.wrongTries,
    usedHint: usedHint ?? this.usedHint,
    tookMs: tookMs ?? this.tookMs,
  );
  Review copyWithCompanion(ReviewsCompanion data) {
    return Review(
      id: data.id.present ? data.id.value : this.id,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      at: data.at.present ? data.at.value : this.at,
      wrongTries: data.wrongTries.present ? data.wrongTries.value : this.wrongTries,
      usedHint: data.usedHint.present ? data.usedHint.value : this.usedHint,
      tookMs: data.tookMs.present ? data.tookMs.value : this.tookMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Review(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('at: $at, ')
          ..write('wrongTries: $wrongTries, ')
          ..write('usedHint: $usedHint, ')
          ..write('tookMs: $tookMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, cardId, at, wrongTries, usedHint, tookMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Review &&
          other.id == this.id &&
          other.cardId == this.cardId &&
          other.at == this.at &&
          other.wrongTries == this.wrongTries &&
          other.usedHint == this.usedHint &&
          other.tookMs == this.tookMs);
}

class ReviewsCompanion extends UpdateCompanion<Review> {
  final Value<int> id;
  final Value<String> cardId;
  final Value<DateTime> at;
  final Value<int> wrongTries;
  final Value<bool> usedHint;
  final Value<int> tookMs;
  const ReviewsCompanion({
    this.id = const Value.absent(),
    this.cardId = const Value.absent(),
    this.at = const Value.absent(),
    this.wrongTries = const Value.absent(),
    this.usedHint = const Value.absent(),
    this.tookMs = const Value.absent(),
  });
  ReviewsCompanion.insert({
    this.id = const Value.absent(),
    required String cardId,
    required DateTime at,
    required int wrongTries,
    required bool usedHint,
    required int tookMs,
  }) : cardId = Value(cardId),
       at = Value(at),
       wrongTries = Value(wrongTries),
       usedHint = Value(usedHint),
       tookMs = Value(tookMs);
  static Insertable<Review> custom({
    Expression<int>? id,
    Expression<String>? cardId,
    Expression<DateTime>? at,
    Expression<int>? wrongTries,
    Expression<bool>? usedHint,
    Expression<int>? tookMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cardId != null) 'card_id': cardId,
      if (at != null) 'at': at,
      if (wrongTries != null) 'wrong_tries': wrongTries,
      if (usedHint != null) 'used_hint': usedHint,
      if (tookMs != null) 'took_ms': tookMs,
    });
  }

  ReviewsCompanion copyWith({
    Value<int>? id,
    Value<String>? cardId,
    Value<DateTime>? at,
    Value<int>? wrongTries,
    Value<bool>? usedHint,
    Value<int>? tookMs,
  }) {
    return ReviewsCompanion(
      id: id ?? this.id,
      cardId: cardId ?? this.cardId,
      at: at ?? this.at,
      wrongTries: wrongTries ?? this.wrongTries,
      usedHint: usedHint ?? this.usedHint,
      tookMs: tookMs ?? this.tookMs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (wrongTries.present) {
      map['wrong_tries'] = Variable<int>(wrongTries.value);
    }
    if (usedHint.present) {
      map['used_hint'] = Variable<bool>(usedHint.value);
    }
    if (tookMs.present) {
      map['took_ms'] = Variable<int>(tookMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewsCompanion(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('at: $at, ')
          ..write('wrongTries: $wrongTries, ')
          ..write('usedHint: $usedHint, ')
          ..write('tookMs: $tookMs')
          ..write(')'))
        .toString();
  }
}

class $LearnedChaptersTable extends LearnedChapters
    with TableInfo<$LearnedChaptersTable, LearnedChapter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LearnedChaptersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _chapterIdMeta = const VerificationMeta('chapterId');
  @override
  late final GeneratedColumn<String> chapterId = GeneratedColumn<String>(
    'chapter_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [chapterId, at];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learned_chapters';
  @override
  VerificationContext validateIntegrity(
    Insertable<LearnedChapter> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('chapter_id')) {
      context.handle(
        _chapterIdMeta,
        chapterId.isAcceptableOrUnknown(data['chapter_id']!, _chapterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chapterIdMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {chapterId};
  @override
  LearnedChapter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LearnedChapter(
      chapterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter_id'],
      )!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
    );
  }

  @override
  $LearnedChaptersTable createAlias(String alias) {
    return $LearnedChaptersTable(attachedDatabase, alias);
  }
}

class LearnedChapter extends DataClass implements Insertable<LearnedChapter> {
  final String chapterId;
  final DateTime at;
  const LearnedChapter({required this.chapterId, required this.at});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['chapter_id'] = Variable<String>(chapterId);
    map['at'] = Variable<DateTime>(at);
    return map;
  }

  LearnedChaptersCompanion toCompanion(bool nullToAbsent) {
    return LearnedChaptersCompanion(chapterId: Value(chapterId), at: Value(at));
  }

  factory LearnedChapter.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LearnedChapter(
      chapterId: serializer.fromJson<String>(json['chapterId']),
      at: serializer.fromJson<DateTime>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'chapterId': serializer.toJson<String>(chapterId),
      'at': serializer.toJson<DateTime>(at),
    };
  }

  LearnedChapter copyWith({String? chapterId, DateTime? at}) =>
      LearnedChapter(chapterId: chapterId ?? this.chapterId, at: at ?? this.at);
  LearnedChapter copyWithCompanion(LearnedChaptersCompanion data) {
    return LearnedChapter(
      chapterId: data.chapterId.present ? data.chapterId.value : this.chapterId,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LearnedChapter(')
          ..write('chapterId: $chapterId, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(chapterId, at);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LearnedChapter && other.chapterId == this.chapterId && other.at == this.at);
}

class LearnedChaptersCompanion extends UpdateCompanion<LearnedChapter> {
  final Value<String> chapterId;
  final Value<DateTime> at;
  final Value<int> rowid;
  const LearnedChaptersCompanion({
    this.chapterId = const Value.absent(),
    this.at = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LearnedChaptersCompanion.insert({
    required String chapterId,
    required DateTime at,
    this.rowid = const Value.absent(),
  }) : chapterId = Value(chapterId),
       at = Value(at);
  static Insertable<LearnedChapter> custom({
    Expression<String>? chapterId,
    Expression<DateTime>? at,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (chapterId != null) 'chapter_id': chapterId,
      if (at != null) 'at': at,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LearnedChaptersCompanion copyWith({
    Value<String>? chapterId,
    Value<DateTime>? at,
    Value<int>? rowid,
  }) {
    return LearnedChaptersCompanion(
      chapterId: chapterId ?? this.chapterId,
      at: at ?? this.at,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (chapterId.present) {
      map['chapter_id'] = Variable<String>(chapterId.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearnedChaptersCompanion(')
          ..write('chapterId: $chapterId, ')
          ..write('at: $at, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $QuizSessionsTable extends QuizSessions with TableInfo<$QuizSessionsTable, QuizSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuizSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<int> total = GeneratedColumn<int>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctMeta = const VerificationMeta('correct');
  @override
  late final GeneratedColumn<int> correct = GeneratedColumn<int>(
    'correct',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, mode, at, total, correct];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quiz_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuizSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mode')) {
      context.handle(_modeMeta, mode.isAcceptableOrUnknown(data['mode']!, _modeMeta));
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('total')) {
      context.handle(_totalMeta, total.isAcceptableOrUnknown(data['total']!, _totalMeta));
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('correct')) {
      context.handle(_correctMeta, correct.isAcceptableOrUnknown(data['correct']!, _correctMeta));
    } else if (isInserting) {
      context.missing(_correctMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuizSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuizSession(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      mode: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}mode'])!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      total: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}total'])!,
      correct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}correct'],
      )!,
    );
  }

  @override
  $QuizSessionsTable createAlias(String alias) {
    return $QuizSessionsTable(attachedDatabase, alias);
  }
}

class QuizSession extends DataClass implements Insertable<QuizSession> {
  final int id;

  /// A `QuizMode` name.
  final String mode;
  final DateTime at;
  final int total;
  final int correct;
  const QuizSession({
    required this.id,
    required this.mode,
    required this.at,
    required this.total,
    required this.correct,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mode'] = Variable<String>(mode);
    map['at'] = Variable<DateTime>(at);
    map['total'] = Variable<int>(total);
    map['correct'] = Variable<int>(correct);
    return map;
  }

  QuizSessionsCompanion toCompanion(bool nullToAbsent) {
    return QuizSessionsCompanion(
      id: Value(id),
      mode: Value(mode),
      at: Value(at),
      total: Value(total),
      correct: Value(correct),
    );
  }

  factory QuizSession.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuizSession(
      id: serializer.fromJson<int>(json['id']),
      mode: serializer.fromJson<String>(json['mode']),
      at: serializer.fromJson<DateTime>(json['at']),
      total: serializer.fromJson<int>(json['total']),
      correct: serializer.fromJson<int>(json['correct']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'mode': serializer.toJson<String>(mode),
      'at': serializer.toJson<DateTime>(at),
      'total': serializer.toJson<int>(total),
      'correct': serializer.toJson<int>(correct),
    };
  }

  QuizSession copyWith({int? id, String? mode, DateTime? at, int? total, int? correct}) =>
      QuizSession(
        id: id ?? this.id,
        mode: mode ?? this.mode,
        at: at ?? this.at,
        total: total ?? this.total,
        correct: correct ?? this.correct,
      );
  QuizSession copyWithCompanion(QuizSessionsCompanion data) {
    return QuizSession(
      id: data.id.present ? data.id.value : this.id,
      mode: data.mode.present ? data.mode.value : this.mode,
      at: data.at.present ? data.at.value : this.at,
      total: data.total.present ? data.total.value : this.total,
      correct: data.correct.present ? data.correct.value : this.correct,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuizSession(')
          ..write('id: $id, ')
          ..write('mode: $mode, ')
          ..write('at: $at, ')
          ..write('total: $total, ')
          ..write('correct: $correct')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, mode, at, total, correct);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuizSession &&
          other.id == this.id &&
          other.mode == this.mode &&
          other.at == this.at &&
          other.total == this.total &&
          other.correct == this.correct);
}

class QuizSessionsCompanion extends UpdateCompanion<QuizSession> {
  final Value<int> id;
  final Value<String> mode;
  final Value<DateTime> at;
  final Value<int> total;
  final Value<int> correct;
  const QuizSessionsCompanion({
    this.id = const Value.absent(),
    this.mode = const Value.absent(),
    this.at = const Value.absent(),
    this.total = const Value.absent(),
    this.correct = const Value.absent(),
  });
  QuizSessionsCompanion.insert({
    this.id = const Value.absent(),
    required String mode,
    required DateTime at,
    required int total,
    required int correct,
  }) : mode = Value(mode),
       at = Value(at),
       total = Value(total),
       correct = Value(correct);
  static Insertable<QuizSession> custom({
    Expression<int>? id,
    Expression<String>? mode,
    Expression<DateTime>? at,
    Expression<int>? total,
    Expression<int>? correct,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mode != null) 'mode': mode,
      if (at != null) 'at': at,
      if (total != null) 'total': total,
      if (correct != null) 'correct': correct,
    });
  }

  QuizSessionsCompanion copyWith({
    Value<int>? id,
    Value<String>? mode,
    Value<DateTime>? at,
    Value<int>? total,
    Value<int>? correct,
  }) {
    return QuizSessionsCompanion(
      id: id ?? this.id,
      mode: mode ?? this.mode,
      at: at ?? this.at,
      total: total ?? this.total,
      correct: correct ?? this.correct,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (total.present) {
      map['total'] = Variable<int>(total.value);
    }
    if (correct.present) {
      map['correct'] = Variable<int>(correct.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuizSessionsCompanion(')
          ..write('id: $id, ')
          ..write('mode: $mode, ')
          ..write('at: $at, ')
          ..write('total: $total, ')
          ..write('correct: $correct')
          ..write(')'))
        .toString();
  }
}

class $QuizAnswersTable extends QuizAnswers with TableInfo<$QuizAnswersTable, QuizAnswer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuizAnswersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _sessionMeta = const VerificationMeta('session');
  @override
  late final GeneratedColumn<int> session = GeneratedColumn<int>(
    'session',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES quiz_sessions (id)'),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta('courseId');
  @override
  late final GeneratedColumn<String> courseId = GeneratedColumn<String>(
    'course_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chapterIdMeta = const VerificationMeta('chapterId');
  @override
  late final GeneratedColumn<String> chapterId = GeneratedColumn<String>(
    'chapter_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctMeta = const VerificationMeta('correct');
  @override
  late final GeneratedColumn<bool> correct = GeneratedColumn<bool>(
    'correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("correct" IN (0, 1))'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, session, kind, courseId, chapterId, correct];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quiz_answers';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuizAnswer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session')) {
      context.handle(_sessionMeta, session.isAcceptableOrUnknown(data['session']!, _sessionMeta));
    } else if (isInserting) {
      context.missing(_sessionMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(_kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('chapter_id')) {
      context.handle(
        _chapterIdMeta,
        chapterId.isAcceptableOrUnknown(data['chapter_id']!, _chapterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chapterIdMeta);
    }
    if (data.containsKey('correct')) {
      context.handle(_correctMeta, correct.isAcceptableOrUnknown(data['correct']!, _correctMeta));
    } else if (isInserting) {
      context.missing(_correctMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuizAnswer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuizAnswer(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      session: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session'],
      )!,
      kind: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_id'],
      )!,
      chapterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter_id'],
      )!,
      correct: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}correct'],
      )!,
    );
  }

  @override
  $QuizAnswersTable createAlias(String alias) {
    return $QuizAnswersTable(attachedDatabase, alias);
  }
}

class QuizAnswer extends DataClass implements Insertable<QuizAnswer> {
  final int id;
  final int session;

  /// A `QuizKind` name.
  final String kind;
  final String courseId;
  final String chapterId;
  final bool correct;
  const QuizAnswer({
    required this.id,
    required this.session,
    required this.kind,
    required this.courseId,
    required this.chapterId,
    required this.correct,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session'] = Variable<int>(session);
    map['kind'] = Variable<String>(kind);
    map['course_id'] = Variable<String>(courseId);
    map['chapter_id'] = Variable<String>(chapterId);
    map['correct'] = Variable<bool>(correct);
    return map;
  }

  QuizAnswersCompanion toCompanion(bool nullToAbsent) {
    return QuizAnswersCompanion(
      id: Value(id),
      session: Value(session),
      kind: Value(kind),
      courseId: Value(courseId),
      chapterId: Value(chapterId),
      correct: Value(correct),
    );
  }

  factory QuizAnswer.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuizAnswer(
      id: serializer.fromJson<int>(json['id']),
      session: serializer.fromJson<int>(json['session']),
      kind: serializer.fromJson<String>(json['kind']),
      courseId: serializer.fromJson<String>(json['courseId']),
      chapterId: serializer.fromJson<String>(json['chapterId']),
      correct: serializer.fromJson<bool>(json['correct']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'session': serializer.toJson<int>(session),
      'kind': serializer.toJson<String>(kind),
      'courseId': serializer.toJson<String>(courseId),
      'chapterId': serializer.toJson<String>(chapterId),
      'correct': serializer.toJson<bool>(correct),
    };
  }

  QuizAnswer copyWith({
    int? id,
    int? session,
    String? kind,
    String? courseId,
    String? chapterId,
    bool? correct,
  }) => QuizAnswer(
    id: id ?? this.id,
    session: session ?? this.session,
    kind: kind ?? this.kind,
    courseId: courseId ?? this.courseId,
    chapterId: chapterId ?? this.chapterId,
    correct: correct ?? this.correct,
  );
  QuizAnswer copyWithCompanion(QuizAnswersCompanion data) {
    return QuizAnswer(
      id: data.id.present ? data.id.value : this.id,
      session: data.session.present ? data.session.value : this.session,
      kind: data.kind.present ? data.kind.value : this.kind,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      chapterId: data.chapterId.present ? data.chapterId.value : this.chapterId,
      correct: data.correct.present ? data.correct.value : this.correct,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuizAnswer(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('kind: $kind, ')
          ..write('courseId: $courseId, ')
          ..write('chapterId: $chapterId, ')
          ..write('correct: $correct')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, session, kind, courseId, chapterId, correct);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuizAnswer &&
          other.id == this.id &&
          other.session == this.session &&
          other.kind == this.kind &&
          other.courseId == this.courseId &&
          other.chapterId == this.chapterId &&
          other.correct == this.correct);
}

class QuizAnswersCompanion extends UpdateCompanion<QuizAnswer> {
  final Value<int> id;
  final Value<int> session;
  final Value<String> kind;
  final Value<String> courseId;
  final Value<String> chapterId;
  final Value<bool> correct;
  const QuizAnswersCompanion({
    this.id = const Value.absent(),
    this.session = const Value.absent(),
    this.kind = const Value.absent(),
    this.courseId = const Value.absent(),
    this.chapterId = const Value.absent(),
    this.correct = const Value.absent(),
  });
  QuizAnswersCompanion.insert({
    this.id = const Value.absent(),
    required int session,
    required String kind,
    required String courseId,
    required String chapterId,
    required bool correct,
  }) : session = Value(session),
       kind = Value(kind),
       courseId = Value(courseId),
       chapterId = Value(chapterId),
       correct = Value(correct);
  static Insertable<QuizAnswer> custom({
    Expression<int>? id,
    Expression<int>? session,
    Expression<String>? kind,
    Expression<String>? courseId,
    Expression<String>? chapterId,
    Expression<bool>? correct,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (session != null) 'session': session,
      if (kind != null) 'kind': kind,
      if (courseId != null) 'course_id': courseId,
      if (chapterId != null) 'chapter_id': chapterId,
      if (correct != null) 'correct': correct,
    });
  }

  QuizAnswersCompanion copyWith({
    Value<int>? id,
    Value<int>? session,
    Value<String>? kind,
    Value<String>? courseId,
    Value<String>? chapterId,
    Value<bool>? correct,
  }) {
    return QuizAnswersCompanion(
      id: id ?? this.id,
      session: session ?? this.session,
      kind: kind ?? this.kind,
      courseId: courseId ?? this.courseId,
      chapterId: chapterId ?? this.chapterId,
      correct: correct ?? this.correct,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (session.present) {
      map['session'] = Variable<int>(session.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<String>(courseId.value);
    }
    if (chapterId.present) {
      map['chapter_id'] = Variable<String>(chapterId.value);
    }
    if (correct.present) {
      map['correct'] = Variable<bool>(correct.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuizAnswersCompanion(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('kind: $kind, ')
          ..write('courseId: $courseId, ')
          ..write('chapterId: $chapterId, ')
          ..write('correct: $correct')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [name, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(Insertable<Setting> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('value')) {
      context.handle(_valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      name: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String name;
  final String value;
  const Setting({required this.name, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(name: Value(name), value: Value(value));
  }

  factory Setting.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      name: serializer.fromJson<String>(json['name']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'value': serializer.toJson<String>(value),
    };
  }

  Setting copyWith({String? name, String? value}) =>
      Setting(name: name ?? this.name, value: value ?? this.value);
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      name: data.name.present ? data.name.value : this.name,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('name: $name, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(name, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting && other.name == this.name && other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> name;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.name = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String name,
    required String value,
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       value = Value(value);
  static Insertable<Setting> custom({
    Expression<String>? name,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({Value<String>? name, Value<String>? value, Value<int>? rowid}) {
    return SettingsCompanion(
      name: name ?? this.name,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('name: $name, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GamesTable extends Games with TableInfo<$GamesTable, SavedGame> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GamesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _playedAtMeta = const VerificationMeta('playedAt');
  @override
  late final GeneratedColumn<DateTime> playedAt = GeneratedColumn<DateTime>(
    'played_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startFenMeta = const VerificationMeta('startFen');
  @override
  late final GeneratedColumn<String> startFen = GeneratedColumn<String>(
    'start_fen',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _movesMeta = const VerificationMeta('moves');
  @override
  late final GeneratedColumn<String> moves = GeneratedColumn<String>(
    'moves',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _givenMovesMeta = const VerificationMeta('givenMoves');
  @override
  late final GeneratedColumn<int> givenMoves = GeneratedColumn<int>(
    'given_moves',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Side?, String> learner = GeneratedColumn<String>(
    'learner',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Side?>($GamesTable.$converterlearnern);
  static const VerificationMeta _withCoachMeta = const VerificationMeta('withCoach');
  @override
  late final GeneratedColumn<bool> withCoach = GeneratedColumn<bool>(
    'with_coach',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("with_coach" IN (0, 1))'),
  );
  static const VerificationMeta _clockMeta = const VerificationMeta('clock');
  @override
  late final GeneratedColumn<String> clock = GeneratedColumn<String>(
    'clock',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _whiteLeftMsMeta = const VerificationMeta('whiteLeftMs');
  @override
  late final GeneratedColumn<int> whiteLeftMs = GeneratedColumn<int>(
    'white_left_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _blackLeftMsMeta = const VerificationMeta('blackLeftMs');
  @override
  late final GeneratedColumn<int> blackLeftMs = GeneratedColumn<int>(
    'black_left_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta('courseId');
  @override
  late final GeneratedColumn<String> courseId = GeneratedColumn<String>(
    'course_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chapterIdMeta = const VerificationMeta('chapterId');
  @override
  late final GeneratedColumn<String> chapterId = GeneratedColumn<String>(
    'chapter_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<GameEnding?, String> ending = GeneratedColumn<String>(
    'ending',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<GameEnding?>($GamesTable.$converterendingn);
  @override
  late final GeneratedColumnWithTypeConverter<Side?, String> winner = GeneratedColumn<String>(
    'winner',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Side?>($GamesTable.$converterwinnern);
  static const VerificationMeta _openingMeta = const VerificationMeta('opening');
  @override
  late final GeneratedColumn<String> opening = GeneratedColumn<String>(
    'opening',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingBeforeMeta = const VerificationMeta('ratingBefore');
  @override
  late final GeneratedColumn<double> ratingBefore = GeneratedColumn<double>(
    'rating_before',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingAfterMeta = const VerificationMeta('ratingAfter');
  @override
  late final GeneratedColumn<double> ratingAfter = GeneratedColumn<double>(
    'rating_after',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratedAsMeta = const VerificationMeta('ratedAs');
  @override
  late final GeneratedColumn<int> ratedAs = GeneratedColumn<int>(
    'rated_as',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startedAt,
    playedAt,
    startFen,
    moves,
    givenMoves,
    level,
    learner,
    withCoach,
    clock,
    whiteLeftMs,
    blackLeftMs,
    courseId,
    chapterId,
    ending,
    winner,
    opening,
    ratingBefore,
    ratingAfter,
    ratedAs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'games';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedGame> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('played_at')) {
      context.handle(
        _playedAtMeta,
        playedAt.isAcceptableOrUnknown(data['played_at']!, _playedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_playedAtMeta);
    }
    if (data.containsKey('start_fen')) {
      context.handle(
        _startFenMeta,
        startFen.isAcceptableOrUnknown(data['start_fen']!, _startFenMeta),
      );
    }
    if (data.containsKey('moves')) {
      context.handle(_movesMeta, moves.isAcceptableOrUnknown(data['moves']!, _movesMeta));
    }
    if (data.containsKey('given_moves')) {
      context.handle(
        _givenMovesMeta,
        givenMoves.isAcceptableOrUnknown(data['given_moves']!, _givenMovesMeta),
      );
    }
    if (data.containsKey('level')) {
      context.handle(_levelMeta, level.isAcceptableOrUnknown(data['level']!, _levelMeta));
    }
    if (data.containsKey('with_coach')) {
      context.handle(
        _withCoachMeta,
        withCoach.isAcceptableOrUnknown(data['with_coach']!, _withCoachMeta),
      );
    } else if (isInserting) {
      context.missing(_withCoachMeta);
    }
    if (data.containsKey('clock')) {
      context.handle(_clockMeta, clock.isAcceptableOrUnknown(data['clock']!, _clockMeta));
    }
    if (data.containsKey('white_left_ms')) {
      context.handle(
        _whiteLeftMsMeta,
        whiteLeftMs.isAcceptableOrUnknown(data['white_left_ms']!, _whiteLeftMsMeta),
      );
    }
    if (data.containsKey('black_left_ms')) {
      context.handle(
        _blackLeftMsMeta,
        blackLeftMs.isAcceptableOrUnknown(data['black_left_ms']!, _blackLeftMsMeta),
      );
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    }
    if (data.containsKey('chapter_id')) {
      context.handle(
        _chapterIdMeta,
        chapterId.isAcceptableOrUnknown(data['chapter_id']!, _chapterIdMeta),
      );
    }
    if (data.containsKey('opening')) {
      context.handle(_openingMeta, opening.isAcceptableOrUnknown(data['opening']!, _openingMeta));
    }
    if (data.containsKey('rating_before')) {
      context.handle(
        _ratingBeforeMeta,
        ratingBefore.isAcceptableOrUnknown(data['rating_before']!, _ratingBeforeMeta),
      );
    }
    if (data.containsKey('rating_after')) {
      context.handle(
        _ratingAfterMeta,
        ratingAfter.isAcceptableOrUnknown(data['rating_after']!, _ratingAfterMeta),
      );
    }
    if (data.containsKey('rated_as')) {
      context.handle(_ratedAsMeta, ratedAs.isAcceptableOrUnknown(data['rated_as']!, _ratedAsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedGame map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedGame(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      playedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}played_at'],
      )!,
      startFen: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_fen'],
      ),
      moves: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moves'],
      )!,
      givenMoves: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}given_moves'],
      )!,
      level: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}level']),
      learner: $GamesTable.$converterlearnern.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}learner']),
      ),
      withCoach: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}with_coach'],
      )!,
      clock: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clock'],
      ),
      whiteLeftMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}white_left_ms'],
      ),
      blackLeftMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}black_left_ms'],
      ),
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_id'],
      ),
      chapterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter_id'],
      ),
      ending: $GamesTable.$converterendingn.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}ending']),
      ),
      winner: $GamesTable.$converterwinnern.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}winner']),
      ),
      opening: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opening'],
      ),
      ratingBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating_before'],
      ),
      ratingAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating_after'],
      ),
      ratedAs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rated_as'],
      ),
    );
  }

  @override
  $GamesTable createAlias(String alias) {
    return $GamesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Side, String, String> $converterlearner = const EnumNameConverter<Side>(
    Side.values,
  );
  static JsonTypeConverter2<Side?, String?, String?> $converterlearnern =
      JsonTypeConverter2.asNullable($converterlearner);
  static JsonTypeConverter2<GameEnding, String, String> $converterending =
      const EnumNameConverter<GameEnding>(GameEnding.values);
  static JsonTypeConverter2<GameEnding?, String?, String?> $converterendingn =
      JsonTypeConverter2.asNullable($converterending);
  static JsonTypeConverter2<Side, String, String> $converterwinner = const EnumNameConverter<Side>(
    Side.values,
  );
  static JsonTypeConverter2<Side?, String?, String?> $converterwinnern =
      JsonTypeConverter2.asNullable($converterwinner);
}

class SavedGame extends DataClass implements Insertable<SavedGame> {
  final int id;
  final DateTime startedAt;

  /// When a move was last made in it.
  final DateTime playedAt;

  /// Null for the normal start.
  final String? startFen;

  /// Every move in UCI, separated by spaces.
  final String moves;

  /// How many of them were already on the board when the game began.
  final int givenMoves;

  /// The bot's level, or null when two people play.
  final int? level;

  /// Null when two people play.
  final Side? learner;
  final bool withCoach;

  /// A `TimeControl` such as `600+5`, with what each side has left.
  final String? clock;
  final int? whiteLeftMs;
  final int? blackLeftMs;

  /// The course being rehearsed, and the line when it is only one.
  final String? courseId;
  final String? chapterId;

  /// Null while the game goes on.
  final GameEnding? ending;
  final Side? winner;

  /// The name of its opening, kept for the list and its search.
  final String? opening;

  /// The learner's rating around a serious game.
  final double? ratingBefore;
  final double? ratingAfter;

  /// 1 for the first rated game that ended, 2 for the second. Games may end in another order than
  /// they began.
  final int? ratedAs;
  const SavedGame({
    required this.id,
    required this.startedAt,
    required this.playedAt,
    this.startFen,
    required this.moves,
    required this.givenMoves,
    this.level,
    this.learner,
    required this.withCoach,
    this.clock,
    this.whiteLeftMs,
    this.blackLeftMs,
    this.courseId,
    this.chapterId,
    this.ending,
    this.winner,
    this.opening,
    this.ratingBefore,
    this.ratingAfter,
    this.ratedAs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['played_at'] = Variable<DateTime>(playedAt);
    if (!nullToAbsent || startFen != null) {
      map['start_fen'] = Variable<String>(startFen);
    }
    map['moves'] = Variable<String>(moves);
    map['given_moves'] = Variable<int>(givenMoves);
    if (!nullToAbsent || level != null) {
      map['level'] = Variable<int>(level);
    }
    if (!nullToAbsent || learner != null) {
      map['learner'] = Variable<String>($GamesTable.$converterlearnern.toSql(learner));
    }
    map['with_coach'] = Variable<bool>(withCoach);
    if (!nullToAbsent || clock != null) {
      map['clock'] = Variable<String>(clock);
    }
    if (!nullToAbsent || whiteLeftMs != null) {
      map['white_left_ms'] = Variable<int>(whiteLeftMs);
    }
    if (!nullToAbsent || blackLeftMs != null) {
      map['black_left_ms'] = Variable<int>(blackLeftMs);
    }
    if (!nullToAbsent || courseId != null) {
      map['course_id'] = Variable<String>(courseId);
    }
    if (!nullToAbsent || chapterId != null) {
      map['chapter_id'] = Variable<String>(chapterId);
    }
    if (!nullToAbsent || ending != null) {
      map['ending'] = Variable<String>($GamesTable.$converterendingn.toSql(ending));
    }
    if (!nullToAbsent || winner != null) {
      map['winner'] = Variable<String>($GamesTable.$converterwinnern.toSql(winner));
    }
    if (!nullToAbsent || opening != null) {
      map['opening'] = Variable<String>(opening);
    }
    if (!nullToAbsent || ratingBefore != null) {
      map['rating_before'] = Variable<double>(ratingBefore);
    }
    if (!nullToAbsent || ratingAfter != null) {
      map['rating_after'] = Variable<double>(ratingAfter);
    }
    if (!nullToAbsent || ratedAs != null) {
      map['rated_as'] = Variable<int>(ratedAs);
    }
    return map;
  }

  GamesCompanion toCompanion(bool nullToAbsent) {
    return GamesCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      playedAt: Value(playedAt),
      startFen: startFen == null && nullToAbsent ? const Value.absent() : Value(startFen),
      moves: Value(moves),
      givenMoves: Value(givenMoves),
      level: level == null && nullToAbsent ? const Value.absent() : Value(level),
      learner: learner == null && nullToAbsent ? const Value.absent() : Value(learner),
      withCoach: Value(withCoach),
      clock: clock == null && nullToAbsent ? const Value.absent() : Value(clock),
      whiteLeftMs: whiteLeftMs == null && nullToAbsent ? const Value.absent() : Value(whiteLeftMs),
      blackLeftMs: blackLeftMs == null && nullToAbsent ? const Value.absent() : Value(blackLeftMs),
      courseId: courseId == null && nullToAbsent ? const Value.absent() : Value(courseId),
      chapterId: chapterId == null && nullToAbsent ? const Value.absent() : Value(chapterId),
      ending: ending == null && nullToAbsent ? const Value.absent() : Value(ending),
      winner: winner == null && nullToAbsent ? const Value.absent() : Value(winner),
      opening: opening == null && nullToAbsent ? const Value.absent() : Value(opening),
      ratingBefore: ratingBefore == null && nullToAbsent
          ? const Value.absent()
          : Value(ratingBefore),
      ratingAfter: ratingAfter == null && nullToAbsent ? const Value.absent() : Value(ratingAfter),
      ratedAs: ratedAs == null && nullToAbsent ? const Value.absent() : Value(ratedAs),
    );
  }

  factory SavedGame.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedGame(
      id: serializer.fromJson<int>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      playedAt: serializer.fromJson<DateTime>(json['playedAt']),
      startFen: serializer.fromJson<String?>(json['startFen']),
      moves: serializer.fromJson<String>(json['moves']),
      givenMoves: serializer.fromJson<int>(json['givenMoves']),
      level: serializer.fromJson<int?>(json['level']),
      learner: $GamesTable.$converterlearnern.fromJson(
        serializer.fromJson<String?>(json['learner']),
      ),
      withCoach: serializer.fromJson<bool>(json['withCoach']),
      clock: serializer.fromJson<String?>(json['clock']),
      whiteLeftMs: serializer.fromJson<int?>(json['whiteLeftMs']),
      blackLeftMs: serializer.fromJson<int?>(json['blackLeftMs']),
      courseId: serializer.fromJson<String?>(json['courseId']),
      chapterId: serializer.fromJson<String?>(json['chapterId']),
      ending: $GamesTable.$converterendingn.fromJson(serializer.fromJson<String?>(json['ending'])),
      winner: $GamesTable.$converterwinnern.fromJson(serializer.fromJson<String?>(json['winner'])),
      opening: serializer.fromJson<String?>(json['opening']),
      ratingBefore: serializer.fromJson<double?>(json['ratingBefore']),
      ratingAfter: serializer.fromJson<double?>(json['ratingAfter']),
      ratedAs: serializer.fromJson<int?>(json['ratedAs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'playedAt': serializer.toJson<DateTime>(playedAt),
      'startFen': serializer.toJson<String?>(startFen),
      'moves': serializer.toJson<String>(moves),
      'givenMoves': serializer.toJson<int>(givenMoves),
      'level': serializer.toJson<int?>(level),
      'learner': serializer.toJson<String?>($GamesTable.$converterlearnern.toJson(learner)),
      'withCoach': serializer.toJson<bool>(withCoach),
      'clock': serializer.toJson<String?>(clock),
      'whiteLeftMs': serializer.toJson<int?>(whiteLeftMs),
      'blackLeftMs': serializer.toJson<int?>(blackLeftMs),
      'courseId': serializer.toJson<String?>(courseId),
      'chapterId': serializer.toJson<String?>(chapterId),
      'ending': serializer.toJson<String?>($GamesTable.$converterendingn.toJson(ending)),
      'winner': serializer.toJson<String?>($GamesTable.$converterwinnern.toJson(winner)),
      'opening': serializer.toJson<String?>(opening),
      'ratingBefore': serializer.toJson<double?>(ratingBefore),
      'ratingAfter': serializer.toJson<double?>(ratingAfter),
      'ratedAs': serializer.toJson<int?>(ratedAs),
    };
  }

  SavedGame copyWith({
    int? id,
    DateTime? startedAt,
    DateTime? playedAt,
    Value<String?> startFen = const Value.absent(),
    String? moves,
    int? givenMoves,
    Value<int?> level = const Value.absent(),
    Value<Side?> learner = const Value.absent(),
    bool? withCoach,
    Value<String?> clock = const Value.absent(),
    Value<int?> whiteLeftMs = const Value.absent(),
    Value<int?> blackLeftMs = const Value.absent(),
    Value<String?> courseId = const Value.absent(),
    Value<String?> chapterId = const Value.absent(),
    Value<GameEnding?> ending = const Value.absent(),
    Value<Side?> winner = const Value.absent(),
    Value<String?> opening = const Value.absent(),
    Value<double?> ratingBefore = const Value.absent(),
    Value<double?> ratingAfter = const Value.absent(),
    Value<int?> ratedAs = const Value.absent(),
  }) => SavedGame(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    playedAt: playedAt ?? this.playedAt,
    startFen: startFen.present ? startFen.value : this.startFen,
    moves: moves ?? this.moves,
    givenMoves: givenMoves ?? this.givenMoves,
    level: level.present ? level.value : this.level,
    learner: learner.present ? learner.value : this.learner,
    withCoach: withCoach ?? this.withCoach,
    clock: clock.present ? clock.value : this.clock,
    whiteLeftMs: whiteLeftMs.present ? whiteLeftMs.value : this.whiteLeftMs,
    blackLeftMs: blackLeftMs.present ? blackLeftMs.value : this.blackLeftMs,
    courseId: courseId.present ? courseId.value : this.courseId,
    chapterId: chapterId.present ? chapterId.value : this.chapterId,
    ending: ending.present ? ending.value : this.ending,
    winner: winner.present ? winner.value : this.winner,
    opening: opening.present ? opening.value : this.opening,
    ratingBefore: ratingBefore.present ? ratingBefore.value : this.ratingBefore,
    ratingAfter: ratingAfter.present ? ratingAfter.value : this.ratingAfter,
    ratedAs: ratedAs.present ? ratedAs.value : this.ratedAs,
  );
  SavedGame copyWithCompanion(GamesCompanion data) {
    return SavedGame(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      playedAt: data.playedAt.present ? data.playedAt.value : this.playedAt,
      startFen: data.startFen.present ? data.startFen.value : this.startFen,
      moves: data.moves.present ? data.moves.value : this.moves,
      givenMoves: data.givenMoves.present ? data.givenMoves.value : this.givenMoves,
      level: data.level.present ? data.level.value : this.level,
      learner: data.learner.present ? data.learner.value : this.learner,
      withCoach: data.withCoach.present ? data.withCoach.value : this.withCoach,
      clock: data.clock.present ? data.clock.value : this.clock,
      whiteLeftMs: data.whiteLeftMs.present ? data.whiteLeftMs.value : this.whiteLeftMs,
      blackLeftMs: data.blackLeftMs.present ? data.blackLeftMs.value : this.blackLeftMs,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      chapterId: data.chapterId.present ? data.chapterId.value : this.chapterId,
      ending: data.ending.present ? data.ending.value : this.ending,
      winner: data.winner.present ? data.winner.value : this.winner,
      opening: data.opening.present ? data.opening.value : this.opening,
      ratingBefore: data.ratingBefore.present ? data.ratingBefore.value : this.ratingBefore,
      ratingAfter: data.ratingAfter.present ? data.ratingAfter.value : this.ratingAfter,
      ratedAs: data.ratedAs.present ? data.ratedAs.value : this.ratedAs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedGame(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('playedAt: $playedAt, ')
          ..write('startFen: $startFen, ')
          ..write('moves: $moves, ')
          ..write('givenMoves: $givenMoves, ')
          ..write('level: $level, ')
          ..write('learner: $learner, ')
          ..write('withCoach: $withCoach, ')
          ..write('clock: $clock, ')
          ..write('whiteLeftMs: $whiteLeftMs, ')
          ..write('blackLeftMs: $blackLeftMs, ')
          ..write('courseId: $courseId, ')
          ..write('chapterId: $chapterId, ')
          ..write('ending: $ending, ')
          ..write('winner: $winner, ')
          ..write('opening: $opening, ')
          ..write('ratingBefore: $ratingBefore, ')
          ..write('ratingAfter: $ratingAfter, ')
          ..write('ratedAs: $ratedAs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startedAt,
    playedAt,
    startFen,
    moves,
    givenMoves,
    level,
    learner,
    withCoach,
    clock,
    whiteLeftMs,
    blackLeftMs,
    courseId,
    chapterId,
    ending,
    winner,
    opening,
    ratingBefore,
    ratingAfter,
    ratedAs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedGame &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.playedAt == this.playedAt &&
          other.startFen == this.startFen &&
          other.moves == this.moves &&
          other.givenMoves == this.givenMoves &&
          other.level == this.level &&
          other.learner == this.learner &&
          other.withCoach == this.withCoach &&
          other.clock == this.clock &&
          other.whiteLeftMs == this.whiteLeftMs &&
          other.blackLeftMs == this.blackLeftMs &&
          other.courseId == this.courseId &&
          other.chapterId == this.chapterId &&
          other.ending == this.ending &&
          other.winner == this.winner &&
          other.opening == this.opening &&
          other.ratingBefore == this.ratingBefore &&
          other.ratingAfter == this.ratingAfter &&
          other.ratedAs == this.ratedAs);
}

class GamesCompanion extends UpdateCompanion<SavedGame> {
  final Value<int> id;
  final Value<DateTime> startedAt;
  final Value<DateTime> playedAt;
  final Value<String?> startFen;
  final Value<String> moves;
  final Value<int> givenMoves;
  final Value<int?> level;
  final Value<Side?> learner;
  final Value<bool> withCoach;
  final Value<String?> clock;
  final Value<int?> whiteLeftMs;
  final Value<int?> blackLeftMs;
  final Value<String?> courseId;
  final Value<String?> chapterId;
  final Value<GameEnding?> ending;
  final Value<Side?> winner;
  final Value<String?> opening;
  final Value<double?> ratingBefore;
  final Value<double?> ratingAfter;
  final Value<int?> ratedAs;
  const GamesCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.playedAt = const Value.absent(),
    this.startFen = const Value.absent(),
    this.moves = const Value.absent(),
    this.givenMoves = const Value.absent(),
    this.level = const Value.absent(),
    this.learner = const Value.absent(),
    this.withCoach = const Value.absent(),
    this.clock = const Value.absent(),
    this.whiteLeftMs = const Value.absent(),
    this.blackLeftMs = const Value.absent(),
    this.courseId = const Value.absent(),
    this.chapterId = const Value.absent(),
    this.ending = const Value.absent(),
    this.winner = const Value.absent(),
    this.opening = const Value.absent(),
    this.ratingBefore = const Value.absent(),
    this.ratingAfter = const Value.absent(),
    this.ratedAs = const Value.absent(),
  });
  GamesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startedAt,
    required DateTime playedAt,
    this.startFen = const Value.absent(),
    this.moves = const Value.absent(),
    this.givenMoves = const Value.absent(),
    this.level = const Value.absent(),
    this.learner = const Value.absent(),
    required bool withCoach,
    this.clock = const Value.absent(),
    this.whiteLeftMs = const Value.absent(),
    this.blackLeftMs = const Value.absent(),
    this.courseId = const Value.absent(),
    this.chapterId = const Value.absent(),
    this.ending = const Value.absent(),
    this.winner = const Value.absent(),
    this.opening = const Value.absent(),
    this.ratingBefore = const Value.absent(),
    this.ratingAfter = const Value.absent(),
    this.ratedAs = const Value.absent(),
  }) : startedAt = Value(startedAt),
       playedAt = Value(playedAt),
       withCoach = Value(withCoach);
  static Insertable<SavedGame> custom({
    Expression<int>? id,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? playedAt,
    Expression<String>? startFen,
    Expression<String>? moves,
    Expression<int>? givenMoves,
    Expression<int>? level,
    Expression<String>? learner,
    Expression<bool>? withCoach,
    Expression<String>? clock,
    Expression<int>? whiteLeftMs,
    Expression<int>? blackLeftMs,
    Expression<String>? courseId,
    Expression<String>? chapterId,
    Expression<String>? ending,
    Expression<String>? winner,
    Expression<String>? opening,
    Expression<double>? ratingBefore,
    Expression<double>? ratingAfter,
    Expression<int>? ratedAs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (playedAt != null) 'played_at': playedAt,
      if (startFen != null) 'start_fen': startFen,
      if (moves != null) 'moves': moves,
      if (givenMoves != null) 'given_moves': givenMoves,
      if (level != null) 'level': level,
      if (learner != null) 'learner': learner,
      if (withCoach != null) 'with_coach': withCoach,
      if (clock != null) 'clock': clock,
      if (whiteLeftMs != null) 'white_left_ms': whiteLeftMs,
      if (blackLeftMs != null) 'black_left_ms': blackLeftMs,
      if (courseId != null) 'course_id': courseId,
      if (chapterId != null) 'chapter_id': chapterId,
      if (ending != null) 'ending': ending,
      if (winner != null) 'winner': winner,
      if (opening != null) 'opening': opening,
      if (ratingBefore != null) 'rating_before': ratingBefore,
      if (ratingAfter != null) 'rating_after': ratingAfter,
      if (ratedAs != null) 'rated_as': ratedAs,
    });
  }

  GamesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startedAt,
    Value<DateTime>? playedAt,
    Value<String?>? startFen,
    Value<String>? moves,
    Value<int>? givenMoves,
    Value<int?>? level,
    Value<Side?>? learner,
    Value<bool>? withCoach,
    Value<String?>? clock,
    Value<int?>? whiteLeftMs,
    Value<int?>? blackLeftMs,
    Value<String?>? courseId,
    Value<String?>? chapterId,
    Value<GameEnding?>? ending,
    Value<Side?>? winner,
    Value<String?>? opening,
    Value<double?>? ratingBefore,
    Value<double?>? ratingAfter,
    Value<int?>? ratedAs,
  }) {
    return GamesCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      playedAt: playedAt ?? this.playedAt,
      startFen: startFen ?? this.startFen,
      moves: moves ?? this.moves,
      givenMoves: givenMoves ?? this.givenMoves,
      level: level ?? this.level,
      learner: learner ?? this.learner,
      withCoach: withCoach ?? this.withCoach,
      clock: clock ?? this.clock,
      whiteLeftMs: whiteLeftMs ?? this.whiteLeftMs,
      blackLeftMs: blackLeftMs ?? this.blackLeftMs,
      courseId: courseId ?? this.courseId,
      chapterId: chapterId ?? this.chapterId,
      ending: ending ?? this.ending,
      winner: winner ?? this.winner,
      opening: opening ?? this.opening,
      ratingBefore: ratingBefore ?? this.ratingBefore,
      ratingAfter: ratingAfter ?? this.ratingAfter,
      ratedAs: ratedAs ?? this.ratedAs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (playedAt.present) {
      map['played_at'] = Variable<DateTime>(playedAt.value);
    }
    if (startFen.present) {
      map['start_fen'] = Variable<String>(startFen.value);
    }
    if (moves.present) {
      map['moves'] = Variable<String>(moves.value);
    }
    if (givenMoves.present) {
      map['given_moves'] = Variable<int>(givenMoves.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (learner.present) {
      map['learner'] = Variable<String>($GamesTable.$converterlearnern.toSql(learner.value));
    }
    if (withCoach.present) {
      map['with_coach'] = Variable<bool>(withCoach.value);
    }
    if (clock.present) {
      map['clock'] = Variable<String>(clock.value);
    }
    if (whiteLeftMs.present) {
      map['white_left_ms'] = Variable<int>(whiteLeftMs.value);
    }
    if (blackLeftMs.present) {
      map['black_left_ms'] = Variable<int>(blackLeftMs.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<String>(courseId.value);
    }
    if (chapterId.present) {
      map['chapter_id'] = Variable<String>(chapterId.value);
    }
    if (ending.present) {
      map['ending'] = Variable<String>($GamesTable.$converterendingn.toSql(ending.value));
    }
    if (winner.present) {
      map['winner'] = Variable<String>($GamesTable.$converterwinnern.toSql(winner.value));
    }
    if (opening.present) {
      map['opening'] = Variable<String>(opening.value);
    }
    if (ratingBefore.present) {
      map['rating_before'] = Variable<double>(ratingBefore.value);
    }
    if (ratingAfter.present) {
      map['rating_after'] = Variable<double>(ratingAfter.value);
    }
    if (ratedAs.present) {
      map['rated_as'] = Variable<int>(ratedAs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GamesCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('playedAt: $playedAt, ')
          ..write('startFen: $startFen, ')
          ..write('moves: $moves, ')
          ..write('givenMoves: $givenMoves, ')
          ..write('level: $level, ')
          ..write('learner: $learner, ')
          ..write('withCoach: $withCoach, ')
          ..write('clock: $clock, ')
          ..write('whiteLeftMs: $whiteLeftMs, ')
          ..write('blackLeftMs: $blackLeftMs, ')
          ..write('courseId: $courseId, ')
          ..write('chapterId: $chapterId, ')
          ..write('ending: $ending, ')
          ..write('winner: $winner, ')
          ..write('opening: $opening, ')
          ..write('ratingBefore: $ratingBefore, ')
          ..write('ratingAfter: $ratingAfter, ')
          ..write('ratedAs: $ratedAs')
          ..write(')'))
        .toString();
  }
}

class $GameReviewsTable extends GameReviews with TableInfo<$GameReviewsTable, SavedReview> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GameReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _gameMeta = const VerificationMeta('game');
  @override
  late final GeneratedColumn<int> game = GeneratedColumn<int>(
    'game',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _evalsMeta = const VerificationMeta('evals');
  @override
  late final GeneratedColumn<String> evals = GeneratedColumn<String>(
    'evals',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [game, evals];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'game_reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedReview> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('game')) {
      context.handle(_gameMeta, game.isAcceptableOrUnknown(data['game']!, _gameMeta));
    }
    if (data.containsKey('evals')) {
      context.handle(_evalsMeta, evals.isAcceptableOrUnknown(data['evals']!, _evalsMeta));
    } else if (isInserting) {
      context.missing(_evalsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {game};
  @override
  SavedReview map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedReview(
      game: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}game'])!,
      evals: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evals'],
      )!,
    );
  }

  @override
  $GameReviewsTable createAlias(String alias) {
    return $GameReviewsTable(attachedDatabase, alias);
  }
}

class SavedReview extends DataClass implements Insertable<SavedReview> {
  final int game;

  /// A JSON list with one `PositionEval` for every position, null where it has not looked yet.
  final String evals;
  const SavedReview({required this.game, required this.evals});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['game'] = Variable<int>(game);
    map['evals'] = Variable<String>(evals);
    return map;
  }

  GameReviewsCompanion toCompanion(bool nullToAbsent) {
    return GameReviewsCompanion(game: Value(game), evals: Value(evals));
  }

  factory SavedReview.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedReview(
      game: serializer.fromJson<int>(json['game']),
      evals: serializer.fromJson<String>(json['evals']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'game': serializer.toJson<int>(game),
      'evals': serializer.toJson<String>(evals),
    };
  }

  SavedReview copyWith({int? game, String? evals}) =>
      SavedReview(game: game ?? this.game, evals: evals ?? this.evals);
  SavedReview copyWithCompanion(GameReviewsCompanion data) {
    return SavedReview(
      game: data.game.present ? data.game.value : this.game,
      evals: data.evals.present ? data.evals.value : this.evals,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedReview(')
          ..write('game: $game, ')
          ..write('evals: $evals')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(game, evals);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedReview && other.game == this.game && other.evals == this.evals);
}

class GameReviewsCompanion extends UpdateCompanion<SavedReview> {
  final Value<int> game;
  final Value<String> evals;
  const GameReviewsCompanion({this.game = const Value.absent(), this.evals = const Value.absent()});
  GameReviewsCompanion.insert({this.game = const Value.absent(), required String evals})
    : evals = Value(evals);
  static Insertable<SavedReview> custom({Expression<int>? game, Expression<String>? evals}) {
    return RawValuesInsertable({if (game != null) 'game': game, if (evals != null) 'evals': evals});
  }

  GameReviewsCompanion copyWith({Value<int>? game, Value<String>? evals}) {
    return GameReviewsCompanion(game: game ?? this.game, evals: evals ?? this.evals);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (game.present) {
      map['game'] = Variable<int>(game.value);
    }
    if (evals.present) {
      map['evals'] = Variable<String>(evals.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GameReviewsCompanion(')
          ..write('game: $game, ')
          ..write('evals: $evals')
          ..write(')'))
        .toString();
  }
}

class $MistakesTable extends Mistakes with TableInfo<$MistakesTable, Mistake> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MistakesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gameMeta = const VerificationMeta('game');
  @override
  late final GeneratedColumn<int> game = GeneratedColumn<int>(
    'game',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plyMeta = const VerificationMeta('ply');
  @override
  late final GeneratedColumn<int> ply = GeneratedColumn<int>(
    'ply',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fenMeta = const VerificationMeta('fen');
  @override
  late final GeneratedColumn<String> fen = GeneratedColumn<String>(
    'fen',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastMoveMeta = const VerificationMeta('lastMove');
  @override
  late final GeneratedColumn<String> lastMove = GeneratedColumn<String>(
    'last_move',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Role?, String> lastTaken = GeneratedColumn<String>(
    'last_taken',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Role?>($MistakesTable.$converterlastTakenn);
  static const VerificationMeta _playedMeta = const VerificationMeta('played');
  @override
  late final GeneratedColumn<String> played = GeneratedColumn<String>(
    'played',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beforeMeta = const VerificationMeta('before');
  @override
  late final GeneratedColumn<String> before = GeneratedColumn<String>(
    'before',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _afterMeta = const VerificationMeta('after');
  @override
  late final GeneratedColumn<String> after = GeneratedColumn<String>(
    'after',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueMeta = const VerificationMeta('due');
  @override
  late final GeneratedColumn<DateTime> due = GeneratedColumn<DateTime>(
    'due',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    game,
    ply,
    fen,
    lastMove,
    lastTaken,
    played,
    before,
    after,
    state,
    due,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mistakes';
  @override
  VerificationContext validateIntegrity(Insertable<Mistake> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('game')) {
      context.handle(_gameMeta, game.isAcceptableOrUnknown(data['game']!, _gameMeta));
    } else if (isInserting) {
      context.missing(_gameMeta);
    }
    if (data.containsKey('ply')) {
      context.handle(_plyMeta, ply.isAcceptableOrUnknown(data['ply']!, _plyMeta));
    } else if (isInserting) {
      context.missing(_plyMeta);
    }
    if (data.containsKey('fen')) {
      context.handle(_fenMeta, fen.isAcceptableOrUnknown(data['fen']!, _fenMeta));
    } else if (isInserting) {
      context.missing(_fenMeta);
    }
    if (data.containsKey('last_move')) {
      context.handle(
        _lastMoveMeta,
        lastMove.isAcceptableOrUnknown(data['last_move']!, _lastMoveMeta),
      );
    }
    if (data.containsKey('played')) {
      context.handle(_playedMeta, played.isAcceptableOrUnknown(data['played']!, _playedMeta));
    } else if (isInserting) {
      context.missing(_playedMeta);
    }
    if (data.containsKey('before')) {
      context.handle(_beforeMeta, before.isAcceptableOrUnknown(data['before']!, _beforeMeta));
    } else if (isInserting) {
      context.missing(_beforeMeta);
    }
    if (data.containsKey('after')) {
      context.handle(_afterMeta, after.isAcceptableOrUnknown(data['after']!, _afterMeta));
    } else if (isInserting) {
      context.missing(_afterMeta);
    }
    if (data.containsKey('state')) {
      context.handle(_stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('due')) {
      context.handle(_dueMeta, due.isAcceptableOrUnknown(data['due']!, _dueMeta));
    } else if (isInserting) {
      context.missing(_dueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Mistake map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Mistake(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      game: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}game'])!,
      ply: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}ply'])!,
      fen: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}fen'])!,
      lastMove: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_move'],
      ),
      lastTaken: $MistakesTable.$converterlastTakenn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}last_taken'],
        ),
      ),
      played: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}played'],
      )!,
      before: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}before'],
      )!,
      after: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}after'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      due: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}due'])!,
    );
  }

  @override
  $MistakesTable createAlias(String alias) {
    return $MistakesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Role, String, String> $converterlastTaken =
      const EnumNameConverter<Role>(Role.values);
  static JsonTypeConverter2<Role?, String?, String?> $converterlastTakenn =
      JsonTypeConverter2.asNullable($converterlastTaken);
}

class Mistake extends DataClass implements Insertable<Mistake> {
  /// `side|position`, so that the same mistake made twice is one exercise.
  final String id;
  final int game;
  final int ply;
  final String fen;

  /// The opponent's move that led here, if there was one.
  final String? lastMove;

  /// What the learner was still behind in the exchange that move belongs to, from `stillLost`.
  final Role? lastTaken;
  final String played;

  /// `PositionEval`s before and after the mistake, as JSON.
  final String before;
  final String after;
  final String state;
  final DateTime due;
  const Mistake({
    required this.id,
    required this.game,
    required this.ply,
    required this.fen,
    this.lastMove,
    this.lastTaken,
    required this.played,
    required this.before,
    required this.after,
    required this.state,
    required this.due,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['game'] = Variable<int>(game);
    map['ply'] = Variable<int>(ply);
    map['fen'] = Variable<String>(fen);
    if (!nullToAbsent || lastMove != null) {
      map['last_move'] = Variable<String>(lastMove);
    }
    if (!nullToAbsent || lastTaken != null) {
      map['last_taken'] = Variable<String>($MistakesTable.$converterlastTakenn.toSql(lastTaken));
    }
    map['played'] = Variable<String>(played);
    map['before'] = Variable<String>(before);
    map['after'] = Variable<String>(after);
    map['state'] = Variable<String>(state);
    map['due'] = Variable<DateTime>(due);
    return map;
  }

  MistakesCompanion toCompanion(bool nullToAbsent) {
    return MistakesCompanion(
      id: Value(id),
      game: Value(game),
      ply: Value(ply),
      fen: Value(fen),
      lastMove: lastMove == null && nullToAbsent ? const Value.absent() : Value(lastMove),
      lastTaken: lastTaken == null && nullToAbsent ? const Value.absent() : Value(lastTaken),
      played: Value(played),
      before: Value(before),
      after: Value(after),
      state: Value(state),
      due: Value(due),
    );
  }

  factory Mistake.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Mistake(
      id: serializer.fromJson<String>(json['id']),
      game: serializer.fromJson<int>(json['game']),
      ply: serializer.fromJson<int>(json['ply']),
      fen: serializer.fromJson<String>(json['fen']),
      lastMove: serializer.fromJson<String?>(json['lastMove']),
      lastTaken: $MistakesTable.$converterlastTakenn.fromJson(
        serializer.fromJson<String?>(json['lastTaken']),
      ),
      played: serializer.fromJson<String>(json['played']),
      before: serializer.fromJson<String>(json['before']),
      after: serializer.fromJson<String>(json['after']),
      state: serializer.fromJson<String>(json['state']),
      due: serializer.fromJson<DateTime>(json['due']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'game': serializer.toJson<int>(game),
      'ply': serializer.toJson<int>(ply),
      'fen': serializer.toJson<String>(fen),
      'lastMove': serializer.toJson<String?>(lastMove),
      'lastTaken': serializer.toJson<String?>(
        $MistakesTable.$converterlastTakenn.toJson(lastTaken),
      ),
      'played': serializer.toJson<String>(played),
      'before': serializer.toJson<String>(before),
      'after': serializer.toJson<String>(after),
      'state': serializer.toJson<String>(state),
      'due': serializer.toJson<DateTime>(due),
    };
  }

  Mistake copyWith({
    String? id,
    int? game,
    int? ply,
    String? fen,
    Value<String?> lastMove = const Value.absent(),
    Value<Role?> lastTaken = const Value.absent(),
    String? played,
    String? before,
    String? after,
    String? state,
    DateTime? due,
  }) => Mistake(
    id: id ?? this.id,
    game: game ?? this.game,
    ply: ply ?? this.ply,
    fen: fen ?? this.fen,
    lastMove: lastMove.present ? lastMove.value : this.lastMove,
    lastTaken: lastTaken.present ? lastTaken.value : this.lastTaken,
    played: played ?? this.played,
    before: before ?? this.before,
    after: after ?? this.after,
    state: state ?? this.state,
    due: due ?? this.due,
  );
  Mistake copyWithCompanion(MistakesCompanion data) {
    return Mistake(
      id: data.id.present ? data.id.value : this.id,
      game: data.game.present ? data.game.value : this.game,
      ply: data.ply.present ? data.ply.value : this.ply,
      fen: data.fen.present ? data.fen.value : this.fen,
      lastMove: data.lastMove.present ? data.lastMove.value : this.lastMove,
      lastTaken: data.lastTaken.present ? data.lastTaken.value : this.lastTaken,
      played: data.played.present ? data.played.value : this.played,
      before: data.before.present ? data.before.value : this.before,
      after: data.after.present ? data.after.value : this.after,
      state: data.state.present ? data.state.value : this.state,
      due: data.due.present ? data.due.value : this.due,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Mistake(')
          ..write('id: $id, ')
          ..write('game: $game, ')
          ..write('ply: $ply, ')
          ..write('fen: $fen, ')
          ..write('lastMove: $lastMove, ')
          ..write('lastTaken: $lastTaken, ')
          ..write('played: $played, ')
          ..write('before: $before, ')
          ..write('after: $after, ')
          ..write('state: $state, ')
          ..write('due: $due')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, game, ply, fen, lastMove, lastTaken, played, before, after, state, due);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Mistake &&
          other.id == this.id &&
          other.game == this.game &&
          other.ply == this.ply &&
          other.fen == this.fen &&
          other.lastMove == this.lastMove &&
          other.lastTaken == this.lastTaken &&
          other.played == this.played &&
          other.before == this.before &&
          other.after == this.after &&
          other.state == this.state &&
          other.due == this.due);
}

class MistakesCompanion extends UpdateCompanion<Mistake> {
  final Value<String> id;
  final Value<int> game;
  final Value<int> ply;
  final Value<String> fen;
  final Value<String?> lastMove;
  final Value<Role?> lastTaken;
  final Value<String> played;
  final Value<String> before;
  final Value<String> after;
  final Value<String> state;
  final Value<DateTime> due;
  final Value<int> rowid;
  const MistakesCompanion({
    this.id = const Value.absent(),
    this.game = const Value.absent(),
    this.ply = const Value.absent(),
    this.fen = const Value.absent(),
    this.lastMove = const Value.absent(),
    this.lastTaken = const Value.absent(),
    this.played = const Value.absent(),
    this.before = const Value.absent(),
    this.after = const Value.absent(),
    this.state = const Value.absent(),
    this.due = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MistakesCompanion.insert({
    required String id,
    required int game,
    required int ply,
    required String fen,
    this.lastMove = const Value.absent(),
    this.lastTaken = const Value.absent(),
    required String played,
    required String before,
    required String after,
    required String state,
    required DateTime due,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       game = Value(game),
       ply = Value(ply),
       fen = Value(fen),
       played = Value(played),
       before = Value(before),
       after = Value(after),
       state = Value(state),
       due = Value(due);
  static Insertable<Mistake> custom({
    Expression<String>? id,
    Expression<int>? game,
    Expression<int>? ply,
    Expression<String>? fen,
    Expression<String>? lastMove,
    Expression<String>? lastTaken,
    Expression<String>? played,
    Expression<String>? before,
    Expression<String>? after,
    Expression<String>? state,
    Expression<DateTime>? due,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (game != null) 'game': game,
      if (ply != null) 'ply': ply,
      if (fen != null) 'fen': fen,
      if (lastMove != null) 'last_move': lastMove,
      if (lastTaken != null) 'last_taken': lastTaken,
      if (played != null) 'played': played,
      if (before != null) 'before': before,
      if (after != null) 'after': after,
      if (state != null) 'state': state,
      if (due != null) 'due': due,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MistakesCompanion copyWith({
    Value<String>? id,
    Value<int>? game,
    Value<int>? ply,
    Value<String>? fen,
    Value<String?>? lastMove,
    Value<Role?>? lastTaken,
    Value<String>? played,
    Value<String>? before,
    Value<String>? after,
    Value<String>? state,
    Value<DateTime>? due,
    Value<int>? rowid,
  }) {
    return MistakesCompanion(
      id: id ?? this.id,
      game: game ?? this.game,
      ply: ply ?? this.ply,
      fen: fen ?? this.fen,
      lastMove: lastMove ?? this.lastMove,
      lastTaken: lastTaken ?? this.lastTaken,
      played: played ?? this.played,
      before: before ?? this.before,
      after: after ?? this.after,
      state: state ?? this.state,
      due: due ?? this.due,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (game.present) {
      map['game'] = Variable<int>(game.value);
    }
    if (ply.present) {
      map['ply'] = Variable<int>(ply.value);
    }
    if (fen.present) {
      map['fen'] = Variable<String>(fen.value);
    }
    if (lastMove.present) {
      map['last_move'] = Variable<String>(lastMove.value);
    }
    if (lastTaken.present) {
      map['last_taken'] = Variable<String>(
        $MistakesTable.$converterlastTakenn.toSql(lastTaken.value),
      );
    }
    if (played.present) {
      map['played'] = Variable<String>(played.value);
    }
    if (before.present) {
      map['before'] = Variable<String>(before.value);
    }
    if (after.present) {
      map['after'] = Variable<String>(after.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (due.present) {
      map['due'] = Variable<DateTime>(due.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MistakesCompanion(')
          ..write('id: $id, ')
          ..write('game: $game, ')
          ..write('ply: $ply, ')
          ..write('fen: $fen, ')
          ..write('lastMove: $lastMove, ')
          ..write('lastTaken: $lastTaken, ')
          ..write('played: $played, ')
          ..write('before: $before, ')
          ..write('after: $after, ')
          ..write('state: $state, ')
          ..write('due: $due, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LessonResultsTable extends LessonResults with TableInfo<$LessonResultsTable, LessonResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LessonResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _lessonMeta = const VerificationMeta('lesson');
  @override
  late final GeneratedColumn<String> lesson = GeneratedColumn<String>(
    'lesson',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mistakesMeta = const VerificationMeta('mistakes');
  @override
  late final GeneratedColumn<int> mistakes = GeneratedColumn<int>(
    'mistakes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [lesson, at, mistakes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lesson_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<LessonResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('lesson')) {
      context.handle(_lessonMeta, lesson.isAcceptableOrUnknown(data['lesson']!, _lessonMeta));
    } else if (isInserting) {
      context.missing(_lessonMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('mistakes')) {
      context.handle(
        _mistakesMeta,
        mistakes.isAcceptableOrUnknown(data['mistakes']!, _mistakesMeta),
      );
    } else if (isInserting) {
      context.missing(_mistakesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lesson};
  @override
  LessonResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LessonResult(
      lesson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lesson'],
      )!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      mistakes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mistakes'],
      )!,
    );
  }

  @override
  $LessonResultsTable createAlias(String alias) {
    return $LessonResultsTable(attachedDatabase, alias);
  }
}

class LessonResult extends DataClass implements Insertable<LessonResult> {
  final String lesson;

  /// When it was finished for the first time.
  final DateTime at;

  /// The fewest wrong answers it was ever finished with.
  final int mistakes;
  const LessonResult({required this.lesson, required this.at, required this.mistakes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['lesson'] = Variable<String>(lesson);
    map['at'] = Variable<DateTime>(at);
    map['mistakes'] = Variable<int>(mistakes);
    return map;
  }

  LessonResultsCompanion toCompanion(bool nullToAbsent) {
    return LessonResultsCompanion(lesson: Value(lesson), at: Value(at), mistakes: Value(mistakes));
  }

  factory LessonResult.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LessonResult(
      lesson: serializer.fromJson<String>(json['lesson']),
      at: serializer.fromJson<DateTime>(json['at']),
      mistakes: serializer.fromJson<int>(json['mistakes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lesson': serializer.toJson<String>(lesson),
      'at': serializer.toJson<DateTime>(at),
      'mistakes': serializer.toJson<int>(mistakes),
    };
  }

  LessonResult copyWith({String? lesson, DateTime? at, int? mistakes}) => LessonResult(
    lesson: lesson ?? this.lesson,
    at: at ?? this.at,
    mistakes: mistakes ?? this.mistakes,
  );
  LessonResult copyWithCompanion(LessonResultsCompanion data) {
    return LessonResult(
      lesson: data.lesson.present ? data.lesson.value : this.lesson,
      at: data.at.present ? data.at.value : this.at,
      mistakes: data.mistakes.present ? data.mistakes.value : this.mistakes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LessonResult(')
          ..write('lesson: $lesson, ')
          ..write('at: $at, ')
          ..write('mistakes: $mistakes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(lesson, at, mistakes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LessonResult &&
          other.lesson == this.lesson &&
          other.at == this.at &&
          other.mistakes == this.mistakes);
}

class LessonResultsCompanion extends UpdateCompanion<LessonResult> {
  final Value<String> lesson;
  final Value<DateTime> at;
  final Value<int> mistakes;
  final Value<int> rowid;
  const LessonResultsCompanion({
    this.lesson = const Value.absent(),
    this.at = const Value.absent(),
    this.mistakes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LessonResultsCompanion.insert({
    required String lesson,
    required DateTime at,
    required int mistakes,
    this.rowid = const Value.absent(),
  }) : lesson = Value(lesson),
       at = Value(at),
       mistakes = Value(mistakes);
  static Insertable<LessonResult> custom({
    Expression<String>? lesson,
    Expression<DateTime>? at,
    Expression<int>? mistakes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (lesson != null) 'lesson': lesson,
      if (at != null) 'at': at,
      if (mistakes != null) 'mistakes': mistakes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LessonResultsCompanion copyWith({
    Value<String>? lesson,
    Value<DateTime>? at,
    Value<int>? mistakes,
    Value<int>? rowid,
  }) {
    return LessonResultsCompanion(
      lesson: lesson ?? this.lesson,
      at: at ?? this.at,
      mistakes: mistakes ?? this.mistakes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lesson.present) {
      map['lesson'] = Variable<String>(lesson.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (mistakes.present) {
      map['mistakes'] = Variable<int>(mistakes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LessonResultsCompanion(')
          ..write('lesson: $lesson, ')
          ..write('at: $at, ')
          ..write('mistakes: $mistakes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReplaysTable extends Replays with TableInfo<$ReplaysTable, Replay> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReplaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, at];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'replays';
  @override
  VerificationContext validateIntegrity(Insertable<Replay> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Replay map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Replay(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
    );
  }

  @override
  $ReplaysTable createAlias(String alias) {
    return $ReplaysTable(attachedDatabase, alias);
  }
}

class Replay extends DataClass implements Insertable<Replay> {
  final int id;
  final DateTime at;
  const Replay({required this.id, required this.at});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['at'] = Variable<DateTime>(at);
    return map;
  }

  ReplaysCompanion toCompanion(bool nullToAbsent) {
    return ReplaysCompanion(id: Value(id), at: Value(at));
  }

  factory Replay.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Replay(
      id: serializer.fromJson<int>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'at': serializer.toJson<DateTime>(at),
    };
  }

  Replay copyWith({int? id, DateTime? at}) => Replay(id: id ?? this.id, at: at ?? this.at);
  Replay copyWithCompanion(ReplaysCompanion data) {
    return Replay(
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Replay(')
          ..write('id: $id, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, at);
  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Replay && other.id == this.id && other.at == this.at);
}

class ReplaysCompanion extends UpdateCompanion<Replay> {
  final Value<int> id;
  final Value<DateTime> at;
  const ReplaysCompanion({this.id = const Value.absent(), this.at = const Value.absent()});
  ReplaysCompanion.insert({this.id = const Value.absent(), required DateTime at}) : at = Value(at);
  static Insertable<Replay> custom({Expression<int>? id, Expression<DateTime>? at}) {
    return RawValuesInsertable({if (id != null) 'id': id, if (at != null) 'at': at});
  }

  ReplaysCompanion copyWith({Value<int>? id, Value<DateTime>? at}) {
    return ReplaysCompanion(id: id ?? this.id, at: at ?? this.at);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReplaysCompanion(')
          ..write('id: $id, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }
}

class $PuzzleAttemptsTable extends PuzzleAttempts
    with TableInfo<$PuzzleAttemptsTable, PuzzleAttempt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PuzzleAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _puzzleMeta = const VerificationMeta('puzzle');
  @override
  late final GeneratedColumn<String> puzzle = GeneratedColumn<String>(
    'puzzle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctMeta = const VerificationMeta('correct');
  @override
  late final GeneratedColumn<bool> correct = GeneratedColumn<bool>(
    'correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("correct" IN (0, 1))'),
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tookMsMeta = const VerificationMeta('tookMs');
  @override
  late final GeneratedColumn<int> tookMs = GeneratedColumn<int>(
    'took_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratingAfterMeta = const VerificationMeta('ratingAfter');
  @override
  late final GeneratedColumn<double> ratingAfter = GeneratedColumn<double>(
    'rating_after',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, puzzle, at, correct, mode, tookMs, ratingAfter];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'puzzle_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<PuzzleAttempt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('puzzle')) {
      context.handle(_puzzleMeta, puzzle.isAcceptableOrUnknown(data['puzzle']!, _puzzleMeta));
    } else if (isInserting) {
      context.missing(_puzzleMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('correct')) {
      context.handle(_correctMeta, correct.isAcceptableOrUnknown(data['correct']!, _correctMeta));
    } else if (isInserting) {
      context.missing(_correctMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(_modeMeta, mode.isAcceptableOrUnknown(data['mode']!, _modeMeta));
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('took_ms')) {
      context.handle(_tookMsMeta, tookMs.isAcceptableOrUnknown(data['took_ms']!, _tookMsMeta));
    } else if (isInserting) {
      context.missing(_tookMsMeta);
    }
    if (data.containsKey('rating_after')) {
      context.handle(
        _ratingAfterMeta,
        ratingAfter.isAcceptableOrUnknown(data['rating_after']!, _ratingAfterMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PuzzleAttempt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PuzzleAttempt(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      puzzle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}puzzle'],
      )!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      correct: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}correct'],
      )!,
      mode: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}mode'])!,
      tookMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}took_ms'],
      )!,
      ratingAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating_after'],
      ),
    );
  }

  @override
  $PuzzleAttemptsTable createAlias(String alias) {
    return $PuzzleAttemptsTable(attachedDatabase, alias);
  }
}

class PuzzleAttempt extends DataClass implements Insertable<PuzzleAttempt> {
  final int id;

  /// Its Lichess code. Row numbers change whenever the bundled database is built again.
  final String puzzle;
  final DateTime at;

  /// Solved without a wrong move or a hint.
  final bool correct;

  /// A `PuzzleMode` name.
  final String mode;
  final int tookMs;

  /// The learner's puzzle rating afterwards. Null when the puzzle did not count for it.
  final double? ratingAfter;
  const PuzzleAttempt({
    required this.id,
    required this.puzzle,
    required this.at,
    required this.correct,
    required this.mode,
    required this.tookMs,
    this.ratingAfter,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['puzzle'] = Variable<String>(puzzle);
    map['at'] = Variable<DateTime>(at);
    map['correct'] = Variable<bool>(correct);
    map['mode'] = Variable<String>(mode);
    map['took_ms'] = Variable<int>(tookMs);
    if (!nullToAbsent || ratingAfter != null) {
      map['rating_after'] = Variable<double>(ratingAfter);
    }
    return map;
  }

  PuzzleAttemptsCompanion toCompanion(bool nullToAbsent) {
    return PuzzleAttemptsCompanion(
      id: Value(id),
      puzzle: Value(puzzle),
      at: Value(at),
      correct: Value(correct),
      mode: Value(mode),
      tookMs: Value(tookMs),
      ratingAfter: ratingAfter == null && nullToAbsent ? const Value.absent() : Value(ratingAfter),
    );
  }

  factory PuzzleAttempt.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PuzzleAttempt(
      id: serializer.fromJson<int>(json['id']),
      puzzle: serializer.fromJson<String>(json['puzzle']),
      at: serializer.fromJson<DateTime>(json['at']),
      correct: serializer.fromJson<bool>(json['correct']),
      mode: serializer.fromJson<String>(json['mode']),
      tookMs: serializer.fromJson<int>(json['tookMs']),
      ratingAfter: serializer.fromJson<double?>(json['ratingAfter']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'puzzle': serializer.toJson<String>(puzzle),
      'at': serializer.toJson<DateTime>(at),
      'correct': serializer.toJson<bool>(correct),
      'mode': serializer.toJson<String>(mode),
      'tookMs': serializer.toJson<int>(tookMs),
      'ratingAfter': serializer.toJson<double?>(ratingAfter),
    };
  }

  PuzzleAttempt copyWith({
    int? id,
    String? puzzle,
    DateTime? at,
    bool? correct,
    String? mode,
    int? tookMs,
    Value<double?> ratingAfter = const Value.absent(),
  }) => PuzzleAttempt(
    id: id ?? this.id,
    puzzle: puzzle ?? this.puzzle,
    at: at ?? this.at,
    correct: correct ?? this.correct,
    mode: mode ?? this.mode,
    tookMs: tookMs ?? this.tookMs,
    ratingAfter: ratingAfter.present ? ratingAfter.value : this.ratingAfter,
  );
  PuzzleAttempt copyWithCompanion(PuzzleAttemptsCompanion data) {
    return PuzzleAttempt(
      id: data.id.present ? data.id.value : this.id,
      puzzle: data.puzzle.present ? data.puzzle.value : this.puzzle,
      at: data.at.present ? data.at.value : this.at,
      correct: data.correct.present ? data.correct.value : this.correct,
      mode: data.mode.present ? data.mode.value : this.mode,
      tookMs: data.tookMs.present ? data.tookMs.value : this.tookMs,
      ratingAfter: data.ratingAfter.present ? data.ratingAfter.value : this.ratingAfter,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PuzzleAttempt(')
          ..write('id: $id, ')
          ..write('puzzle: $puzzle, ')
          ..write('at: $at, ')
          ..write('correct: $correct, ')
          ..write('mode: $mode, ')
          ..write('tookMs: $tookMs, ')
          ..write('ratingAfter: $ratingAfter')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, puzzle, at, correct, mode, tookMs, ratingAfter);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PuzzleAttempt &&
          other.id == this.id &&
          other.puzzle == this.puzzle &&
          other.at == this.at &&
          other.correct == this.correct &&
          other.mode == this.mode &&
          other.tookMs == this.tookMs &&
          other.ratingAfter == this.ratingAfter);
}

class PuzzleAttemptsCompanion extends UpdateCompanion<PuzzleAttempt> {
  final Value<int> id;
  final Value<String> puzzle;
  final Value<DateTime> at;
  final Value<bool> correct;
  final Value<String> mode;
  final Value<int> tookMs;
  final Value<double?> ratingAfter;
  const PuzzleAttemptsCompanion({
    this.id = const Value.absent(),
    this.puzzle = const Value.absent(),
    this.at = const Value.absent(),
    this.correct = const Value.absent(),
    this.mode = const Value.absent(),
    this.tookMs = const Value.absent(),
    this.ratingAfter = const Value.absent(),
  });
  PuzzleAttemptsCompanion.insert({
    this.id = const Value.absent(),
    required String puzzle,
    required DateTime at,
    required bool correct,
    required String mode,
    required int tookMs,
    this.ratingAfter = const Value.absent(),
  }) : puzzle = Value(puzzle),
       at = Value(at),
       correct = Value(correct),
       mode = Value(mode),
       tookMs = Value(tookMs);
  static Insertable<PuzzleAttempt> custom({
    Expression<int>? id,
    Expression<String>? puzzle,
    Expression<DateTime>? at,
    Expression<bool>? correct,
    Expression<String>? mode,
    Expression<int>? tookMs,
    Expression<double>? ratingAfter,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (puzzle != null) 'puzzle': puzzle,
      if (at != null) 'at': at,
      if (correct != null) 'correct': correct,
      if (mode != null) 'mode': mode,
      if (tookMs != null) 'took_ms': tookMs,
      if (ratingAfter != null) 'rating_after': ratingAfter,
    });
  }

  PuzzleAttemptsCompanion copyWith({
    Value<int>? id,
    Value<String>? puzzle,
    Value<DateTime>? at,
    Value<bool>? correct,
    Value<String>? mode,
    Value<int>? tookMs,
    Value<double?>? ratingAfter,
  }) {
    return PuzzleAttemptsCompanion(
      id: id ?? this.id,
      puzzle: puzzle ?? this.puzzle,
      at: at ?? this.at,
      correct: correct ?? this.correct,
      mode: mode ?? this.mode,
      tookMs: tookMs ?? this.tookMs,
      ratingAfter: ratingAfter ?? this.ratingAfter,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (puzzle.present) {
      map['puzzle'] = Variable<String>(puzzle.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (correct.present) {
      map['correct'] = Variable<bool>(correct.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (tookMs.present) {
      map['took_ms'] = Variable<int>(tookMs.value);
    }
    if (ratingAfter.present) {
      map['rating_after'] = Variable<double>(ratingAfter.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PuzzleAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('puzzle: $puzzle, ')
          ..write('at: $at, ')
          ..write('correct: $correct, ')
          ..write('mode: $mode, ')
          ..write('tookMs: $tookMs, ')
          ..write('ratingAfter: $ratingAfter')
          ..write(')'))
        .toString();
  }
}

class $PuzzleCardsTable extends PuzzleCards with TableInfo<$PuzzleCardsTable, PuzzleCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PuzzleCardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _puzzleMeta = const VerificationMeta('puzzle');
  @override
  late final GeneratedColumn<String> puzzle = GeneratedColumn<String>(
    'puzzle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueMeta = const VerificationMeta('due');
  @override
  late final GeneratedColumn<DateTime> due = GeneratedColumn<DateTime>(
    'due',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [puzzle, state, due];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'puzzle_cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<PuzzleCard> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('puzzle')) {
      context.handle(_puzzleMeta, puzzle.isAcceptableOrUnknown(data['puzzle']!, _puzzleMeta));
    } else if (isInserting) {
      context.missing(_puzzleMeta);
    }
    if (data.containsKey('state')) {
      context.handle(_stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('due')) {
      context.handle(_dueMeta, due.isAcceptableOrUnknown(data['due']!, _dueMeta));
    } else if (isInserting) {
      context.missing(_dueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {puzzle};
  @override
  PuzzleCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PuzzleCard(
      puzzle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}puzzle'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      due: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}due'])!,
    );
  }

  @override
  $PuzzleCardsTable createAlias(String alias) {
    return $PuzzleCardsTable(attachedDatabase, alias);
  }
}

class PuzzleCard extends DataClass implements Insertable<PuzzleCard> {
  final String puzzle;
  final String state;
  final DateTime due;
  const PuzzleCard({required this.puzzle, required this.state, required this.due});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['puzzle'] = Variable<String>(puzzle);
    map['state'] = Variable<String>(state);
    map['due'] = Variable<DateTime>(due);
    return map;
  }

  PuzzleCardsCompanion toCompanion(bool nullToAbsent) {
    return PuzzleCardsCompanion(puzzle: Value(puzzle), state: Value(state), due: Value(due));
  }

  factory PuzzleCard.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PuzzleCard(
      puzzle: serializer.fromJson<String>(json['puzzle']),
      state: serializer.fromJson<String>(json['state']),
      due: serializer.fromJson<DateTime>(json['due']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'puzzle': serializer.toJson<String>(puzzle),
      'state': serializer.toJson<String>(state),
      'due': serializer.toJson<DateTime>(due),
    };
  }

  PuzzleCard copyWith({String? puzzle, String? state, DateTime? due}) =>
      PuzzleCard(puzzle: puzzle ?? this.puzzle, state: state ?? this.state, due: due ?? this.due);
  PuzzleCard copyWithCompanion(PuzzleCardsCompanion data) {
    return PuzzleCard(
      puzzle: data.puzzle.present ? data.puzzle.value : this.puzzle,
      state: data.state.present ? data.state.value : this.state,
      due: data.due.present ? data.due.value : this.due,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PuzzleCard(')
          ..write('puzzle: $puzzle, ')
          ..write('state: $state, ')
          ..write('due: $due')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(puzzle, state, due);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PuzzleCard &&
          other.puzzle == this.puzzle &&
          other.state == this.state &&
          other.due == this.due);
}

class PuzzleCardsCompanion extends UpdateCompanion<PuzzleCard> {
  final Value<String> puzzle;
  final Value<String> state;
  final Value<DateTime> due;
  final Value<int> rowid;
  const PuzzleCardsCompanion({
    this.puzzle = const Value.absent(),
    this.state = const Value.absent(),
    this.due = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PuzzleCardsCompanion.insert({
    required String puzzle,
    required String state,
    required DateTime due,
    this.rowid = const Value.absent(),
  }) : puzzle = Value(puzzle),
       state = Value(state),
       due = Value(due);
  static Insertable<PuzzleCard> custom({
    Expression<String>? puzzle,
    Expression<String>? state,
    Expression<DateTime>? due,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (puzzle != null) 'puzzle': puzzle,
      if (state != null) 'state': state,
      if (due != null) 'due': due,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PuzzleCardsCompanion copyWith({
    Value<String>? puzzle,
    Value<String>? state,
    Value<DateTime>? due,
    Value<int>? rowid,
  }) {
    return PuzzleCardsCompanion(
      puzzle: puzzle ?? this.puzzle,
      state: state ?? this.state,
      due: due ?? this.due,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (puzzle.present) {
      map['puzzle'] = Variable<String>(puzzle.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (due.present) {
      map['due'] = Variable<DateTime>(due.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PuzzleCardsCompanion(')
          ..write('puzzle: $puzzle, ')
          ..write('state: $state, ')
          ..write('due: $due, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EndgameResultsTable extends EndgameResults
    with TableInfo<$EndgameResultsTable, EndgameResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EndgameResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _endgameMeta = const VerificationMeta('endgame');
  @override
  late final GeneratedColumn<String> endgame = GeneratedColumn<String>(
    'endgame',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _movesMeta = const VerificationMeta('moves');
  @override
  late final GeneratedColumn<int> moves = GeneratedColumn<int>(
    'moves',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [endgame, at, moves];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'endgame_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<EndgameResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('endgame')) {
      context.handle(_endgameMeta, endgame.isAcceptableOrUnknown(data['endgame']!, _endgameMeta));
    } else if (isInserting) {
      context.missing(_endgameMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('moves')) {
      context.handle(_movesMeta, moves.isAcceptableOrUnknown(data['moves']!, _movesMeta));
    } else if (isInserting) {
      context.missing(_movesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {endgame};
  @override
  EndgameResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EndgameResult(
      endgame: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}endgame'],
      )!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      moves: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}moves'])!,
    );
  }

  @override
  $EndgameResultsTable createAlias(String alias) {
    return $EndgameResultsTable(attachedDatabase, alias);
  }
}

class EndgameResult extends DataClass implements Insertable<EndgameResult> {
  /// The lesson it belongs to and the number of the step, such as `first-skills-queen/5`.
  final String endgame;
  final DateTime at;

  /// The fewest moves it was ever done in.
  final int moves;
  const EndgameResult({required this.endgame, required this.at, required this.moves});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['endgame'] = Variable<String>(endgame);
    map['at'] = Variable<DateTime>(at);
    map['moves'] = Variable<int>(moves);
    return map;
  }

  EndgameResultsCompanion toCompanion(bool nullToAbsent) {
    return EndgameResultsCompanion(endgame: Value(endgame), at: Value(at), moves: Value(moves));
  }

  factory EndgameResult.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EndgameResult(
      endgame: serializer.fromJson<String>(json['endgame']),
      at: serializer.fromJson<DateTime>(json['at']),
      moves: serializer.fromJson<int>(json['moves']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'endgame': serializer.toJson<String>(endgame),
      'at': serializer.toJson<DateTime>(at),
      'moves': serializer.toJson<int>(moves),
    };
  }

  EndgameResult copyWith({String? endgame, DateTime? at, int? moves}) => EndgameResult(
    endgame: endgame ?? this.endgame,
    at: at ?? this.at,
    moves: moves ?? this.moves,
  );
  EndgameResult copyWithCompanion(EndgameResultsCompanion data) {
    return EndgameResult(
      endgame: data.endgame.present ? data.endgame.value : this.endgame,
      at: data.at.present ? data.at.value : this.at,
      moves: data.moves.present ? data.moves.value : this.moves,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EndgameResult(')
          ..write('endgame: $endgame, ')
          ..write('at: $at, ')
          ..write('moves: $moves')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(endgame, at, moves);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EndgameResult &&
          other.endgame == this.endgame &&
          other.at == this.at &&
          other.moves == this.moves);
}

class EndgameResultsCompanion extends UpdateCompanion<EndgameResult> {
  final Value<String> endgame;
  final Value<DateTime> at;
  final Value<int> moves;
  final Value<int> rowid;
  const EndgameResultsCompanion({
    this.endgame = const Value.absent(),
    this.at = const Value.absent(),
    this.moves = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EndgameResultsCompanion.insert({
    required String endgame,
    required DateTime at,
    required int moves,
    this.rowid = const Value.absent(),
  }) : endgame = Value(endgame),
       at = Value(at),
       moves = Value(moves);
  static Insertable<EndgameResult> custom({
    Expression<String>? endgame,
    Expression<DateTime>? at,
    Expression<int>? moves,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (endgame != null) 'endgame': endgame,
      if (at != null) 'at': at,
      if (moves != null) 'moves': moves,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EndgameResultsCompanion copyWith({
    Value<String>? endgame,
    Value<DateTime>? at,
    Value<int>? moves,
    Value<int>? rowid,
  }) {
    return EndgameResultsCompanion(
      endgame: endgame ?? this.endgame,
      at: at ?? this.at,
      moves: moves ?? this.moves,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (endgame.present) {
      map['endgame'] = Variable<String>(endgame.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (moves.present) {
      map['moves'] = Variable<int>(moves.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EndgameResultsCompanion(')
          ..write('endgame: $endgame, ')
          ..write('at: $at, ')
          ..write('moves: $moves, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnalysesTable extends Analyses with TableInfo<$AnalysesTable, SavedAnalysis> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnalysesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openingMeta = const VerificationMeta('opening');
  @override
  late final GeneratedColumn<String> opening = GeneratedColumn<String>(
    'opening',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pgnMeta = const VerificationMeta('pgn');
  @override
  late final GeneratedColumn<String> pgn = GeneratedColumn<String>(
    'pgn',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, at, title, opening, pgn];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'analyses';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedAnalysis> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('title')) {
      context.handle(_titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('opening')) {
      context.handle(_openingMeta, opening.isAcceptableOrUnknown(data['opening']!, _openingMeta));
    }
    if (data.containsKey('pgn')) {
      context.handle(_pgnMeta, pgn.isAcceptableOrUnknown(data['pgn']!, _pgnMeta));
    } else if (isInserting) {
      context.missing(_pgnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedAnalysis map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedAnalysis(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      opening: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opening'],
      ),
      pgn: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}pgn'])!,
    );
  }

  @override
  $AnalysesTable createAlias(String alias) {
    return $AnalysesTable(attachedDatabase, alias);
  }
}

class SavedAnalysis extends DataClass implements Insertable<SavedAnalysis> {
  final int id;

  /// When it was last changed.
  final DateTime at;

  /// The learner's name for it, or the game it came from. Null when nobody named it.
  final String? title;

  /// The name of its opening, kept for the list.
  final String? opening;

  /// Kept as text any chess program can read.
  final String pgn;
  const SavedAnalysis({
    required this.id,
    required this.at,
    this.title,
    this.opening,
    required this.pgn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['at'] = Variable<DateTime>(at);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || opening != null) {
      map['opening'] = Variable<String>(opening);
    }
    map['pgn'] = Variable<String>(pgn);
    return map;
  }

  AnalysesCompanion toCompanion(bool nullToAbsent) {
    return AnalysesCompanion(
      id: Value(id),
      at: Value(at),
      title: title == null && nullToAbsent ? const Value.absent() : Value(title),
      opening: opening == null && nullToAbsent ? const Value.absent() : Value(opening),
      pgn: Value(pgn),
    );
  }

  factory SavedAnalysis.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedAnalysis(
      id: serializer.fromJson<int>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      title: serializer.fromJson<String?>(json['title']),
      opening: serializer.fromJson<String?>(json['opening']),
      pgn: serializer.fromJson<String>(json['pgn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'at': serializer.toJson<DateTime>(at),
      'title': serializer.toJson<String?>(title),
      'opening': serializer.toJson<String?>(opening),
      'pgn': serializer.toJson<String>(pgn),
    };
  }

  SavedAnalysis copyWith({
    int? id,
    DateTime? at,
    Value<String?> title = const Value.absent(),
    Value<String?> opening = const Value.absent(),
    String? pgn,
  }) => SavedAnalysis(
    id: id ?? this.id,
    at: at ?? this.at,
    title: title.present ? title.value : this.title,
    opening: opening.present ? opening.value : this.opening,
    pgn: pgn ?? this.pgn,
  );
  SavedAnalysis copyWithCompanion(AnalysesCompanion data) {
    return SavedAnalysis(
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      title: data.title.present ? data.title.value : this.title,
      opening: data.opening.present ? data.opening.value : this.opening,
      pgn: data.pgn.present ? data.pgn.value : this.pgn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedAnalysis(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('title: $title, ')
          ..write('opening: $opening, ')
          ..write('pgn: $pgn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, at, title, opening, pgn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedAnalysis &&
          other.id == this.id &&
          other.at == this.at &&
          other.title == this.title &&
          other.opening == this.opening &&
          other.pgn == this.pgn);
}

class AnalysesCompanion extends UpdateCompanion<SavedAnalysis> {
  final Value<int> id;
  final Value<DateTime> at;
  final Value<String?> title;
  final Value<String?> opening;
  final Value<String> pgn;
  const AnalysesCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.title = const Value.absent(),
    this.opening = const Value.absent(),
    this.pgn = const Value.absent(),
  });
  AnalysesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime at,
    this.title = const Value.absent(),
    this.opening = const Value.absent(),
    required String pgn,
  }) : at = Value(at),
       pgn = Value(pgn);
  static Insertable<SavedAnalysis> custom({
    Expression<int>? id,
    Expression<DateTime>? at,
    Expression<String>? title,
    Expression<String>? opening,
    Expression<String>? pgn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (title != null) 'title': title,
      if (opening != null) 'opening': opening,
      if (pgn != null) 'pgn': pgn,
    });
  }

  AnalysesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? at,
    Value<String?>? title,
    Value<String?>? opening,
    Value<String>? pgn,
  }) {
    return AnalysesCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      title: title ?? this.title,
      opening: opening ?? this.opening,
      pgn: pgn ?? this.pgn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (opening.present) {
      map['opening'] = Variable<String>(opening.value);
    }
    if (pgn.present) {
      map['pgn'] = Variable<String>(pgn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnalysesCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('title: $title, ')
          ..write('opening: $opening, ')
          ..write('pgn: $pgn')
          ..write(')'))
        .toString();
  }
}

class $OwnLinesTable extends OwnLines with TableInfo<$OwnLinesTable, OwnLine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OwnLinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Side, String> side = GeneratedColumn<String>(
    'side',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<Side>($OwnLinesTable.$converterside);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pgnMeta = const VerificationMeta('pgn');
  @override
  late final GeneratedColumn<String> pgn = GeneratedColumn<String>(
    'pgn',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, at, side, title, pgn];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'own_lines';
  @override
  VerificationContext validateIntegrity(Insertable<OwnLine> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('title')) {
      context.handle(_titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('pgn')) {
      context.handle(_pgnMeta, pgn.isAcceptableOrUnknown(data['pgn']!, _pgnMeta));
    } else if (isInserting) {
      context.missing(_pgnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OwnLine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OwnLine(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      side: $OwnLinesTable.$converterside.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}side'])!,
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      pgn: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}pgn'])!,
    );
  }

  @override
  $OwnLinesTable createAlias(String alias) {
    return $OwnLinesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Side, String, String> $converterside = const EnumNameConverter<Side>(
    Side.values,
  );
}

class OwnLine extends DataClass implements Insertable<OwnLine> {
  final int id;
  final DateTime at;

  /// The side the learner plays.
  final Side side;
  final String title;

  /// One line from the first move, with the learner's comments.
  final String pgn;
  const OwnLine({
    required this.id,
    required this.at,
    required this.side,
    required this.title,
    required this.pgn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['at'] = Variable<DateTime>(at);
    {
      map['side'] = Variable<String>($OwnLinesTable.$converterside.toSql(side));
    }
    map['title'] = Variable<String>(title);
    map['pgn'] = Variable<String>(pgn);
    return map;
  }

  OwnLinesCompanion toCompanion(bool nullToAbsent) {
    return OwnLinesCompanion(
      id: Value(id),
      at: Value(at),
      side: Value(side),
      title: Value(title),
      pgn: Value(pgn),
    );
  }

  factory OwnLine.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OwnLine(
      id: serializer.fromJson<int>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      side: $OwnLinesTable.$converterside.fromJson(serializer.fromJson<String>(json['side'])),
      title: serializer.fromJson<String>(json['title']),
      pgn: serializer.fromJson<String>(json['pgn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'at': serializer.toJson<DateTime>(at),
      'side': serializer.toJson<String>($OwnLinesTable.$converterside.toJson(side)),
      'title': serializer.toJson<String>(title),
      'pgn': serializer.toJson<String>(pgn),
    };
  }

  OwnLine copyWith({int? id, DateTime? at, Side? side, String? title, String? pgn}) => OwnLine(
    id: id ?? this.id,
    at: at ?? this.at,
    side: side ?? this.side,
    title: title ?? this.title,
    pgn: pgn ?? this.pgn,
  );
  OwnLine copyWithCompanion(OwnLinesCompanion data) {
    return OwnLine(
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      side: data.side.present ? data.side.value : this.side,
      title: data.title.present ? data.title.value : this.title,
      pgn: data.pgn.present ? data.pgn.value : this.pgn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OwnLine(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('side: $side, ')
          ..write('title: $title, ')
          ..write('pgn: $pgn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, at, side, title, pgn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OwnLine &&
          other.id == this.id &&
          other.at == this.at &&
          other.side == this.side &&
          other.title == this.title &&
          other.pgn == this.pgn);
}

class OwnLinesCompanion extends UpdateCompanion<OwnLine> {
  final Value<int> id;
  final Value<DateTime> at;
  final Value<Side> side;
  final Value<String> title;
  final Value<String> pgn;
  const OwnLinesCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.side = const Value.absent(),
    this.title = const Value.absent(),
    this.pgn = const Value.absent(),
  });
  OwnLinesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime at,
    required Side side,
    required String title,
    required String pgn,
  }) : at = Value(at),
       side = Value(side),
       title = Value(title),
       pgn = Value(pgn);
  static Insertable<OwnLine> custom({
    Expression<int>? id,
    Expression<DateTime>? at,
    Expression<String>? side,
    Expression<String>? title,
    Expression<String>? pgn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (side != null) 'side': side,
      if (title != null) 'title': title,
      if (pgn != null) 'pgn': pgn,
    });
  }

  OwnLinesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? at,
    Value<Side>? side,
    Value<String>? title,
    Value<String>? pgn,
  }) {
    return OwnLinesCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      side: side ?? this.side,
      title: title ?? this.title,
      pgn: pgn ?? this.pgn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (side.present) {
      map['side'] = Variable<String>($OwnLinesTable.$converterside.toSql(side.value));
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (pgn.present) {
      map['pgn'] = Variable<String>(pgn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OwnLinesCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('side: $side, ')
          ..write('title: $title, ')
          ..write('pgn: $pgn')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CardsTable cards = $CardsTable(this);
  late final $ReviewsTable reviews = $ReviewsTable(this);
  late final $LearnedChaptersTable learnedChapters = $LearnedChaptersTable(this);
  late final $QuizSessionsTable quizSessions = $QuizSessionsTable(this);
  late final $QuizAnswersTable quizAnswers = $QuizAnswersTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $GamesTable games = $GamesTable(this);
  late final $GameReviewsTable gameReviews = $GameReviewsTable(this);
  late final $MistakesTable mistakes = $MistakesTable(this);
  late final $LessonResultsTable lessonResults = $LessonResultsTable(this);
  late final $ReplaysTable replays = $ReplaysTable(this);
  late final $PuzzleAttemptsTable puzzleAttempts = $PuzzleAttemptsTable(this);
  late final $PuzzleCardsTable puzzleCards = $PuzzleCardsTable(this);
  late final $EndgameResultsTable endgameResults = $EndgameResultsTable(this);
  late final $AnalysesTable analyses = $AnalysesTable(this);
  late final $OwnLinesTable ownLines = $OwnLinesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cards,
    reviews,
    learnedChapters,
    quizSessions,
    quizAnswers,
    settings,
    games,
    gameReviews,
    mistakes,
    lessonResults,
    replays,
    puzzleAttempts,
    puzzleCards,
    endgameResults,
    analyses,
    ownLines,
  ];
}

typedef $$CardsTableCreateCompanionBuilder = CardsCompanion Function({
  required String id,
  required String courseId,
  required String state,
  required DateTime due,
  Value<int> rowid,
});
typedef $$CardsTableUpdateCompanionBuilder = CardsCompanion Function({
  Value<String> id,
  Value<String> courseId,
  Value<String> state,
  Value<DateTime> due,
  Value<int> rowid,
});

class $$CardsTableFilterComposer extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => ColumnFilters(column));
}

class $$CardsTableOrderingComposer extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => ColumnOrderings(column));
}

class $$CardsTableAnnotationComposer extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => column);
}

class $$CardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CardsTable,
          Card,
          $$CardsTableFilterComposer,
          $$CardsTableOrderingComposer,
          $$CardsTableAnnotationComposer,
          $$CardsTableCreateCompanionBuilder,
          $$CardsTableUpdateCompanionBuilder,
          (Card, BaseReferences<_$AppDatabase, $CardsTable, Card>),
          Card,
          PrefetchHooks Function()
        > {
  $$CardsTableTableManager(_$AppDatabase db, $CardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$CardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$CardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$CardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> courseId = const Value.absent(),
            Value<String> state = const Value.absent(),
            Value<DateTime> due = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => CardsCompanion(id: id, courseId: courseId, state: state, due: due, rowid: rowid),
          createCompanionCallback:
              ({
                required String id,
                required String courseId,
                required String state,
                required DateTime due,
                Value<int> rowid = const Value.absent(),
              }) => CardsCompanion.insert(
                id: id,
                courseId: courseId,
                state: state,
                due: due,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CardsTable, Card>(table),
                  BaseReferences<_$AppDatabase, $CardsTable, Card>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CardsTable,
      Card,
      $$CardsTableFilterComposer,
      $$CardsTableOrderingComposer,
      $$CardsTableAnnotationComposer,
      $$CardsTableCreateCompanionBuilder,
      $$CardsTableUpdateCompanionBuilder,
      (Card, BaseReferences<_$AppDatabase, $CardsTable, Card>),
      Card,
      PrefetchHooks Function()
    >;
typedef $$ReviewsTableCreateCompanionBuilder = ReviewsCompanion Function({
  Value<int> id,
  required String cardId,
  required DateTime at,
  required int wrongTries,
  required bool usedHint,
  required int tookMs,
});
typedef $$ReviewsTableUpdateCompanionBuilder = ReviewsCompanion Function({
  Value<int> id,
  Value<String> cardId,
  Value<DateTime> at,
  Value<int> wrongTries,
  Value<bool> usedHint,
  Value<int> tookMs,
});

class $$ReviewsTableFilterComposer extends Composer<_$AppDatabase, $ReviewsTable> {
  $$ReviewsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cardId =>
      $composableBuilder(column: $table.cardId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get wrongTries =>
      $composableBuilder(column: $table.wrongTries, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get usedHint =>
      $composableBuilder(column: $table.usedHint, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get tookMs =>
      $composableBuilder(column: $table.tookMs, builder: (column) => ColumnFilters(column));
}

class $$ReviewsTableOrderingComposer extends Composer<_$AppDatabase, $ReviewsTable> {
  $$ReviewsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cardId =>
      $composableBuilder(column: $table.cardId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get wrongTries =>
      $composableBuilder(column: $table.wrongTries, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get usedHint =>
      $composableBuilder(column: $table.usedHint, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get tookMs =>
      $composableBuilder(column: $table.tookMs, builder: (column) => ColumnOrderings(column));
}

class $$ReviewsTableAnnotationComposer extends Composer<_$AppDatabase, $ReviewsTable> {
  $$ReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cardId =>
      $composableBuilder(column: $table.cardId, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<int> get wrongTries =>
      $composableBuilder(column: $table.wrongTries, builder: (column) => column);

  GeneratedColumn<bool> get usedHint =>
      $composableBuilder(column: $table.usedHint, builder: (column) => column);

  GeneratedColumn<int> get tookMs =>
      $composableBuilder(column: $table.tookMs, builder: (column) => column);
}

class $$ReviewsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReviewsTable,
          Review,
          $$ReviewsTableFilterComposer,
          $$ReviewsTableOrderingComposer,
          $$ReviewsTableAnnotationComposer,
          $$ReviewsTableCreateCompanionBuilder,
          $$ReviewsTableUpdateCompanionBuilder,
          (Review, BaseReferences<_$AppDatabase, $ReviewsTable, Review>),
          Review,
          PrefetchHooks Function()
        > {
  $$ReviewsTableTableManager(_$AppDatabase db, $ReviewsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> cardId = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int> wrongTries = const Value.absent(),
                Value<bool> usedHint = const Value.absent(),
                Value<int> tookMs = const Value.absent(),
              }) => ReviewsCompanion(
                id: id,
                cardId: cardId,
                at: at,
                wrongTries: wrongTries,
                usedHint: usedHint,
                tookMs: tookMs,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String cardId,
                required DateTime at,
                required int wrongTries,
                required bool usedHint,
                required int tookMs,
              }) => ReviewsCompanion.insert(
                id: id,
                cardId: cardId,
                at: at,
                wrongTries: wrongTries,
                usedHint: usedHint,
                tookMs: tookMs,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReviewsTable, Review>(table),
                  BaseReferences<_$AppDatabase, $ReviewsTable, Review>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReviewsTable,
      Review,
      $$ReviewsTableFilterComposer,
      $$ReviewsTableOrderingComposer,
      $$ReviewsTableAnnotationComposer,
      $$ReviewsTableCreateCompanionBuilder,
      $$ReviewsTableUpdateCompanionBuilder,
      (Review, BaseReferences<_$AppDatabase, $ReviewsTable, Review>),
      Review,
      PrefetchHooks Function()
    >;
typedef $$LearnedChaptersTableCreateCompanionBuilder = LearnedChaptersCompanion Function({
  required String chapterId,
  required DateTime at,
  Value<int> rowid,
});
typedef $$LearnedChaptersTableUpdateCompanionBuilder = LearnedChaptersCompanion Function({
  Value<String> chapterId,
  Value<DateTime> at,
  Value<int> rowid,
});

class $$LearnedChaptersTableFilterComposer extends Composer<_$AppDatabase, $LearnedChaptersTable> {
  $$LearnedChaptersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));
}

class $$LearnedChaptersTableOrderingComposer
    extends Composer<_$AppDatabase, $LearnedChaptersTable> {
  $$LearnedChaptersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));
}

class $$LearnedChaptersTableAnnotationComposer
    extends Composer<_$AppDatabase, $LearnedChaptersTable> {
  $$LearnedChaptersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);
}

class $$LearnedChaptersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LearnedChaptersTable,
          LearnedChapter,
          $$LearnedChaptersTableFilterComposer,
          $$LearnedChaptersTableOrderingComposer,
          $$LearnedChaptersTableAnnotationComposer,
          $$LearnedChaptersTableCreateCompanionBuilder,
          $$LearnedChaptersTableUpdateCompanionBuilder,
          (LearnedChapter, BaseReferences<_$AppDatabase, $LearnedChaptersTable, LearnedChapter>),
          LearnedChapter,
          PrefetchHooks Function()
        > {
  $$LearnedChaptersTableTableManager(_$AppDatabase db, $LearnedChaptersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LearnedChaptersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LearnedChaptersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LearnedChaptersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> chapterId = const Value.absent(),
            Value<DateTime> at = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => LearnedChaptersCompanion(chapterId: chapterId, at: at, rowid: rowid),
          createCompanionCallback: ({
            required String chapterId,
            required DateTime at,
            Value<int> rowid = const Value.absent(),
          }) => LearnedChaptersCompanion.insert(chapterId: chapterId, at: at, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LearnedChaptersTable, LearnedChapter>(table),
                  BaseReferences<_$AppDatabase, $LearnedChaptersTable, LearnedChapter>(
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

typedef $$LearnedChaptersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LearnedChaptersTable,
      LearnedChapter,
      $$LearnedChaptersTableFilterComposer,
      $$LearnedChaptersTableOrderingComposer,
      $$LearnedChaptersTableAnnotationComposer,
      $$LearnedChaptersTableCreateCompanionBuilder,
      $$LearnedChaptersTableUpdateCompanionBuilder,
      (LearnedChapter, BaseReferences<_$AppDatabase, $LearnedChaptersTable, LearnedChapter>),
      LearnedChapter,
      PrefetchHooks Function()
    >;
typedef $$QuizSessionsTableCreateCompanionBuilder = QuizSessionsCompanion Function({
  Value<int> id,
  required String mode,
  required DateTime at,
  required int total,
  required int correct,
});
typedef $$QuizSessionsTableUpdateCompanionBuilder = QuizSessionsCompanion Function({
  Value<int> id,
  Value<String> mode,
  Value<DateTime> at,
  Value<int> total,
  Value<int> correct,
});

final class $$QuizSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $QuizSessionsTable, QuizSession> {
  $$QuizSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$QuizAnswersTable, List<QuizAnswer>> _quizAnswersRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.quizAnswers,
    aliasName: 'quiz_sessions__id__quiz_answers__session',
  );

  $$QuizAnswersTableProcessedTableManager get quizAnswersRefs {
    final manager = $$QuizAnswersTableTableManager(
      $_db,
      $_db.quizAnswers,
    ).filter((f) => f.session.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quizAnswersRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$QuizSessionsTableFilterComposer extends Composer<_$AppDatabase, $QuizSessionsTable> {
  $$QuizSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get total =>
      $composableBuilder(column: $table.total, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => ColumnFilters(column));

  Expression<bool> quizAnswersRefs(
    Expression<bool> Function($$QuizAnswersTableFilterComposer f) f,
  ) {
    final $$QuizAnswersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quizAnswers,
      getReferencedColumn: (t) => t.session,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$QuizAnswersTableFilterComposer(
            $db: $db,
            $table: $db.quizAnswers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuizSessionsTableOrderingComposer extends Composer<_$AppDatabase, $QuizSessionsTable> {
  $$QuizSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get total =>
      $composableBuilder(column: $table.total, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => ColumnOrderings(column));
}

class $$QuizSessionsTableAnnotationComposer extends Composer<_$AppDatabase, $QuizSessionsTable> {
  $$QuizSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<int> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<int> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => column);

  Expression<T> quizAnswersRefs<T extends Object>(
    Expression<T> Function($$QuizAnswersTableAnnotationComposer a) f,
  ) {
    final $$QuizAnswersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quizAnswers,
      getReferencedColumn: (t) => t.session,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$QuizAnswersTableAnnotationComposer(
            $db: $db,
            $table: $db.quizAnswers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuizSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuizSessionsTable,
          QuizSession,
          $$QuizSessionsTableFilterComposer,
          $$QuizSessionsTableOrderingComposer,
          $$QuizSessionsTableAnnotationComposer,
          $$QuizSessionsTableCreateCompanionBuilder,
          $$QuizSessionsTableUpdateCompanionBuilder,
          (QuizSession, $$QuizSessionsTableReferences),
          QuizSession,
          PrefetchHooks Function({bool quizAnswersRefs})
        > {
  $$QuizSessionsTableTableManager(_$AppDatabase db, $QuizSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$QuizSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$QuizSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuizSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> mode = const Value.absent(),
            Value<DateTime> at = const Value.absent(),
            Value<int> total = const Value.absent(),
            Value<int> correct = const Value.absent(),
          }) => QuizSessionsCompanion(id: id, mode: mode, at: at, total: total, correct: correct),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String mode,
                required DateTime at,
                required int total,
                required int correct,
              }) => QuizSessionsCompanion.insert(
                id: id,
                mode: mode,
                at: at,
                total: total,
                correct: correct,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$QuizSessionsTable, QuizSession>(table),
                  $$QuizSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({quizAnswersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (quizAnswersRefs) db.quizAnswers],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (quizAnswersRefs)
                    await $_getPrefetchedDataByColumns<
                      QuizSession,
                      $QuizSessionsTable,
                      QuizAnswer,
                      $QuizAnswersTable
                    >(
                      currentTable: table,
                      referencedTable: $$QuizSessionsTableReferences._quizAnswersRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$QuizSessionsTableReferences(db, table, p0).quizAnswersRefs,
                      currentColumn: 'id',
                      referencedColumn: 'session',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$QuizSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuizSessionsTable,
      QuizSession,
      $$QuizSessionsTableFilterComposer,
      $$QuizSessionsTableOrderingComposer,
      $$QuizSessionsTableAnnotationComposer,
      $$QuizSessionsTableCreateCompanionBuilder,
      $$QuizSessionsTableUpdateCompanionBuilder,
      (QuizSession, $$QuizSessionsTableReferences),
      QuizSession,
      PrefetchHooks Function({bool quizAnswersRefs})
    >;
typedef $$QuizAnswersTableCreateCompanionBuilder = QuizAnswersCompanion Function({
  Value<int> id,
  required int session,
  required String kind,
  required String courseId,
  required String chapterId,
  required bool correct,
});
typedef $$QuizAnswersTableUpdateCompanionBuilder = QuizAnswersCompanion Function({
  Value<int> id,
  Value<int> session,
  Value<String> kind,
  Value<String> courseId,
  Value<String> chapterId,
  Value<bool> correct,
});

final class $$QuizAnswersTableReferences
    extends BaseReferences<_$AppDatabase, $QuizAnswersTable, QuizAnswer> {
  $$QuizAnswersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $QuizSessionsTable _sessionTable(_$AppDatabase db) =>
      db.quizSessions.createAlias('quiz_answers__session__quiz_sessions__id');

  $$QuizSessionsTableProcessedTableManager get session {
    final $_column = $_itemColumn<int>('session')!;

    final manager = $$QuizSessionsTableTableManager(
      $_db,
      $_db.quizSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$QuizAnswersTableFilterComposer extends Composer<_$AppDatabase, $QuizAnswersTable> {
  $$QuizAnswersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => ColumnFilters(column));

  $$QuizSessionsTableFilterComposer get session {
    final $$QuizSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.quizSessions,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$QuizSessionsTableFilterComposer(
            $db: $db,
            $table: $db.quizSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuizAnswersTableOrderingComposer extends Composer<_$AppDatabase, $QuizAnswersTable> {
  $$QuizAnswersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => ColumnOrderings(column));

  $$QuizSessionsTableOrderingComposer get session {
    final $$QuizSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.quizSessions,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$QuizSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.quizSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuizAnswersTableAnnotationComposer extends Composer<_$AppDatabase, $QuizAnswersTable> {
  $$QuizAnswersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => column);

  GeneratedColumn<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => column);

  GeneratedColumn<bool> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => column);

  $$QuizSessionsTableAnnotationComposer get session {
    final $$QuizSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.quizSessions,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$QuizSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.quizSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuizAnswersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuizAnswersTable,
          QuizAnswer,
          $$QuizAnswersTableFilterComposer,
          $$QuizAnswersTableOrderingComposer,
          $$QuizAnswersTableAnnotationComposer,
          $$QuizAnswersTableCreateCompanionBuilder,
          $$QuizAnswersTableUpdateCompanionBuilder,
          (QuizAnswer, $$QuizAnswersTableReferences),
          QuizAnswer,
          PrefetchHooks Function({bool session})
        > {
  $$QuizAnswersTableTableManager(_$AppDatabase db, $QuizAnswersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$QuizAnswersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$QuizAnswersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuizAnswersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> session = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> courseId = const Value.absent(),
                Value<String> chapterId = const Value.absent(),
                Value<bool> correct = const Value.absent(),
              }) => QuizAnswersCompanion(
                id: id,
                session: session,
                kind: kind,
                courseId: courseId,
                chapterId: chapterId,
                correct: correct,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int session,
                required String kind,
                required String courseId,
                required String chapterId,
                required bool correct,
              }) => QuizAnswersCompanion.insert(
                id: id,
                session: session,
                kind: kind,
                courseId: courseId,
                chapterId: chapterId,
                correct: correct,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$QuizAnswersTable, QuizAnswer>(table),
                  $$QuizAnswersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({session = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (session) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.session,
                        referencedTable: $$QuizAnswersTableReferences._sessionTable(db),
                        referencedColumn: $$QuizAnswersTableReferences._sessionTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$QuizAnswersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuizAnswersTable,
      QuizAnswer,
      $$QuizAnswersTableFilterComposer,
      $$QuizAnswersTableOrderingComposer,
      $$QuizAnswersTableAnnotationComposer,
      $$QuizAnswersTableCreateCompanionBuilder,
      $$QuizAnswersTableUpdateCompanionBuilder,
      (QuizAnswer, $$QuizAnswersTableReferences),
      QuizAnswer,
      PrefetchHooks Function({bool session})
    >;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String name,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> name,
  Value<String> value,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => ColumnFilters(column));
}

class $$SettingsTableOrderingComposer extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$SettingsTableAnnotationComposer extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          Setting,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> name = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion(name: name, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String name,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion.insert(name: name, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, Setting>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, Setting>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      Setting,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
      Setting,
      PrefetchHooks Function()
    >;
typedef $$GamesTableCreateCompanionBuilder = GamesCompanion Function({
  Value<int> id,
  required DateTime startedAt,
  required DateTime playedAt,
  Value<String?> startFen,
  Value<String> moves,
  Value<int> givenMoves,
  Value<int?> level,
  Value<Side?> learner,
  required bool withCoach,
  Value<String?> clock,
  Value<int?> whiteLeftMs,
  Value<int?> blackLeftMs,
  Value<String?> courseId,
  Value<String?> chapterId,
  Value<GameEnding?> ending,
  Value<Side?> winner,
  Value<String?> opening,
  Value<double?> ratingBefore,
  Value<double?> ratingAfter,
  Value<int?> ratedAs,
});
typedef $$GamesTableUpdateCompanionBuilder = GamesCompanion Function({
  Value<int> id,
  Value<DateTime> startedAt,
  Value<DateTime> playedAt,
  Value<String?> startFen,
  Value<String> moves,
  Value<int> givenMoves,
  Value<int?> level,
  Value<Side?> learner,
  Value<bool> withCoach,
  Value<String?> clock,
  Value<int?> whiteLeftMs,
  Value<int?> blackLeftMs,
  Value<String?> courseId,
  Value<String?> chapterId,
  Value<GameEnding?> ending,
  Value<Side?> winner,
  Value<String?> opening,
  Value<double?> ratingBefore,
  Value<double?> ratingAfter,
  Value<int?> ratedAs,
});

class $$GamesTableFilterComposer extends Composer<_$AppDatabase, $GamesTable> {
  $$GamesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get playedAt =>
      $composableBuilder(column: $table.playedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startFen =>
      $composableBuilder(column: $table.startFen, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get moves =>
      $composableBuilder(column: $table.moves, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get givenMoves =>
      $composableBuilder(column: $table.givenMoves, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<Side?, Side, String> get learner => $composableBuilder(
    column: $table.learner,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get withCoach =>
      $composableBuilder(column: $table.withCoach, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clock =>
      $composableBuilder(column: $table.clock, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get whiteLeftMs =>
      $composableBuilder(column: $table.whiteLeftMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get blackLeftMs =>
      $composableBuilder(column: $table.blackLeftMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<GameEnding?, GameEnding, String> get ending => $composableBuilder(
    column: $table.ending,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Side?, Side, String> get winner => $composableBuilder(
    column: $table.winner,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get opening =>
      $composableBuilder(column: $table.opening, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get ratingBefore =>
      $composableBuilder(column: $table.ratingBefore, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get ratingAfter =>
      $composableBuilder(column: $table.ratingAfter, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ratedAs =>
      $composableBuilder(column: $table.ratedAs, builder: (column) => ColumnFilters(column));
}

class $$GamesTableOrderingComposer extends Composer<_$AppDatabase, $GamesTable> {
  $$GamesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get playedAt =>
      $composableBuilder(column: $table.playedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startFen =>
      $composableBuilder(column: $table.startFen, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get moves =>
      $composableBuilder(column: $table.moves, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get givenMoves =>
      $composableBuilder(column: $table.givenMoves, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get learner =>
      $composableBuilder(column: $table.learner, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get withCoach =>
      $composableBuilder(column: $table.withCoach, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clock =>
      $composableBuilder(column: $table.clock, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get whiteLeftMs =>
      $composableBuilder(column: $table.whiteLeftMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get blackLeftMs =>
      $composableBuilder(column: $table.blackLeftMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ending =>
      $composableBuilder(column: $table.ending, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get winner =>
      $composableBuilder(column: $table.winner, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get opening =>
      $composableBuilder(column: $table.opening, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get ratingBefore =>
      $composableBuilder(column: $table.ratingBefore, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get ratingAfter =>
      $composableBuilder(column: $table.ratingAfter, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ratedAs =>
      $composableBuilder(column: $table.ratedAs, builder: (column) => ColumnOrderings(column));
}

class $$GamesTableAnnotationComposer extends Composer<_$AppDatabase, $GamesTable> {
  $$GamesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get playedAt =>
      $composableBuilder(column: $table.playedAt, builder: (column) => column);

  GeneratedColumn<String> get startFen =>
      $composableBuilder(column: $table.startFen, builder: (column) => column);

  GeneratedColumn<String> get moves =>
      $composableBuilder(column: $table.moves, builder: (column) => column);

  GeneratedColumn<int> get givenMoves =>
      $composableBuilder(column: $table.givenMoves, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Side?, String> get learner =>
      $composableBuilder(column: $table.learner, builder: (column) => column);

  GeneratedColumn<bool> get withCoach =>
      $composableBuilder(column: $table.withCoach, builder: (column) => column);

  GeneratedColumn<String> get clock =>
      $composableBuilder(column: $table.clock, builder: (column) => column);

  GeneratedColumn<int> get whiteLeftMs =>
      $composableBuilder(column: $table.whiteLeftMs, builder: (column) => column);

  GeneratedColumn<int> get blackLeftMs =>
      $composableBuilder(column: $table.blackLeftMs, builder: (column) => column);

  GeneratedColumn<String> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => column);

  GeneratedColumn<String> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<GameEnding?, String> get ending =>
      $composableBuilder(column: $table.ending, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Side?, String> get winner =>
      $composableBuilder(column: $table.winner, builder: (column) => column);

  GeneratedColumn<String> get opening =>
      $composableBuilder(column: $table.opening, builder: (column) => column);

  GeneratedColumn<double> get ratingBefore =>
      $composableBuilder(column: $table.ratingBefore, builder: (column) => column);

  GeneratedColumn<double> get ratingAfter =>
      $composableBuilder(column: $table.ratingAfter, builder: (column) => column);

  GeneratedColumn<int> get ratedAs =>
      $composableBuilder(column: $table.ratedAs, builder: (column) => column);
}

class $$GamesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GamesTable,
          SavedGame,
          $$GamesTableFilterComposer,
          $$GamesTableOrderingComposer,
          $$GamesTableAnnotationComposer,
          $$GamesTableCreateCompanionBuilder,
          $$GamesTableUpdateCompanionBuilder,
          (SavedGame, BaseReferences<_$AppDatabase, $GamesTable, SavedGame>),
          SavedGame,
          PrefetchHooks Function()
        > {
  $$GamesTableTableManager(_$AppDatabase db, $GamesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$GamesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$GamesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$GamesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime> playedAt = const Value.absent(),
                Value<String?> startFen = const Value.absent(),
                Value<String> moves = const Value.absent(),
                Value<int> givenMoves = const Value.absent(),
                Value<int?> level = const Value.absent(),
                Value<Side?> learner = const Value.absent(),
                Value<bool> withCoach = const Value.absent(),
                Value<String?> clock = const Value.absent(),
                Value<int?> whiteLeftMs = const Value.absent(),
                Value<int?> blackLeftMs = const Value.absent(),
                Value<String?> courseId = const Value.absent(),
                Value<String?> chapterId = const Value.absent(),
                Value<GameEnding?> ending = const Value.absent(),
                Value<Side?> winner = const Value.absent(),
                Value<String?> opening = const Value.absent(),
                Value<double?> ratingBefore = const Value.absent(),
                Value<double?> ratingAfter = const Value.absent(),
                Value<int?> ratedAs = const Value.absent(),
              }) => GamesCompanion(
                id: id,
                startedAt: startedAt,
                playedAt: playedAt,
                startFen: startFen,
                moves: moves,
                givenMoves: givenMoves,
                level: level,
                learner: learner,
                withCoach: withCoach,
                clock: clock,
                whiteLeftMs: whiteLeftMs,
                blackLeftMs: blackLeftMs,
                courseId: courseId,
                chapterId: chapterId,
                ending: ending,
                winner: winner,
                opening: opening,
                ratingBefore: ratingBefore,
                ratingAfter: ratingAfter,
                ratedAs: ratedAs,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startedAt,
                required DateTime playedAt,
                Value<String?> startFen = const Value.absent(),
                Value<String> moves = const Value.absent(),
                Value<int> givenMoves = const Value.absent(),
                Value<int?> level = const Value.absent(),
                Value<Side?> learner = const Value.absent(),
                required bool withCoach,
                Value<String?> clock = const Value.absent(),
                Value<int?> whiteLeftMs = const Value.absent(),
                Value<int?> blackLeftMs = const Value.absent(),
                Value<String?> courseId = const Value.absent(),
                Value<String?> chapterId = const Value.absent(),
                Value<GameEnding?> ending = const Value.absent(),
                Value<Side?> winner = const Value.absent(),
                Value<String?> opening = const Value.absent(),
                Value<double?> ratingBefore = const Value.absent(),
                Value<double?> ratingAfter = const Value.absent(),
                Value<int?> ratedAs = const Value.absent(),
              }) => GamesCompanion.insert(
                id: id,
                startedAt: startedAt,
                playedAt: playedAt,
                startFen: startFen,
                moves: moves,
                givenMoves: givenMoves,
                level: level,
                learner: learner,
                withCoach: withCoach,
                clock: clock,
                whiteLeftMs: whiteLeftMs,
                blackLeftMs: blackLeftMs,
                courseId: courseId,
                chapterId: chapterId,
                ending: ending,
                winner: winner,
                opening: opening,
                ratingBefore: ratingBefore,
                ratingAfter: ratingAfter,
                ratedAs: ratedAs,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GamesTable, SavedGame>(table),
                  BaseReferences<_$AppDatabase, $GamesTable, SavedGame>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GamesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GamesTable,
      SavedGame,
      $$GamesTableFilterComposer,
      $$GamesTableOrderingComposer,
      $$GamesTableAnnotationComposer,
      $$GamesTableCreateCompanionBuilder,
      $$GamesTableUpdateCompanionBuilder,
      (SavedGame, BaseReferences<_$AppDatabase, $GamesTable, SavedGame>),
      SavedGame,
      PrefetchHooks Function()
    >;
typedef $$GameReviewsTableCreateCompanionBuilder = GameReviewsCompanion Function({
  Value<int> game,
  required String evals,
});
typedef $$GameReviewsTableUpdateCompanionBuilder = GameReviewsCompanion Function({
  Value<int> game,
  Value<String> evals,
});

class $$GameReviewsTableFilterComposer extends Composer<_$AppDatabase, $GameReviewsTable> {
  $$GameReviewsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get game =>
      $composableBuilder(column: $table.game, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get evals =>
      $composableBuilder(column: $table.evals, builder: (column) => ColumnFilters(column));
}

class $$GameReviewsTableOrderingComposer extends Composer<_$AppDatabase, $GameReviewsTable> {
  $$GameReviewsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get game =>
      $composableBuilder(column: $table.game, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get evals =>
      $composableBuilder(column: $table.evals, builder: (column) => ColumnOrderings(column));
}

class $$GameReviewsTableAnnotationComposer extends Composer<_$AppDatabase, $GameReviewsTable> {
  $$GameReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get game =>
      $composableBuilder(column: $table.game, builder: (column) => column);

  GeneratedColumn<String> get evals =>
      $composableBuilder(column: $table.evals, builder: (column) => column);
}

class $$GameReviewsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GameReviewsTable,
          SavedReview,
          $$GameReviewsTableFilterComposer,
          $$GameReviewsTableOrderingComposer,
          $$GameReviewsTableAnnotationComposer,
          $$GameReviewsTableCreateCompanionBuilder,
          $$GameReviewsTableUpdateCompanionBuilder,
          (SavedReview, BaseReferences<_$AppDatabase, $GameReviewsTable, SavedReview>),
          SavedReview,
          PrefetchHooks Function()
        > {
  $$GameReviewsTableTableManager(_$AppDatabase db, $GameReviewsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$GameReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$GameReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GameReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> game = const Value.absent(),
            Value<String> evals = const Value.absent(),
          }) => GameReviewsCompanion(game: game, evals: evals),
          createCompanionCallback: ({
            Value<int> game = const Value.absent(),
            required String evals,
          }) => GameReviewsCompanion.insert(game: game, evals: evals),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GameReviewsTable, SavedReview>(table),
                  BaseReferences<_$AppDatabase, $GameReviewsTable, SavedReview>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GameReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GameReviewsTable,
      SavedReview,
      $$GameReviewsTableFilterComposer,
      $$GameReviewsTableOrderingComposer,
      $$GameReviewsTableAnnotationComposer,
      $$GameReviewsTableCreateCompanionBuilder,
      $$GameReviewsTableUpdateCompanionBuilder,
      (SavedReview, BaseReferences<_$AppDatabase, $GameReviewsTable, SavedReview>),
      SavedReview,
      PrefetchHooks Function()
    >;
typedef $$MistakesTableCreateCompanionBuilder = MistakesCompanion Function({
  required String id,
  required int game,
  required int ply,
  required String fen,
  Value<String?> lastMove,
  Value<Role?> lastTaken,
  required String played,
  required String before,
  required String after,
  required String state,
  required DateTime due,
  Value<int> rowid,
});
typedef $$MistakesTableUpdateCompanionBuilder = MistakesCompanion Function({
  Value<String> id,
  Value<int> game,
  Value<int> ply,
  Value<String> fen,
  Value<String?> lastMove,
  Value<Role?> lastTaken,
  Value<String> played,
  Value<String> before,
  Value<String> after,
  Value<String> state,
  Value<DateTime> due,
  Value<int> rowid,
});

class $$MistakesTableFilterComposer extends Composer<_$AppDatabase, $MistakesTable> {
  $$MistakesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get game =>
      $composableBuilder(column: $table.game, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ply =>
      $composableBuilder(column: $table.ply, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fen =>
      $composableBuilder(column: $table.fen, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastMove =>
      $composableBuilder(column: $table.lastMove, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<Role?, Role, String> get lastTaken => $composableBuilder(
    column: $table.lastTaken,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get played =>
      $composableBuilder(column: $table.played, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get before =>
      $composableBuilder(column: $table.before, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get after =>
      $composableBuilder(column: $table.after, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => ColumnFilters(column));
}

class $$MistakesTableOrderingComposer extends Composer<_$AppDatabase, $MistakesTable> {
  $$MistakesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get game =>
      $composableBuilder(column: $table.game, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ply =>
      $composableBuilder(column: $table.ply, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fen =>
      $composableBuilder(column: $table.fen, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastMove =>
      $composableBuilder(column: $table.lastMove, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastTaken =>
      $composableBuilder(column: $table.lastTaken, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get played =>
      $composableBuilder(column: $table.played, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get before =>
      $composableBuilder(column: $table.before, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get after =>
      $composableBuilder(column: $table.after, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => ColumnOrderings(column));
}

class $$MistakesTableAnnotationComposer extends Composer<_$AppDatabase, $MistakesTable> {
  $$MistakesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get game =>
      $composableBuilder(column: $table.game, builder: (column) => column);

  GeneratedColumn<int> get ply =>
      $composableBuilder(column: $table.ply, builder: (column) => column);

  GeneratedColumn<String> get fen =>
      $composableBuilder(column: $table.fen, builder: (column) => column);

  GeneratedColumn<String> get lastMove =>
      $composableBuilder(column: $table.lastMove, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Role?, String> get lastTaken =>
      $composableBuilder(column: $table.lastTaken, builder: (column) => column);

  GeneratedColumn<String> get played =>
      $composableBuilder(column: $table.played, builder: (column) => column);

  GeneratedColumn<String> get before =>
      $composableBuilder(column: $table.before, builder: (column) => column);

  GeneratedColumn<String> get after =>
      $composableBuilder(column: $table.after, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => column);
}

class $$MistakesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MistakesTable,
          Mistake,
          $$MistakesTableFilterComposer,
          $$MistakesTableOrderingComposer,
          $$MistakesTableAnnotationComposer,
          $$MistakesTableCreateCompanionBuilder,
          $$MistakesTableUpdateCompanionBuilder,
          (Mistake, BaseReferences<_$AppDatabase, $MistakesTable, Mistake>),
          Mistake,
          PrefetchHooks Function()
        > {
  $$MistakesTableTableManager(_$AppDatabase db, $MistakesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$MistakesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$MistakesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MistakesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> game = const Value.absent(),
                Value<int> ply = const Value.absent(),
                Value<String> fen = const Value.absent(),
                Value<String?> lastMove = const Value.absent(),
                Value<Role?> lastTaken = const Value.absent(),
                Value<String> played = const Value.absent(),
                Value<String> before = const Value.absent(),
                Value<String> after = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<DateTime> due = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MistakesCompanion(
                id: id,
                game: game,
                ply: ply,
                fen: fen,
                lastMove: lastMove,
                lastTaken: lastTaken,
                played: played,
                before: before,
                after: after,
                state: state,
                due: due,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int game,
                required int ply,
                required String fen,
                Value<String?> lastMove = const Value.absent(),
                Value<Role?> lastTaken = const Value.absent(),
                required String played,
                required String before,
                required String after,
                required String state,
                required DateTime due,
                Value<int> rowid = const Value.absent(),
              }) => MistakesCompanion.insert(
                id: id,
                game: game,
                ply: ply,
                fen: fen,
                lastMove: lastMove,
                lastTaken: lastTaken,
                played: played,
                before: before,
                after: after,
                state: state,
                due: due,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MistakesTable, Mistake>(table),
                  BaseReferences<_$AppDatabase, $MistakesTable, Mistake>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MistakesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MistakesTable,
      Mistake,
      $$MistakesTableFilterComposer,
      $$MistakesTableOrderingComposer,
      $$MistakesTableAnnotationComposer,
      $$MistakesTableCreateCompanionBuilder,
      $$MistakesTableUpdateCompanionBuilder,
      (Mistake, BaseReferences<_$AppDatabase, $MistakesTable, Mistake>),
      Mistake,
      PrefetchHooks Function()
    >;
typedef $$LessonResultsTableCreateCompanionBuilder = LessonResultsCompanion Function({
  required String lesson,
  required DateTime at,
  required int mistakes,
  Value<int> rowid,
});
typedef $$LessonResultsTableUpdateCompanionBuilder = LessonResultsCompanion Function({
  Value<String> lesson,
  Value<DateTime> at,
  Value<int> mistakes,
  Value<int> rowid,
});

class $$LessonResultsTableFilterComposer extends Composer<_$AppDatabase, $LessonResultsTable> {
  $$LessonResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get lesson =>
      $composableBuilder(column: $table.lesson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get mistakes =>
      $composableBuilder(column: $table.mistakes, builder: (column) => ColumnFilters(column));
}

class $$LessonResultsTableOrderingComposer extends Composer<_$AppDatabase, $LessonResultsTable> {
  $$LessonResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get lesson =>
      $composableBuilder(column: $table.lesson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get mistakes =>
      $composableBuilder(column: $table.mistakes, builder: (column) => ColumnOrderings(column));
}

class $$LessonResultsTableAnnotationComposer extends Composer<_$AppDatabase, $LessonResultsTable> {
  $$LessonResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get lesson =>
      $composableBuilder(column: $table.lesson, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<int> get mistakes =>
      $composableBuilder(column: $table.mistakes, builder: (column) => column);
}

class $$LessonResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LessonResultsTable,
          LessonResult,
          $$LessonResultsTableFilterComposer,
          $$LessonResultsTableOrderingComposer,
          $$LessonResultsTableAnnotationComposer,
          $$LessonResultsTableCreateCompanionBuilder,
          $$LessonResultsTableUpdateCompanionBuilder,
          (LessonResult, BaseReferences<_$AppDatabase, $LessonResultsTable, LessonResult>),
          LessonResult,
          PrefetchHooks Function()
        > {
  $$LessonResultsTableTableManager(_$AppDatabase db, $LessonResultsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$LessonResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LessonResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LessonResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> lesson = const Value.absent(),
            Value<DateTime> at = const Value.absent(),
            Value<int> mistakes = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => LessonResultsCompanion(lesson: lesson, at: at, mistakes: mistakes, rowid: rowid),
          createCompanionCallback:
              ({
                required String lesson,
                required DateTime at,
                required int mistakes,
                Value<int> rowid = const Value.absent(),
              }) => LessonResultsCompanion.insert(
                lesson: lesson,
                at: at,
                mistakes: mistakes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LessonResultsTable, LessonResult>(table),
                  BaseReferences<_$AppDatabase, $LessonResultsTable, LessonResult>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LessonResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LessonResultsTable,
      LessonResult,
      $$LessonResultsTableFilterComposer,
      $$LessonResultsTableOrderingComposer,
      $$LessonResultsTableAnnotationComposer,
      $$LessonResultsTableCreateCompanionBuilder,
      $$LessonResultsTableUpdateCompanionBuilder,
      (LessonResult, BaseReferences<_$AppDatabase, $LessonResultsTable, LessonResult>),
      LessonResult,
      PrefetchHooks Function()
    >;
typedef $$ReplaysTableCreateCompanionBuilder = ReplaysCompanion Function({
  Value<int> id,
  required DateTime at,
});
typedef $$ReplaysTableUpdateCompanionBuilder = ReplaysCompanion Function({
  Value<int> id,
  Value<DateTime> at,
});

class $$ReplaysTableFilterComposer extends Composer<_$AppDatabase, $ReplaysTable> {
  $$ReplaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));
}

class $$ReplaysTableOrderingComposer extends Composer<_$AppDatabase, $ReplaysTable> {
  $$ReplaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));
}

class $$ReplaysTableAnnotationComposer extends Composer<_$AppDatabase, $ReplaysTable> {
  $$ReplaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);
}

class $$ReplaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReplaysTable,
          Replay,
          $$ReplaysTableFilterComposer,
          $$ReplaysTableOrderingComposer,
          $$ReplaysTableAnnotationComposer,
          $$ReplaysTableCreateCompanionBuilder,
          $$ReplaysTableUpdateCompanionBuilder,
          (Replay, BaseReferences<_$AppDatabase, $ReplaysTable, Replay>),
          Replay,
          PrefetchHooks Function()
        > {
  $$ReplaysTableTableManager(_$AppDatabase db, $ReplaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ReplaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ReplaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReplaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> at = const Value.absent(),
          }) => ReplaysCompanion(id: id, at: at),
          createCompanionCallback: ({Value<int> id = const Value.absent(), required DateTime at}) =>
              ReplaysCompanion.insert(id: id, at: at),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReplaysTable, Replay>(table),
                  BaseReferences<_$AppDatabase, $ReplaysTable, Replay>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReplaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReplaysTable,
      Replay,
      $$ReplaysTableFilterComposer,
      $$ReplaysTableOrderingComposer,
      $$ReplaysTableAnnotationComposer,
      $$ReplaysTableCreateCompanionBuilder,
      $$ReplaysTableUpdateCompanionBuilder,
      (Replay, BaseReferences<_$AppDatabase, $ReplaysTable, Replay>),
      Replay,
      PrefetchHooks Function()
    >;
typedef $$PuzzleAttemptsTableCreateCompanionBuilder = PuzzleAttemptsCompanion Function({
  Value<int> id,
  required String puzzle,
  required DateTime at,
  required bool correct,
  required String mode,
  required int tookMs,
  Value<double?> ratingAfter,
});
typedef $$PuzzleAttemptsTableUpdateCompanionBuilder = PuzzleAttemptsCompanion Function({
  Value<int> id,
  Value<String> puzzle,
  Value<DateTime> at,
  Value<bool> correct,
  Value<String> mode,
  Value<int> tookMs,
  Value<double?> ratingAfter,
});

class $$PuzzleAttemptsTableFilterComposer extends Composer<_$AppDatabase, $PuzzleAttemptsTable> {
  $$PuzzleAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get puzzle =>
      $composableBuilder(column: $table.puzzle, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get tookMs =>
      $composableBuilder(column: $table.tookMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get ratingAfter =>
      $composableBuilder(column: $table.ratingAfter, builder: (column) => ColumnFilters(column));
}

class $$PuzzleAttemptsTableOrderingComposer extends Composer<_$AppDatabase, $PuzzleAttemptsTable> {
  $$PuzzleAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get puzzle =>
      $composableBuilder(column: $table.puzzle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get tookMs =>
      $composableBuilder(column: $table.tookMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get ratingAfter =>
      $composableBuilder(column: $table.ratingAfter, builder: (column) => ColumnOrderings(column));
}

class $$PuzzleAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PuzzleAttemptsTable> {
  $$PuzzleAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get puzzle =>
      $composableBuilder(column: $table.puzzle, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<bool> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<int> get tookMs =>
      $composableBuilder(column: $table.tookMs, builder: (column) => column);

  GeneratedColumn<double> get ratingAfter =>
      $composableBuilder(column: $table.ratingAfter, builder: (column) => column);
}

class $$PuzzleAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PuzzleAttemptsTable,
          PuzzleAttempt,
          $$PuzzleAttemptsTableFilterComposer,
          $$PuzzleAttemptsTableOrderingComposer,
          $$PuzzleAttemptsTableAnnotationComposer,
          $$PuzzleAttemptsTableCreateCompanionBuilder,
          $$PuzzleAttemptsTableUpdateCompanionBuilder,
          (PuzzleAttempt, BaseReferences<_$AppDatabase, $PuzzleAttemptsTable, PuzzleAttempt>),
          PuzzleAttempt,
          PrefetchHooks Function()
        > {
  $$PuzzleAttemptsTableTableManager(_$AppDatabase db, $PuzzleAttemptsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PuzzleAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PuzzleAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PuzzleAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> puzzle = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<bool> correct = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<int> tookMs = const Value.absent(),
                Value<double?> ratingAfter = const Value.absent(),
              }) => PuzzleAttemptsCompanion(
                id: id,
                puzzle: puzzle,
                at: at,
                correct: correct,
                mode: mode,
                tookMs: tookMs,
                ratingAfter: ratingAfter,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String puzzle,
                required DateTime at,
                required bool correct,
                required String mode,
                required int tookMs,
                Value<double?> ratingAfter = const Value.absent(),
              }) => PuzzleAttemptsCompanion.insert(
                id: id,
                puzzle: puzzle,
                at: at,
                correct: correct,
                mode: mode,
                tookMs: tookMs,
                ratingAfter: ratingAfter,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PuzzleAttemptsTable, PuzzleAttempt>(table),
                  BaseReferences<_$AppDatabase, $PuzzleAttemptsTable, PuzzleAttempt>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PuzzleAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PuzzleAttemptsTable,
      PuzzleAttempt,
      $$PuzzleAttemptsTableFilterComposer,
      $$PuzzleAttemptsTableOrderingComposer,
      $$PuzzleAttemptsTableAnnotationComposer,
      $$PuzzleAttemptsTableCreateCompanionBuilder,
      $$PuzzleAttemptsTableUpdateCompanionBuilder,
      (PuzzleAttempt, BaseReferences<_$AppDatabase, $PuzzleAttemptsTable, PuzzleAttempt>),
      PuzzleAttempt,
      PrefetchHooks Function()
    >;
typedef $$PuzzleCardsTableCreateCompanionBuilder = PuzzleCardsCompanion Function({
  required String puzzle,
  required String state,
  required DateTime due,
  Value<int> rowid,
});
typedef $$PuzzleCardsTableUpdateCompanionBuilder = PuzzleCardsCompanion Function({
  Value<String> puzzle,
  Value<String> state,
  Value<DateTime> due,
  Value<int> rowid,
});

class $$PuzzleCardsTableFilterComposer extends Composer<_$AppDatabase, $PuzzleCardsTable> {
  $$PuzzleCardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get puzzle =>
      $composableBuilder(column: $table.puzzle, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => ColumnFilters(column));
}

class $$PuzzleCardsTableOrderingComposer extends Composer<_$AppDatabase, $PuzzleCardsTable> {
  $$PuzzleCardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get puzzle =>
      $composableBuilder(column: $table.puzzle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => ColumnOrderings(column));
}

class $$PuzzleCardsTableAnnotationComposer extends Composer<_$AppDatabase, $PuzzleCardsTable> {
  $$PuzzleCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get puzzle =>
      $composableBuilder(column: $table.puzzle, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => column);
}

class $$PuzzleCardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PuzzleCardsTable,
          PuzzleCard,
          $$PuzzleCardsTableFilterComposer,
          $$PuzzleCardsTableOrderingComposer,
          $$PuzzleCardsTableAnnotationComposer,
          $$PuzzleCardsTableCreateCompanionBuilder,
          $$PuzzleCardsTableUpdateCompanionBuilder,
          (PuzzleCard, BaseReferences<_$AppDatabase, $PuzzleCardsTable, PuzzleCard>),
          PuzzleCard,
          PrefetchHooks Function()
        > {
  $$PuzzleCardsTableTableManager(_$AppDatabase db, $PuzzleCardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PuzzleCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$PuzzleCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PuzzleCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> puzzle = const Value.absent(),
            Value<String> state = const Value.absent(),
            Value<DateTime> due = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => PuzzleCardsCompanion(puzzle: puzzle, state: state, due: due, rowid: rowid),
          createCompanionCallback: ({
            required String puzzle,
            required String state,
            required DateTime due,
            Value<int> rowid = const Value.absent(),
          }) => PuzzleCardsCompanion.insert(puzzle: puzzle, state: state, due: due, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PuzzleCardsTable, PuzzleCard>(table),
                  BaseReferences<_$AppDatabase, $PuzzleCardsTable, PuzzleCard>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PuzzleCardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PuzzleCardsTable,
      PuzzleCard,
      $$PuzzleCardsTableFilterComposer,
      $$PuzzleCardsTableOrderingComposer,
      $$PuzzleCardsTableAnnotationComposer,
      $$PuzzleCardsTableCreateCompanionBuilder,
      $$PuzzleCardsTableUpdateCompanionBuilder,
      (PuzzleCard, BaseReferences<_$AppDatabase, $PuzzleCardsTable, PuzzleCard>),
      PuzzleCard,
      PrefetchHooks Function()
    >;
typedef $$EndgameResultsTableCreateCompanionBuilder = EndgameResultsCompanion Function({
  required String endgame,
  required DateTime at,
  required int moves,
  Value<int> rowid,
});
typedef $$EndgameResultsTableUpdateCompanionBuilder = EndgameResultsCompanion Function({
  Value<String> endgame,
  Value<DateTime> at,
  Value<int> moves,
  Value<int> rowid,
});

class $$EndgameResultsTableFilterComposer extends Composer<_$AppDatabase, $EndgameResultsTable> {
  $$EndgameResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get endgame =>
      $composableBuilder(column: $table.endgame, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get moves =>
      $composableBuilder(column: $table.moves, builder: (column) => ColumnFilters(column));
}

class $$EndgameResultsTableOrderingComposer extends Composer<_$AppDatabase, $EndgameResultsTable> {
  $$EndgameResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get endgame =>
      $composableBuilder(column: $table.endgame, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get moves =>
      $composableBuilder(column: $table.moves, builder: (column) => ColumnOrderings(column));
}

class $$EndgameResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EndgameResultsTable> {
  $$EndgameResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get endgame =>
      $composableBuilder(column: $table.endgame, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<int> get moves =>
      $composableBuilder(column: $table.moves, builder: (column) => column);
}

class $$EndgameResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EndgameResultsTable,
          EndgameResult,
          $$EndgameResultsTableFilterComposer,
          $$EndgameResultsTableOrderingComposer,
          $$EndgameResultsTableAnnotationComposer,
          $$EndgameResultsTableCreateCompanionBuilder,
          $$EndgameResultsTableUpdateCompanionBuilder,
          (EndgameResult, BaseReferences<_$AppDatabase, $EndgameResultsTable, EndgameResult>),
          EndgameResult,
          PrefetchHooks Function()
        > {
  $$EndgameResultsTableTableManager(_$AppDatabase db, $EndgameResultsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EndgameResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EndgameResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EndgameResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> endgame = const Value.absent(),
            Value<DateTime> at = const Value.absent(),
            Value<int> moves = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => EndgameResultsCompanion(endgame: endgame, at: at, moves: moves, rowid: rowid),
          createCompanionCallback:
              ({
                required String endgame,
                required DateTime at,
                required int moves,
                Value<int> rowid = const Value.absent(),
              }) => EndgameResultsCompanion.insert(
                endgame: endgame,
                at: at,
                moves: moves,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EndgameResultsTable, EndgameResult>(table),
                  BaseReferences<_$AppDatabase, $EndgameResultsTable, EndgameResult>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EndgameResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EndgameResultsTable,
      EndgameResult,
      $$EndgameResultsTableFilterComposer,
      $$EndgameResultsTableOrderingComposer,
      $$EndgameResultsTableAnnotationComposer,
      $$EndgameResultsTableCreateCompanionBuilder,
      $$EndgameResultsTableUpdateCompanionBuilder,
      (EndgameResult, BaseReferences<_$AppDatabase, $EndgameResultsTable, EndgameResult>),
      EndgameResult,
      PrefetchHooks Function()
    >;
typedef $$AnalysesTableCreateCompanionBuilder = AnalysesCompanion Function({
  Value<int> id,
  required DateTime at,
  Value<String?> title,
  Value<String?> opening,
  required String pgn,
});
typedef $$AnalysesTableUpdateCompanionBuilder = AnalysesCompanion Function({
  Value<int> id,
  Value<DateTime> at,
  Value<String?> title,
  Value<String?> opening,
  Value<String> pgn,
});

class $$AnalysesTableFilterComposer extends Composer<_$AppDatabase, $AnalysesTable> {
  $$AnalysesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get opening =>
      $composableBuilder(column: $table.opening, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pgn =>
      $composableBuilder(column: $table.pgn, builder: (column) => ColumnFilters(column));
}

class $$AnalysesTableOrderingComposer extends Composer<_$AppDatabase, $AnalysesTable> {
  $$AnalysesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get opening =>
      $composableBuilder(column: $table.opening, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pgn =>
      $composableBuilder(column: $table.pgn, builder: (column) => ColumnOrderings(column));
}

class $$AnalysesTableAnnotationComposer extends Composer<_$AppDatabase, $AnalysesTable> {
  $$AnalysesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get opening =>
      $composableBuilder(column: $table.opening, builder: (column) => column);

  GeneratedColumn<String> get pgn =>
      $composableBuilder(column: $table.pgn, builder: (column) => column);
}

class $$AnalysesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnalysesTable,
          SavedAnalysis,
          $$AnalysesTableFilterComposer,
          $$AnalysesTableOrderingComposer,
          $$AnalysesTableAnnotationComposer,
          $$AnalysesTableCreateCompanionBuilder,
          $$AnalysesTableUpdateCompanionBuilder,
          (SavedAnalysis, BaseReferences<_$AppDatabase, $AnalysesTable, SavedAnalysis>),
          SavedAnalysis,
          PrefetchHooks Function()
        > {
  $$AnalysesTableTableManager(_$AppDatabase db, $AnalysesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$AnalysesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$AnalysesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnalysesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> at = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<String?> opening = const Value.absent(),
            Value<String> pgn = const Value.absent(),
          }) => AnalysesCompanion(id: id, at: at, title: title, opening: opening, pgn: pgn),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime at,
            Value<String?> title = const Value.absent(),
            Value<String?> opening = const Value.absent(),
            required String pgn,
          }) => AnalysesCompanion.insert(id: id, at: at, title: title, opening: opening, pgn: pgn),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AnalysesTable, SavedAnalysis>(table),
                  BaseReferences<_$AppDatabase, $AnalysesTable, SavedAnalysis>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AnalysesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnalysesTable,
      SavedAnalysis,
      $$AnalysesTableFilterComposer,
      $$AnalysesTableOrderingComposer,
      $$AnalysesTableAnnotationComposer,
      $$AnalysesTableCreateCompanionBuilder,
      $$AnalysesTableUpdateCompanionBuilder,
      (SavedAnalysis, BaseReferences<_$AppDatabase, $AnalysesTable, SavedAnalysis>),
      SavedAnalysis,
      PrefetchHooks Function()
    >;
typedef $$OwnLinesTableCreateCompanionBuilder = OwnLinesCompanion Function({
  Value<int> id,
  required DateTime at,
  required Side side,
  required String title,
  required String pgn,
});
typedef $$OwnLinesTableUpdateCompanionBuilder = OwnLinesCompanion Function({
  Value<int> id,
  Value<DateTime> at,
  Value<Side> side,
  Value<String> title,
  Value<String> pgn,
});

class $$OwnLinesTableFilterComposer extends Composer<_$AppDatabase, $OwnLinesTable> {
  $$OwnLinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<Side, Side, String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pgn =>
      $composableBuilder(column: $table.pgn, builder: (column) => ColumnFilters(column));
}

class $$OwnLinesTableOrderingComposer extends Composer<_$AppDatabase, $OwnLinesTable> {
  $$OwnLinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get side =>
      $composableBuilder(column: $table.side, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pgn =>
      $composableBuilder(column: $table.pgn, builder: (column) => ColumnOrderings(column));
}

class $$OwnLinesTableAnnotationComposer extends Composer<_$AppDatabase, $OwnLinesTable> {
  $$OwnLinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Side, String> get side =>
      $composableBuilder(column: $table.side, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get pgn =>
      $composableBuilder(column: $table.pgn, builder: (column) => column);
}

class $$OwnLinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OwnLinesTable,
          OwnLine,
          $$OwnLinesTableFilterComposer,
          $$OwnLinesTableOrderingComposer,
          $$OwnLinesTableAnnotationComposer,
          $$OwnLinesTableCreateCompanionBuilder,
          $$OwnLinesTableUpdateCompanionBuilder,
          (OwnLine, BaseReferences<_$AppDatabase, $OwnLinesTable, OwnLine>),
          OwnLine,
          PrefetchHooks Function()
        > {
  $$OwnLinesTableTableManager(_$AppDatabase db, $OwnLinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$OwnLinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$OwnLinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OwnLinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> at = const Value.absent(),
            Value<Side> side = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> pgn = const Value.absent(),
          }) => OwnLinesCompanion(id: id, at: at, side: side, title: title, pgn: pgn),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime at,
            required Side side,
            required String title,
            required String pgn,
          }) => OwnLinesCompanion.insert(id: id, at: at, side: side, title: title, pgn: pgn),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OwnLinesTable, OwnLine>(table),
                  BaseReferences<_$AppDatabase, $OwnLinesTable, OwnLine>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OwnLinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OwnLinesTable,
      OwnLine,
      $$OwnLinesTableFilterComposer,
      $$OwnLinesTableOrderingComposer,
      $$OwnLinesTableAnnotationComposer,
      $$OwnLinesTableCreateCompanionBuilder,
      $$OwnLinesTableUpdateCompanionBuilder,
      (OwnLine, BaseReferences<_$AppDatabase, $OwnLinesTable, OwnLine>),
      OwnLine,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CardsTableTableManager get cards => $$CardsTableTableManager(_db, _db.cards);
  $$ReviewsTableTableManager get reviews => $$ReviewsTableTableManager(_db, _db.reviews);
  $$LearnedChaptersTableTableManager get learnedChapters =>
      $$LearnedChaptersTableTableManager(_db, _db.learnedChapters);
  $$QuizSessionsTableTableManager get quizSessions =>
      $$QuizSessionsTableTableManager(_db, _db.quizSessions);
  $$QuizAnswersTableTableManager get quizAnswers =>
      $$QuizAnswersTableTableManager(_db, _db.quizAnswers);
  $$SettingsTableTableManager get settings => $$SettingsTableTableManager(_db, _db.settings);
  $$GamesTableTableManager get games => $$GamesTableTableManager(_db, _db.games);
  $$GameReviewsTableTableManager get gameReviews =>
      $$GameReviewsTableTableManager(_db, _db.gameReviews);
  $$MistakesTableTableManager get mistakes => $$MistakesTableTableManager(_db, _db.mistakes);
  $$LessonResultsTableTableManager get lessonResults =>
      $$LessonResultsTableTableManager(_db, _db.lessonResults);
  $$ReplaysTableTableManager get replays => $$ReplaysTableTableManager(_db, _db.replays);
  $$PuzzleAttemptsTableTableManager get puzzleAttempts =>
      $$PuzzleAttemptsTableTableManager(_db, _db.puzzleAttempts);
  $$PuzzleCardsTableTableManager get puzzleCards =>
      $$PuzzleCardsTableTableManager(_db, _db.puzzleCards);
  $$EndgameResultsTableTableManager get endgameResults =>
      $$EndgameResultsTableTableManager(_db, _db.endgameResults);
  $$AnalysesTableTableManager get analyses => $$AnalysesTableTableManager(_db, _db.analyses);
  $$OwnLinesTableTableManager get ownLines => $$OwnLinesTableTableManager(_db, _db.ownLines);
}
