import 'package:freezed_annotation/freezed_annotation.dart';

part 'gen/home_model.freezed.dart';

@freezed
abstract class HomeModel with _$HomeModel {
  factory HomeModel({required int counter}) = _HomeModel;
}
