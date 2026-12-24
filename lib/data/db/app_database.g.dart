// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LearningItemsTable extends LearningItems
    with TableInfo<$LearningItemsTable, LearningItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LearningItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetLanguageMeta = const VerificationMeta(
    'targetLanguage',
  );
  @override
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
    'target_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('en'),
  );
  static const VerificationMeta _phraseMeta = const VerificationMeta('phrase');
  @override
  late final GeneratedColumn<String> phrase = GeneratedColumn<String>(
    'phrase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedPhraseMeta = const VerificationMeta(
    'normalizedPhrase',
  );
  @override
  late final GeneratedColumn<String> normalizedPhrase = GeneratedColumn<String>(
    'normalized_phrase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _headwordMeta = const VerificationMeta(
    'headword',
  );
  @override
  late final GeneratedColumn<String> headword = GeneratedColumn<String>(
    'headword',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _zhMeaningMeta = const VerificationMeta(
    'zhMeaning',
  );
  @override
  late final GeneratedColumn<String> zhMeaning = GeneratedColumn<String>(
    'zh_meaning',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usageSceneMeta = const VerificationMeta(
    'usageScene',
  );
  @override
  late final GeneratedColumn<String> usageScene = GeneratedColumn<String>(
    'usage_scene',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dialogueJsonMeta = const VerificationMeta(
    'dialogueJson',
  );
  @override
  late final GeneratedColumn<String> dialogueJson = GeneratedColumn<String>(
    'dialogue_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _registerTagMeta = const VerificationMeta(
    'registerTag',
  );
  @override
  late final GeneratedColumn<String> registerTag = GeneratedColumn<String>(
    'register_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _coreCategoryMeta = const VerificationMeta(
    'coreCategory',
  );
  @override
  late final GeneratedColumn<String> coreCategory = GeneratedColumn<String>(
    'core_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contextTagMeta = const VerificationMeta(
    'contextTag',
  );
  @override
  late final GeneratedColumn<String> contextTag = GeneratedColumn<String>(
    'context_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _topicTagMeta = const VerificationMeta(
    'topicTag',
  );
  @override
  late final GeneratedColumn<String> topicTag = GeneratedColumn<String>(
    'topic_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pushedDateMeta = const VerificationMeta(
    'pushedDate',
  );
  @override
  late final GeneratedColumn<String> pushedDate = GeneratedColumn<String>(
    'pushed_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pushedAtMeta = const VerificationMeta(
    'pushedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pushedAt = GeneratedColumn<DateTime>(
    'pushed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('llm'),
  );
  static const VerificationMeta _isBookmarkedMeta = const VerificationMeta(
    'isBookmarked',
  );
  @override
  late final GeneratedColumn<bool> isBookmarked = GeneratedColumn<bool>(
    'is_bookmarked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_bookmarked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    targetLanguage,
    phrase,
    normalizedPhrase,
    headword,
    zhMeaning,
    usageScene,
    dialogueJson,
    registerTag,
    coreCategory,
    contextTag,
    topicTag,
    pushedDate,
    pushedAt,
    source,
    isBookmarked,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learning_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<LearningItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('target_language')) {
      context.handle(
        _targetLanguageMeta,
        targetLanguage.isAcceptableOrUnknown(
          data['target_language']!,
          _targetLanguageMeta,
        ),
      );
    }
    if (data.containsKey('phrase')) {
      context.handle(
        _phraseMeta,
        phrase.isAcceptableOrUnknown(data['phrase']!, _phraseMeta),
      );
    } else if (isInserting) {
      context.missing(_phraseMeta);
    }
    if (data.containsKey('normalized_phrase')) {
      context.handle(
        _normalizedPhraseMeta,
        normalizedPhrase.isAcceptableOrUnknown(
          data['normalized_phrase']!,
          _normalizedPhraseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedPhraseMeta);
    }
    if (data.containsKey('headword')) {
      context.handle(
        _headwordMeta,
        headword.isAcceptableOrUnknown(data['headword']!, _headwordMeta),
      );
    } else if (isInserting) {
      context.missing(_headwordMeta);
    }
    if (data.containsKey('zh_meaning')) {
      context.handle(
        _zhMeaningMeta,
        zhMeaning.isAcceptableOrUnknown(data['zh_meaning']!, _zhMeaningMeta),
      );
    } else if (isInserting) {
      context.missing(_zhMeaningMeta);
    }
    if (data.containsKey('usage_scene')) {
      context.handle(
        _usageSceneMeta,
        usageScene.isAcceptableOrUnknown(data['usage_scene']!, _usageSceneMeta),
      );
    } else if (isInserting) {
      context.missing(_usageSceneMeta);
    }
    if (data.containsKey('dialogue_json')) {
      context.handle(
        _dialogueJsonMeta,
        dialogueJson.isAcceptableOrUnknown(
          data['dialogue_json']!,
          _dialogueJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dialogueJsonMeta);
    }
    if (data.containsKey('register_tag')) {
      context.handle(
        _registerTagMeta,
        registerTag.isAcceptableOrUnknown(
          data['register_tag']!,
          _registerTagMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_registerTagMeta);
    }
    if (data.containsKey('core_category')) {
      context.handle(
        _coreCategoryMeta,
        coreCategory.isAcceptableOrUnknown(
          data['core_category']!,
          _coreCategoryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_coreCategoryMeta);
    }
    if (data.containsKey('context_tag')) {
      context.handle(
        _contextTagMeta,
        contextTag.isAcceptableOrUnknown(data['context_tag']!, _contextTagMeta),
      );
    } else if (isInserting) {
      context.missing(_contextTagMeta);
    }
    if (data.containsKey('topic_tag')) {
      context.handle(
        _topicTagMeta,
        topicTag.isAcceptableOrUnknown(data['topic_tag']!, _topicTagMeta),
      );
    } else if (isInserting) {
      context.missing(_topicTagMeta);
    }
    if (data.containsKey('pushed_date')) {
      context.handle(
        _pushedDateMeta,
        pushedDate.isAcceptableOrUnknown(data['pushed_date']!, _pushedDateMeta),
      );
    } else if (isInserting) {
      context.missing(_pushedDateMeta);
    }
    if (data.containsKey('pushed_at')) {
      context.handle(
        _pushedAtMeta,
        pushedAt.isAcceptableOrUnknown(data['pushed_at']!, _pushedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_pushedAtMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('is_bookmarked')) {
      context.handle(
        _isBookmarkedMeta,
        isBookmarked.isAcceptableOrUnknown(
          data['is_bookmarked']!,
          _isBookmarkedMeta,
        ),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LearningItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LearningItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      targetLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_language'],
      )!,
      phrase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phrase'],
      )!,
      normalizedPhrase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_phrase'],
      )!,
      headword: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}headword'],
      )!,
      zhMeaning: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zh_meaning'],
      )!,
      usageScene: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usage_scene'],
      )!,
      dialogueJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dialogue_json'],
      )!,
      registerTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}register_tag'],
      )!,
      coreCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}core_category'],
      )!,
      contextTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}context_tag'],
      )!,
      topicTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic_tag'],
      )!,
      pushedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pushed_date'],
      )!,
      pushedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}pushed_at'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      isBookmarked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_bookmarked'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LearningItemsTable createAlias(String alias) {
    return $LearningItemsTable(attachedDatabase, alias);
  }
}

class LearningItem extends DataClass implements Insertable<LearningItem> {
  final String id;
  final String targetLanguage;
  final String phrase;
  final String normalizedPhrase;
  final String headword;
  final String zhMeaning;
  final String usageScene;
  final String dialogueJson;
  final String registerTag;
  final String coreCategory;
  final String contextTag;
  final String topicTag;
  final String pushedDate;
  final DateTime pushedAt;
  final String source;
  final bool isBookmarked;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const LearningItem({
    required this.id,
    required this.targetLanguage,
    required this.phrase,
    required this.normalizedPhrase,
    required this.headword,
    required this.zhMeaning,
    required this.usageScene,
    required this.dialogueJson,
    required this.registerTag,
    required this.coreCategory,
    required this.contextTag,
    required this.topicTag,
    required this.pushedDate,
    required this.pushedAt,
    required this.source,
    required this.isBookmarked,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['target_language'] = Variable<String>(targetLanguage);
    map['phrase'] = Variable<String>(phrase);
    map['normalized_phrase'] = Variable<String>(normalizedPhrase);
    map['headword'] = Variable<String>(headword);
    map['zh_meaning'] = Variable<String>(zhMeaning);
    map['usage_scene'] = Variable<String>(usageScene);
    map['dialogue_json'] = Variable<String>(dialogueJson);
    map['register_tag'] = Variable<String>(registerTag);
    map['core_category'] = Variable<String>(coreCategory);
    map['context_tag'] = Variable<String>(contextTag);
    map['topic_tag'] = Variable<String>(topicTag);
    map['pushed_date'] = Variable<String>(pushedDate);
    map['pushed_at'] = Variable<DateTime>(pushedAt);
    map['source'] = Variable<String>(source);
    map['is_bookmarked'] = Variable<bool>(isBookmarked);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  LearningItemsCompanion toCompanion(bool nullToAbsent) {
    return LearningItemsCompanion(
      id: Value(id),
      targetLanguage: Value(targetLanguage),
      phrase: Value(phrase),
      normalizedPhrase: Value(normalizedPhrase),
      headword: Value(headword),
      zhMeaning: Value(zhMeaning),
      usageScene: Value(usageScene),
      dialogueJson: Value(dialogueJson),
      registerTag: Value(registerTag),
      coreCategory: Value(coreCategory),
      contextTag: Value(contextTag),
      topicTag: Value(topicTag),
      pushedDate: Value(pushedDate),
      pushedAt: Value(pushedAt),
      source: Value(source),
      isBookmarked: Value(isBookmarked),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LearningItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LearningItem(
      id: serializer.fromJson<String>(json['id']),
      targetLanguage: serializer.fromJson<String>(json['targetLanguage']),
      phrase: serializer.fromJson<String>(json['phrase']),
      normalizedPhrase: serializer.fromJson<String>(json['normalizedPhrase']),
      headword: serializer.fromJson<String>(json['headword']),
      zhMeaning: serializer.fromJson<String>(json['zhMeaning']),
      usageScene: serializer.fromJson<String>(json['usageScene']),
      dialogueJson: serializer.fromJson<String>(json['dialogueJson']),
      registerTag: serializer.fromJson<String>(json['registerTag']),
      coreCategory: serializer.fromJson<String>(json['coreCategory']),
      contextTag: serializer.fromJson<String>(json['contextTag']),
      topicTag: serializer.fromJson<String>(json['topicTag']),
      pushedDate: serializer.fromJson<String>(json['pushedDate']),
      pushedAt: serializer.fromJson<DateTime>(json['pushedAt']),
      source: serializer.fromJson<String>(json['source']),
      isBookmarked: serializer.fromJson<bool>(json['isBookmarked']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'targetLanguage': serializer.toJson<String>(targetLanguage),
      'phrase': serializer.toJson<String>(phrase),
      'normalizedPhrase': serializer.toJson<String>(normalizedPhrase),
      'headword': serializer.toJson<String>(headword),
      'zhMeaning': serializer.toJson<String>(zhMeaning),
      'usageScene': serializer.toJson<String>(usageScene),
      'dialogueJson': serializer.toJson<String>(dialogueJson),
      'registerTag': serializer.toJson<String>(registerTag),
      'coreCategory': serializer.toJson<String>(coreCategory),
      'contextTag': serializer.toJson<String>(contextTag),
      'topicTag': serializer.toJson<String>(topicTag),
      'pushedDate': serializer.toJson<String>(pushedDate),
      'pushedAt': serializer.toJson<DateTime>(pushedAt),
      'source': serializer.toJson<String>(source),
      'isBookmarked': serializer.toJson<bool>(isBookmarked),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  LearningItem copyWith({
    String? id,
    String? targetLanguage,
    String? phrase,
    String? normalizedPhrase,
    String? headword,
    String? zhMeaning,
    String? usageScene,
    String? dialogueJson,
    String? registerTag,
    String? coreCategory,
    String? contextTag,
    String? topicTag,
    String? pushedDate,
    DateTime? pushedAt,
    String? source,
    bool? isBookmarked,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => LearningItem(
    id: id ?? this.id,
    targetLanguage: targetLanguage ?? this.targetLanguage,
    phrase: phrase ?? this.phrase,
    normalizedPhrase: normalizedPhrase ?? this.normalizedPhrase,
    headword: headword ?? this.headword,
    zhMeaning: zhMeaning ?? this.zhMeaning,
    usageScene: usageScene ?? this.usageScene,
    dialogueJson: dialogueJson ?? this.dialogueJson,
    registerTag: registerTag ?? this.registerTag,
    coreCategory: coreCategory ?? this.coreCategory,
    contextTag: contextTag ?? this.contextTag,
    topicTag: topicTag ?? this.topicTag,
    pushedDate: pushedDate ?? this.pushedDate,
    pushedAt: pushedAt ?? this.pushedAt,
    source: source ?? this.source,
    isBookmarked: isBookmarked ?? this.isBookmarked,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LearningItem copyWithCompanion(LearningItemsCompanion data) {
    return LearningItem(
      id: data.id.present ? data.id.value : this.id,
      targetLanguage: data.targetLanguage.present
          ? data.targetLanguage.value
          : this.targetLanguage,
      phrase: data.phrase.present ? data.phrase.value : this.phrase,
      normalizedPhrase: data.normalizedPhrase.present
          ? data.normalizedPhrase.value
          : this.normalizedPhrase,
      headword: data.headword.present ? data.headword.value : this.headword,
      zhMeaning: data.zhMeaning.present ? data.zhMeaning.value : this.zhMeaning,
      usageScene: data.usageScene.present
          ? data.usageScene.value
          : this.usageScene,
      dialogueJson: data.dialogueJson.present
          ? data.dialogueJson.value
          : this.dialogueJson,
      registerTag: data.registerTag.present
          ? data.registerTag.value
          : this.registerTag,
      coreCategory: data.coreCategory.present
          ? data.coreCategory.value
          : this.coreCategory,
      contextTag: data.contextTag.present
          ? data.contextTag.value
          : this.contextTag,
      topicTag: data.topicTag.present ? data.topicTag.value : this.topicTag,
      pushedDate: data.pushedDate.present
          ? data.pushedDate.value
          : this.pushedDate,
      pushedAt: data.pushedAt.present ? data.pushedAt.value : this.pushedAt,
      source: data.source.present ? data.source.value : this.source,
      isBookmarked: data.isBookmarked.present
          ? data.isBookmarked.value
          : this.isBookmarked,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LearningItem(')
          ..write('id: $id, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('phrase: $phrase, ')
          ..write('normalizedPhrase: $normalizedPhrase, ')
          ..write('headword: $headword, ')
          ..write('zhMeaning: $zhMeaning, ')
          ..write('usageScene: $usageScene, ')
          ..write('dialogueJson: $dialogueJson, ')
          ..write('registerTag: $registerTag, ')
          ..write('coreCategory: $coreCategory, ')
          ..write('contextTag: $contextTag, ')
          ..write('topicTag: $topicTag, ')
          ..write('pushedDate: $pushedDate, ')
          ..write('pushedAt: $pushedAt, ')
          ..write('source: $source, ')
          ..write('isBookmarked: $isBookmarked, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    targetLanguage,
    phrase,
    normalizedPhrase,
    headword,
    zhMeaning,
    usageScene,
    dialogueJson,
    registerTag,
    coreCategory,
    contextTag,
    topicTag,
    pushedDate,
    pushedAt,
    source,
    isBookmarked,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LearningItem &&
          other.id == this.id &&
          other.targetLanguage == this.targetLanguage &&
          other.phrase == this.phrase &&
          other.normalizedPhrase == this.normalizedPhrase &&
          other.headword == this.headword &&
          other.zhMeaning == this.zhMeaning &&
          other.usageScene == this.usageScene &&
          other.dialogueJson == this.dialogueJson &&
          other.registerTag == this.registerTag &&
          other.coreCategory == this.coreCategory &&
          other.contextTag == this.contextTag &&
          other.topicTag == this.topicTag &&
          other.pushedDate == this.pushedDate &&
          other.pushedAt == this.pushedAt &&
          other.source == this.source &&
          other.isBookmarked == this.isBookmarked &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LearningItemsCompanion extends UpdateCompanion<LearningItem> {
  final Value<String> id;
  final Value<String> targetLanguage;
  final Value<String> phrase;
  final Value<String> normalizedPhrase;
  final Value<String> headword;
  final Value<String> zhMeaning;
  final Value<String> usageScene;
  final Value<String> dialogueJson;
  final Value<String> registerTag;
  final Value<String> coreCategory;
  final Value<String> contextTag;
  final Value<String> topicTag;
  final Value<String> pushedDate;
  final Value<DateTime> pushedAt;
  final Value<String> source;
  final Value<bool> isBookmarked;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const LearningItemsCompanion({
    this.id = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.phrase = const Value.absent(),
    this.normalizedPhrase = const Value.absent(),
    this.headword = const Value.absent(),
    this.zhMeaning = const Value.absent(),
    this.usageScene = const Value.absent(),
    this.dialogueJson = const Value.absent(),
    this.registerTag = const Value.absent(),
    this.coreCategory = const Value.absent(),
    this.contextTag = const Value.absent(),
    this.topicTag = const Value.absent(),
    this.pushedDate = const Value.absent(),
    this.pushedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.isBookmarked = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LearningItemsCompanion.insert({
    required String id,
    this.targetLanguage = const Value.absent(),
    required String phrase,
    required String normalizedPhrase,
    required String headword,
    required String zhMeaning,
    required String usageScene,
    required String dialogueJson,
    required String registerTag,
    required String coreCategory,
    required String contextTag,
    required String topicTag,
    required String pushedDate,
    required DateTime pushedAt,
    this.source = const Value.absent(),
    this.isBookmarked = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       phrase = Value(phrase),
       normalizedPhrase = Value(normalizedPhrase),
       headword = Value(headword),
       zhMeaning = Value(zhMeaning),
       usageScene = Value(usageScene),
       dialogueJson = Value(dialogueJson),
       registerTag = Value(registerTag),
       coreCategory = Value(coreCategory),
       contextTag = Value(contextTag),
       topicTag = Value(topicTag),
       pushedDate = Value(pushedDate),
       pushedAt = Value(pushedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LearningItem> custom({
    Expression<String>? id,
    Expression<String>? targetLanguage,
    Expression<String>? phrase,
    Expression<String>? normalizedPhrase,
    Expression<String>? headword,
    Expression<String>? zhMeaning,
    Expression<String>? usageScene,
    Expression<String>? dialogueJson,
    Expression<String>? registerTag,
    Expression<String>? coreCategory,
    Expression<String>? contextTag,
    Expression<String>? topicTag,
    Expression<String>? pushedDate,
    Expression<DateTime>? pushedAt,
    Expression<String>? source,
    Expression<bool>? isBookmarked,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (phrase != null) 'phrase': phrase,
      if (normalizedPhrase != null) 'normalized_phrase': normalizedPhrase,
      if (headword != null) 'headword': headword,
      if (zhMeaning != null) 'zh_meaning': zhMeaning,
      if (usageScene != null) 'usage_scene': usageScene,
      if (dialogueJson != null) 'dialogue_json': dialogueJson,
      if (registerTag != null) 'register_tag': registerTag,
      if (coreCategory != null) 'core_category': coreCategory,
      if (contextTag != null) 'context_tag': contextTag,
      if (topicTag != null) 'topic_tag': topicTag,
      if (pushedDate != null) 'pushed_date': pushedDate,
      if (pushedAt != null) 'pushed_at': pushedAt,
      if (source != null) 'source': source,
      if (isBookmarked != null) 'is_bookmarked': isBookmarked,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LearningItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? targetLanguage,
    Value<String>? phrase,
    Value<String>? normalizedPhrase,
    Value<String>? headword,
    Value<String>? zhMeaning,
    Value<String>? usageScene,
    Value<String>? dialogueJson,
    Value<String>? registerTag,
    Value<String>? coreCategory,
    Value<String>? contextTag,
    Value<String>? topicTag,
    Value<String>? pushedDate,
    Value<DateTime>? pushedAt,
    Value<String>? source,
    Value<bool>? isBookmarked,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LearningItemsCompanion(
      id: id ?? this.id,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      phrase: phrase ?? this.phrase,
      normalizedPhrase: normalizedPhrase ?? this.normalizedPhrase,
      headword: headword ?? this.headword,
      zhMeaning: zhMeaning ?? this.zhMeaning,
      usageScene: usageScene ?? this.usageScene,
      dialogueJson: dialogueJson ?? this.dialogueJson,
      registerTag: registerTag ?? this.registerTag,
      coreCategory: coreCategory ?? this.coreCategory,
      contextTag: contextTag ?? this.contextTag,
      topicTag: topicTag ?? this.topicTag,
      pushedDate: pushedDate ?? this.pushedDate,
      pushedAt: pushedAt ?? this.pushedAt,
      source: source ?? this.source,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (phrase.present) {
      map['phrase'] = Variable<String>(phrase.value);
    }
    if (normalizedPhrase.present) {
      map['normalized_phrase'] = Variable<String>(normalizedPhrase.value);
    }
    if (headword.present) {
      map['headword'] = Variable<String>(headword.value);
    }
    if (zhMeaning.present) {
      map['zh_meaning'] = Variable<String>(zhMeaning.value);
    }
    if (usageScene.present) {
      map['usage_scene'] = Variable<String>(usageScene.value);
    }
    if (dialogueJson.present) {
      map['dialogue_json'] = Variable<String>(dialogueJson.value);
    }
    if (registerTag.present) {
      map['register_tag'] = Variable<String>(registerTag.value);
    }
    if (coreCategory.present) {
      map['core_category'] = Variable<String>(coreCategory.value);
    }
    if (contextTag.present) {
      map['context_tag'] = Variable<String>(contextTag.value);
    }
    if (topicTag.present) {
      map['topic_tag'] = Variable<String>(topicTag.value);
    }
    if (pushedDate.present) {
      map['pushed_date'] = Variable<String>(pushedDate.value);
    }
    if (pushedAt.present) {
      map['pushed_at'] = Variable<DateTime>(pushedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (isBookmarked.present) {
      map['is_bookmarked'] = Variable<bool>(isBookmarked.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearningItemsCompanion(')
          ..write('id: $id, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('phrase: $phrase, ')
          ..write('normalizedPhrase: $normalizedPhrase, ')
          ..write('headword: $headword, ')
          ..write('zhMeaning: $zhMeaning, ')
          ..write('usageScene: $usageScene, ')
          ..write('dialogueJson: $dialogueJson, ')
          ..write('registerTag: $registerTag, ')
          ..write('coreCategory: $coreCategory, ')
          ..write('contextTag: $contextTag, ')
          ..write('topicTag: $topicTag, ')
          ..write('pushedDate: $pushedDate, ')
          ..write('pushedAt: $pushedAt, ')
          ..write('source: $source, ')
          ..write('isBookmarked: $isBookmarked, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReviewStatesTable extends ReviewStates
    with TableInfo<$ReviewStatesTable, ReviewState> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReviewStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES learning_items (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _masteryStatusMeta = const VerificationMeta(
    'masteryStatus',
  );
  @override
  late final GeneratedColumn<String> masteryStatus = GeneratedColumn<String>(
    'mastery_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('new'),
  );
  static const VerificationMeta _easeFactorMeta = const VerificationMeta(
    'easeFactor',
  );
  @override
  late final GeneratedColumn<double> easeFactor = GeneratedColumn<double>(
    'ease_factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(2.5),
  );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _repetitionsMeta = const VerificationMeta(
    'repetitions',
  );
  @override
  late final GeneratedColumn<int> repetitions = GeneratedColumn<int>(
    'repetitions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextReviewAtMeta = const VerificationMeta(
    'nextReviewAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextReviewAt = GeneratedColumn<DateTime>(
    'next_review_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastReviewedAtMeta = const VerificationMeta(
    'lastReviewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastReviewedAt =
      GeneratedColumn<DateTime>(
        'last_reviewed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    itemId,
    masteryStatus,
    easeFactor,
    intervalDays,
    repetitions,
    nextReviewAt,
    lastReviewedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'review_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReviewState> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('mastery_status')) {
      context.handle(
        _masteryStatusMeta,
        masteryStatus.isAcceptableOrUnknown(
          data['mastery_status']!,
          _masteryStatusMeta,
        ),
      );
    }
    if (data.containsKey('ease_factor')) {
      context.handle(
        _easeFactorMeta,
        easeFactor.isAcceptableOrUnknown(data['ease_factor']!, _easeFactorMeta),
      );
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('repetitions')) {
      context.handle(
        _repetitionsMeta,
        repetitions.isAcceptableOrUnknown(
          data['repetitions']!,
          _repetitionsMeta,
        ),
      );
    }
    if (data.containsKey('next_review_at')) {
      context.handle(
        _nextReviewAtMeta,
        nextReviewAt.isAcceptableOrUnknown(
          data['next_review_at']!,
          _nextReviewAtMeta,
        ),
      );
    }
    if (data.containsKey('last_reviewed_at')) {
      context.handle(
        _lastReviewedAtMeta,
        lastReviewedAt.isAcceptableOrUnknown(
          data['last_reviewed_at']!,
          _lastReviewedAtMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {itemId};
  @override
  ReviewState map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReviewState(
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      masteryStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mastery_status'],
      )!,
      easeFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ease_factor'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      repetitions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repetitions'],
      )!,
      nextReviewAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_review_at'],
      ),
      lastReviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_reviewed_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ReviewStatesTable createAlias(String alias) {
    return $ReviewStatesTable(attachedDatabase, alias);
  }
}

class ReviewState extends DataClass implements Insertable<ReviewState> {
  final String itemId;
  final String masteryStatus;
  final double easeFactor;
  final int intervalDays;
  final int repetitions;
  final DateTime? nextReviewAt;
  final DateTime? lastReviewedAt;
  final DateTime updatedAt;
  const ReviewState({
    required this.itemId,
    required this.masteryStatus,
    required this.easeFactor,
    required this.intervalDays,
    required this.repetitions,
    this.nextReviewAt,
    this.lastReviewedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['item_id'] = Variable<String>(itemId);
    map['mastery_status'] = Variable<String>(masteryStatus);
    map['ease_factor'] = Variable<double>(easeFactor);
    map['interval_days'] = Variable<int>(intervalDays);
    map['repetitions'] = Variable<int>(repetitions);
    if (!nullToAbsent || nextReviewAt != null) {
      map['next_review_at'] = Variable<DateTime>(nextReviewAt);
    }
    if (!nullToAbsent || lastReviewedAt != null) {
      map['last_reviewed_at'] = Variable<DateTime>(lastReviewedAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ReviewStatesCompanion toCompanion(bool nullToAbsent) {
    return ReviewStatesCompanion(
      itemId: Value(itemId),
      masteryStatus: Value(masteryStatus),
      easeFactor: Value(easeFactor),
      intervalDays: Value(intervalDays),
      repetitions: Value(repetitions),
      nextReviewAt: nextReviewAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextReviewAt),
      lastReviewedAt: lastReviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReviewedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ReviewState.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReviewState(
      itemId: serializer.fromJson<String>(json['itemId']),
      masteryStatus: serializer.fromJson<String>(json['masteryStatus']),
      easeFactor: serializer.fromJson<double>(json['easeFactor']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      repetitions: serializer.fromJson<int>(json['repetitions']),
      nextReviewAt: serializer.fromJson<DateTime?>(json['nextReviewAt']),
      lastReviewedAt: serializer.fromJson<DateTime?>(json['lastReviewedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'itemId': serializer.toJson<String>(itemId),
      'masteryStatus': serializer.toJson<String>(masteryStatus),
      'easeFactor': serializer.toJson<double>(easeFactor),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'repetitions': serializer.toJson<int>(repetitions),
      'nextReviewAt': serializer.toJson<DateTime?>(nextReviewAt),
      'lastReviewedAt': serializer.toJson<DateTime?>(lastReviewedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ReviewState copyWith({
    String? itemId,
    String? masteryStatus,
    double? easeFactor,
    int? intervalDays,
    int? repetitions,
    Value<DateTime?> nextReviewAt = const Value.absent(),
    Value<DateTime?> lastReviewedAt = const Value.absent(),
    DateTime? updatedAt,
  }) => ReviewState(
    itemId: itemId ?? this.itemId,
    masteryStatus: masteryStatus ?? this.masteryStatus,
    easeFactor: easeFactor ?? this.easeFactor,
    intervalDays: intervalDays ?? this.intervalDays,
    repetitions: repetitions ?? this.repetitions,
    nextReviewAt: nextReviewAt.present ? nextReviewAt.value : this.nextReviewAt,
    lastReviewedAt: lastReviewedAt.present
        ? lastReviewedAt.value
        : this.lastReviewedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ReviewState copyWithCompanion(ReviewStatesCompanion data) {
    return ReviewState(
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      masteryStatus: data.masteryStatus.present
          ? data.masteryStatus.value
          : this.masteryStatus,
      easeFactor: data.easeFactor.present
          ? data.easeFactor.value
          : this.easeFactor,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      repetitions: data.repetitions.present
          ? data.repetitions.value
          : this.repetitions,
      nextReviewAt: data.nextReviewAt.present
          ? data.nextReviewAt.value
          : this.nextReviewAt,
      lastReviewedAt: data.lastReviewedAt.present
          ? data.lastReviewedAt.value
          : this.lastReviewedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReviewState(')
          ..write('itemId: $itemId, ')
          ..write('masteryStatus: $masteryStatus, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('repetitions: $repetitions, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    itemId,
    masteryStatus,
    easeFactor,
    intervalDays,
    repetitions,
    nextReviewAt,
    lastReviewedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReviewState &&
          other.itemId == this.itemId &&
          other.masteryStatus == this.masteryStatus &&
          other.easeFactor == this.easeFactor &&
          other.intervalDays == this.intervalDays &&
          other.repetitions == this.repetitions &&
          other.nextReviewAt == this.nextReviewAt &&
          other.lastReviewedAt == this.lastReviewedAt &&
          other.updatedAt == this.updatedAt);
}

class ReviewStatesCompanion extends UpdateCompanion<ReviewState> {
  final Value<String> itemId;
  final Value<String> masteryStatus;
  final Value<double> easeFactor;
  final Value<int> intervalDays;
  final Value<int> repetitions;
  final Value<DateTime?> nextReviewAt;
  final Value<DateTime?> lastReviewedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ReviewStatesCompanion({
    this.itemId = const Value.absent(),
    this.masteryStatus = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReviewStatesCompanion.insert({
    required String itemId,
    this.masteryStatus = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : itemId = Value(itemId),
       updatedAt = Value(updatedAt);
  static Insertable<ReviewState> custom({
    Expression<String>? itemId,
    Expression<String>? masteryStatus,
    Expression<double>? easeFactor,
    Expression<int>? intervalDays,
    Expression<int>? repetitions,
    Expression<DateTime>? nextReviewAt,
    Expression<DateTime>? lastReviewedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (itemId != null) 'item_id': itemId,
      if (masteryStatus != null) 'mastery_status': masteryStatus,
      if (easeFactor != null) 'ease_factor': easeFactor,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (repetitions != null) 'repetitions': repetitions,
      if (nextReviewAt != null) 'next_review_at': nextReviewAt,
      if (lastReviewedAt != null) 'last_reviewed_at': lastReviewedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReviewStatesCompanion copyWith({
    Value<String>? itemId,
    Value<String>? masteryStatus,
    Value<double>? easeFactor,
    Value<int>? intervalDays,
    Value<int>? repetitions,
    Value<DateTime?>? nextReviewAt,
    Value<DateTime?>? lastReviewedAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ReviewStatesCompanion(
      itemId: itemId ?? this.itemId,
      masteryStatus: masteryStatus ?? this.masteryStatus,
      easeFactor: easeFactor ?? this.easeFactor,
      intervalDays: intervalDays ?? this.intervalDays,
      repetitions: repetitions ?? this.repetitions,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (masteryStatus.present) {
      map['mastery_status'] = Variable<String>(masteryStatus.value);
    }
    if (easeFactor.present) {
      map['ease_factor'] = Variable<double>(easeFactor.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (repetitions.present) {
      map['repetitions'] = Variable<int>(repetitions.value);
    }
    if (nextReviewAt.present) {
      map['next_review_at'] = Variable<DateTime>(nextReviewAt.value);
    }
    if (lastReviewedAt.present) {
      map['last_reviewed_at'] = Variable<DateTime>(lastReviewedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewStatesCompanion(')
          ..write('itemId: $itemId, ')
          ..write('masteryStatus: $masteryStatus, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('repetitions: $repetitions, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LearningItemsTable learningItems = $LearningItemsTable(this);
  late final $ReviewStatesTable reviewStates = $ReviewStatesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    learningItems,
    reviewStates,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'learning_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('review_states', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$LearningItemsTableCreateCompanionBuilder =
    LearningItemsCompanion Function({
      required String id,
      Value<String> targetLanguage,
      required String phrase,
      required String normalizedPhrase,
      required String headword,
      required String zhMeaning,
      required String usageScene,
      required String dialogueJson,
      required String registerTag,
      required String coreCategory,
      required String contextTag,
      required String topicTag,
      required String pushedDate,
      required DateTime pushedAt,
      Value<String> source,
      Value<bool> isBookmarked,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$LearningItemsTableUpdateCompanionBuilder =
    LearningItemsCompanion Function({
      Value<String> id,
      Value<String> targetLanguage,
      Value<String> phrase,
      Value<String> normalizedPhrase,
      Value<String> headword,
      Value<String> zhMeaning,
      Value<String> usageScene,
      Value<String> dialogueJson,
      Value<String> registerTag,
      Value<String> coreCategory,
      Value<String> contextTag,
      Value<String> topicTag,
      Value<String> pushedDate,
      Value<DateTime> pushedAt,
      Value<String> source,
      Value<bool> isBookmarked,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$LearningItemsTableReferences
    extends BaseReferences<_$AppDatabase, $LearningItemsTable, LearningItem> {
  $$LearningItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ReviewStatesTable, List<ReviewState>>
  _reviewStatesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reviewStates,
    aliasName: 'learning_items__id__review_states__item_id',
  );

  $$ReviewStatesTableProcessedTableManager get reviewStatesRefs {
    final manager = $$ReviewStatesTableTableManager(
      $_db,
      $_db.reviewStates,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reviewStatesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LearningItemsTableFilterComposer
    extends Composer<_$AppDatabase, $LearningItemsTable> {
  $$LearningItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phrase => $composableBuilder(
    column: $table.phrase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedPhrase => $composableBuilder(
    column: $table.normalizedPhrase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get headword => $composableBuilder(
    column: $table.headword,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zhMeaning => $composableBuilder(
    column: $table.zhMeaning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get usageScene => $composableBuilder(
    column: $table.usageScene,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dialogueJson => $composableBuilder(
    column: $table.dialogueJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get registerTag => $composableBuilder(
    column: $table.registerTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coreCategory => $composableBuilder(
    column: $table.coreCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contextTag => $composableBuilder(
    column: $table.contextTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topicTag => $composableBuilder(
    column: $table.topicTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pushedDate => $composableBuilder(
    column: $table.pushedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pushedAt => $composableBuilder(
    column: $table.pushedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBookmarked => $composableBuilder(
    column: $table.isBookmarked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> reviewStatesRefs(
    Expression<bool> Function($$ReviewStatesTableFilterComposer f) f,
  ) {
    final $$ReviewStatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviewStates,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewStatesTableFilterComposer(
            $db: $db,
            $table: $db.reviewStates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LearningItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $LearningItemsTable> {
  $$LearningItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phrase => $composableBuilder(
    column: $table.phrase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedPhrase => $composableBuilder(
    column: $table.normalizedPhrase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get headword => $composableBuilder(
    column: $table.headword,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zhMeaning => $composableBuilder(
    column: $table.zhMeaning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get usageScene => $composableBuilder(
    column: $table.usageScene,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dialogueJson => $composableBuilder(
    column: $table.dialogueJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get registerTag => $composableBuilder(
    column: $table.registerTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coreCategory => $composableBuilder(
    column: $table.coreCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contextTag => $composableBuilder(
    column: $table.contextTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topicTag => $composableBuilder(
    column: $table.topicTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pushedDate => $composableBuilder(
    column: $table.pushedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pushedAt => $composableBuilder(
    column: $table.pushedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBookmarked => $composableBuilder(
    column: $table.isBookmarked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LearningItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LearningItemsTable> {
  $$LearningItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phrase =>
      $composableBuilder(column: $table.phrase, builder: (column) => column);

  GeneratedColumn<String> get normalizedPhrase => $composableBuilder(
    column: $table.normalizedPhrase,
    builder: (column) => column,
  );

  GeneratedColumn<String> get headword =>
      $composableBuilder(column: $table.headword, builder: (column) => column);

  GeneratedColumn<String> get zhMeaning =>
      $composableBuilder(column: $table.zhMeaning, builder: (column) => column);

  GeneratedColumn<String> get usageScene => $composableBuilder(
    column: $table.usageScene,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dialogueJson => $composableBuilder(
    column: $table.dialogueJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get registerTag => $composableBuilder(
    column: $table.registerTag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coreCategory => $composableBuilder(
    column: $table.coreCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contextTag => $composableBuilder(
    column: $table.contextTag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get topicTag =>
      $composableBuilder(column: $table.topicTag, builder: (column) => column);

  GeneratedColumn<String> get pushedDate => $composableBuilder(
    column: $table.pushedDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get pushedAt =>
      $composableBuilder(column: $table.pushedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<bool> get isBookmarked => $composableBuilder(
    column: $table.isBookmarked,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> reviewStatesRefs<T extends Object>(
    Expression<T> Function($$ReviewStatesTableAnnotationComposer a) f,
  ) {
    final $$ReviewStatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviewStates,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewStatesTableAnnotationComposer(
            $db: $db,
            $table: $db.reviewStates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LearningItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LearningItemsTable,
          LearningItem,
          $$LearningItemsTableFilterComposer,
          $$LearningItemsTableOrderingComposer,
          $$LearningItemsTableAnnotationComposer,
          $$LearningItemsTableCreateCompanionBuilder,
          $$LearningItemsTableUpdateCompanionBuilder,
          (LearningItem, $$LearningItemsTableReferences),
          LearningItem,
          PrefetchHooks Function({bool reviewStatesRefs})
        > {
  $$LearningItemsTableTableManager(_$AppDatabase db, $LearningItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LearningItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LearningItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LearningItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> targetLanguage = const Value.absent(),
                Value<String> phrase = const Value.absent(),
                Value<String> normalizedPhrase = const Value.absent(),
                Value<String> headword = const Value.absent(),
                Value<String> zhMeaning = const Value.absent(),
                Value<String> usageScene = const Value.absent(),
                Value<String> dialogueJson = const Value.absent(),
                Value<String> registerTag = const Value.absent(),
                Value<String> coreCategory = const Value.absent(),
                Value<String> contextTag = const Value.absent(),
                Value<String> topicTag = const Value.absent(),
                Value<String> pushedDate = const Value.absent(),
                Value<DateTime> pushedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<bool> isBookmarked = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LearningItemsCompanion(
                id: id,
                targetLanguage: targetLanguage,
                phrase: phrase,
                normalizedPhrase: normalizedPhrase,
                headword: headword,
                zhMeaning: zhMeaning,
                usageScene: usageScene,
                dialogueJson: dialogueJson,
                registerTag: registerTag,
                coreCategory: coreCategory,
                contextTag: contextTag,
                topicTag: topicTag,
                pushedDate: pushedDate,
                pushedAt: pushedAt,
                source: source,
                isBookmarked: isBookmarked,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> targetLanguage = const Value.absent(),
                required String phrase,
                required String normalizedPhrase,
                required String headword,
                required String zhMeaning,
                required String usageScene,
                required String dialogueJson,
                required String registerTag,
                required String coreCategory,
                required String contextTag,
                required String topicTag,
                required String pushedDate,
                required DateTime pushedAt,
                Value<String> source = const Value.absent(),
                Value<bool> isBookmarked = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LearningItemsCompanion.insert(
                id: id,
                targetLanguage: targetLanguage,
                phrase: phrase,
                normalizedPhrase: normalizedPhrase,
                headword: headword,
                zhMeaning: zhMeaning,
                usageScene: usageScene,
                dialogueJson: dialogueJson,
                registerTag: registerTag,
                coreCategory: coreCategory,
                contextTag: contextTag,
                topicTag: topicTag,
                pushedDate: pushedDate,
                pushedAt: pushedAt,
                source: source,
                isBookmarked: isBookmarked,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LearningItemsTable, LearningItem>(table),
                  $$LearningItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({reviewStatesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (reviewStatesRefs) db.reviewStates],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (reviewStatesRefs)
                    await $_getPrefetchedDataByColumns<
                      LearningItem,
                      $LearningItemsTable,
                      ReviewState,
                      $ReviewStatesTable
                    >(
                      currentTable: table,
                      referencedTable: $$LearningItemsTableReferences
                          ._reviewStatesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LearningItemsTableReferences(
                            db,
                            table,
                            p0,
                          ).reviewStatesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'item_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$LearningItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LearningItemsTable,
      LearningItem,
      $$LearningItemsTableFilterComposer,
      $$LearningItemsTableOrderingComposer,
      $$LearningItemsTableAnnotationComposer,
      $$LearningItemsTableCreateCompanionBuilder,
      $$LearningItemsTableUpdateCompanionBuilder,
      (LearningItem, $$LearningItemsTableReferences),
      LearningItem,
      PrefetchHooks Function({bool reviewStatesRefs})
    >;
typedef $$ReviewStatesTableCreateCompanionBuilder =
    ReviewStatesCompanion Function({
      required String itemId,
      Value<String> masteryStatus,
      Value<double> easeFactor,
      Value<int> intervalDays,
      Value<int> repetitions,
      Value<DateTime?> nextReviewAt,
      Value<DateTime?> lastReviewedAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ReviewStatesTableUpdateCompanionBuilder =
    ReviewStatesCompanion Function({
      Value<String> itemId,
      Value<String> masteryStatus,
      Value<double> easeFactor,
      Value<int> intervalDays,
      Value<int> repetitions,
      Value<DateTime?> nextReviewAt,
      Value<DateTime?> lastReviewedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$ReviewStatesTableReferences
    extends BaseReferences<_$AppDatabase, $ReviewStatesTable, ReviewState> {
  $$ReviewStatesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LearningItemsTable _itemIdTable(_$AppDatabase db) => db.learningItems
      .createAlias('review_states__item_id__learning_items__id');

  $$LearningItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<String>('item_id')!;

    final manager = $$LearningItemsTableTableManager(
      $_db,
      $_db.learningItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReviewStatesTableFilterComposer
    extends Composer<_$AppDatabase, $ReviewStatesTable> {
  $$ReviewStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get masteryStatus => $composableBuilder(
    column: $table.masteryStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$LearningItemsTableFilterComposer get itemId {
    final $$LearningItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.learningItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearningItemsTableFilterComposer(
            $db: $db,
            $table: $db.learningItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReviewStatesTable> {
  $$ReviewStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get masteryStatus => $composableBuilder(
    column: $table.masteryStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$LearningItemsTableOrderingComposer get itemId {
    final $$LearningItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.learningItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearningItemsTableOrderingComposer(
            $db: $db,
            $table: $db.learningItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReviewStatesTable> {
  $$ReviewStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get masteryStatus => $composableBuilder(
    column: $table.masteryStatus,
    builder: (column) => column,
  );

  GeneratedColumn<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$LearningItemsTableAnnotationComposer get itemId {
    final $$LearningItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.learningItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearningItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.learningItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReviewStatesTable,
          ReviewState,
          $$ReviewStatesTableFilterComposer,
          $$ReviewStatesTableOrderingComposer,
          $$ReviewStatesTableAnnotationComposer,
          $$ReviewStatesTableCreateCompanionBuilder,
          $$ReviewStatesTableUpdateCompanionBuilder,
          (ReviewState, $$ReviewStatesTableReferences),
          ReviewState,
          PrefetchHooks Function({bool itemId})
        > {
  $$ReviewStatesTableTableManager(_$AppDatabase db, $ReviewStatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReviewStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReviewStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReviewStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> itemId = const Value.absent(),
                Value<String> masteryStatus = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<DateTime?> nextReviewAt = const Value.absent(),
                Value<DateTime?> lastReviewedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReviewStatesCompanion(
                itemId: itemId,
                masteryStatus: masteryStatus,
                easeFactor: easeFactor,
                intervalDays: intervalDays,
                repetitions: repetitions,
                nextReviewAt: nextReviewAt,
                lastReviewedAt: lastReviewedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String itemId,
                Value<String> masteryStatus = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<DateTime?> nextReviewAt = const Value.absent(),
                Value<DateTime?> lastReviewedAt = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ReviewStatesCompanion.insert(
                itemId: itemId,
                masteryStatus: masteryStatus,
                easeFactor: easeFactor,
                intervalDays: intervalDays,
                repetitions: repetitions,
                nextReviewAt: nextReviewAt,
                lastReviewedAt: lastReviewedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReviewStatesTable, ReviewState>(table),
                  $$ReviewStatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false}) {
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
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$ReviewStatesTableReferences
                            ._itemIdTable(db),
                        referencedColumn: $$ReviewStatesTableReferences
                            ._itemIdTable(db)
                            .id,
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

typedef $$ReviewStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReviewStatesTable,
      ReviewState,
      $$ReviewStatesTableFilterComposer,
      $$ReviewStatesTableOrderingComposer,
      $$ReviewStatesTableAnnotationComposer,
      $$ReviewStatesTableCreateCompanionBuilder,
      $$ReviewStatesTableUpdateCompanionBuilder,
      (ReviewState, $$ReviewStatesTableReferences),
      ReviewState,
      PrefetchHooks Function({bool itemId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LearningItemsTableTableManager get learningItems =>
      $$LearningItemsTableTableManager(_db, _db.learningItems);
  $$ReviewStatesTableTableManager get reviewStates =>
      $$ReviewStatesTableTableManager(_db, _db.reviewStates);
}
