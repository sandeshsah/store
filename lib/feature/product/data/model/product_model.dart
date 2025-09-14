import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store/feature/product/domain/entities/product.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
abstract class  ProductModel with _$ProductModel {
  const factory ProductModel({
    required int id,
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic>json)=>
  _$ProductModelFromJson(json);
}
  extension ProductModelX on ProductModel {
  Product toEntity() => Product(
        id: id,
        title: title,
        price: price,
        description: description,
        category: category,
        image: image,
      );
}