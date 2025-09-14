import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/feature/product/presentation/cubit/product_cubit.dart';
import 'package:store/feature/product/presentation/pages/product_detail_page.dart';
import 'package:store/feature/product/presentation/pages/product_form_page.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProductCubit>().fetchProducts();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Products"),
      ),

      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state){
          return state.when(
            initial: () => Center(child: Text("Press button to load"),),
            loading: () => Center(child: CircularProgressIndicator(),),
            loaded: (products) => ListView.builder(
              itemCount: products.length,
              itemBuilder: (_, i){
                final product = products[i];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  child:  InkWell(
                    onTap: (){
                      Navigator.push(context,
                        MaterialPageRoute(builder: (_)=>
                        ProductDetailPage(product: product),
                        ),
                        );
                    },
                    child: ListTile(
                  leading: Image.network(
                    product.image,
                    height: 50,
                    width: 50,
                    fit: BoxFit.cover,
                    ),
                  title: Text(product.title),
                  subtitle: Text("\$${product.price}"),
                  trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("Delete Product"),
                            content: const Text(
                                "Are you sure you want to delete this product?"),
                            actions: [
                              TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("Cancel")),
                              TextButton(
                                onPressed: () {
                                  context
                                      .read<ProductCubit>()
                                      .deleteExistingProduct(product.id);
                                  Navigator.pop(context);
                                },
                                child: const Text("Delete"),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  onTap: () {
                    Navigator.push(context,
                      MaterialPageRoute(builder: (_)=>
                      ProductDetailPage(product: product),
                      ),
                      );
                      },
                    onLongPress: (){
                      Navigator.push(context,
                        MaterialPageRoute(builder: (_)=>
                        ProductFormPage(product: product,),
                        ),
                        );
                  },
                ),
                ),
                );
              },
            ),
            error: (message)=> Center(child: Text("Error:$message"),),
          );
        }),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
          Navigator.push(context,
            MaterialPageRoute(builder: (_)=>
            ProductFormPage()),
            );
            },
        child: Icon(Icons.add),
        ),
    );
  }
}