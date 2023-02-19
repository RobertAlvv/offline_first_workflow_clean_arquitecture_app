import 'package:hive_flutter/adapters.dart';

@HiveType(typeId: 0)
class BadgeDtoHistoryLocal extends HiveObject {
  @HiveField(0)
  final double amountBase;
  @HiveField(1)
  final String currencyAbbrevationFrom;
  @HiveField(2)
  final String currencyAbbrevationTo;
  @HiveField(3)
  final double amountFrom;
  @HiveField(4)
  final double amountTo;
  @HiveField(5)
  final DateTime? createdAt;

  BadgeDtoHistoryLocal({
    required this.amountFrom,
    required this.amountTo,
    required this.amountBase,
    required this.currencyAbbrevationFrom,
    required this.currencyAbbrevationTo,
    required this.createdAt,
  });

  BadgeDtoHistoryLocal copyWith({
    double? amountBase,
    double? amountFrom,
    double? amountTo,
    String? currencyAbbrevationFrom,
    String? currencyAbbrevationTo,
    DateTime? createdAt,
  }) =>
      BadgeDtoHistoryLocal(
        amountBase: amountBase ?? this.amountBase,
        amountFrom: amountFrom ?? this.amountFrom,
        amountTo: amountTo ?? this.amountTo,
        currencyAbbrevationFrom:
            currencyAbbrevationFrom ?? this.currencyAbbrevationFrom,
        currencyAbbrevationTo:
            currencyAbbrevationTo ?? this.currencyAbbrevationTo,
        createdAt: createdAt ?? this.createdAt,
      );

  // factory BadgeDtoHistoryLocal.fromModel(BadgeEntity badgeEntity) {
  //   return BadgeDtoHistoryLocal(

  //     amountBase: badgeEntity.amountBase,
  //     currencyAbbrevationFrom:
  //         badgeEntity.currencyFrom.country.currencyAbbrevation,
  //     currencyAbbrevationTo: badgeEntity.currencyTo.country.currencyAbbrevation,
  //     createdAt: DateTime.now(),
  //   );
  // }
}
