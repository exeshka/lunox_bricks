import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_product.freezed.dart';
part 'catalog_product.g.dart';

@freezed
abstract class CatalogProduct with _$CatalogProduct {
  factory CatalogProduct(
    @JsonKey(name: "id") final String id,
    @JsonKey(name: "product_name") final String productName,
    @JsonKey(name: "image") final String? image,
    @JsonKey(name: "price") final num? price,
  ) = _CatalogProduct;

  factory CatalogProduct.fromJson(Map<String, dynamic> json) =>
      _$CatalogProductFromJson(json);
}
