// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $InstrumentsTable extends Instruments
    with TableInfo<$InstrumentsTable, InstrumentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstrumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _symbolMeta = const VerificationMeta('symbol');
  @override
  late final GeneratedColumn<String> symbol = GeneratedColumn<String>(
    'symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerSymbolMeta = const VerificationMeta(
    'providerSymbol',
  );
  @override
  late final GeneratedColumn<String> providerSymbol = GeneratedColumn<String>(
    'provider_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exchangeMeta = const VerificationMeta(
    'exchange',
  );
  @override
  late final GeneratedColumn<String> exchange = GeneratedColumn<String>(
    'exchange',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _regionMeta = const VerificationMeta('region');
  @override
  late final GeneratedColumn<String> region = GeneratedColumn<String>(
    'region',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isPersonalMeta = const VerificationMeta(
    'isPersonal',
  );
  @override
  late final GeneratedColumn<bool> isPersonal = GeneratedColumn<bool>(
    'is_personal',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_personal" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    symbol,
    providerSymbol,
    name,
    exchange,
    currency,
    region,
    isActive,
    isPersonal,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'instruments';
  @override
  VerificationContext validateIntegrity(
    Insertable<InstrumentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('symbol')) {
      context.handle(
        _symbolMeta,
        symbol.isAcceptableOrUnknown(data['symbol']!, _symbolMeta),
      );
    } else if (isInserting) {
      context.missing(_symbolMeta);
    }
    if (data.containsKey('provider_symbol')) {
      context.handle(
        _providerSymbolMeta,
        providerSymbol.isAcceptableOrUnknown(
          data['provider_symbol']!,
          _providerSymbolMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_providerSymbolMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('exchange')) {
      context.handle(
        _exchangeMeta,
        exchange.isAcceptableOrUnknown(data['exchange']!, _exchangeMeta),
      );
    } else if (isInserting) {
      context.missing(_exchangeMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('region')) {
      context.handle(
        _regionMeta,
        region.isAcceptableOrUnknown(data['region']!, _regionMeta),
      );
    } else if (isInserting) {
      context.missing(_regionMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('is_personal')) {
      context.handle(
        _isPersonalMeta,
        isPersonal.isAcceptableOrUnknown(data['is_personal']!, _isPersonalMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InstrumentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InstrumentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      symbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symbol'],
      )!,
      providerSymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider_symbol'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      exchange: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exchange'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      region: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}region'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      isPersonal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_personal'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $InstrumentsTable createAlias(String alias) {
    return $InstrumentsTable(attachedDatabase, alias);
  }
}

class InstrumentRow extends DataClass implements Insertable<InstrumentRow> {
  final String id;
  final String symbol;
  final String providerSymbol;
  final String name;
  final String exchange;
  final String currency;
  final String region;
  final bool isActive;
  final bool isPersonal;
  final int sortOrder;
  const InstrumentRow({
    required this.id,
    required this.symbol,
    required this.providerSymbol,
    required this.name,
    required this.exchange,
    required this.currency,
    required this.region,
    required this.isActive,
    required this.isPersonal,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['symbol'] = Variable<String>(symbol);
    map['provider_symbol'] = Variable<String>(providerSymbol);
    map['name'] = Variable<String>(name);
    map['exchange'] = Variable<String>(exchange);
    map['currency'] = Variable<String>(currency);
    map['region'] = Variable<String>(region);
    map['is_active'] = Variable<bool>(isActive);
    map['is_personal'] = Variable<bool>(isPersonal);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  InstrumentsCompanion toCompanion(bool nullToAbsent) {
    return InstrumentsCompanion(
      id: Value(id),
      symbol: Value(symbol),
      providerSymbol: Value(providerSymbol),
      name: Value(name),
      exchange: Value(exchange),
      currency: Value(currency),
      region: Value(region),
      isActive: Value(isActive),
      isPersonal: Value(isPersonal),
      sortOrder: Value(sortOrder),
    );
  }

  factory InstrumentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InstrumentRow(
      id: serializer.fromJson<String>(json['id']),
      symbol: serializer.fromJson<String>(json['symbol']),
      providerSymbol: serializer.fromJson<String>(json['providerSymbol']),
      name: serializer.fromJson<String>(json['name']),
      exchange: serializer.fromJson<String>(json['exchange']),
      currency: serializer.fromJson<String>(json['currency']),
      region: serializer.fromJson<String>(json['region']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      isPersonal: serializer.fromJson<bool>(json['isPersonal']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'symbol': serializer.toJson<String>(symbol),
      'providerSymbol': serializer.toJson<String>(providerSymbol),
      'name': serializer.toJson<String>(name),
      'exchange': serializer.toJson<String>(exchange),
      'currency': serializer.toJson<String>(currency),
      'region': serializer.toJson<String>(region),
      'isActive': serializer.toJson<bool>(isActive),
      'isPersonal': serializer.toJson<bool>(isPersonal),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  InstrumentRow copyWith({
    String? id,
    String? symbol,
    String? providerSymbol,
    String? name,
    String? exchange,
    String? currency,
    String? region,
    bool? isActive,
    bool? isPersonal,
    int? sortOrder,
  }) => InstrumentRow(
    id: id ?? this.id,
    symbol: symbol ?? this.symbol,
    providerSymbol: providerSymbol ?? this.providerSymbol,
    name: name ?? this.name,
    exchange: exchange ?? this.exchange,
    currency: currency ?? this.currency,
    region: region ?? this.region,
    isActive: isActive ?? this.isActive,
    isPersonal: isPersonal ?? this.isPersonal,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  InstrumentRow copyWithCompanion(InstrumentsCompanion data) {
    return InstrumentRow(
      id: data.id.present ? data.id.value : this.id,
      symbol: data.symbol.present ? data.symbol.value : this.symbol,
      providerSymbol: data.providerSymbol.present
          ? data.providerSymbol.value
          : this.providerSymbol,
      name: data.name.present ? data.name.value : this.name,
      exchange: data.exchange.present ? data.exchange.value : this.exchange,
      currency: data.currency.present ? data.currency.value : this.currency,
      region: data.region.present ? data.region.value : this.region,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      isPersonal: data.isPersonal.present
          ? data.isPersonal.value
          : this.isPersonal,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InstrumentRow(')
          ..write('id: $id, ')
          ..write('symbol: $symbol, ')
          ..write('providerSymbol: $providerSymbol, ')
          ..write('name: $name, ')
          ..write('exchange: $exchange, ')
          ..write('currency: $currency, ')
          ..write('region: $region, ')
          ..write('isActive: $isActive, ')
          ..write('isPersonal: $isPersonal, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    symbol,
    providerSymbol,
    name,
    exchange,
    currency,
    region,
    isActive,
    isPersonal,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InstrumentRow &&
          other.id == this.id &&
          other.symbol == this.symbol &&
          other.providerSymbol == this.providerSymbol &&
          other.name == this.name &&
          other.exchange == this.exchange &&
          other.currency == this.currency &&
          other.region == this.region &&
          other.isActive == this.isActive &&
          other.isPersonal == this.isPersonal &&
          other.sortOrder == this.sortOrder);
}

class InstrumentsCompanion extends UpdateCompanion<InstrumentRow> {
  final Value<String> id;
  final Value<String> symbol;
  final Value<String> providerSymbol;
  final Value<String> name;
  final Value<String> exchange;
  final Value<String> currency;
  final Value<String> region;
  final Value<bool> isActive;
  final Value<bool> isPersonal;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const InstrumentsCompanion({
    this.id = const Value.absent(),
    this.symbol = const Value.absent(),
    this.providerSymbol = const Value.absent(),
    this.name = const Value.absent(),
    this.exchange = const Value.absent(),
    this.currency = const Value.absent(),
    this.region = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isPersonal = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InstrumentsCompanion.insert({
    required String id,
    required String symbol,
    required String providerSymbol,
    required String name,
    required String exchange,
    required String currency,
    required String region,
    this.isActive = const Value.absent(),
    this.isPersonal = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       symbol = Value(symbol),
       providerSymbol = Value(providerSymbol),
       name = Value(name),
       exchange = Value(exchange),
       currency = Value(currency),
       region = Value(region);
  static Insertable<InstrumentRow> custom({
    Expression<String>? id,
    Expression<String>? symbol,
    Expression<String>? providerSymbol,
    Expression<String>? name,
    Expression<String>? exchange,
    Expression<String>? currency,
    Expression<String>? region,
    Expression<bool>? isActive,
    Expression<bool>? isPersonal,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (symbol != null) 'symbol': symbol,
      if (providerSymbol != null) 'provider_symbol': providerSymbol,
      if (name != null) 'name': name,
      if (exchange != null) 'exchange': exchange,
      if (currency != null) 'currency': currency,
      if (region != null) 'region': region,
      if (isActive != null) 'is_active': isActive,
      if (isPersonal != null) 'is_personal': isPersonal,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InstrumentsCompanion copyWith({
    Value<String>? id,
    Value<String>? symbol,
    Value<String>? providerSymbol,
    Value<String>? name,
    Value<String>? exchange,
    Value<String>? currency,
    Value<String>? region,
    Value<bool>? isActive,
    Value<bool>? isPersonal,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return InstrumentsCompanion(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      providerSymbol: providerSymbol ?? this.providerSymbol,
      name: name ?? this.name,
      exchange: exchange ?? this.exchange,
      currency: currency ?? this.currency,
      region: region ?? this.region,
      isActive: isActive ?? this.isActive,
      isPersonal: isPersonal ?? this.isPersonal,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (symbol.present) {
      map['symbol'] = Variable<String>(symbol.value);
    }
    if (providerSymbol.present) {
      map['provider_symbol'] = Variable<String>(providerSymbol.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (exchange.present) {
      map['exchange'] = Variable<String>(exchange.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (region.present) {
      map['region'] = Variable<String>(region.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (isPersonal.present) {
      map['is_personal'] = Variable<bool>(isPersonal.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstrumentsCompanion(')
          ..write('id: $id, ')
          ..write('symbol: $symbol, ')
          ..write('providerSymbol: $providerSymbol, ')
          ..write('name: $name, ')
          ..write('exchange: $exchange, ')
          ..write('currency: $currency, ')
          ..write('region: $region, ')
          ..write('isActive: $isActive, ')
          ..write('isPersonal: $isPersonal, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailyBarsTable extends DailyBars
    with TableInfo<$DailyBarsTable, DailyBarRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyBarsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<String> instrumentId = GeneratedColumn<String>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instruments (id)',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _openMeta = const VerificationMeta('open');
  @override
  late final GeneratedColumn<double> open = GeneratedColumn<double>(
    'open',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _highMeta = const VerificationMeta('high');
  @override
  late final GeneratedColumn<double> high = GeneratedColumn<double>(
    'high',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lowMeta = const VerificationMeta('low');
  @override
  late final GeneratedColumn<double> low = GeneratedColumn<double>(
    'low',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _closeMeta = const VerificationMeta('close');
  @override
  late final GeneratedColumn<double> close = GeneratedColumn<double>(
    'close',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _volumeMeta = const VerificationMeta('volume');
  @override
  late final GeneratedColumn<double> volume = GeneratedColumn<double>(
    'volume',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _turnoverMeta = const VerificationMeta(
    'turnover',
  );
  @override
  late final GeneratedColumn<double> turnover = GeneratedColumn<double>(
    'turnover',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isProvisionalMeta = const VerificationMeta(
    'isProvisional',
  );
  @override
  late final GeneratedColumn<bool> isProvisional = GeneratedColumn<bool>(
    'is_provisional',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_provisional" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    instrumentId,
    date,
    open,
    high,
    low,
    close,
    volume,
    turnover,
    isProvisional,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_bars';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyBarRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('open')) {
      context.handle(
        _openMeta,
        open.isAcceptableOrUnknown(data['open']!, _openMeta),
      );
    }
    if (data.containsKey('high')) {
      context.handle(
        _highMeta,
        high.isAcceptableOrUnknown(data['high']!, _highMeta),
      );
    }
    if (data.containsKey('low')) {
      context.handle(
        _lowMeta,
        low.isAcceptableOrUnknown(data['low']!, _lowMeta),
      );
    }
    if (data.containsKey('close')) {
      context.handle(
        _closeMeta,
        close.isAcceptableOrUnknown(data['close']!, _closeMeta),
      );
    } else if (isInserting) {
      context.missing(_closeMeta);
    }
    if (data.containsKey('volume')) {
      context.handle(
        _volumeMeta,
        volume.isAcceptableOrUnknown(data['volume']!, _volumeMeta),
      );
    }
    if (data.containsKey('turnover')) {
      context.handle(
        _turnoverMeta,
        turnover.isAcceptableOrUnknown(data['turnover']!, _turnoverMeta),
      );
    } else if (isInserting) {
      context.missing(_turnoverMeta);
    }
    if (data.containsKey('is_provisional')) {
      context.handle(
        _isProvisionalMeta,
        isProvisional.isAcceptableOrUnknown(
          data['is_provisional']!,
          _isProvisionalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {instrumentId, date};
  @override
  DailyBarRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyBarRow(
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      open: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}open'],
      ),
      high: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}high'],
      ),
      low: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}low'],
      ),
      close: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}close'],
      )!,
      volume: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume'],
      ),
      turnover: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}turnover'],
      )!,
      isProvisional: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_provisional'],
      )!,
    );
  }

  @override
  $DailyBarsTable createAlias(String alias) {
    return $DailyBarsTable(attachedDatabase, alias);
  }
}

class DailyBarRow extends DataClass implements Insertable<DailyBarRow> {
  final String instrumentId;
  final DateTime date;
  final double? open;
  final double? high;
  final double? low;
  final double close;
  final double? volume;
  final double turnover;
  final bool isProvisional;
  const DailyBarRow({
    required this.instrumentId,
    required this.date,
    this.open,
    this.high,
    this.low,
    required this.close,
    this.volume,
    required this.turnover,
    required this.isProvisional,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['instrument_id'] = Variable<String>(instrumentId);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || open != null) {
      map['open'] = Variable<double>(open);
    }
    if (!nullToAbsent || high != null) {
      map['high'] = Variable<double>(high);
    }
    if (!nullToAbsent || low != null) {
      map['low'] = Variable<double>(low);
    }
    map['close'] = Variable<double>(close);
    if (!nullToAbsent || volume != null) {
      map['volume'] = Variable<double>(volume);
    }
    map['turnover'] = Variable<double>(turnover);
    map['is_provisional'] = Variable<bool>(isProvisional);
    return map;
  }

  DailyBarsCompanion toCompanion(bool nullToAbsent) {
    return DailyBarsCompanion(
      instrumentId: Value(instrumentId),
      date: Value(date),
      open: open == null && nullToAbsent ? const Value.absent() : Value(open),
      high: high == null && nullToAbsent ? const Value.absent() : Value(high),
      low: low == null && nullToAbsent ? const Value.absent() : Value(low),
      close: Value(close),
      volume: volume == null && nullToAbsent
          ? const Value.absent()
          : Value(volume),
      turnover: Value(turnover),
      isProvisional: Value(isProvisional),
    );
  }

  factory DailyBarRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyBarRow(
      instrumentId: serializer.fromJson<String>(json['instrumentId']),
      date: serializer.fromJson<DateTime>(json['date']),
      open: serializer.fromJson<double?>(json['open']),
      high: serializer.fromJson<double?>(json['high']),
      low: serializer.fromJson<double?>(json['low']),
      close: serializer.fromJson<double>(json['close']),
      volume: serializer.fromJson<double?>(json['volume']),
      turnover: serializer.fromJson<double>(json['turnover']),
      isProvisional: serializer.fromJson<bool>(json['isProvisional']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'instrumentId': serializer.toJson<String>(instrumentId),
      'date': serializer.toJson<DateTime>(date),
      'open': serializer.toJson<double?>(open),
      'high': serializer.toJson<double?>(high),
      'low': serializer.toJson<double?>(low),
      'close': serializer.toJson<double>(close),
      'volume': serializer.toJson<double?>(volume),
      'turnover': serializer.toJson<double>(turnover),
      'isProvisional': serializer.toJson<bool>(isProvisional),
    };
  }

  DailyBarRow copyWith({
    String? instrumentId,
    DateTime? date,
    Value<double?> open = const Value.absent(),
    Value<double?> high = const Value.absent(),
    Value<double?> low = const Value.absent(),
    double? close,
    Value<double?> volume = const Value.absent(),
    double? turnover,
    bool? isProvisional,
  }) => DailyBarRow(
    instrumentId: instrumentId ?? this.instrumentId,
    date: date ?? this.date,
    open: open.present ? open.value : this.open,
    high: high.present ? high.value : this.high,
    low: low.present ? low.value : this.low,
    close: close ?? this.close,
    volume: volume.present ? volume.value : this.volume,
    turnover: turnover ?? this.turnover,
    isProvisional: isProvisional ?? this.isProvisional,
  );
  DailyBarRow copyWithCompanion(DailyBarsCompanion data) {
    return DailyBarRow(
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      date: data.date.present ? data.date.value : this.date,
      open: data.open.present ? data.open.value : this.open,
      high: data.high.present ? data.high.value : this.high,
      low: data.low.present ? data.low.value : this.low,
      close: data.close.present ? data.close.value : this.close,
      volume: data.volume.present ? data.volume.value : this.volume,
      turnover: data.turnover.present ? data.turnover.value : this.turnover,
      isProvisional: data.isProvisional.present
          ? data.isProvisional.value
          : this.isProvisional,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyBarRow(')
          ..write('instrumentId: $instrumentId, ')
          ..write('date: $date, ')
          ..write('open: $open, ')
          ..write('high: $high, ')
          ..write('low: $low, ')
          ..write('close: $close, ')
          ..write('volume: $volume, ')
          ..write('turnover: $turnover, ')
          ..write('isProvisional: $isProvisional')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    instrumentId,
    date,
    open,
    high,
    low,
    close,
    volume,
    turnover,
    isProvisional,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyBarRow &&
          other.instrumentId == this.instrumentId &&
          other.date == this.date &&
          other.open == this.open &&
          other.high == this.high &&
          other.low == this.low &&
          other.close == this.close &&
          other.volume == this.volume &&
          other.turnover == this.turnover &&
          other.isProvisional == this.isProvisional);
}

class DailyBarsCompanion extends UpdateCompanion<DailyBarRow> {
  final Value<String> instrumentId;
  final Value<DateTime> date;
  final Value<double?> open;
  final Value<double?> high;
  final Value<double?> low;
  final Value<double> close;
  final Value<double?> volume;
  final Value<double> turnover;
  final Value<bool> isProvisional;
  final Value<int> rowid;
  const DailyBarsCompanion({
    this.instrumentId = const Value.absent(),
    this.date = const Value.absent(),
    this.open = const Value.absent(),
    this.high = const Value.absent(),
    this.low = const Value.absent(),
    this.close = const Value.absent(),
    this.volume = const Value.absent(),
    this.turnover = const Value.absent(),
    this.isProvisional = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyBarsCompanion.insert({
    required String instrumentId,
    required DateTime date,
    this.open = const Value.absent(),
    this.high = const Value.absent(),
    this.low = const Value.absent(),
    required double close,
    this.volume = const Value.absent(),
    required double turnover,
    this.isProvisional = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : instrumentId = Value(instrumentId),
       date = Value(date),
       close = Value(close),
       turnover = Value(turnover);
  static Insertable<DailyBarRow> custom({
    Expression<String>? instrumentId,
    Expression<DateTime>? date,
    Expression<double>? open,
    Expression<double>? high,
    Expression<double>? low,
    Expression<double>? close,
    Expression<double>? volume,
    Expression<double>? turnover,
    Expression<bool>? isProvisional,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (date != null) 'date': date,
      if (open != null) 'open': open,
      if (high != null) 'high': high,
      if (low != null) 'low': low,
      if (close != null) 'close': close,
      if (volume != null) 'volume': volume,
      if (turnover != null) 'turnover': turnover,
      if (isProvisional != null) 'is_provisional': isProvisional,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyBarsCompanion copyWith({
    Value<String>? instrumentId,
    Value<DateTime>? date,
    Value<double?>? open,
    Value<double?>? high,
    Value<double?>? low,
    Value<double>? close,
    Value<double?>? volume,
    Value<double>? turnover,
    Value<bool>? isProvisional,
    Value<int>? rowid,
  }) {
    return DailyBarsCompanion(
      instrumentId: instrumentId ?? this.instrumentId,
      date: date ?? this.date,
      open: open ?? this.open,
      high: high ?? this.high,
      low: low ?? this.low,
      close: close ?? this.close,
      volume: volume ?? this.volume,
      turnover: turnover ?? this.turnover,
      isProvisional: isProvisional ?? this.isProvisional,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (instrumentId.present) {
      map['instrument_id'] = Variable<String>(instrumentId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (open.present) {
      map['open'] = Variable<double>(open.value);
    }
    if (high.present) {
      map['high'] = Variable<double>(high.value);
    }
    if (low.present) {
      map['low'] = Variable<double>(low.value);
    }
    if (close.present) {
      map['close'] = Variable<double>(close.value);
    }
    if (volume.present) {
      map['volume'] = Variable<double>(volume.value);
    }
    if (turnover.present) {
      map['turnover'] = Variable<double>(turnover.value);
    }
    if (isProvisional.present) {
      map['is_provisional'] = Variable<bool>(isProvisional.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyBarsCompanion(')
          ..write('instrumentId: $instrumentId, ')
          ..write('date: $date, ')
          ..write('open: $open, ')
          ..write('high: $high, ')
          ..write('low: $low, ')
          ..write('close: $close, ')
          ..write('volume: $volume, ')
          ..write('turnover: $turnover, ')
          ..write('isProvisional: $isProvisional, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MarketQuotesTable extends MarketQuotes
    with TableInfo<$MarketQuotesTable, MarketQuote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MarketQuotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<String> instrumentId = GeneratedColumn<String>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instruments (id)',
    ),
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousCloseMeta = const VerificationMeta(
    'previousClose',
  );
  @override
  late final GeneratedColumn<double> previousClose = GeneratedColumn<double>(
    'previous_close',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changePercentMeta = const VerificationMeta(
    'changePercent',
  );
  @override
  late final GeneratedColumn<double> changePercent = GeneratedColumn<double>(
    'change_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _asOfMeta = const VerificationMeta('asOf');
  @override
  late final GeneratedColumn<DateTime> asOf = GeneratedColumn<DateTime>(
    'as_of',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _highMeta = const VerificationMeta('high');
  @override
  late final GeneratedColumn<double> high = GeneratedColumn<double>(
    'high',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lowMeta = const VerificationMeta('low');
  @override
  late final GeneratedColumn<double> low = GeneratedColumn<double>(
    'low',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _volumeMeta = const VerificationMeta('volume');
  @override
  late final GeneratedColumn<double> volume = GeneratedColumn<double>(
    'volume',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _turnoverMeta = const VerificationMeta(
    'turnover',
  );
  @override
  late final GeneratedColumn<double> turnover = GeneratedColumn<double>(
    'turnover',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDelayedMeta = const VerificationMeta(
    'isDelayed',
  );
  @override
  late final GeneratedColumn<bool> isDelayed = GeneratedColumn<bool>(
    'is_delayed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_delayed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    instrumentId,
    price,
    previousClose,
    changePercent,
    asOf,
    source,
    high,
    low,
    volume,
    turnover,
    isDelayed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'market_quotes';
  @override
  VerificationContext validateIntegrity(
    Insertable<MarketQuote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('previous_close')) {
      context.handle(
        _previousCloseMeta,
        previousClose.isAcceptableOrUnknown(
          data['previous_close']!,
          _previousCloseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_previousCloseMeta);
    }
    if (data.containsKey('change_percent')) {
      context.handle(
        _changePercentMeta,
        changePercent.isAcceptableOrUnknown(
          data['change_percent']!,
          _changePercentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_changePercentMeta);
    }
    if (data.containsKey('as_of')) {
      context.handle(
        _asOfMeta,
        asOf.isAcceptableOrUnknown(data['as_of']!, _asOfMeta),
      );
    } else if (isInserting) {
      context.missing(_asOfMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('high')) {
      context.handle(
        _highMeta,
        high.isAcceptableOrUnknown(data['high']!, _highMeta),
      );
    }
    if (data.containsKey('low')) {
      context.handle(
        _lowMeta,
        low.isAcceptableOrUnknown(data['low']!, _lowMeta),
      );
    }
    if (data.containsKey('volume')) {
      context.handle(
        _volumeMeta,
        volume.isAcceptableOrUnknown(data['volume']!, _volumeMeta),
      );
    }
    if (data.containsKey('turnover')) {
      context.handle(
        _turnoverMeta,
        turnover.isAcceptableOrUnknown(data['turnover']!, _turnoverMeta),
      );
    }
    if (data.containsKey('is_delayed')) {
      context.handle(
        _isDelayedMeta,
        isDelayed.isAcceptableOrUnknown(data['is_delayed']!, _isDelayedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {instrumentId};
  @override
  MarketQuote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MarketQuote(
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_id'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price'],
      )!,
      previousClose: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}previous_close'],
      )!,
      changePercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}change_percent'],
      )!,
      asOf: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}as_of'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      high: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}high'],
      ),
      low: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}low'],
      ),
      volume: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume'],
      ),
      turnover: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}turnover'],
      ),
      isDelayed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_delayed'],
      )!,
    );
  }

  @override
  $MarketQuotesTable createAlias(String alias) {
    return $MarketQuotesTable(attachedDatabase, alias);
  }
}

class MarketQuote extends DataClass implements Insertable<MarketQuote> {
  final String instrumentId;
  final double price;
  final double previousClose;
  final double changePercent;
  final DateTime asOf;
  final String source;
  final double? high;
  final double? low;
  final double? volume;
  final double? turnover;
  final bool isDelayed;
  const MarketQuote({
    required this.instrumentId,
    required this.price,
    required this.previousClose,
    required this.changePercent,
    required this.asOf,
    required this.source,
    this.high,
    this.low,
    this.volume,
    this.turnover,
    required this.isDelayed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['instrument_id'] = Variable<String>(instrumentId);
    map['price'] = Variable<double>(price);
    map['previous_close'] = Variable<double>(previousClose);
    map['change_percent'] = Variable<double>(changePercent);
    map['as_of'] = Variable<DateTime>(asOf);
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || high != null) {
      map['high'] = Variable<double>(high);
    }
    if (!nullToAbsent || low != null) {
      map['low'] = Variable<double>(low);
    }
    if (!nullToAbsent || volume != null) {
      map['volume'] = Variable<double>(volume);
    }
    if (!nullToAbsent || turnover != null) {
      map['turnover'] = Variable<double>(turnover);
    }
    map['is_delayed'] = Variable<bool>(isDelayed);
    return map;
  }

  MarketQuotesCompanion toCompanion(bool nullToAbsent) {
    return MarketQuotesCompanion(
      instrumentId: Value(instrumentId),
      price: Value(price),
      previousClose: Value(previousClose),
      changePercent: Value(changePercent),
      asOf: Value(asOf),
      source: Value(source),
      high: high == null && nullToAbsent ? const Value.absent() : Value(high),
      low: low == null && nullToAbsent ? const Value.absent() : Value(low),
      volume: volume == null && nullToAbsent
          ? const Value.absent()
          : Value(volume),
      turnover: turnover == null && nullToAbsent
          ? const Value.absent()
          : Value(turnover),
      isDelayed: Value(isDelayed),
    );
  }

  factory MarketQuote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MarketQuote(
      instrumentId: serializer.fromJson<String>(json['instrumentId']),
      price: serializer.fromJson<double>(json['price']),
      previousClose: serializer.fromJson<double>(json['previousClose']),
      changePercent: serializer.fromJson<double>(json['changePercent']),
      asOf: serializer.fromJson<DateTime>(json['asOf']),
      source: serializer.fromJson<String>(json['source']),
      high: serializer.fromJson<double?>(json['high']),
      low: serializer.fromJson<double?>(json['low']),
      volume: serializer.fromJson<double?>(json['volume']),
      turnover: serializer.fromJson<double?>(json['turnover']),
      isDelayed: serializer.fromJson<bool>(json['isDelayed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'instrumentId': serializer.toJson<String>(instrumentId),
      'price': serializer.toJson<double>(price),
      'previousClose': serializer.toJson<double>(previousClose),
      'changePercent': serializer.toJson<double>(changePercent),
      'asOf': serializer.toJson<DateTime>(asOf),
      'source': serializer.toJson<String>(source),
      'high': serializer.toJson<double?>(high),
      'low': serializer.toJson<double?>(low),
      'volume': serializer.toJson<double?>(volume),
      'turnover': serializer.toJson<double?>(turnover),
      'isDelayed': serializer.toJson<bool>(isDelayed),
    };
  }

  MarketQuote copyWith({
    String? instrumentId,
    double? price,
    double? previousClose,
    double? changePercent,
    DateTime? asOf,
    String? source,
    Value<double?> high = const Value.absent(),
    Value<double?> low = const Value.absent(),
    Value<double?> volume = const Value.absent(),
    Value<double?> turnover = const Value.absent(),
    bool? isDelayed,
  }) => MarketQuote(
    instrumentId: instrumentId ?? this.instrumentId,
    price: price ?? this.price,
    previousClose: previousClose ?? this.previousClose,
    changePercent: changePercent ?? this.changePercent,
    asOf: asOf ?? this.asOf,
    source: source ?? this.source,
    high: high.present ? high.value : this.high,
    low: low.present ? low.value : this.low,
    volume: volume.present ? volume.value : this.volume,
    turnover: turnover.present ? turnover.value : this.turnover,
    isDelayed: isDelayed ?? this.isDelayed,
  );
  MarketQuote copyWithCompanion(MarketQuotesCompanion data) {
    return MarketQuote(
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      price: data.price.present ? data.price.value : this.price,
      previousClose: data.previousClose.present
          ? data.previousClose.value
          : this.previousClose,
      changePercent: data.changePercent.present
          ? data.changePercent.value
          : this.changePercent,
      asOf: data.asOf.present ? data.asOf.value : this.asOf,
      source: data.source.present ? data.source.value : this.source,
      high: data.high.present ? data.high.value : this.high,
      low: data.low.present ? data.low.value : this.low,
      volume: data.volume.present ? data.volume.value : this.volume,
      turnover: data.turnover.present ? data.turnover.value : this.turnover,
      isDelayed: data.isDelayed.present ? data.isDelayed.value : this.isDelayed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MarketQuote(')
          ..write('instrumentId: $instrumentId, ')
          ..write('price: $price, ')
          ..write('previousClose: $previousClose, ')
          ..write('changePercent: $changePercent, ')
          ..write('asOf: $asOf, ')
          ..write('source: $source, ')
          ..write('high: $high, ')
          ..write('low: $low, ')
          ..write('volume: $volume, ')
          ..write('turnover: $turnover, ')
          ..write('isDelayed: $isDelayed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    instrumentId,
    price,
    previousClose,
    changePercent,
    asOf,
    source,
    high,
    low,
    volume,
    turnover,
    isDelayed,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MarketQuote &&
          other.instrumentId == this.instrumentId &&
          other.price == this.price &&
          other.previousClose == this.previousClose &&
          other.changePercent == this.changePercent &&
          other.asOf == this.asOf &&
          other.source == this.source &&
          other.high == this.high &&
          other.low == this.low &&
          other.volume == this.volume &&
          other.turnover == this.turnover &&
          other.isDelayed == this.isDelayed);
}

class MarketQuotesCompanion extends UpdateCompanion<MarketQuote> {
  final Value<String> instrumentId;
  final Value<double> price;
  final Value<double> previousClose;
  final Value<double> changePercent;
  final Value<DateTime> asOf;
  final Value<String> source;
  final Value<double?> high;
  final Value<double?> low;
  final Value<double?> volume;
  final Value<double?> turnover;
  final Value<bool> isDelayed;
  final Value<int> rowid;
  const MarketQuotesCompanion({
    this.instrumentId = const Value.absent(),
    this.price = const Value.absent(),
    this.previousClose = const Value.absent(),
    this.changePercent = const Value.absent(),
    this.asOf = const Value.absent(),
    this.source = const Value.absent(),
    this.high = const Value.absent(),
    this.low = const Value.absent(),
    this.volume = const Value.absent(),
    this.turnover = const Value.absent(),
    this.isDelayed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MarketQuotesCompanion.insert({
    required String instrumentId,
    required double price,
    required double previousClose,
    required double changePercent,
    required DateTime asOf,
    required String source,
    this.high = const Value.absent(),
    this.low = const Value.absent(),
    this.volume = const Value.absent(),
    this.turnover = const Value.absent(),
    this.isDelayed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : instrumentId = Value(instrumentId),
       price = Value(price),
       previousClose = Value(previousClose),
       changePercent = Value(changePercent),
       asOf = Value(asOf),
       source = Value(source);
  static Insertable<MarketQuote> custom({
    Expression<String>? instrumentId,
    Expression<double>? price,
    Expression<double>? previousClose,
    Expression<double>? changePercent,
    Expression<DateTime>? asOf,
    Expression<String>? source,
    Expression<double>? high,
    Expression<double>? low,
    Expression<double>? volume,
    Expression<double>? turnover,
    Expression<bool>? isDelayed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (price != null) 'price': price,
      if (previousClose != null) 'previous_close': previousClose,
      if (changePercent != null) 'change_percent': changePercent,
      if (asOf != null) 'as_of': asOf,
      if (source != null) 'source': source,
      if (high != null) 'high': high,
      if (low != null) 'low': low,
      if (volume != null) 'volume': volume,
      if (turnover != null) 'turnover': turnover,
      if (isDelayed != null) 'is_delayed': isDelayed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MarketQuotesCompanion copyWith({
    Value<String>? instrumentId,
    Value<double>? price,
    Value<double>? previousClose,
    Value<double>? changePercent,
    Value<DateTime>? asOf,
    Value<String>? source,
    Value<double?>? high,
    Value<double?>? low,
    Value<double?>? volume,
    Value<double?>? turnover,
    Value<bool>? isDelayed,
    Value<int>? rowid,
  }) {
    return MarketQuotesCompanion(
      instrumentId: instrumentId ?? this.instrumentId,
      price: price ?? this.price,
      previousClose: previousClose ?? this.previousClose,
      changePercent: changePercent ?? this.changePercent,
      asOf: asOf ?? this.asOf,
      source: source ?? this.source,
      high: high ?? this.high,
      low: low ?? this.low,
      volume: volume ?? this.volume,
      turnover: turnover ?? this.turnover,
      isDelayed: isDelayed ?? this.isDelayed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (instrumentId.present) {
      map['instrument_id'] = Variable<String>(instrumentId.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (previousClose.present) {
      map['previous_close'] = Variable<double>(previousClose.value);
    }
    if (changePercent.present) {
      map['change_percent'] = Variable<double>(changePercent.value);
    }
    if (asOf.present) {
      map['as_of'] = Variable<DateTime>(asOf.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (high.present) {
      map['high'] = Variable<double>(high.value);
    }
    if (low.present) {
      map['low'] = Variable<double>(low.value);
    }
    if (volume.present) {
      map['volume'] = Variable<double>(volume.value);
    }
    if (turnover.present) {
      map['turnover'] = Variable<double>(turnover.value);
    }
    if (isDelayed.present) {
      map['is_delayed'] = Variable<bool>(isDelayed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MarketQuotesCompanion(')
          ..write('instrumentId: $instrumentId, ')
          ..write('price: $price, ')
          ..write('previousClose: $previousClose, ')
          ..write('changePercent: $changePercent, ')
          ..write('asOf: $asOf, ')
          ..write('source: $source, ')
          ..write('high: $high, ')
          ..write('low: $low, ')
          ..write('volume: $volume, ')
          ..write('turnover: $turnover, ')
          ..write('isDelayed: $isDelayed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StrategyRunsTable extends StrategyRuns
    with TableInfo<$StrategyRunsTable, StrategyRun> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StrategyRunsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _strategyIdMeta = const VerificationMeta(
    'strategyId',
  );
  @override
  late final GeneratedColumn<String> strategyId = GeneratedColumn<String>(
    'strategy_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _strategyVersionMeta = const VerificationMeta(
    'strategyVersion',
  );
  @override
  late final GeneratedColumn<int> strategyVersion = GeneratedColumn<int>(
    'strategy_version',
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
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    strategyId,
    strategyVersion,
    startedAt,
    completedAt,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'strategy_runs';
  @override
  VerificationContext validateIntegrity(
    Insertable<StrategyRun> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('strategy_id')) {
      context.handle(
        _strategyIdMeta,
        strategyId.isAcceptableOrUnknown(data['strategy_id']!, _strategyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_strategyIdMeta);
    }
    if (data.containsKey('strategy_version')) {
      context.handle(
        _strategyVersionMeta,
        strategyVersion.isAcceptableOrUnknown(
          data['strategy_version']!,
          _strategyVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_strategyVersionMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StrategyRun map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StrategyRun(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      strategyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}strategy_id'],
      )!,
      strategyVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}strategy_version'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $StrategyRunsTable createAlias(String alias) {
    return $StrategyRunsTable(attachedDatabase, alias);
  }
}

class StrategyRun extends DataClass implements Insertable<StrategyRun> {
  final String id;
  final String strategyId;
  final int strategyVersion;
  final DateTime startedAt;
  final DateTime? completedAt;
  final String status;
  const StrategyRun({
    required this.id,
    required this.strategyId,
    required this.strategyVersion,
    required this.startedAt,
    this.completedAt,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['strategy_id'] = Variable<String>(strategyId);
    map['strategy_version'] = Variable<int>(strategyVersion);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  StrategyRunsCompanion toCompanion(bool nullToAbsent) {
    return StrategyRunsCompanion(
      id: Value(id),
      strategyId: Value(strategyId),
      strategyVersion: Value(strategyVersion),
      startedAt: Value(startedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      status: Value(status),
    );
  }

  factory StrategyRun.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StrategyRun(
      id: serializer.fromJson<String>(json['id']),
      strategyId: serializer.fromJson<String>(json['strategyId']),
      strategyVersion: serializer.fromJson<int>(json['strategyVersion']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'strategyId': serializer.toJson<String>(strategyId),
      'strategyVersion': serializer.toJson<int>(strategyVersion),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'status': serializer.toJson<String>(status),
    };
  }

  StrategyRun copyWith({
    String? id,
    String? strategyId,
    int? strategyVersion,
    DateTime? startedAt,
    Value<DateTime?> completedAt = const Value.absent(),
    String? status,
  }) => StrategyRun(
    id: id ?? this.id,
    strategyId: strategyId ?? this.strategyId,
    strategyVersion: strategyVersion ?? this.strategyVersion,
    startedAt: startedAt ?? this.startedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    status: status ?? this.status,
  );
  StrategyRun copyWithCompanion(StrategyRunsCompanion data) {
    return StrategyRun(
      id: data.id.present ? data.id.value : this.id,
      strategyId: data.strategyId.present
          ? data.strategyId.value
          : this.strategyId,
      strategyVersion: data.strategyVersion.present
          ? data.strategyVersion.value
          : this.strategyVersion,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StrategyRun(')
          ..write('id: $id, ')
          ..write('strategyId: $strategyId, ')
          ..write('strategyVersion: $strategyVersion, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    strategyId,
    strategyVersion,
    startedAt,
    completedAt,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StrategyRun &&
          other.id == this.id &&
          other.strategyId == this.strategyId &&
          other.strategyVersion == this.strategyVersion &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt &&
          other.status == this.status);
}

class StrategyRunsCompanion extends UpdateCompanion<StrategyRun> {
  final Value<String> id;
  final Value<String> strategyId;
  final Value<int> strategyVersion;
  final Value<DateTime> startedAt;
  final Value<DateTime?> completedAt;
  final Value<String> status;
  final Value<int> rowid;
  const StrategyRunsCompanion({
    this.id = const Value.absent(),
    this.strategyId = const Value.absent(),
    this.strategyVersion = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StrategyRunsCompanion.insert({
    required String id,
    required String strategyId,
    required int strategyVersion,
    required DateTime startedAt,
    this.completedAt = const Value.absent(),
    required String status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       strategyId = Value(strategyId),
       strategyVersion = Value(strategyVersion),
       startedAt = Value(startedAt),
       status = Value(status);
  static Insertable<StrategyRun> custom({
    Expression<String>? id,
    Expression<String>? strategyId,
    Expression<int>? strategyVersion,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? completedAt,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (strategyId != null) 'strategy_id': strategyId,
      if (strategyVersion != null) 'strategy_version': strategyVersion,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StrategyRunsCompanion copyWith({
    Value<String>? id,
    Value<String>? strategyId,
    Value<int>? strategyVersion,
    Value<DateTime>? startedAt,
    Value<DateTime?>? completedAt,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return StrategyRunsCompanion(
      id: id ?? this.id,
      strategyId: strategyId ?? this.strategyId,
      strategyVersion: strategyVersion ?? this.strategyVersion,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (strategyId.present) {
      map['strategy_id'] = Variable<String>(strategyId.value);
    }
    if (strategyVersion.present) {
      map['strategy_version'] = Variable<int>(strategyVersion.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StrategyRunsCompanion(')
          ..write('id: $id, ')
          ..write('strategyId: $strategyId, ')
          ..write('strategyVersion: $strategyVersion, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StrategyResultsTable extends StrategyResults
    with TableInfo<$StrategyResultsTable, StrategyResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StrategyResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _runIdMeta = const VerificationMeta('runId');
  @override
  late final GeneratedColumn<String> runId = GeneratedColumn<String>(
    'run_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES strategy_runs (id)',
    ),
  );
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<String> instrumentId = GeneratedColumn<String>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instruments (id)',
    ),
  );
  static const VerificationMeta _rankMeta = const VerificationMeta('rank');
  @override
  late final GeneratedColumn<int> rank = GeneratedColumn<int>(
    'rank',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<double> score = GeneratedColumn<double>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eligibleMeta = const VerificationMeta(
    'eligible',
  );
  @override
  late final GeneratedColumn<bool> eligible = GeneratedColumn<bool>(
    'eligible',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eligible" IN (0, 1))',
    ),
  );
  static const VerificationMeta _componentsJsonMeta = const VerificationMeta(
    'componentsJson',
  );
  @override
  late final GeneratedColumn<String> componentsJson = GeneratedColumn<String>(
    'components_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _favorableReasonsJsonMeta =
      const VerificationMeta('favorableReasonsJson');
  @override
  late final GeneratedColumn<String> favorableReasonsJson =
      GeneratedColumn<String>(
        'favorable_reasons_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _risksJsonMeta = const VerificationMeta(
    'risksJson',
  );
  @override
  late final GeneratedColumn<String> risksJson = GeneratedColumn<String>(
    'risks_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    runId,
    instrumentId,
    rank,
    score,
    eligible,
    componentsJson,
    favorableReasonsJson,
    risksJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'strategy_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<StrategyResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('run_id')) {
      context.handle(
        _runIdMeta,
        runId.isAcceptableOrUnknown(data['run_id']!, _runIdMeta),
      );
    } else if (isInserting) {
      context.missing(_runIdMeta);
    }
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('rank')) {
      context.handle(
        _rankMeta,
        rank.isAcceptableOrUnknown(data['rank']!, _rankMeta),
      );
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreMeta);
    }
    if (data.containsKey('eligible')) {
      context.handle(
        _eligibleMeta,
        eligible.isAcceptableOrUnknown(data['eligible']!, _eligibleMeta),
      );
    } else if (isInserting) {
      context.missing(_eligibleMeta);
    }
    if (data.containsKey('components_json')) {
      context.handle(
        _componentsJsonMeta,
        componentsJson.isAcceptableOrUnknown(
          data['components_json']!,
          _componentsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_componentsJsonMeta);
    }
    if (data.containsKey('favorable_reasons_json')) {
      context.handle(
        _favorableReasonsJsonMeta,
        favorableReasonsJson.isAcceptableOrUnknown(
          data['favorable_reasons_json']!,
          _favorableReasonsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_favorableReasonsJsonMeta);
    }
    if (data.containsKey('risks_json')) {
      context.handle(
        _risksJsonMeta,
        risksJson.isAcceptableOrUnknown(data['risks_json']!, _risksJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_risksJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {runId, instrumentId};
  @override
  StrategyResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StrategyResult(
      runId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}run_id'],
      )!,
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_id'],
      )!,
      rank: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rank'],
      ),
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}score'],
      )!,
      eligible: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eligible'],
      )!,
      componentsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}components_json'],
      )!,
      favorableReasonsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}favorable_reasons_json'],
      )!,
      risksJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}risks_json'],
      )!,
    );
  }

  @override
  $StrategyResultsTable createAlias(String alias) {
    return $StrategyResultsTable(attachedDatabase, alias);
  }
}

class StrategyResult extends DataClass implements Insertable<StrategyResult> {
  final String runId;
  final String instrumentId;
  final int? rank;
  final double score;
  final bool eligible;
  final String componentsJson;
  final String favorableReasonsJson;
  final String risksJson;
  const StrategyResult({
    required this.runId,
    required this.instrumentId,
    this.rank,
    required this.score,
    required this.eligible,
    required this.componentsJson,
    required this.favorableReasonsJson,
    required this.risksJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['run_id'] = Variable<String>(runId);
    map['instrument_id'] = Variable<String>(instrumentId);
    if (!nullToAbsent || rank != null) {
      map['rank'] = Variable<int>(rank);
    }
    map['score'] = Variable<double>(score);
    map['eligible'] = Variable<bool>(eligible);
    map['components_json'] = Variable<String>(componentsJson);
    map['favorable_reasons_json'] = Variable<String>(favorableReasonsJson);
    map['risks_json'] = Variable<String>(risksJson);
    return map;
  }

  StrategyResultsCompanion toCompanion(bool nullToAbsent) {
    return StrategyResultsCompanion(
      runId: Value(runId),
      instrumentId: Value(instrumentId),
      rank: rank == null && nullToAbsent ? const Value.absent() : Value(rank),
      score: Value(score),
      eligible: Value(eligible),
      componentsJson: Value(componentsJson),
      favorableReasonsJson: Value(favorableReasonsJson),
      risksJson: Value(risksJson),
    );
  }

  factory StrategyResult.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StrategyResult(
      runId: serializer.fromJson<String>(json['runId']),
      instrumentId: serializer.fromJson<String>(json['instrumentId']),
      rank: serializer.fromJson<int?>(json['rank']),
      score: serializer.fromJson<double>(json['score']),
      eligible: serializer.fromJson<bool>(json['eligible']),
      componentsJson: serializer.fromJson<String>(json['componentsJson']),
      favorableReasonsJson: serializer.fromJson<String>(
        json['favorableReasonsJson'],
      ),
      risksJson: serializer.fromJson<String>(json['risksJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'runId': serializer.toJson<String>(runId),
      'instrumentId': serializer.toJson<String>(instrumentId),
      'rank': serializer.toJson<int?>(rank),
      'score': serializer.toJson<double>(score),
      'eligible': serializer.toJson<bool>(eligible),
      'componentsJson': serializer.toJson<String>(componentsJson),
      'favorableReasonsJson': serializer.toJson<String>(favorableReasonsJson),
      'risksJson': serializer.toJson<String>(risksJson),
    };
  }

  StrategyResult copyWith({
    String? runId,
    String? instrumentId,
    Value<int?> rank = const Value.absent(),
    double? score,
    bool? eligible,
    String? componentsJson,
    String? favorableReasonsJson,
    String? risksJson,
  }) => StrategyResult(
    runId: runId ?? this.runId,
    instrumentId: instrumentId ?? this.instrumentId,
    rank: rank.present ? rank.value : this.rank,
    score: score ?? this.score,
    eligible: eligible ?? this.eligible,
    componentsJson: componentsJson ?? this.componentsJson,
    favorableReasonsJson: favorableReasonsJson ?? this.favorableReasonsJson,
    risksJson: risksJson ?? this.risksJson,
  );
  StrategyResult copyWithCompanion(StrategyResultsCompanion data) {
    return StrategyResult(
      runId: data.runId.present ? data.runId.value : this.runId,
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      rank: data.rank.present ? data.rank.value : this.rank,
      score: data.score.present ? data.score.value : this.score,
      eligible: data.eligible.present ? data.eligible.value : this.eligible,
      componentsJson: data.componentsJson.present
          ? data.componentsJson.value
          : this.componentsJson,
      favorableReasonsJson: data.favorableReasonsJson.present
          ? data.favorableReasonsJson.value
          : this.favorableReasonsJson,
      risksJson: data.risksJson.present ? data.risksJson.value : this.risksJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StrategyResult(')
          ..write('runId: $runId, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('rank: $rank, ')
          ..write('score: $score, ')
          ..write('eligible: $eligible, ')
          ..write('componentsJson: $componentsJson, ')
          ..write('favorableReasonsJson: $favorableReasonsJson, ')
          ..write('risksJson: $risksJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    runId,
    instrumentId,
    rank,
    score,
    eligible,
    componentsJson,
    favorableReasonsJson,
    risksJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StrategyResult &&
          other.runId == this.runId &&
          other.instrumentId == this.instrumentId &&
          other.rank == this.rank &&
          other.score == this.score &&
          other.eligible == this.eligible &&
          other.componentsJson == this.componentsJson &&
          other.favorableReasonsJson == this.favorableReasonsJson &&
          other.risksJson == this.risksJson);
}

class StrategyResultsCompanion extends UpdateCompanion<StrategyResult> {
  final Value<String> runId;
  final Value<String> instrumentId;
  final Value<int?> rank;
  final Value<double> score;
  final Value<bool> eligible;
  final Value<String> componentsJson;
  final Value<String> favorableReasonsJson;
  final Value<String> risksJson;
  final Value<int> rowid;
  const StrategyResultsCompanion({
    this.runId = const Value.absent(),
    this.instrumentId = const Value.absent(),
    this.rank = const Value.absent(),
    this.score = const Value.absent(),
    this.eligible = const Value.absent(),
    this.componentsJson = const Value.absent(),
    this.favorableReasonsJson = const Value.absent(),
    this.risksJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StrategyResultsCompanion.insert({
    required String runId,
    required String instrumentId,
    this.rank = const Value.absent(),
    required double score,
    required bool eligible,
    required String componentsJson,
    required String favorableReasonsJson,
    required String risksJson,
    this.rowid = const Value.absent(),
  }) : runId = Value(runId),
       instrumentId = Value(instrumentId),
       score = Value(score),
       eligible = Value(eligible),
       componentsJson = Value(componentsJson),
       favorableReasonsJson = Value(favorableReasonsJson),
       risksJson = Value(risksJson);
  static Insertable<StrategyResult> custom({
    Expression<String>? runId,
    Expression<String>? instrumentId,
    Expression<int>? rank,
    Expression<double>? score,
    Expression<bool>? eligible,
    Expression<String>? componentsJson,
    Expression<String>? favorableReasonsJson,
    Expression<String>? risksJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (runId != null) 'run_id': runId,
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (rank != null) 'rank': rank,
      if (score != null) 'score': score,
      if (eligible != null) 'eligible': eligible,
      if (componentsJson != null) 'components_json': componentsJson,
      if (favorableReasonsJson != null)
        'favorable_reasons_json': favorableReasonsJson,
      if (risksJson != null) 'risks_json': risksJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StrategyResultsCompanion copyWith({
    Value<String>? runId,
    Value<String>? instrumentId,
    Value<int?>? rank,
    Value<double>? score,
    Value<bool>? eligible,
    Value<String>? componentsJson,
    Value<String>? favorableReasonsJson,
    Value<String>? risksJson,
    Value<int>? rowid,
  }) {
    return StrategyResultsCompanion(
      runId: runId ?? this.runId,
      instrumentId: instrumentId ?? this.instrumentId,
      rank: rank ?? this.rank,
      score: score ?? this.score,
      eligible: eligible ?? this.eligible,
      componentsJson: componentsJson ?? this.componentsJson,
      favorableReasonsJson: favorableReasonsJson ?? this.favorableReasonsJson,
      risksJson: risksJson ?? this.risksJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (runId.present) {
      map['run_id'] = Variable<String>(runId.value);
    }
    if (instrumentId.present) {
      map['instrument_id'] = Variable<String>(instrumentId.value);
    }
    if (rank.present) {
      map['rank'] = Variable<int>(rank.value);
    }
    if (score.present) {
      map['score'] = Variable<double>(score.value);
    }
    if (eligible.present) {
      map['eligible'] = Variable<bool>(eligible.value);
    }
    if (componentsJson.present) {
      map['components_json'] = Variable<String>(componentsJson.value);
    }
    if (favorableReasonsJson.present) {
      map['favorable_reasons_json'] = Variable<String>(
        favorableReasonsJson.value,
      );
    }
    if (risksJson.present) {
      map['risks_json'] = Variable<String>(risksJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StrategyResultsCompanion(')
          ..write('runId: $runId, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('rank: $rank, ')
          ..write('score: $score, ')
          ..write('eligible: $eligible, ')
          ..write('componentsJson: $componentsJson, ')
          ..write('favorableReasonsJson: $favorableReasonsJson, ')
          ..write('risksJson: $risksJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AlertEventsTable extends AlertEvents
    with TableInfo<$AlertEventsTable, AlertEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlertEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dedupeKeyMeta = const VerificationMeta(
    'dedupeKey',
  );
  @override
  late final GeneratedColumn<String> dedupeKey = GeneratedColumn<String>(
    'dedupe_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<String> instrumentId = GeneratedColumn<String>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instruments (id)',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _notifiedMeta = const VerificationMeta(
    'notified',
  );
  @override
  late final GeneratedColumn<bool> notified = GeneratedColumn<bool>(
    'notified',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notified" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    dedupeKey,
    instrumentId,
    type,
    message,
    createdAt,
    notified,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alert_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlertEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dedupe_key')) {
      context.handle(
        _dedupeKeyMeta,
        dedupeKey.isAcceptableOrUnknown(data['dedupe_key']!, _dedupeKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dedupeKeyMeta);
    }
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('notified')) {
      context.handle(
        _notifiedMeta,
        notified.isAcceptableOrUnknown(data['notified']!, _notifiedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {dedupeKey};
  @override
  AlertEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlertEvent(
      dedupeKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dedupe_key'],
      )!,
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      notified: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notified'],
      )!,
    );
  }

  @override
  $AlertEventsTable createAlias(String alias) {
    return $AlertEventsTable(attachedDatabase, alias);
  }
}

class AlertEvent extends DataClass implements Insertable<AlertEvent> {
  final String dedupeKey;
  final String instrumentId;
  final String type;
  final String message;
  final DateTime createdAt;
  final bool notified;
  const AlertEvent({
    required this.dedupeKey,
    required this.instrumentId,
    required this.type,
    required this.message,
    required this.createdAt,
    required this.notified,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dedupe_key'] = Variable<String>(dedupeKey);
    map['instrument_id'] = Variable<String>(instrumentId);
    map['type'] = Variable<String>(type);
    map['message'] = Variable<String>(message);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['notified'] = Variable<bool>(notified);
    return map;
  }

  AlertEventsCompanion toCompanion(bool nullToAbsent) {
    return AlertEventsCompanion(
      dedupeKey: Value(dedupeKey),
      instrumentId: Value(instrumentId),
      type: Value(type),
      message: Value(message),
      createdAt: Value(createdAt),
      notified: Value(notified),
    );
  }

  factory AlertEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlertEvent(
      dedupeKey: serializer.fromJson<String>(json['dedupeKey']),
      instrumentId: serializer.fromJson<String>(json['instrumentId']),
      type: serializer.fromJson<String>(json['type']),
      message: serializer.fromJson<String>(json['message']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      notified: serializer.fromJson<bool>(json['notified']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dedupeKey': serializer.toJson<String>(dedupeKey),
      'instrumentId': serializer.toJson<String>(instrumentId),
      'type': serializer.toJson<String>(type),
      'message': serializer.toJson<String>(message),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'notified': serializer.toJson<bool>(notified),
    };
  }

  AlertEvent copyWith({
    String? dedupeKey,
    String? instrumentId,
    String? type,
    String? message,
    DateTime? createdAt,
    bool? notified,
  }) => AlertEvent(
    dedupeKey: dedupeKey ?? this.dedupeKey,
    instrumentId: instrumentId ?? this.instrumentId,
    type: type ?? this.type,
    message: message ?? this.message,
    createdAt: createdAt ?? this.createdAt,
    notified: notified ?? this.notified,
  );
  AlertEvent copyWithCompanion(AlertEventsCompanion data) {
    return AlertEvent(
      dedupeKey: data.dedupeKey.present ? data.dedupeKey.value : this.dedupeKey,
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      type: data.type.present ? data.type.value : this.type,
      message: data.message.present ? data.message.value : this.message,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      notified: data.notified.present ? data.notified.value : this.notified,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlertEvent(')
          ..write('dedupeKey: $dedupeKey, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('type: $type, ')
          ..write('message: $message, ')
          ..write('createdAt: $createdAt, ')
          ..write('notified: $notified')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(dedupeKey, instrumentId, type, message, createdAt, notified);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlertEvent &&
          other.dedupeKey == this.dedupeKey &&
          other.instrumentId == this.instrumentId &&
          other.type == this.type &&
          other.message == this.message &&
          other.createdAt == this.createdAt &&
          other.notified == this.notified);
}

class AlertEventsCompanion extends UpdateCompanion<AlertEvent> {
  final Value<String> dedupeKey;
  final Value<String> instrumentId;
  final Value<String> type;
  final Value<String> message;
  final Value<DateTime> createdAt;
  final Value<bool> notified;
  final Value<int> rowid;
  const AlertEventsCompanion({
    this.dedupeKey = const Value.absent(),
    this.instrumentId = const Value.absent(),
    this.type = const Value.absent(),
    this.message = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.notified = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AlertEventsCompanion.insert({
    required String dedupeKey,
    required String instrumentId,
    required String type,
    required String message,
    required DateTime createdAt,
    this.notified = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : dedupeKey = Value(dedupeKey),
       instrumentId = Value(instrumentId),
       type = Value(type),
       message = Value(message),
       createdAt = Value(createdAt);
  static Insertable<AlertEvent> custom({
    Expression<String>? dedupeKey,
    Expression<String>? instrumentId,
    Expression<String>? type,
    Expression<String>? message,
    Expression<DateTime>? createdAt,
    Expression<bool>? notified,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dedupeKey != null) 'dedupe_key': dedupeKey,
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (type != null) 'type': type,
      if (message != null) 'message': message,
      if (createdAt != null) 'created_at': createdAt,
      if (notified != null) 'notified': notified,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlertEventsCompanion copyWith({
    Value<String>? dedupeKey,
    Value<String>? instrumentId,
    Value<String>? type,
    Value<String>? message,
    Value<DateTime>? createdAt,
    Value<bool>? notified,
    Value<int>? rowid,
  }) {
    return AlertEventsCompanion(
      dedupeKey: dedupeKey ?? this.dedupeKey,
      instrumentId: instrumentId ?? this.instrumentId,
      type: type ?? this.type,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      notified: notified ?? this.notified,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dedupeKey.present) {
      map['dedupe_key'] = Variable<String>(dedupeKey.value);
    }
    if (instrumentId.present) {
      map['instrument_id'] = Variable<String>(instrumentId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (notified.present) {
      map['notified'] = Variable<bool>(notified.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlertEventsCompanion(')
          ..write('dedupeKey: $dedupeKey, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('type: $type, ')
          ..write('message: $message, ')
          ..write('createdAt: $createdAt, ')
          ..write('notified: $notified, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $QuotaUsagesTable extends QuotaUsages
    with TableInfo<$QuotaUsagesTable, QuotaUsage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuotaUsagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _providerMeta = const VerificationMeta(
    'provider',
  );
  @override
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
    'provider',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodKeyMeta = const VerificationMeta(
    'periodKey',
  );
  @override
  late final GeneratedColumn<String> periodKey = GeneratedColumn<String>(
    'period_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _consumedMeta = const VerificationMeta(
    'consumed',
  );
  @override
  late final GeneratedColumn<int> consumed = GeneratedColumn<int>(
    'consumed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _limitMeta = const VerificationMeta('limit');
  @override
  late final GeneratedColumn<int> limit = GeneratedColumn<int>(
    'limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  @override
  List<GeneratedColumn> get $columns => [
    provider,
    periodKey,
    consumed,
    limit,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quota_usages';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuotaUsage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('provider')) {
      context.handle(
        _providerMeta,
        provider.isAcceptableOrUnknown(data['provider']!, _providerMeta),
      );
    } else if (isInserting) {
      context.missing(_providerMeta);
    }
    if (data.containsKey('period_key')) {
      context.handle(
        _periodKeyMeta,
        periodKey.isAcceptableOrUnknown(data['period_key']!, _periodKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_periodKeyMeta);
    }
    if (data.containsKey('consumed')) {
      context.handle(
        _consumedMeta,
        consumed.isAcceptableOrUnknown(data['consumed']!, _consumedMeta),
      );
    } else if (isInserting) {
      context.missing(_consumedMeta);
    }
    if (data.containsKey('limit')) {
      context.handle(
        _limitMeta,
        limit.isAcceptableOrUnknown(data['limit']!, _limitMeta),
      );
    } else if (isInserting) {
      context.missing(_limitMeta);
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
  Set<GeneratedColumn> get $primaryKey => {provider, periodKey};
  @override
  QuotaUsage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuotaUsage(
      provider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider'],
      )!,
      periodKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_key'],
      )!,
      consumed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}consumed'],
      )!,
      limit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}limit'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $QuotaUsagesTable createAlias(String alias) {
    return $QuotaUsagesTable(attachedDatabase, alias);
  }
}

class QuotaUsage extends DataClass implements Insertable<QuotaUsage> {
  final String provider;
  final String periodKey;
  final int consumed;
  final int limit;
  final DateTime updatedAt;
  const QuotaUsage({
    required this.provider,
    required this.periodKey,
    required this.consumed,
    required this.limit,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['provider'] = Variable<String>(provider);
    map['period_key'] = Variable<String>(periodKey);
    map['consumed'] = Variable<int>(consumed);
    map['limit'] = Variable<int>(limit);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  QuotaUsagesCompanion toCompanion(bool nullToAbsent) {
    return QuotaUsagesCompanion(
      provider: Value(provider),
      periodKey: Value(periodKey),
      consumed: Value(consumed),
      limit: Value(limit),
      updatedAt: Value(updatedAt),
    );
  }

  factory QuotaUsage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuotaUsage(
      provider: serializer.fromJson<String>(json['provider']),
      periodKey: serializer.fromJson<String>(json['periodKey']),
      consumed: serializer.fromJson<int>(json['consumed']),
      limit: serializer.fromJson<int>(json['limit']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'provider': serializer.toJson<String>(provider),
      'periodKey': serializer.toJson<String>(periodKey),
      'consumed': serializer.toJson<int>(consumed),
      'limit': serializer.toJson<int>(limit),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  QuotaUsage copyWith({
    String? provider,
    String? periodKey,
    int? consumed,
    int? limit,
    DateTime? updatedAt,
  }) => QuotaUsage(
    provider: provider ?? this.provider,
    periodKey: periodKey ?? this.periodKey,
    consumed: consumed ?? this.consumed,
    limit: limit ?? this.limit,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  QuotaUsage copyWithCompanion(QuotaUsagesCompanion data) {
    return QuotaUsage(
      provider: data.provider.present ? data.provider.value : this.provider,
      periodKey: data.periodKey.present ? data.periodKey.value : this.periodKey,
      consumed: data.consumed.present ? data.consumed.value : this.consumed,
      limit: data.limit.present ? data.limit.value : this.limit,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuotaUsage(')
          ..write('provider: $provider, ')
          ..write('periodKey: $periodKey, ')
          ..write('consumed: $consumed, ')
          ..write('limit: $limit, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(provider, periodKey, consumed, limit, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuotaUsage &&
          other.provider == this.provider &&
          other.periodKey == this.periodKey &&
          other.consumed == this.consumed &&
          other.limit == this.limit &&
          other.updatedAt == this.updatedAt);
}

class QuotaUsagesCompanion extends UpdateCompanion<QuotaUsage> {
  final Value<String> provider;
  final Value<String> periodKey;
  final Value<int> consumed;
  final Value<int> limit;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const QuotaUsagesCompanion({
    this.provider = const Value.absent(),
    this.periodKey = const Value.absent(),
    this.consumed = const Value.absent(),
    this.limit = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  QuotaUsagesCompanion.insert({
    required String provider,
    required String periodKey,
    required int consumed,
    required int limit,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : provider = Value(provider),
       periodKey = Value(periodKey),
       consumed = Value(consumed),
       limit = Value(limit),
       updatedAt = Value(updatedAt);
  static Insertable<QuotaUsage> custom({
    Expression<String>? provider,
    Expression<String>? periodKey,
    Expression<int>? consumed,
    Expression<int>? limit,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (provider != null) 'provider': provider,
      if (periodKey != null) 'period_key': periodKey,
      if (consumed != null) 'consumed': consumed,
      if (limit != null) 'limit': limit,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  QuotaUsagesCompanion copyWith({
    Value<String>? provider,
    Value<String>? periodKey,
    Value<int>? consumed,
    Value<int>? limit,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return QuotaUsagesCompanion(
      provider: provider ?? this.provider,
      periodKey: periodKey ?? this.periodKey,
      consumed: consumed ?? this.consumed,
      limit: limit ?? this.limit,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (periodKey.present) {
      map['period_key'] = Variable<String>(periodKey.value);
    }
    if (consumed.present) {
      map['consumed'] = Variable<int>(consumed.value);
    }
    if (limit.present) {
      map['limit'] = Variable<int>(limit.value);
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
    return (StringBuffer('QuotaUsagesCompanion(')
          ..write('provider: $provider, ')
          ..write('periodKey: $periodKey, ')
          ..write('consumed: $consumed, ')
          ..write('limit: $limit, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncRunsTable extends SyncRuns with TableInfo<$SyncRunsTable, SyncRun> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncRunsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
    'scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scope,
    status,
    startedAt,
    completedAt,
    message,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_runs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncRun> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('scope')) {
      context.handle(
        _scopeMeta,
        scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncRun map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncRun(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      scope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      ),
    );
  }

  @override
  $SyncRunsTable createAlias(String alias) {
    return $SyncRunsTable(attachedDatabase, alias);
  }
}

class SyncRun extends DataClass implements Insertable<SyncRun> {
  final String id;
  final String scope;
  final String status;
  final DateTime startedAt;
  final DateTime? completedAt;
  final String? message;
  const SyncRun({
    required this.id,
    required this.scope,
    required this.status,
    required this.startedAt,
    this.completedAt,
    this.message,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['scope'] = Variable<String>(scope);
    map['status'] = Variable<String>(status);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    if (!nullToAbsent || message != null) {
      map['message'] = Variable<String>(message);
    }
    return map;
  }

  SyncRunsCompanion toCompanion(bool nullToAbsent) {
    return SyncRunsCompanion(
      id: Value(id),
      scope: Value(scope),
      status: Value(status),
      startedAt: Value(startedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      message: message == null && nullToAbsent
          ? const Value.absent()
          : Value(message),
    );
  }

  factory SyncRun.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncRun(
      id: serializer.fromJson<String>(json['id']),
      scope: serializer.fromJson<String>(json['scope']),
      status: serializer.fromJson<String>(json['status']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      message: serializer.fromJson<String?>(json['message']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scope': serializer.toJson<String>(scope),
      'status': serializer.toJson<String>(status),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'message': serializer.toJson<String?>(message),
    };
  }

  SyncRun copyWith({
    String? id,
    String? scope,
    String? status,
    DateTime? startedAt,
    Value<DateTime?> completedAt = const Value.absent(),
    Value<String?> message = const Value.absent(),
  }) => SyncRun(
    id: id ?? this.id,
    scope: scope ?? this.scope,
    status: status ?? this.status,
    startedAt: startedAt ?? this.startedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    message: message.present ? message.value : this.message,
  );
  SyncRun copyWithCompanion(SyncRunsCompanion data) {
    return SyncRun(
      id: data.id.present ? data.id.value : this.id,
      scope: data.scope.present ? data.scope.value : this.scope,
      status: data.status.present ? data.status.value : this.status,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      message: data.message.present ? data.message.value : this.message,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncRun(')
          ..write('id: $id, ')
          ..write('scope: $scope, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('message: $message')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, scope, status, startedAt, completedAt, message);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncRun &&
          other.id == this.id &&
          other.scope == this.scope &&
          other.status == this.status &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt &&
          other.message == this.message);
}

class SyncRunsCompanion extends UpdateCompanion<SyncRun> {
  final Value<String> id;
  final Value<String> scope;
  final Value<String> status;
  final Value<DateTime> startedAt;
  final Value<DateTime?> completedAt;
  final Value<String?> message;
  final Value<int> rowid;
  const SyncRunsCompanion({
    this.id = const Value.absent(),
    this.scope = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.message = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncRunsCompanion.insert({
    required String id,
    required String scope,
    required String status,
    required DateTime startedAt,
    this.completedAt = const Value.absent(),
    this.message = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       scope = Value(scope),
       status = Value(status),
       startedAt = Value(startedAt);
  static Insertable<SyncRun> custom({
    Expression<String>? id,
    Expression<String>? scope,
    Expression<String>? status,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? completedAt,
    Expression<String>? message,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scope != null) 'scope': scope,
      if (status != null) 'status': status,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (message != null) 'message': message,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncRunsCompanion copyWith({
    Value<String>? id,
    Value<String>? scope,
    Value<String>? status,
    Value<DateTime>? startedAt,
    Value<DateTime?>? completedAt,
    Value<String?>? message,
    Value<int>? rowid,
  }) {
    return SyncRunsCompanion(
      id: id ?? this.id,
      scope: scope ?? this.scope,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      message: message ?? this.message,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncRunsCompanion(')
          ..write('id: $id, ')
          ..write('scope: $scope, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('message: $message, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsEntriesTable extends SettingsEntries
    with TableInfo<$SettingsEntriesTable, SettingsEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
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
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingsEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SettingsEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsEntry(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsEntriesTable createAlias(String alias) {
    return $SettingsEntriesTable(attachedDatabase, alias);
  }
}

class SettingsEntry extends DataClass implements Insertable<SettingsEntry> {
  final String key;
  final String value;
  const SettingsEntry({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsEntriesCompanion toCompanion(bool nullToAbsent) {
    return SettingsEntriesCompanion(key: Value(key), value: Value(value));
  }

  factory SettingsEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsEntry(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SettingsEntry copyWith({String? key, String? value}) =>
      SettingsEntry(key: key ?? this.key, value: value ?? this.value);
  SettingsEntry copyWithCompanion(SettingsEntriesCompanion data) {
    return SettingsEntry(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsEntry(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsEntry &&
          other.key == this.key &&
          other.value == this.value);
}

class SettingsEntriesCompanion extends UpdateCompanion<SettingsEntry> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsEntriesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsEntriesCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SettingsEntry> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsEntriesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsEntriesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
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
    return (StringBuffer('SettingsEntriesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PortfolioTransactionsTable extends PortfolioTransactions
    with TableInfo<$PortfolioTransactionsTable, PortfolioTransactionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PortfolioTransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<String> instrumentId = GeneratedColumn<String>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instruments (id)',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _executedAtMeta = const VerificationMeta(
    'executedAt',
  );
  @override
  late final GeneratedColumn<DateTime> executedAt = GeneratedColumn<DateTime>(
    'executed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPriceMeta = const VerificationMeta(
    'unitPrice',
  );
  @override
  late final GeneratedColumn<double> unitPrice = GeneratedColumn<double>(
    'unit_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commissionMeta = const VerificationMeta(
    'commission',
  );
  @override
  late final GeneratedColumn<double> commission = GeneratedColumn<double>(
    'commission',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instrumentId,
    type,
    executedAt,
    quantity,
    unitPrice,
    currency,
    commission,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'portfolio_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<PortfolioTransactionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('executed_at')) {
      context.handle(
        _executedAtMeta,
        executedAt.isAcceptableOrUnknown(data['executed_at']!, _executedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_executedAtMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit_price')) {
      context.handle(
        _unitPriceMeta,
        unitPrice.isAcceptableOrUnknown(data['unit_price']!, _unitPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_unitPriceMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('commission')) {
      context.handle(
        _commissionMeta,
        commission.isAcceptableOrUnknown(data['commission']!, _commissionMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PortfolioTransactionRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PortfolioTransactionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      executedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}executed_at'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      unitPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}unit_price'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      commission: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}commission'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $PortfolioTransactionsTable createAlias(String alias) {
    return $PortfolioTransactionsTable(attachedDatabase, alias);
  }
}

class PortfolioTransactionRow extends DataClass
    implements Insertable<PortfolioTransactionRow> {
  final String id;
  final String instrumentId;
  final String type;
  final DateTime executedAt;
  final double quantity;
  final double unitPrice;
  final String currency;
  final double commission;
  final String? note;
  const PortfolioTransactionRow({
    required this.id,
    required this.instrumentId,
    required this.type,
    required this.executedAt,
    required this.quantity,
    required this.unitPrice,
    required this.currency,
    required this.commission,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['instrument_id'] = Variable<String>(instrumentId);
    map['type'] = Variable<String>(type);
    map['executed_at'] = Variable<DateTime>(executedAt);
    map['quantity'] = Variable<double>(quantity);
    map['unit_price'] = Variable<double>(unitPrice);
    map['currency'] = Variable<String>(currency);
    map['commission'] = Variable<double>(commission);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  PortfolioTransactionsCompanion toCompanion(bool nullToAbsent) {
    return PortfolioTransactionsCompanion(
      id: Value(id),
      instrumentId: Value(instrumentId),
      type: Value(type),
      executedAt: Value(executedAt),
      quantity: Value(quantity),
      unitPrice: Value(unitPrice),
      currency: Value(currency),
      commission: Value(commission),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory PortfolioTransactionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PortfolioTransactionRow(
      id: serializer.fromJson<String>(json['id']),
      instrumentId: serializer.fromJson<String>(json['instrumentId']),
      type: serializer.fromJson<String>(json['type']),
      executedAt: serializer.fromJson<DateTime>(json['executedAt']),
      quantity: serializer.fromJson<double>(json['quantity']),
      unitPrice: serializer.fromJson<double>(json['unitPrice']),
      currency: serializer.fromJson<String>(json['currency']),
      commission: serializer.fromJson<double>(json['commission']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'instrumentId': serializer.toJson<String>(instrumentId),
      'type': serializer.toJson<String>(type),
      'executedAt': serializer.toJson<DateTime>(executedAt),
      'quantity': serializer.toJson<double>(quantity),
      'unitPrice': serializer.toJson<double>(unitPrice),
      'currency': serializer.toJson<String>(currency),
      'commission': serializer.toJson<double>(commission),
      'note': serializer.toJson<String?>(note),
    };
  }

  PortfolioTransactionRow copyWith({
    String? id,
    String? instrumentId,
    String? type,
    DateTime? executedAt,
    double? quantity,
    double? unitPrice,
    String? currency,
    double? commission,
    Value<String?> note = const Value.absent(),
  }) => PortfolioTransactionRow(
    id: id ?? this.id,
    instrumentId: instrumentId ?? this.instrumentId,
    type: type ?? this.type,
    executedAt: executedAt ?? this.executedAt,
    quantity: quantity ?? this.quantity,
    unitPrice: unitPrice ?? this.unitPrice,
    currency: currency ?? this.currency,
    commission: commission ?? this.commission,
    note: note.present ? note.value : this.note,
  );
  PortfolioTransactionRow copyWithCompanion(
    PortfolioTransactionsCompanion data,
  ) {
    return PortfolioTransactionRow(
      id: data.id.present ? data.id.value : this.id,
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      type: data.type.present ? data.type.value : this.type,
      executedAt: data.executedAt.present
          ? data.executedAt.value
          : this.executedAt,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unitPrice: data.unitPrice.present ? data.unitPrice.value : this.unitPrice,
      currency: data.currency.present ? data.currency.value : this.currency,
      commission: data.commission.present
          ? data.commission.value
          : this.commission,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PortfolioTransactionRow(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('type: $type, ')
          ..write('executedAt: $executedAt, ')
          ..write('quantity: $quantity, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('currency: $currency, ')
          ..write('commission: $commission, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    instrumentId,
    type,
    executedAt,
    quantity,
    unitPrice,
    currency,
    commission,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PortfolioTransactionRow &&
          other.id == this.id &&
          other.instrumentId == this.instrumentId &&
          other.type == this.type &&
          other.executedAt == this.executedAt &&
          other.quantity == this.quantity &&
          other.unitPrice == this.unitPrice &&
          other.currency == this.currency &&
          other.commission == this.commission &&
          other.note == this.note);
}

class PortfolioTransactionsCompanion
    extends UpdateCompanion<PortfolioTransactionRow> {
  final Value<String> id;
  final Value<String> instrumentId;
  final Value<String> type;
  final Value<DateTime> executedAt;
  final Value<double> quantity;
  final Value<double> unitPrice;
  final Value<String> currency;
  final Value<double> commission;
  final Value<String?> note;
  final Value<int> rowid;
  const PortfolioTransactionsCompanion({
    this.id = const Value.absent(),
    this.instrumentId = const Value.absent(),
    this.type = const Value.absent(),
    this.executedAt = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.currency = const Value.absent(),
    this.commission = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PortfolioTransactionsCompanion.insert({
    required String id,
    required String instrumentId,
    required String type,
    required DateTime executedAt,
    required double quantity,
    required double unitPrice,
    required String currency,
    this.commission = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       instrumentId = Value(instrumentId),
       type = Value(type),
       executedAt = Value(executedAt),
       quantity = Value(quantity),
       unitPrice = Value(unitPrice),
       currency = Value(currency);
  static Insertable<PortfolioTransactionRow> custom({
    Expression<String>? id,
    Expression<String>? instrumentId,
    Expression<String>? type,
    Expression<DateTime>? executedAt,
    Expression<double>? quantity,
    Expression<double>? unitPrice,
    Expression<String>? currency,
    Expression<double>? commission,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (type != null) 'type': type,
      if (executedAt != null) 'executed_at': executedAt,
      if (quantity != null) 'quantity': quantity,
      if (unitPrice != null) 'unit_price': unitPrice,
      if (currency != null) 'currency': currency,
      if (commission != null) 'commission': commission,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PortfolioTransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? instrumentId,
    Value<String>? type,
    Value<DateTime>? executedAt,
    Value<double>? quantity,
    Value<double>? unitPrice,
    Value<String>? currency,
    Value<double>? commission,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return PortfolioTransactionsCompanion(
      id: id ?? this.id,
      instrumentId: instrumentId ?? this.instrumentId,
      type: type ?? this.type,
      executedAt: executedAt ?? this.executedAt,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      currency: currency ?? this.currency,
      commission: commission ?? this.commission,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (instrumentId.present) {
      map['instrument_id'] = Variable<String>(instrumentId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (executedAt.present) {
      map['executed_at'] = Variable<DateTime>(executedAt.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (unitPrice.present) {
      map['unit_price'] = Variable<double>(unitPrice.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (commission.present) {
      map['commission'] = Variable<double>(commission.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PortfolioTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('type: $type, ')
          ..write('executedAt: $executedAt, ')
          ..write('quantity: $quantity, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('currency: $currency, ')
          ..write('commission: $commission, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PositionAlertsTable extends PositionAlerts
    with TableInfo<$PositionAlertsTable, PositionAlertSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PositionAlertsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<String> instrumentId = GeneratedColumn<String>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instruments (id)',
    ),
  );
  static const VerificationMeta _targetPriceMeta = const VerificationMeta(
    'targetPrice',
  );
  @override
  late final GeneratedColumn<double> targetPrice = GeneratedColumn<double>(
    'target_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _invalidationPriceMeta = const VerificationMeta(
    'invalidationPrice',
  );
  @override
  late final GeneratedColumn<double> invalidationPrice =
      GeneratedColumn<double>(
        'invalidation_price',
        aliasedName,
        true,
        type: DriftSqlType.double,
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
    instrumentId,
    targetPrice,
    invalidationPrice,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'position_alerts';
  @override
  VerificationContext validateIntegrity(
    Insertable<PositionAlertSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('target_price')) {
      context.handle(
        _targetPriceMeta,
        targetPrice.isAcceptableOrUnknown(
          data['target_price']!,
          _targetPriceMeta,
        ),
      );
    }
    if (data.containsKey('invalidation_price')) {
      context.handle(
        _invalidationPriceMeta,
        invalidationPrice.isAcceptableOrUnknown(
          data['invalidation_price']!,
          _invalidationPriceMeta,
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
  Set<GeneratedColumn> get $primaryKey => {instrumentId};
  @override
  PositionAlertSettingsRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PositionAlertSettingsRow(
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_id'],
      )!,
      targetPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_price'],
      ),
      invalidationPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}invalidation_price'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PositionAlertsTable createAlias(String alias) {
    return $PositionAlertsTable(attachedDatabase, alias);
  }
}

class PositionAlertSettingsRow extends DataClass
    implements Insertable<PositionAlertSettingsRow> {
  final String instrumentId;
  final double? targetPrice;
  final double? invalidationPrice;
  final DateTime updatedAt;
  const PositionAlertSettingsRow({
    required this.instrumentId,
    this.targetPrice,
    this.invalidationPrice,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['instrument_id'] = Variable<String>(instrumentId);
    if (!nullToAbsent || targetPrice != null) {
      map['target_price'] = Variable<double>(targetPrice);
    }
    if (!nullToAbsent || invalidationPrice != null) {
      map['invalidation_price'] = Variable<double>(invalidationPrice);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PositionAlertsCompanion toCompanion(bool nullToAbsent) {
    return PositionAlertsCompanion(
      instrumentId: Value(instrumentId),
      targetPrice: targetPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(targetPrice),
      invalidationPrice: invalidationPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(invalidationPrice),
      updatedAt: Value(updatedAt),
    );
  }

  factory PositionAlertSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PositionAlertSettingsRow(
      instrumentId: serializer.fromJson<String>(json['instrumentId']),
      targetPrice: serializer.fromJson<double?>(json['targetPrice']),
      invalidationPrice: serializer.fromJson<double?>(
        json['invalidationPrice'],
      ),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'instrumentId': serializer.toJson<String>(instrumentId),
      'targetPrice': serializer.toJson<double?>(targetPrice),
      'invalidationPrice': serializer.toJson<double?>(invalidationPrice),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PositionAlertSettingsRow copyWith({
    String? instrumentId,
    Value<double?> targetPrice = const Value.absent(),
    Value<double?> invalidationPrice = const Value.absent(),
    DateTime? updatedAt,
  }) => PositionAlertSettingsRow(
    instrumentId: instrumentId ?? this.instrumentId,
    targetPrice: targetPrice.present ? targetPrice.value : this.targetPrice,
    invalidationPrice: invalidationPrice.present
        ? invalidationPrice.value
        : this.invalidationPrice,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PositionAlertSettingsRow copyWithCompanion(PositionAlertsCompanion data) {
    return PositionAlertSettingsRow(
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      targetPrice: data.targetPrice.present
          ? data.targetPrice.value
          : this.targetPrice,
      invalidationPrice: data.invalidationPrice.present
          ? data.invalidationPrice.value
          : this.invalidationPrice,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PositionAlertSettingsRow(')
          ..write('instrumentId: $instrumentId, ')
          ..write('targetPrice: $targetPrice, ')
          ..write('invalidationPrice: $invalidationPrice, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(instrumentId, targetPrice, invalidationPrice, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PositionAlertSettingsRow &&
          other.instrumentId == this.instrumentId &&
          other.targetPrice == this.targetPrice &&
          other.invalidationPrice == this.invalidationPrice &&
          other.updatedAt == this.updatedAt);
}

class PositionAlertsCompanion
    extends UpdateCompanion<PositionAlertSettingsRow> {
  final Value<String> instrumentId;
  final Value<double?> targetPrice;
  final Value<double?> invalidationPrice;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PositionAlertsCompanion({
    this.instrumentId = const Value.absent(),
    this.targetPrice = const Value.absent(),
    this.invalidationPrice = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PositionAlertsCompanion.insert({
    required String instrumentId,
    this.targetPrice = const Value.absent(),
    this.invalidationPrice = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : instrumentId = Value(instrumentId),
       updatedAt = Value(updatedAt);
  static Insertable<PositionAlertSettingsRow> custom({
    Expression<String>? instrumentId,
    Expression<double>? targetPrice,
    Expression<double>? invalidationPrice,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (targetPrice != null) 'target_price': targetPrice,
      if (invalidationPrice != null) 'invalidation_price': invalidationPrice,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PositionAlertsCompanion copyWith({
    Value<String>? instrumentId,
    Value<double?>? targetPrice,
    Value<double?>? invalidationPrice,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PositionAlertsCompanion(
      instrumentId: instrumentId ?? this.instrumentId,
      targetPrice: targetPrice ?? this.targetPrice,
      invalidationPrice: invalidationPrice ?? this.invalidationPrice,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (instrumentId.present) {
      map['instrument_id'] = Variable<String>(instrumentId.value);
    }
    if (targetPrice.present) {
      map['target_price'] = Variable<double>(targetPrice.value);
    }
    if (invalidationPrice.present) {
      map['invalidation_price'] = Variable<double>(invalidationPrice.value);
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
    return (StringBuffer('PositionAlertsCompanion(')
          ..write('instrumentId: $instrumentId, ')
          ..write('targetPrice: $targetPrice, ')
          ..write('invalidationPrice: $invalidationPrice, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $InstrumentsTable instruments = $InstrumentsTable(this);
  late final $DailyBarsTable dailyBars = $DailyBarsTable(this);
  late final $MarketQuotesTable marketQuotes = $MarketQuotesTable(this);
  late final $StrategyRunsTable strategyRuns = $StrategyRunsTable(this);
  late final $StrategyResultsTable strategyResults = $StrategyResultsTable(
    this,
  );
  late final $AlertEventsTable alertEvents = $AlertEventsTable(this);
  late final $QuotaUsagesTable quotaUsages = $QuotaUsagesTable(this);
  late final $SyncRunsTable syncRuns = $SyncRunsTable(this);
  late final $SettingsEntriesTable settingsEntries = $SettingsEntriesTable(
    this,
  );
  late final $PortfolioTransactionsTable portfolioTransactions =
      $PortfolioTransactionsTable(this);
  late final $PositionAlertsTable positionAlerts = $PositionAlertsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    instruments,
    dailyBars,
    marketQuotes,
    strategyRuns,
    strategyResults,
    alertEvents,
    quotaUsages,
    syncRuns,
    settingsEntries,
    portfolioTransactions,
    positionAlerts,
  ];
}

typedef $$InstrumentsTableCreateCompanionBuilder =
    InstrumentsCompanion Function({
      required String id,
      required String symbol,
      required String providerSymbol,
      required String name,
      required String exchange,
      required String currency,
      required String region,
      Value<bool> isActive,
      Value<bool> isPersonal,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$InstrumentsTableUpdateCompanionBuilder =
    InstrumentsCompanion Function({
      Value<String> id,
      Value<String> symbol,
      Value<String> providerSymbol,
      Value<String> name,
      Value<String> exchange,
      Value<String> currency,
      Value<String> region,
      Value<bool> isActive,
      Value<bool> isPersonal,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$InstrumentsTableReferences
    extends BaseReferences<_$AppDatabase, $InstrumentsTable, InstrumentRow> {
  $$InstrumentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DailyBarsTable, List<DailyBarRow>>
  _dailyBarsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dailyBars,
    aliasName: 'instruments__id__daily_bars__instrument_id',
  );

  $$DailyBarsTableProcessedTableManager get dailyBarsRefs {
    final manager = $$DailyBarsTableTableManager(
      $_db,
      $_db.dailyBars,
    ).filter((f) => f.instrumentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_dailyBarsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MarketQuotesTable, List<MarketQuote>>
  _marketQuotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.marketQuotes,
    aliasName: 'instruments__id__market_quotes__instrument_id',
  );

  $$MarketQuotesTableProcessedTableManager get marketQuotesRefs {
    final manager = $$MarketQuotesTableTableManager(
      $_db,
      $_db.marketQuotes,
    ).filter((f) => f.instrumentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_marketQuotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StrategyResultsTable, List<StrategyResult>>
  _strategyResultsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.strategyResults,
    aliasName: 'instruments__id__strategy_results__instrument_id',
  );

  $$StrategyResultsTableProcessedTableManager get strategyResultsRefs {
    final manager = $$StrategyResultsTableTableManager(
      $_db,
      $_db.strategyResults,
    ).filter((f) => f.instrumentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _strategyResultsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AlertEventsTable, List<AlertEvent>>
  _alertEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.alertEvents,
    aliasName: 'instruments__id__alert_events__instrument_id',
  );

  $$AlertEventsTableProcessedTableManager get alertEventsRefs {
    final manager = $$AlertEventsTableTableManager(
      $_db,
      $_db.alertEvents,
    ).filter((f) => f.instrumentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_alertEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PortfolioTransactionsTable,
    List<PortfolioTransactionRow>
  >
  _portfolioTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.portfolioTransactions,
        aliasName: 'instruments__id__portfolio_transactions__instrument_id',
      );

  $$PortfolioTransactionsTableProcessedTableManager
  get portfolioTransactionsRefs {
    final manager = $$PortfolioTransactionsTableTableManager(
      $_db,
      $_db.portfolioTransactions,
    ).filter((f) => f.instrumentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _portfolioTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PositionAlertsTable,
    List<PositionAlertSettingsRow>
  >
  _positionAlertsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.positionAlerts,
    aliasName: 'instruments__id__position_alerts__instrument_id',
  );

  $$PositionAlertsTableProcessedTableManager get positionAlertsRefs {
    final manager = $$PositionAlertsTableTableManager(
      $_db,
      $_db.positionAlerts,
    ).filter((f) => f.instrumentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_positionAlertsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InstrumentsTableFilterComposer
    extends Composer<_$AppDatabase, $InstrumentsTable> {
  $$InstrumentsTableFilterComposer({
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

  ColumnFilters<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get providerSymbol => $composableBuilder(
    column: $table.providerSymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exchange => $composableBuilder(
    column: $table.exchange,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get region => $composableBuilder(
    column: $table.region,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPersonal => $composableBuilder(
    column: $table.isPersonal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> dailyBarsRefs(
    Expression<bool> Function($$DailyBarsTableFilterComposer f) f,
  ) {
    final $$DailyBarsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailyBars,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyBarsTableFilterComposer(
            $db: $db,
            $table: $db.dailyBars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> marketQuotesRefs(
    Expression<bool> Function($$MarketQuotesTableFilterComposer f) f,
  ) {
    final $$MarketQuotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.marketQuotes,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MarketQuotesTableFilterComposer(
            $db: $db,
            $table: $db.marketQuotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> strategyResultsRefs(
    Expression<bool> Function($$StrategyResultsTableFilterComposer f) f,
  ) {
    final $$StrategyResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.strategyResults,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StrategyResultsTableFilterComposer(
            $db: $db,
            $table: $db.strategyResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> alertEventsRefs(
    Expression<bool> Function($$AlertEventsTableFilterComposer f) f,
  ) {
    final $$AlertEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.alertEvents,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlertEventsTableFilterComposer(
            $db: $db,
            $table: $db.alertEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> portfolioTransactionsRefs(
    Expression<bool> Function($$PortfolioTransactionsTableFilterComposer f) f,
  ) {
    final $$PortfolioTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.portfolioTransactions,
          getReferencedColumn: (t) => t.instrumentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PortfolioTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.portfolioTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> positionAlertsRefs(
    Expression<bool> Function($$PositionAlertsTableFilterComposer f) f,
  ) {
    final $$PositionAlertsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.positionAlerts,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PositionAlertsTableFilterComposer(
            $db: $db,
            $table: $db.positionAlerts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InstrumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $InstrumentsTable> {
  $$InstrumentsTableOrderingComposer({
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

  ColumnOrderings<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get providerSymbol => $composableBuilder(
    column: $table.providerSymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exchange => $composableBuilder(
    column: $table.exchange,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get region => $composableBuilder(
    column: $table.region,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPersonal => $composableBuilder(
    column: $table.isPersonal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InstrumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstrumentsTable> {
  $$InstrumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get symbol =>
      $composableBuilder(column: $table.symbol, builder: (column) => column);

  GeneratedColumn<String> get providerSymbol => $composableBuilder(
    column: $table.providerSymbol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get exchange =>
      $composableBuilder(column: $table.exchange, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get region =>
      $composableBuilder(column: $table.region, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<bool> get isPersonal => $composableBuilder(
    column: $table.isPersonal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> dailyBarsRefs<T extends Object>(
    Expression<T> Function($$DailyBarsTableAnnotationComposer a) f,
  ) {
    final $$DailyBarsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dailyBars,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyBarsTableAnnotationComposer(
            $db: $db,
            $table: $db.dailyBars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> marketQuotesRefs<T extends Object>(
    Expression<T> Function($$MarketQuotesTableAnnotationComposer a) f,
  ) {
    final $$MarketQuotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.marketQuotes,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MarketQuotesTableAnnotationComposer(
            $db: $db,
            $table: $db.marketQuotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> strategyResultsRefs<T extends Object>(
    Expression<T> Function($$StrategyResultsTableAnnotationComposer a) f,
  ) {
    final $$StrategyResultsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.strategyResults,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StrategyResultsTableAnnotationComposer(
            $db: $db,
            $table: $db.strategyResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> alertEventsRefs<T extends Object>(
    Expression<T> Function($$AlertEventsTableAnnotationComposer a) f,
  ) {
    final $$AlertEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.alertEvents,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlertEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.alertEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> portfolioTransactionsRefs<T extends Object>(
    Expression<T> Function($$PortfolioTransactionsTableAnnotationComposer a) f,
  ) {
    final $$PortfolioTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.portfolioTransactions,
          getReferencedColumn: (t) => t.instrumentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PortfolioTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.portfolioTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> positionAlertsRefs<T extends Object>(
    Expression<T> Function($$PositionAlertsTableAnnotationComposer a) f,
  ) {
    final $$PositionAlertsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.positionAlerts,
      getReferencedColumn: (t) => t.instrumentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PositionAlertsTableAnnotationComposer(
            $db: $db,
            $table: $db.positionAlerts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InstrumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstrumentsTable,
          InstrumentRow,
          $$InstrumentsTableFilterComposer,
          $$InstrumentsTableOrderingComposer,
          $$InstrumentsTableAnnotationComposer,
          $$InstrumentsTableCreateCompanionBuilder,
          $$InstrumentsTableUpdateCompanionBuilder,
          (InstrumentRow, $$InstrumentsTableReferences),
          InstrumentRow,
          PrefetchHooks Function({
            bool dailyBarsRefs,
            bool marketQuotesRefs,
            bool strategyResultsRefs,
            bool alertEventsRefs,
            bool portfolioTransactionsRefs,
            bool positionAlertsRefs,
          })
        > {
  $$InstrumentsTableTableManager(_$AppDatabase db, $InstrumentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstrumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstrumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InstrumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> symbol = const Value.absent(),
                Value<String> providerSymbol = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> exchange = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String> region = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isPersonal = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstrumentsCompanion(
                id: id,
                symbol: symbol,
                providerSymbol: providerSymbol,
                name: name,
                exchange: exchange,
                currency: currency,
                region: region,
                isActive: isActive,
                isPersonal: isPersonal,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String symbol,
                required String providerSymbol,
                required String name,
                required String exchange,
                required String currency,
                required String region,
                Value<bool> isActive = const Value.absent(),
                Value<bool> isPersonal = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstrumentsCompanion.insert(
                id: id,
                symbol: symbol,
                providerSymbol: providerSymbol,
                name: name,
                exchange: exchange,
                currency: currency,
                region: region,
                isActive: isActive,
                isPersonal: isPersonal,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$InstrumentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                dailyBarsRefs = false,
                marketQuotesRefs = false,
                strategyResultsRefs = false,
                alertEventsRefs = false,
                portfolioTransactionsRefs = false,
                positionAlertsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (dailyBarsRefs) db.dailyBars,
                    if (marketQuotesRefs) db.marketQuotes,
                    if (strategyResultsRefs) db.strategyResults,
                    if (alertEventsRefs) db.alertEvents,
                    if (portfolioTransactionsRefs) db.portfolioTransactions,
                    if (positionAlertsRefs) db.positionAlerts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (dailyBarsRefs)
                        await $_getPrefetchedData<
                          InstrumentRow,
                          $InstrumentsTable,
                          DailyBarRow
                        >(
                          currentTable: table,
                          referencedTable: $$InstrumentsTableReferences
                              ._dailyBarsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstrumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).dailyBarsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.instrumentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (marketQuotesRefs)
                        await $_getPrefetchedData<
                          InstrumentRow,
                          $InstrumentsTable,
                          MarketQuote
                        >(
                          currentTable: table,
                          referencedTable: $$InstrumentsTableReferences
                              ._marketQuotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstrumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).marketQuotesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.instrumentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (strategyResultsRefs)
                        await $_getPrefetchedData<
                          InstrumentRow,
                          $InstrumentsTable,
                          StrategyResult
                        >(
                          currentTable: table,
                          referencedTable: $$InstrumentsTableReferences
                              ._strategyResultsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstrumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).strategyResultsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.instrumentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (alertEventsRefs)
                        await $_getPrefetchedData<
                          InstrumentRow,
                          $InstrumentsTable,
                          AlertEvent
                        >(
                          currentTable: table,
                          referencedTable: $$InstrumentsTableReferences
                              ._alertEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstrumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).alertEventsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.instrumentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (portfolioTransactionsRefs)
                        await $_getPrefetchedData<
                          InstrumentRow,
                          $InstrumentsTable,
                          PortfolioTransactionRow
                        >(
                          currentTable: table,
                          referencedTable: $$InstrumentsTableReferences
                              ._portfolioTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstrumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).portfolioTransactionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.instrumentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (positionAlertsRefs)
                        await $_getPrefetchedData<
                          InstrumentRow,
                          $InstrumentsTable,
                          PositionAlertSettingsRow
                        >(
                          currentTable: table,
                          referencedTable: $$InstrumentsTableReferences
                              ._positionAlertsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstrumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).positionAlertsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.instrumentId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$InstrumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstrumentsTable,
      InstrumentRow,
      $$InstrumentsTableFilterComposer,
      $$InstrumentsTableOrderingComposer,
      $$InstrumentsTableAnnotationComposer,
      $$InstrumentsTableCreateCompanionBuilder,
      $$InstrumentsTableUpdateCompanionBuilder,
      (InstrumentRow, $$InstrumentsTableReferences),
      InstrumentRow,
      PrefetchHooks Function({
        bool dailyBarsRefs,
        bool marketQuotesRefs,
        bool strategyResultsRefs,
        bool alertEventsRefs,
        bool portfolioTransactionsRefs,
        bool positionAlertsRefs,
      })
    >;
typedef $$DailyBarsTableCreateCompanionBuilder =
    DailyBarsCompanion Function({
      required String instrumentId,
      required DateTime date,
      Value<double?> open,
      Value<double?> high,
      Value<double?> low,
      required double close,
      Value<double?> volume,
      required double turnover,
      Value<bool> isProvisional,
      Value<int> rowid,
    });
typedef $$DailyBarsTableUpdateCompanionBuilder =
    DailyBarsCompanion Function({
      Value<String> instrumentId,
      Value<DateTime> date,
      Value<double?> open,
      Value<double?> high,
      Value<double?> low,
      Value<double> close,
      Value<double?> volume,
      Value<double> turnover,
      Value<bool> isProvisional,
      Value<int> rowid,
    });

final class $$DailyBarsTableReferences
    extends BaseReferences<_$AppDatabase, $DailyBarsTable, DailyBarRow> {
  $$DailyBarsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $InstrumentsTable _instrumentIdTable(_$AppDatabase db) =>
      db.instruments.createAlias('daily_bars__instrument_id__instruments__id');

  $$InstrumentsTableProcessedTableManager get instrumentId {
    final $_column = $_itemColumn<String>('instrument_id')!;

    final manager = $$InstrumentsTableTableManager(
      $_db,
      $_db.instruments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DailyBarsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyBarsTable> {
  $$DailyBarsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get open => $composableBuilder(
    column: $table.open,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get high => $composableBuilder(
    column: $table.high,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get low => $composableBuilder(
    column: $table.low,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get close => $composableBuilder(
    column: $table.close,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get turnover => $composableBuilder(
    column: $table.turnover,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isProvisional => $composableBuilder(
    column: $table.isProvisional,
    builder: (column) => ColumnFilters(column),
  );

  $$InstrumentsTableFilterComposer get instrumentId {
    final $$InstrumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableFilterComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyBarsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyBarsTable> {
  $$DailyBarsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get open => $composableBuilder(
    column: $table.open,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get high => $composableBuilder(
    column: $table.high,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get low => $composableBuilder(
    column: $table.low,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get close => $composableBuilder(
    column: $table.close,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get turnover => $composableBuilder(
    column: $table.turnover,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isProvisional => $composableBuilder(
    column: $table.isProvisional,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstrumentsTableOrderingComposer get instrumentId {
    final $$InstrumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableOrderingComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyBarsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyBarsTable> {
  $$DailyBarsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get open =>
      $composableBuilder(column: $table.open, builder: (column) => column);

  GeneratedColumn<double> get high =>
      $composableBuilder(column: $table.high, builder: (column) => column);

  GeneratedColumn<double> get low =>
      $composableBuilder(column: $table.low, builder: (column) => column);

  GeneratedColumn<double> get close =>
      $composableBuilder(column: $table.close, builder: (column) => column);

  GeneratedColumn<double> get volume =>
      $composableBuilder(column: $table.volume, builder: (column) => column);

  GeneratedColumn<double> get turnover =>
      $composableBuilder(column: $table.turnover, builder: (column) => column);

  GeneratedColumn<bool> get isProvisional => $composableBuilder(
    column: $table.isProvisional,
    builder: (column) => column,
  );

  $$InstrumentsTableAnnotationComposer get instrumentId {
    final $$InstrumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyBarsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyBarsTable,
          DailyBarRow,
          $$DailyBarsTableFilterComposer,
          $$DailyBarsTableOrderingComposer,
          $$DailyBarsTableAnnotationComposer,
          $$DailyBarsTableCreateCompanionBuilder,
          $$DailyBarsTableUpdateCompanionBuilder,
          (DailyBarRow, $$DailyBarsTableReferences),
          DailyBarRow,
          PrefetchHooks Function({bool instrumentId})
        > {
  $$DailyBarsTableTableManager(_$AppDatabase db, $DailyBarsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyBarsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyBarsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyBarsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> instrumentId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<double?> open = const Value.absent(),
                Value<double?> high = const Value.absent(),
                Value<double?> low = const Value.absent(),
                Value<double> close = const Value.absent(),
                Value<double?> volume = const Value.absent(),
                Value<double> turnover = const Value.absent(),
                Value<bool> isProvisional = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyBarsCompanion(
                instrumentId: instrumentId,
                date: date,
                open: open,
                high: high,
                low: low,
                close: close,
                volume: volume,
                turnover: turnover,
                isProvisional: isProvisional,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String instrumentId,
                required DateTime date,
                Value<double?> open = const Value.absent(),
                Value<double?> high = const Value.absent(),
                Value<double?> low = const Value.absent(),
                required double close,
                Value<double?> volume = const Value.absent(),
                required double turnover,
                Value<bool> isProvisional = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyBarsCompanion.insert(
                instrumentId: instrumentId,
                date: date,
                open: open,
                high: high,
                low: low,
                close: close,
                volume: volume,
                turnover: turnover,
                isProvisional: isProvisional,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DailyBarsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instrumentId = false}) {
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
                    if (instrumentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.instrumentId,
                                referencedTable: $$DailyBarsTableReferences
                                    ._instrumentIdTable(db),
                                referencedColumn: $$DailyBarsTableReferences
                                    ._instrumentIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$DailyBarsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyBarsTable,
      DailyBarRow,
      $$DailyBarsTableFilterComposer,
      $$DailyBarsTableOrderingComposer,
      $$DailyBarsTableAnnotationComposer,
      $$DailyBarsTableCreateCompanionBuilder,
      $$DailyBarsTableUpdateCompanionBuilder,
      (DailyBarRow, $$DailyBarsTableReferences),
      DailyBarRow,
      PrefetchHooks Function({bool instrumentId})
    >;
typedef $$MarketQuotesTableCreateCompanionBuilder =
    MarketQuotesCompanion Function({
      required String instrumentId,
      required double price,
      required double previousClose,
      required double changePercent,
      required DateTime asOf,
      required String source,
      Value<double?> high,
      Value<double?> low,
      Value<double?> volume,
      Value<double?> turnover,
      Value<bool> isDelayed,
      Value<int> rowid,
    });
typedef $$MarketQuotesTableUpdateCompanionBuilder =
    MarketQuotesCompanion Function({
      Value<String> instrumentId,
      Value<double> price,
      Value<double> previousClose,
      Value<double> changePercent,
      Value<DateTime> asOf,
      Value<String> source,
      Value<double?> high,
      Value<double?> low,
      Value<double?> volume,
      Value<double?> turnover,
      Value<bool> isDelayed,
      Value<int> rowid,
    });

final class $$MarketQuotesTableReferences
    extends BaseReferences<_$AppDatabase, $MarketQuotesTable, MarketQuote> {
  $$MarketQuotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $InstrumentsTable _instrumentIdTable(_$AppDatabase db) => db
      .instruments
      .createAlias('market_quotes__instrument_id__instruments__id');

  $$InstrumentsTableProcessedTableManager get instrumentId {
    final $_column = $_itemColumn<String>('instrument_id')!;

    final manager = $$InstrumentsTableTableManager(
      $_db,
      $_db.instruments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MarketQuotesTableFilterComposer
    extends Composer<_$AppDatabase, $MarketQuotesTable> {
  $$MarketQuotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get previousClose => $composableBuilder(
    column: $table.previousClose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get changePercent => $composableBuilder(
    column: $table.changePercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get asOf => $composableBuilder(
    column: $table.asOf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get high => $composableBuilder(
    column: $table.high,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get low => $composableBuilder(
    column: $table.low,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get turnover => $composableBuilder(
    column: $table.turnover,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDelayed => $composableBuilder(
    column: $table.isDelayed,
    builder: (column) => ColumnFilters(column),
  );

  $$InstrumentsTableFilterComposer get instrumentId {
    final $$InstrumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableFilterComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MarketQuotesTableOrderingComposer
    extends Composer<_$AppDatabase, $MarketQuotesTable> {
  $$MarketQuotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get previousClose => $composableBuilder(
    column: $table.previousClose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get changePercent => $composableBuilder(
    column: $table.changePercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get asOf => $composableBuilder(
    column: $table.asOf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get high => $composableBuilder(
    column: $table.high,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get low => $composableBuilder(
    column: $table.low,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get turnover => $composableBuilder(
    column: $table.turnover,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDelayed => $composableBuilder(
    column: $table.isDelayed,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstrumentsTableOrderingComposer get instrumentId {
    final $$InstrumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableOrderingComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MarketQuotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MarketQuotesTable> {
  $$MarketQuotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<double> get previousClose => $composableBuilder(
    column: $table.previousClose,
    builder: (column) => column,
  );

  GeneratedColumn<double> get changePercent => $composableBuilder(
    column: $table.changePercent,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get asOf =>
      $composableBuilder(column: $table.asOf, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<double> get high =>
      $composableBuilder(column: $table.high, builder: (column) => column);

  GeneratedColumn<double> get low =>
      $composableBuilder(column: $table.low, builder: (column) => column);

  GeneratedColumn<double> get volume =>
      $composableBuilder(column: $table.volume, builder: (column) => column);

  GeneratedColumn<double> get turnover =>
      $composableBuilder(column: $table.turnover, builder: (column) => column);

  GeneratedColumn<bool> get isDelayed =>
      $composableBuilder(column: $table.isDelayed, builder: (column) => column);

  $$InstrumentsTableAnnotationComposer get instrumentId {
    final $$InstrumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MarketQuotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MarketQuotesTable,
          MarketQuote,
          $$MarketQuotesTableFilterComposer,
          $$MarketQuotesTableOrderingComposer,
          $$MarketQuotesTableAnnotationComposer,
          $$MarketQuotesTableCreateCompanionBuilder,
          $$MarketQuotesTableUpdateCompanionBuilder,
          (MarketQuote, $$MarketQuotesTableReferences),
          MarketQuote,
          PrefetchHooks Function({bool instrumentId})
        > {
  $$MarketQuotesTableTableManager(_$AppDatabase db, $MarketQuotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MarketQuotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MarketQuotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MarketQuotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> instrumentId = const Value.absent(),
                Value<double> price = const Value.absent(),
                Value<double> previousClose = const Value.absent(),
                Value<double> changePercent = const Value.absent(),
                Value<DateTime> asOf = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<double?> high = const Value.absent(),
                Value<double?> low = const Value.absent(),
                Value<double?> volume = const Value.absent(),
                Value<double?> turnover = const Value.absent(),
                Value<bool> isDelayed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MarketQuotesCompanion(
                instrumentId: instrumentId,
                price: price,
                previousClose: previousClose,
                changePercent: changePercent,
                asOf: asOf,
                source: source,
                high: high,
                low: low,
                volume: volume,
                turnover: turnover,
                isDelayed: isDelayed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String instrumentId,
                required double price,
                required double previousClose,
                required double changePercent,
                required DateTime asOf,
                required String source,
                Value<double?> high = const Value.absent(),
                Value<double?> low = const Value.absent(),
                Value<double?> volume = const Value.absent(),
                Value<double?> turnover = const Value.absent(),
                Value<bool> isDelayed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MarketQuotesCompanion.insert(
                instrumentId: instrumentId,
                price: price,
                previousClose: previousClose,
                changePercent: changePercent,
                asOf: asOf,
                source: source,
                high: high,
                low: low,
                volume: volume,
                turnover: turnover,
                isDelayed: isDelayed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MarketQuotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instrumentId = false}) {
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
                    if (instrumentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.instrumentId,
                                referencedTable: $$MarketQuotesTableReferences
                                    ._instrumentIdTable(db),
                                referencedColumn: $$MarketQuotesTableReferences
                                    ._instrumentIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$MarketQuotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MarketQuotesTable,
      MarketQuote,
      $$MarketQuotesTableFilterComposer,
      $$MarketQuotesTableOrderingComposer,
      $$MarketQuotesTableAnnotationComposer,
      $$MarketQuotesTableCreateCompanionBuilder,
      $$MarketQuotesTableUpdateCompanionBuilder,
      (MarketQuote, $$MarketQuotesTableReferences),
      MarketQuote,
      PrefetchHooks Function({bool instrumentId})
    >;
typedef $$StrategyRunsTableCreateCompanionBuilder =
    StrategyRunsCompanion Function({
      required String id,
      required String strategyId,
      required int strategyVersion,
      required DateTime startedAt,
      Value<DateTime?> completedAt,
      required String status,
      Value<int> rowid,
    });
typedef $$StrategyRunsTableUpdateCompanionBuilder =
    StrategyRunsCompanion Function({
      Value<String> id,
      Value<String> strategyId,
      Value<int> strategyVersion,
      Value<DateTime> startedAt,
      Value<DateTime?> completedAt,
      Value<String> status,
      Value<int> rowid,
    });

final class $$StrategyRunsTableReferences
    extends BaseReferences<_$AppDatabase, $StrategyRunsTable, StrategyRun> {
  $$StrategyRunsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$StrategyResultsTable, List<StrategyResult>>
  _strategyResultsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.strategyResults,
    aliasName: 'strategy_runs__id__strategy_results__run_id',
  );

  $$StrategyResultsTableProcessedTableManager get strategyResultsRefs {
    final manager = $$StrategyResultsTableTableManager(
      $_db,
      $_db.strategyResults,
    ).filter((f) => f.runId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _strategyResultsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StrategyRunsTableFilterComposer
    extends Composer<_$AppDatabase, $StrategyRunsTable> {
  $$StrategyRunsTableFilterComposer({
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

  ColumnFilters<String> get strategyId => $composableBuilder(
    column: $table.strategyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get strategyVersion => $composableBuilder(
    column: $table.strategyVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> strategyResultsRefs(
    Expression<bool> Function($$StrategyResultsTableFilterComposer f) f,
  ) {
    final $$StrategyResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.strategyResults,
      getReferencedColumn: (t) => t.runId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StrategyResultsTableFilterComposer(
            $db: $db,
            $table: $db.strategyResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StrategyRunsTableOrderingComposer
    extends Composer<_$AppDatabase, $StrategyRunsTable> {
  $$StrategyRunsTableOrderingComposer({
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

  ColumnOrderings<String> get strategyId => $composableBuilder(
    column: $table.strategyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get strategyVersion => $composableBuilder(
    column: $table.strategyVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StrategyRunsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StrategyRunsTable> {
  $$StrategyRunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get strategyId => $composableBuilder(
    column: $table.strategyId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get strategyVersion => $composableBuilder(
    column: $table.strategyVersion,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  Expression<T> strategyResultsRefs<T extends Object>(
    Expression<T> Function($$StrategyResultsTableAnnotationComposer a) f,
  ) {
    final $$StrategyResultsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.strategyResults,
      getReferencedColumn: (t) => t.runId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StrategyResultsTableAnnotationComposer(
            $db: $db,
            $table: $db.strategyResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StrategyRunsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StrategyRunsTable,
          StrategyRun,
          $$StrategyRunsTableFilterComposer,
          $$StrategyRunsTableOrderingComposer,
          $$StrategyRunsTableAnnotationComposer,
          $$StrategyRunsTableCreateCompanionBuilder,
          $$StrategyRunsTableUpdateCompanionBuilder,
          (StrategyRun, $$StrategyRunsTableReferences),
          StrategyRun,
          PrefetchHooks Function({bool strategyResultsRefs})
        > {
  $$StrategyRunsTableTableManager(_$AppDatabase db, $StrategyRunsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StrategyRunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StrategyRunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StrategyRunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> strategyId = const Value.absent(),
                Value<int> strategyVersion = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StrategyRunsCompanion(
                id: id,
                strategyId: strategyId,
                strategyVersion: strategyVersion,
                startedAt: startedAt,
                completedAt: completedAt,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String strategyId,
                required int strategyVersion,
                required DateTime startedAt,
                Value<DateTime?> completedAt = const Value.absent(),
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => StrategyRunsCompanion.insert(
                id: id,
                strategyId: strategyId,
                strategyVersion: strategyVersion,
                startedAt: startedAt,
                completedAt: completedAt,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StrategyRunsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({strategyResultsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (strategyResultsRefs) db.strategyResults,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (strategyResultsRefs)
                    await $_getPrefetchedData<
                      StrategyRun,
                      $StrategyRunsTable,
                      StrategyResult
                    >(
                      currentTable: table,
                      referencedTable: $$StrategyRunsTableReferences
                          ._strategyResultsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$StrategyRunsTableReferences(
                            db,
                            table,
                            p0,
                          ).strategyResultsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.runId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$StrategyRunsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StrategyRunsTable,
      StrategyRun,
      $$StrategyRunsTableFilterComposer,
      $$StrategyRunsTableOrderingComposer,
      $$StrategyRunsTableAnnotationComposer,
      $$StrategyRunsTableCreateCompanionBuilder,
      $$StrategyRunsTableUpdateCompanionBuilder,
      (StrategyRun, $$StrategyRunsTableReferences),
      StrategyRun,
      PrefetchHooks Function({bool strategyResultsRefs})
    >;
typedef $$StrategyResultsTableCreateCompanionBuilder =
    StrategyResultsCompanion Function({
      required String runId,
      required String instrumentId,
      Value<int?> rank,
      required double score,
      required bool eligible,
      required String componentsJson,
      required String favorableReasonsJson,
      required String risksJson,
      Value<int> rowid,
    });
typedef $$StrategyResultsTableUpdateCompanionBuilder =
    StrategyResultsCompanion Function({
      Value<String> runId,
      Value<String> instrumentId,
      Value<int?> rank,
      Value<double> score,
      Value<bool> eligible,
      Value<String> componentsJson,
      Value<String> favorableReasonsJson,
      Value<String> risksJson,
      Value<int> rowid,
    });

final class $$StrategyResultsTableReferences
    extends
        BaseReferences<_$AppDatabase, $StrategyResultsTable, StrategyResult> {
  $$StrategyResultsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StrategyRunsTable _runIdTable(_$AppDatabase db) => db.strategyRuns
      .createAlias('strategy_results__run_id__strategy_runs__id');

  $$StrategyRunsTableProcessedTableManager get runId {
    final $_column = $_itemColumn<String>('run_id')!;

    final manager = $$StrategyRunsTableTableManager(
      $_db,
      $_db.strategyRuns,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_runIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $InstrumentsTable _instrumentIdTable(_$AppDatabase db) => db
      .instruments
      .createAlias('strategy_results__instrument_id__instruments__id');

  $$InstrumentsTableProcessedTableManager get instrumentId {
    final $_column = $_itemColumn<String>('instrument_id')!;

    final manager = $$InstrumentsTableTableManager(
      $_db,
      $_db.instruments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StrategyResultsTableFilterComposer
    extends Composer<_$AppDatabase, $StrategyResultsTable> {
  $$StrategyResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get rank => $composableBuilder(
    column: $table.rank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eligible => $composableBuilder(
    column: $table.eligible,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get componentsJson => $composableBuilder(
    column: $table.componentsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get favorableReasonsJson => $composableBuilder(
    column: $table.favorableReasonsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get risksJson => $composableBuilder(
    column: $table.risksJson,
    builder: (column) => ColumnFilters(column),
  );

  $$StrategyRunsTableFilterComposer get runId {
    final $$StrategyRunsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.runId,
      referencedTable: $db.strategyRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StrategyRunsTableFilterComposer(
            $db: $db,
            $table: $db.strategyRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InstrumentsTableFilterComposer get instrumentId {
    final $$InstrumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableFilterComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StrategyResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $StrategyResultsTable> {
  $$StrategyResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get rank => $composableBuilder(
    column: $table.rank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eligible => $composableBuilder(
    column: $table.eligible,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get componentsJson => $composableBuilder(
    column: $table.componentsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get favorableReasonsJson => $composableBuilder(
    column: $table.favorableReasonsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get risksJson => $composableBuilder(
    column: $table.risksJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$StrategyRunsTableOrderingComposer get runId {
    final $$StrategyRunsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.runId,
      referencedTable: $db.strategyRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StrategyRunsTableOrderingComposer(
            $db: $db,
            $table: $db.strategyRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InstrumentsTableOrderingComposer get instrumentId {
    final $$InstrumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableOrderingComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StrategyResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StrategyResultsTable> {
  $$StrategyResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get rank =>
      $composableBuilder(column: $table.rank, builder: (column) => column);

  GeneratedColumn<double> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<bool> get eligible =>
      $composableBuilder(column: $table.eligible, builder: (column) => column);

  GeneratedColumn<String> get componentsJson => $composableBuilder(
    column: $table.componentsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get favorableReasonsJson => $composableBuilder(
    column: $table.favorableReasonsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get risksJson =>
      $composableBuilder(column: $table.risksJson, builder: (column) => column);

  $$StrategyRunsTableAnnotationComposer get runId {
    final $$StrategyRunsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.runId,
      referencedTable: $db.strategyRuns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StrategyRunsTableAnnotationComposer(
            $db: $db,
            $table: $db.strategyRuns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InstrumentsTableAnnotationComposer get instrumentId {
    final $$InstrumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StrategyResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StrategyResultsTable,
          StrategyResult,
          $$StrategyResultsTableFilterComposer,
          $$StrategyResultsTableOrderingComposer,
          $$StrategyResultsTableAnnotationComposer,
          $$StrategyResultsTableCreateCompanionBuilder,
          $$StrategyResultsTableUpdateCompanionBuilder,
          (StrategyResult, $$StrategyResultsTableReferences),
          StrategyResult,
          PrefetchHooks Function({bool runId, bool instrumentId})
        > {
  $$StrategyResultsTableTableManager(
    _$AppDatabase db,
    $StrategyResultsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StrategyResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StrategyResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StrategyResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> runId = const Value.absent(),
                Value<String> instrumentId = const Value.absent(),
                Value<int?> rank = const Value.absent(),
                Value<double> score = const Value.absent(),
                Value<bool> eligible = const Value.absent(),
                Value<String> componentsJson = const Value.absent(),
                Value<String> favorableReasonsJson = const Value.absent(),
                Value<String> risksJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StrategyResultsCompanion(
                runId: runId,
                instrumentId: instrumentId,
                rank: rank,
                score: score,
                eligible: eligible,
                componentsJson: componentsJson,
                favorableReasonsJson: favorableReasonsJson,
                risksJson: risksJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String runId,
                required String instrumentId,
                Value<int?> rank = const Value.absent(),
                required double score,
                required bool eligible,
                required String componentsJson,
                required String favorableReasonsJson,
                required String risksJson,
                Value<int> rowid = const Value.absent(),
              }) => StrategyResultsCompanion.insert(
                runId: runId,
                instrumentId: instrumentId,
                rank: rank,
                score: score,
                eligible: eligible,
                componentsJson: componentsJson,
                favorableReasonsJson: favorableReasonsJson,
                risksJson: risksJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StrategyResultsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({runId = false, instrumentId = false}) {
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
                    if (runId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.runId,
                                referencedTable:
                                    $$StrategyResultsTableReferences
                                        ._runIdTable(db),
                                referencedColumn:
                                    $$StrategyResultsTableReferences
                                        ._runIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (instrumentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.instrumentId,
                                referencedTable:
                                    $$StrategyResultsTableReferences
                                        ._instrumentIdTable(db),
                                referencedColumn:
                                    $$StrategyResultsTableReferences
                                        ._instrumentIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$StrategyResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StrategyResultsTable,
      StrategyResult,
      $$StrategyResultsTableFilterComposer,
      $$StrategyResultsTableOrderingComposer,
      $$StrategyResultsTableAnnotationComposer,
      $$StrategyResultsTableCreateCompanionBuilder,
      $$StrategyResultsTableUpdateCompanionBuilder,
      (StrategyResult, $$StrategyResultsTableReferences),
      StrategyResult,
      PrefetchHooks Function({bool runId, bool instrumentId})
    >;
typedef $$AlertEventsTableCreateCompanionBuilder =
    AlertEventsCompanion Function({
      required String dedupeKey,
      required String instrumentId,
      required String type,
      required String message,
      required DateTime createdAt,
      Value<bool> notified,
      Value<int> rowid,
    });
typedef $$AlertEventsTableUpdateCompanionBuilder =
    AlertEventsCompanion Function({
      Value<String> dedupeKey,
      Value<String> instrumentId,
      Value<String> type,
      Value<String> message,
      Value<DateTime> createdAt,
      Value<bool> notified,
      Value<int> rowid,
    });

final class $$AlertEventsTableReferences
    extends BaseReferences<_$AppDatabase, $AlertEventsTable, AlertEvent> {
  $$AlertEventsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $InstrumentsTable _instrumentIdTable(_$AppDatabase db) => db
      .instruments
      .createAlias('alert_events__instrument_id__instruments__id');

  $$InstrumentsTableProcessedTableManager get instrumentId {
    final $_column = $_itemColumn<String>('instrument_id')!;

    final manager = $$InstrumentsTableTableManager(
      $_db,
      $_db.instruments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AlertEventsTableFilterComposer
    extends Composer<_$AppDatabase, $AlertEventsTable> {
  $$AlertEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get dedupeKey => $composableBuilder(
    column: $table.dedupeKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notified => $composableBuilder(
    column: $table.notified,
    builder: (column) => ColumnFilters(column),
  );

  $$InstrumentsTableFilterComposer get instrumentId {
    final $$InstrumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableFilterComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $AlertEventsTable> {
  $$AlertEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get dedupeKey => $composableBuilder(
    column: $table.dedupeKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notified => $composableBuilder(
    column: $table.notified,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstrumentsTableOrderingComposer get instrumentId {
    final $$InstrumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableOrderingComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlertEventsTable> {
  $$AlertEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get dedupeKey =>
      $composableBuilder(column: $table.dedupeKey, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get notified =>
      $composableBuilder(column: $table.notified, builder: (column) => column);

  $$InstrumentsTableAnnotationComposer get instrumentId {
    final $$InstrumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlertEventsTable,
          AlertEvent,
          $$AlertEventsTableFilterComposer,
          $$AlertEventsTableOrderingComposer,
          $$AlertEventsTableAnnotationComposer,
          $$AlertEventsTableCreateCompanionBuilder,
          $$AlertEventsTableUpdateCompanionBuilder,
          (AlertEvent, $$AlertEventsTableReferences),
          AlertEvent,
          PrefetchHooks Function({bool instrumentId})
        > {
  $$AlertEventsTableTableManager(_$AppDatabase db, $AlertEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlertEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlertEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlertEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> dedupeKey = const Value.absent(),
                Value<String> instrumentId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> notified = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlertEventsCompanion(
                dedupeKey: dedupeKey,
                instrumentId: instrumentId,
                type: type,
                message: message,
                createdAt: createdAt,
                notified: notified,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String dedupeKey,
                required String instrumentId,
                required String type,
                required String message,
                required DateTime createdAt,
                Value<bool> notified = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlertEventsCompanion.insert(
                dedupeKey: dedupeKey,
                instrumentId: instrumentId,
                type: type,
                message: message,
                createdAt: createdAt,
                notified: notified,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AlertEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instrumentId = false}) {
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
                    if (instrumentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.instrumentId,
                                referencedTable: $$AlertEventsTableReferences
                                    ._instrumentIdTable(db),
                                referencedColumn: $$AlertEventsTableReferences
                                    ._instrumentIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$AlertEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlertEventsTable,
      AlertEvent,
      $$AlertEventsTableFilterComposer,
      $$AlertEventsTableOrderingComposer,
      $$AlertEventsTableAnnotationComposer,
      $$AlertEventsTableCreateCompanionBuilder,
      $$AlertEventsTableUpdateCompanionBuilder,
      (AlertEvent, $$AlertEventsTableReferences),
      AlertEvent,
      PrefetchHooks Function({bool instrumentId})
    >;
typedef $$QuotaUsagesTableCreateCompanionBuilder =
    QuotaUsagesCompanion Function({
      required String provider,
      required String periodKey,
      required int consumed,
      required int limit,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$QuotaUsagesTableUpdateCompanionBuilder =
    QuotaUsagesCompanion Function({
      Value<String> provider,
      Value<String> periodKey,
      Value<int> consumed,
      Value<int> limit,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$QuotaUsagesTableFilterComposer
    extends Composer<_$AppDatabase, $QuotaUsagesTable> {
  $$QuotaUsagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get periodKey => $composableBuilder(
    column: $table.periodKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get consumed => $composableBuilder(
    column: $table.consumed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get limit => $composableBuilder(
    column: $table.limit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$QuotaUsagesTableOrderingComposer
    extends Composer<_$AppDatabase, $QuotaUsagesTable> {
  $$QuotaUsagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodKey => $composableBuilder(
    column: $table.periodKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get consumed => $composableBuilder(
    column: $table.consumed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get limit => $composableBuilder(
    column: $table.limit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QuotaUsagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuotaUsagesTable> {
  $$QuotaUsagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get provider =>
      $composableBuilder(column: $table.provider, builder: (column) => column);

  GeneratedColumn<String> get periodKey =>
      $composableBuilder(column: $table.periodKey, builder: (column) => column);

  GeneratedColumn<int> get consumed =>
      $composableBuilder(column: $table.consumed, builder: (column) => column);

  GeneratedColumn<int> get limit =>
      $composableBuilder(column: $table.limit, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$QuotaUsagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuotaUsagesTable,
          QuotaUsage,
          $$QuotaUsagesTableFilterComposer,
          $$QuotaUsagesTableOrderingComposer,
          $$QuotaUsagesTableAnnotationComposer,
          $$QuotaUsagesTableCreateCompanionBuilder,
          $$QuotaUsagesTableUpdateCompanionBuilder,
          (
            QuotaUsage,
            BaseReferences<_$AppDatabase, $QuotaUsagesTable, QuotaUsage>,
          ),
          QuotaUsage,
          PrefetchHooks Function()
        > {
  $$QuotaUsagesTableTableManager(_$AppDatabase db, $QuotaUsagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuotaUsagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuotaUsagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuotaUsagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> provider = const Value.absent(),
                Value<String> periodKey = const Value.absent(),
                Value<int> consumed = const Value.absent(),
                Value<int> limit = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QuotaUsagesCompanion(
                provider: provider,
                periodKey: periodKey,
                consumed: consumed,
                limit: limit,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String provider,
                required String periodKey,
                required int consumed,
                required int limit,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => QuotaUsagesCompanion.insert(
                provider: provider,
                periodKey: periodKey,
                consumed: consumed,
                limit: limit,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$QuotaUsagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuotaUsagesTable,
      QuotaUsage,
      $$QuotaUsagesTableFilterComposer,
      $$QuotaUsagesTableOrderingComposer,
      $$QuotaUsagesTableAnnotationComposer,
      $$QuotaUsagesTableCreateCompanionBuilder,
      $$QuotaUsagesTableUpdateCompanionBuilder,
      (
        QuotaUsage,
        BaseReferences<_$AppDatabase, $QuotaUsagesTable, QuotaUsage>,
      ),
      QuotaUsage,
      PrefetchHooks Function()
    >;
typedef $$SyncRunsTableCreateCompanionBuilder =
    SyncRunsCompanion Function({
      required String id,
      required String scope,
      required String status,
      required DateTime startedAt,
      Value<DateTime?> completedAt,
      Value<String?> message,
      Value<int> rowid,
    });
typedef $$SyncRunsTableUpdateCompanionBuilder =
    SyncRunsCompanion Function({
      Value<String> id,
      Value<String> scope,
      Value<String> status,
      Value<DateTime> startedAt,
      Value<DateTime?> completedAt,
      Value<String?> message,
      Value<int> rowid,
    });

class $$SyncRunsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncRunsTable> {
  $$SyncRunsTableFilterComposer({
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

  ColumnFilters<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncRunsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncRunsTable> {
  $$SyncRunsTableOrderingComposer({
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

  ColumnOrderings<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncRunsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncRunsTable> {
  $$SyncRunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);
}

class $$SyncRunsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncRunsTable,
          SyncRun,
          $$SyncRunsTableFilterComposer,
          $$SyncRunsTableOrderingComposer,
          $$SyncRunsTableAnnotationComposer,
          $$SyncRunsTableCreateCompanionBuilder,
          $$SyncRunsTableUpdateCompanionBuilder,
          (SyncRun, BaseReferences<_$AppDatabase, $SyncRunsTable, SyncRun>),
          SyncRun,
          PrefetchHooks Function()
        > {
  $$SyncRunsTableTableManager(_$AppDatabase db, $SyncRunsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncRunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncRunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncRunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> scope = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> message = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncRunsCompanion(
                id: id,
                scope: scope,
                status: status,
                startedAt: startedAt,
                completedAt: completedAt,
                message: message,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String scope,
                required String status,
                required DateTime startedAt,
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> message = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncRunsCompanion.insert(
                id: id,
                scope: scope,
                status: status,
                startedAt: startedAt,
                completedAt: completedAt,
                message: message,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncRunsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncRunsTable,
      SyncRun,
      $$SyncRunsTableFilterComposer,
      $$SyncRunsTableOrderingComposer,
      $$SyncRunsTableAnnotationComposer,
      $$SyncRunsTableCreateCompanionBuilder,
      $$SyncRunsTableUpdateCompanionBuilder,
      (SyncRun, BaseReferences<_$AppDatabase, $SyncRunsTable, SyncRun>),
      SyncRun,
      PrefetchHooks Function()
    >;
typedef $$SettingsEntriesTableCreateCompanionBuilder =
    SettingsEntriesCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$SettingsEntriesTableUpdateCompanionBuilder =
    SettingsEntriesCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$SettingsEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsEntriesTable> {
  $$SettingsEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsEntriesTable> {
  $$SettingsEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsEntriesTable> {
  $$SettingsEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsEntriesTable,
          SettingsEntry,
          $$SettingsEntriesTableFilterComposer,
          $$SettingsEntriesTableOrderingComposer,
          $$SettingsEntriesTableAnnotationComposer,
          $$SettingsEntriesTableCreateCompanionBuilder,
          $$SettingsEntriesTableUpdateCompanionBuilder,
          (
            SettingsEntry,
            BaseReferences<_$AppDatabase, $SettingsEntriesTable, SettingsEntry>,
          ),
          SettingsEntry,
          PrefetchHooks Function()
        > {
  $$SettingsEntriesTableTableManager(
    _$AppDatabase db,
    $SettingsEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsEntriesCompanion(
                key: key,
                value: value,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => SettingsEntriesCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsEntriesTable,
      SettingsEntry,
      $$SettingsEntriesTableFilterComposer,
      $$SettingsEntriesTableOrderingComposer,
      $$SettingsEntriesTableAnnotationComposer,
      $$SettingsEntriesTableCreateCompanionBuilder,
      $$SettingsEntriesTableUpdateCompanionBuilder,
      (
        SettingsEntry,
        BaseReferences<_$AppDatabase, $SettingsEntriesTable, SettingsEntry>,
      ),
      SettingsEntry,
      PrefetchHooks Function()
    >;
typedef $$PortfolioTransactionsTableCreateCompanionBuilder =
    PortfolioTransactionsCompanion Function({
      required String id,
      required String instrumentId,
      required String type,
      required DateTime executedAt,
      required double quantity,
      required double unitPrice,
      required String currency,
      Value<double> commission,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$PortfolioTransactionsTableUpdateCompanionBuilder =
    PortfolioTransactionsCompanion Function({
      Value<String> id,
      Value<String> instrumentId,
      Value<String> type,
      Value<DateTime> executedAt,
      Value<double> quantity,
      Value<double> unitPrice,
      Value<String> currency,
      Value<double> commission,
      Value<String?> note,
      Value<int> rowid,
    });

final class $$PortfolioTransactionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PortfolioTransactionsTable,
          PortfolioTransactionRow
        > {
  $$PortfolioTransactionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InstrumentsTable _instrumentIdTable(_$AppDatabase db) => db
      .instruments
      .createAlias('portfolio_transactions__instrument_id__instruments__id');

  $$InstrumentsTableProcessedTableManager get instrumentId {
    final $_column = $_itemColumn<String>('instrument_id')!;

    final manager = $$InstrumentsTableTableManager(
      $_db,
      $_db.instruments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PortfolioTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $PortfolioTransactionsTable> {
  $$PortfolioTransactionsTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get commission => $composableBuilder(
    column: $table.commission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$InstrumentsTableFilterComposer get instrumentId {
    final $$InstrumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableFilterComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PortfolioTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PortfolioTransactionsTable> {
  $$PortfolioTransactionsTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get commission => $composableBuilder(
    column: $table.commission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstrumentsTableOrderingComposer get instrumentId {
    final $$InstrumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableOrderingComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PortfolioTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PortfolioTransactionsTable> {
  $$PortfolioTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get unitPrice =>
      $composableBuilder(column: $table.unitPrice, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<double> get commission => $composableBuilder(
    column: $table.commission,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$InstrumentsTableAnnotationComposer get instrumentId {
    final $$InstrumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PortfolioTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PortfolioTransactionsTable,
          PortfolioTransactionRow,
          $$PortfolioTransactionsTableFilterComposer,
          $$PortfolioTransactionsTableOrderingComposer,
          $$PortfolioTransactionsTableAnnotationComposer,
          $$PortfolioTransactionsTableCreateCompanionBuilder,
          $$PortfolioTransactionsTableUpdateCompanionBuilder,
          (PortfolioTransactionRow, $$PortfolioTransactionsTableReferences),
          PortfolioTransactionRow,
          PrefetchHooks Function({bool instrumentId})
        > {
  $$PortfolioTransactionsTableTableManager(
    _$AppDatabase db,
    $PortfolioTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PortfolioTransactionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PortfolioTransactionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PortfolioTransactionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> instrumentId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> executedAt = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<double> unitPrice = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<double> commission = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PortfolioTransactionsCompanion(
                id: id,
                instrumentId: instrumentId,
                type: type,
                executedAt: executedAt,
                quantity: quantity,
                unitPrice: unitPrice,
                currency: currency,
                commission: commission,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String instrumentId,
                required String type,
                required DateTime executedAt,
                required double quantity,
                required double unitPrice,
                required String currency,
                Value<double> commission = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PortfolioTransactionsCompanion.insert(
                id: id,
                instrumentId: instrumentId,
                type: type,
                executedAt: executedAt,
                quantity: quantity,
                unitPrice: unitPrice,
                currency: currency,
                commission: commission,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PortfolioTransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instrumentId = false}) {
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
                    if (instrumentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.instrumentId,
                                referencedTable:
                                    $$PortfolioTransactionsTableReferences
                                        ._instrumentIdTable(db),
                                referencedColumn:
                                    $$PortfolioTransactionsTableReferences
                                        ._instrumentIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$PortfolioTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PortfolioTransactionsTable,
      PortfolioTransactionRow,
      $$PortfolioTransactionsTableFilterComposer,
      $$PortfolioTransactionsTableOrderingComposer,
      $$PortfolioTransactionsTableAnnotationComposer,
      $$PortfolioTransactionsTableCreateCompanionBuilder,
      $$PortfolioTransactionsTableUpdateCompanionBuilder,
      (PortfolioTransactionRow, $$PortfolioTransactionsTableReferences),
      PortfolioTransactionRow,
      PrefetchHooks Function({bool instrumentId})
    >;
typedef $$PositionAlertsTableCreateCompanionBuilder =
    PositionAlertsCompanion Function({
      required String instrumentId,
      Value<double?> targetPrice,
      Value<double?> invalidationPrice,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$PositionAlertsTableUpdateCompanionBuilder =
    PositionAlertsCompanion Function({
      Value<String> instrumentId,
      Value<double?> targetPrice,
      Value<double?> invalidationPrice,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$PositionAlertsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PositionAlertsTable,
          PositionAlertSettingsRow
        > {
  $$PositionAlertsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InstrumentsTable _instrumentIdTable(_$AppDatabase db) => db
      .instruments
      .createAlias('position_alerts__instrument_id__instruments__id');

  $$InstrumentsTableProcessedTableManager get instrumentId {
    final $_column = $_itemColumn<String>('instrument_id')!;

    final manager = $$InstrumentsTableTableManager(
      $_db,
      $_db.instruments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PositionAlertsTableFilterComposer
    extends Composer<_$AppDatabase, $PositionAlertsTable> {
  $$PositionAlertsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<double> get targetPrice => $composableBuilder(
    column: $table.targetPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get invalidationPrice => $composableBuilder(
    column: $table.invalidationPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InstrumentsTableFilterComposer get instrumentId {
    final $$InstrumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableFilterComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PositionAlertsTableOrderingComposer
    extends Composer<_$AppDatabase, $PositionAlertsTable> {
  $$PositionAlertsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<double> get targetPrice => $composableBuilder(
    column: $table.targetPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get invalidationPrice => $composableBuilder(
    column: $table.invalidationPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstrumentsTableOrderingComposer get instrumentId {
    final $$InstrumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableOrderingComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PositionAlertsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PositionAlertsTable> {
  $$PositionAlertsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<double> get targetPrice => $composableBuilder(
    column: $table.targetPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get invalidationPrice => $composableBuilder(
    column: $table.invalidationPrice,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$InstrumentsTableAnnotationComposer get instrumentId {
    final $$InstrumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentId,
      referencedTable: $db.instruments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstrumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.instruments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PositionAlertsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PositionAlertsTable,
          PositionAlertSettingsRow,
          $$PositionAlertsTableFilterComposer,
          $$PositionAlertsTableOrderingComposer,
          $$PositionAlertsTableAnnotationComposer,
          $$PositionAlertsTableCreateCompanionBuilder,
          $$PositionAlertsTableUpdateCompanionBuilder,
          (PositionAlertSettingsRow, $$PositionAlertsTableReferences),
          PositionAlertSettingsRow,
          PrefetchHooks Function({bool instrumentId})
        > {
  $$PositionAlertsTableTableManager(
    _$AppDatabase db,
    $PositionAlertsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PositionAlertsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PositionAlertsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PositionAlertsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> instrumentId = const Value.absent(),
                Value<double?> targetPrice = const Value.absent(),
                Value<double?> invalidationPrice = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PositionAlertsCompanion(
                instrumentId: instrumentId,
                targetPrice: targetPrice,
                invalidationPrice: invalidationPrice,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String instrumentId,
                Value<double?> targetPrice = const Value.absent(),
                Value<double?> invalidationPrice = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PositionAlertsCompanion.insert(
                instrumentId: instrumentId,
                targetPrice: targetPrice,
                invalidationPrice: invalidationPrice,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PositionAlertsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instrumentId = false}) {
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
                    if (instrumentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.instrumentId,
                                referencedTable: $$PositionAlertsTableReferences
                                    ._instrumentIdTable(db),
                                referencedColumn:
                                    $$PositionAlertsTableReferences
                                        ._instrumentIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$PositionAlertsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PositionAlertsTable,
      PositionAlertSettingsRow,
      $$PositionAlertsTableFilterComposer,
      $$PositionAlertsTableOrderingComposer,
      $$PositionAlertsTableAnnotationComposer,
      $$PositionAlertsTableCreateCompanionBuilder,
      $$PositionAlertsTableUpdateCompanionBuilder,
      (PositionAlertSettingsRow, $$PositionAlertsTableReferences),
      PositionAlertSettingsRow,
      PrefetchHooks Function({bool instrumentId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$InstrumentsTableTableManager get instruments =>
      $$InstrumentsTableTableManager(_db, _db.instruments);
  $$DailyBarsTableTableManager get dailyBars =>
      $$DailyBarsTableTableManager(_db, _db.dailyBars);
  $$MarketQuotesTableTableManager get marketQuotes =>
      $$MarketQuotesTableTableManager(_db, _db.marketQuotes);
  $$StrategyRunsTableTableManager get strategyRuns =>
      $$StrategyRunsTableTableManager(_db, _db.strategyRuns);
  $$StrategyResultsTableTableManager get strategyResults =>
      $$StrategyResultsTableTableManager(_db, _db.strategyResults);
  $$AlertEventsTableTableManager get alertEvents =>
      $$AlertEventsTableTableManager(_db, _db.alertEvents);
  $$QuotaUsagesTableTableManager get quotaUsages =>
      $$QuotaUsagesTableTableManager(_db, _db.quotaUsages);
  $$SyncRunsTableTableManager get syncRuns =>
      $$SyncRunsTableTableManager(_db, _db.syncRuns);
  $$SettingsEntriesTableTableManager get settingsEntries =>
      $$SettingsEntriesTableTableManager(_db, _db.settingsEntries);
  $$PortfolioTransactionsTableTableManager get portfolioTransactions =>
      $$PortfolioTransactionsTableTableManager(_db, _db.portfolioTransactions);
  $$PositionAlertsTableTableManager get positionAlerts =>
      $$PositionAlertsTableTableManager(_db, _db.positionAlerts);
}
