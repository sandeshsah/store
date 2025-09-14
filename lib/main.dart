import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/core/network/dio_client.dart';
import 'package:store/feature/product/data/datasource/product_remote_datasource.dart';
import 'package:store/feature/product/data/repositories/product_repository_impl.dart';
import 'package:store/feature/product/domain/usecase/add_product.dart';
import 'package:store/feature/product/domain/usecase/delete_product.dart';
import 'package:store/feature/product/domain/usecase/get_products.dart';
import 'package:store/feature/product/domain/usecase/update_product.dart';
import 'package:store/feature/product/presentation/cubit/product_cubit.dart';
import 'package:store/feature/product/presentation/pages/product_page.dart';

void main() {
  final dioClient = DioClient();
  final remoteDataSource = ProductRemoteDataSourceImpl(dioClient.dio);
  final repository = ProductRepositoryImpl(remoteDataSource);

  final getProducts = GetProducts(repository);
  final addProduct = AddProduct(repository);
  final updateProduct = UpdateProduct(repository);
  final deleteProduct = DeleteProduct(repository);

  runApp(MainApp(
    getProducts: getProducts,
    addProduct: addProduct,
    updateProduct: updateProduct,
    deleteProduct: deleteProduct,
  ));
}

class MainApp extends StatelessWidget {
  final GetProducts getProducts;
  final AddProduct addProduct;
  final UpdateProduct updateProduct;
  final DeleteProduct deleteProduct;

  const MainApp({
    super.key,
    required this.getProducts,
    required this.addProduct,
    required this.updateProduct,
    required this.deleteProduct,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Store App",
      home: BlocProvider(
        create: (_) => ProductCubit(
          getProducts:getProducts,
          addProduct:addProduct,
          updateProduct:updateProduct,
          deleteProduct: deleteProduct,
        ),
        child: const ProductPage(),
      ),
    );
  }
}
