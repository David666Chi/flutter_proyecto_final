import '../../domain/entities/counter.dart';

class CounterModel extends Counter {
  const CounterModel(int value) : super(value);

  factory CounterModel.fromJson(Map<String, dynamic> json) =>
      CounterModel(json['value'] as int? ?? 0);

  Map<String, dynamic> toJson() => {'value': value};

  Counter toEntity() => Counter(value);
}
