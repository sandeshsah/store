import 'package:dartz/dartz.dart';
import 'package:store/core/error/failure.dart';
import 'package:store/feature/product/domain/entities/product.dart';

abstract class ProductRepository {
  Future<Either<Failure,List<Product>>> getProducts();
  Future<Either<Failure, Product>> getProduct(int id);
  Future<Either<Failure, Product>> addProduct(Product product);
  Future<Either<Failure, Product>> updateProduct(Product product);
  Future<Either<Failure, void>> deleteProduct(int id);
}