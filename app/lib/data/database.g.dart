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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CardsTable cards = $CardsTable(this);
  late final $ReviewsTable reviews = $ReviewsTable(this);
  late final $LearnedChaptersTable learnedChapters = $LearnedChaptersTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cards, reviews, learnedChapters];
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

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CardsTableTableManager get cards => $$CardsTableTableManager(_db, _db.cards);
  $$ReviewsTableTableManager get reviews => $$ReviewsTableTableManager(_db, _db.reviews);
  $$LearnedChaptersTableTableManager get learnedChapters =>
      $$LearnedChaptersTableTableManager(_db, _db.learnedChapters);
}
