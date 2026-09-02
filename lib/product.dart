import 'package:flutter/material.dart';
class Product {
  final String name;
  final String category;
  final double price;
  final IconData icon;

  const Product({
    required this.name,
    required this.category,
    required this.price,
    required this.icon,
  });
}

const List<Product> allProducts = [
  Product(name: 'USB-C Cable', category: 'Electronics', price: 149.00, icon: Icons.cable),
  Product(name: 'Power Bank 10000mAh', category: 'Electronics', price: 899.00, icon: Icons.battery_charging_full),
  Product(name: 'Wired Earphones', category: 'Electronics', price: 299.00, icon: Icons.headphones),

  Product(name: 'Facial Sunscreen SPF50', category: 'Beauty', price: 350.00, icon: Icons.wb_sunny),
  Product(name: 'Lip Tint Set', category: 'Beauty', price: 275.00, icon: Icons.brush),
  Product(name: 'Hair Dryer', category: 'Beauty', price: 999.00, icon: Icons.air),

  Product(name: 'Scientific Calculator', category: 'School Supplies', price: 780.00, icon: Icons.calculate),
  Product(name: 'Highlighters (Set of 5)', category: 'School Supplies', price: 95.00, icon: Icons.border_color),
  
  Product(name: 'Instant Noodles (Pack of 5)', category: 'Groceries', price: 65.00, icon: Icons.ramen_dining),
  Product(name: 'Canned Tuna', category: 'Groceries', price: 45.00, icon: Icons.set_meal),
  Product(name: 'Bottled Water 6-Pack', category: 'Groceries', price: 90.00, icon: Icons.water_drop),
];
