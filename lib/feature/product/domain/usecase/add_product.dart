import 'package:dartz/dartz.dart';
import 'package:store/core/error/failure.dart';
import 'package:store/feature/product/domain/entities/product.dart';
import 'package:store/feature/product/domain/repositories/product_repository.dart';

class AddProduct {
  final ProductRepository repository;

  AddProduct(this.repository);

  Future<Either<Failure, Product>> call(Product product){
    return repository.addProduct(product);
  }
}