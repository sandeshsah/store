import 'package:flutter/material.dart';
import 'package:store/core/constants/textstyles.dart';
import 'package:store/feature/product/domain/entities/product.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  const ProductDetailPage({
    super.key,
    required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.title)
      ),

      body:
      Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                product.image,
                height: 200,
                width: 200,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 20),
            Text(
              product.title,
              style: AppTextStyles.heading,
            ),
            SizedBox(height: 10),
            Text(
              "Category: ${product.category}",
              style: AppTextStyles.body,
            ),
            SizedBox(height: 10),
            Text("\$${product.price}",
            style: AppTextStyles.body,
            ),
            SizedBox(height: 20),
            Text(
              product.description,
              style: AppTextStyles.body,
            ),
          ],
        ),)
    );
  }
}