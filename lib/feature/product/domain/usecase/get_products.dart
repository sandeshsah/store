import 'package:dartz/dartz.dart';
import 'package:store/core/error/failure.dart';
import 'package:store/feature/product/domain/entities/product.dart';
import 'package:store/feature/product/domain/repositories/product_repository.dart';

class GetProducts {
  final ProductRepository repository;

  GetProducts(this.repository);

  Future<Either<Failure,List<Product>>> call() async{
    return await repository.getProducts();
  }
}