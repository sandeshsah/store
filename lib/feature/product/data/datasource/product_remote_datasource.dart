import 'package:dio/dio.dart';
import 'package:store/core/network/api_endpoints.dart';
import 'package:store/feature/product/data/model/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProduct(int id);
  Future<ProductModel> addProduct(ProductModel product);
  Future<ProductModel> updateProduct(ProductModel product);
  Future<void> deleteProduct(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource{
  final Dio dio;
  ProductRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ProductModel>> getProducts() async{
    final response = await dio.get(ApiEndpoints.products);
    // if(response.statusCode == 200){
    //   print(response.data);
    // }
    return(response.data as List)
    .map((json)=> ProductModel.fromJson(json))
    .toList();
  }
  @override
  Future<ProductModel> getProduct(int id) async {
    final response = await dio.get("${ApiEndpoints.products}/$id");
    return ProductModel.fromJson(response.data);
  }

  @override
  Future<ProductModel> addProduct(ProductModel product) async {
    final response = await dio.post(ApiEndpoints.products, data: product.toJson());
    return ProductModel.fromJson(response.data);
  }

  @override
  Future<ProductModel> updateProduct(ProductModel product) async {
    final response = await dio.put(
      "${ApiEndpoints.products}/${product.id}",
      data: product.toJson(),
    );
    return ProductModel.fromJson(response.data);
  }

  @override
  Future<void> deleteProduct(int id) async {
    await dio.delete("${ApiEndpoints.products}/$id");
  }
}


