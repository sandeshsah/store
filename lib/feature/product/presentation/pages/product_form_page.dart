import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/feature/product/domain/entities/product.dart';
import 'package:store/feature/product/presentation/cubit/product_cubit.dart';

class ProductFormPage extends StatefulWidget {
  final Product? product;

  const ProductFormPage({super.key, this.product});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController titleController;
  late TextEditingController priceController;
  late TextEditingController descriptionController;
  late TextEditingController categoryController;
  late TextEditingController imageController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.product?.title ?? "");
    priceController =
        TextEditingController(text: widget.product?.price.toString() ?? "");
    descriptionController =
        TextEditingController(text: widget.product?.description ?? "");
    categoryController =
        TextEditingController(text: widget.product?.category ?? "");
    imageController =
        TextEditingController(text: widget.product?.image ?? "");
  }

  @override
  void dispose() {
    titleController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    categoryController.dispose();
    imageController.dispose();
    super.dispose();
  }

  void _saveProduct() {
    if (_formKey.currentState!.validate()) {
      final product = Product(
        id: widget.product?.id ?? 0,
        title: titleController.text.trim(),
        price: double.tryParse(priceController.text.trim()) ?? 0,
        description: descriptionController.text.trim(),
        category: categoryController.text.trim(),
        image: imageController.text.trim(),
      );

      if (widget.product == null) {

        context.read<ProductCubit>().addNewProduct(product);
      } else {

        context.read<ProductCubit>().updateExistingProduct(product);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.product != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? "Edit Product" : "Add Product")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Title"),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter title" : null,
                ),
                TextFormField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: "Price"),
                  keyboardType: TextInputType.number,
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter price" : null,
                ),
                TextFormField(
                  controller: descriptionController,
                  decoration: const InputDecoration(labelText: "Description"),
                  maxLines: 3,
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter description" : null,
                ),
                TextFormField(
                  controller: categoryController,
                  decoration: const InputDecoration(labelText: "Category"),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter category" : null,
                ),
                TextFormField(
                  controller: imageController,
                  decoration: const InputDecoration(labelText: "Image URL"),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter image URL" : null,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saveProduct,
                  child: Text(isEditing ? "Update" : "Add"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
