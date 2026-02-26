import 'package:flutter/material.dart';

class CategoryProduct{
  final String categoryId;
  final String categoryName;
  final IconData categoryIcon;
  CategoryProduct(this.categoryId,this.categoryName,this.categoryIcon);
  static List<CategoryProduct> getCategory(){
    return [
  CategoryProduct(
    "1",
  "Điện thoại",
  IconData(Icons.phone.codePoint, fontFamily: Icons.phone.fontFamily)
  ),
  CategoryProduct(
  "2",
  "Laptop",
      IconData(Icons.laptop.codePoint, fontFamily: Icons.phone.fontFamily)
  ),
  CategoryProduct(
  "3",
  "Máy tính bảng",
      IconData(Icons.tablet.codePoint, fontFamily: Icons.phone.fontFamily)
  ),
  ];
}
}
