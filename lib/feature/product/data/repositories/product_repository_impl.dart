
import 'package:dartz/dartz.dart';
import 'package:store/core/error/failure.dart';
import 'package:store/feature/product/data/datasource/product_remote_datasource.dart';
import 'package:store/feature/product/data/model/product_model.dart';
import 'package:store/feature/product/domain/entities/product.dart';
import 'package:store/feature/product/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository{
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure,List<Product>>> getProducts() async{
    try{
      final products = await remoteDataSource.getProducts();
      return Right(products.map((e)=> e.toEntity()).toList());
    }catch(e){
    return Left(Failure.serverError(e.toString()));
    }
  }

   @override
  Future<Either<Failure, Product>> getProduct(int id) async {
    try {
      final product = await remoteDataSource.getProduct(id);
      return Right(product.toEntity());
    } catch (e) {
      return Left(Failure.serverError(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Product>> addProduct(Product product) async {
    try {
      final model = ProductModel(
        id: product.id,
        title: product.title,
        price: product.price,
        description: product.description,
        category: product.category,
        image: product.image,
      );
      final newProduct = await remoteDataSource.addProduct(model);
      return Right(newProduct.toEntity());
    } catch (e) {
      return Left(Failure.serverError(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Product>> updateProduct(Product product) async {
    try {
      final model = ProductModel(
        id: product.id,
        title: product.title,
        price: product.price,
        description: product.description,
        category: product.category,
        image: product.image,
      );
      final updatedProduct = await remoteDataSource.updateProduct(model);
      return Right(updatedProduct.toEntity());
    } catch (e) {
      return Left(Failure.serverError(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct(int id) async {
    try {
      await remoteDataSource.deleteProduct(id);
      return const Right(null);
    } catch (e) {
      return Left(Failure.serverError(e.toString()));
    }
  }
}
