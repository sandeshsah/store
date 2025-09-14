import 'package:dartz/dartz.dart';
import 'package:store/core/error/failure.dart';
import 'package:store/feature/product/domain/entities/product.dart';
import 'package:store/feature/product/domain/repositories/product_repository.dart';

class UpdateProduct {
  final ProductRepository repository;

  UpdateProduct(this.repository);

  Future<Either<Failure, Product>> call(Product product){
    return repository.updateProduct(product);
  }
}