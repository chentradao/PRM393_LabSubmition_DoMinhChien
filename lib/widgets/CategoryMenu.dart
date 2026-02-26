import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryMenu extends StatelessWidget {
  const CategoryMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<CategoryProduct>(
      icon: const Icon(Icons.menu),
      itemBuilder: (BuildContext context) {
        return CategoryProduct.getCategory()
            .map((CategoryProduct category) {
          return PopupMenuItem<CategoryProduct>(
            value: category,
            child: Row(
              children: [
                Icon(category.categoryIcon),
                const SizedBox(width: 10),
                Text(category.categoryName),
              ],
            ),
          );
        }).toList();
      },
      onSelected: (CategoryProduct selectedCategory) {
        print(selectedCategory.categoryName);
      },
    );
  }
}