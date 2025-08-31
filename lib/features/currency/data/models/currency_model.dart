import '../../domain/entities/currency_entity.dart';

class CurrencyModel extends CurrencyEntity {
  const CurrencyModel({
    required super.code,
    required super.name,
    required super.flagUrl,
  });

  factory CurrencyModel.fromJson(Map<String, dynamic> json) {
    return CurrencyModel(
      code: json['code'],
      name: json['name'],
      flagUrl: json['flagUrl'],
    );
  }

  Map<String, dynamic> toJson() => {
    'code': code,
    'name': name,
    'flagUrl': flagUrl,
  };
}
