import 'package:freezed_annotation/freezed_annotation.dart';

part 'pagination_meta_model.freezed.dart';
part 'pagination_meta_model.g.dart';

@freezed
abstract class PaginationMetaModel with _$PaginationMetaModel {
  const PaginationMetaModel._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory PaginationMetaModel({
    required int total,
    required int perPage,
    required int currentPage,
    required int lastPage,
  }) = _PaginationMetaModel;

  factory PaginationMetaModel.fromJson(Map<String, dynamic> json) =>
      _$PaginationMetaModelFromJson(json);
}
