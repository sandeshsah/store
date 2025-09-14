import 'package:dartz/dartz.dart';
import 'package:store/core/error/failure.dart';
import 'package:store/feature/product/domain/repositories/product_repository.dart';

class DeleteProduct {
  final ProductRepository repository;

  DeleteProduct(this.repository);

  Future<Either<Failure, void>> call(int id){
    return repository.deleteProduct(id);
  }
}