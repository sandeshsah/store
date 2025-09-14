import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store/feature/product/domain/entities/product.dart';
import 'package:store/feature/product/domain/usecase/add_product.dart';
import 'package:store/feature/product/domain/usecase/delete_product.dart';
import 'package:store/feature/product/domain/usecase/get_products.dart';
import 'package:store/feature/product/domain/usecase/update_product.dart';


part 'product_state.dart';
part 'product_cubit.freezed.dart';

class ProductCubit extends Cubit<ProductState> {
  final GetProducts getProducts;
  final AddProduct addProduct;
  final UpdateProduct updateProduct;
  final DeleteProduct deleteProduct;

  ProductCubit({
    required this.getProducts,
    required this.addProduct,
    required this.updateProduct,
    required this.deleteProduct
    }) : super(const ProductState.initial());

  Future<void> fetchProducts() async {
    emit(const ProductState.loading());
    final result = await getProducts();
    result.fold(
      (failure) => emit(ProductState.error(failure.toString())),
      (products) => emit(ProductState.loaded(products)),
    );
  }

  Future<void> addNewProduct(Product product) async {
  emit(const ProductState.loading());
  final result = await addProduct(product);
  result.fold(
    (failure) => emit(ProductState.error(failure.toString())),
    (newProduct) {
      fetchProducts();
    },
  );
}

Future<void> updateExistingProduct(Product product) async {
  emit(const ProductState.loading());
  final result = await updateProduct(product);
  result.fold(
    (failure) => emit(ProductState.error(failure.toString())),
    (_) => fetchProducts(),
  );
}

Future<void> deleteExistingProduct(int id) async {
  emit(const ProductState.loading());
  final result = await deleteProduct(id);
  result.fold(
    (failure) => emit(ProductState.error(failure.toString())),
    (_) => fetchProducts(),
  );
}
}
