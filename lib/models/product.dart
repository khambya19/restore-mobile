import 'package:material_ui/material_ui.dart';

class Product {
  const Product({
    required this.name,
    required this.price,
    required this.location,
    required this.color,
  });

  final String name;
  final String price;
  final String location;
  final Color color;
}

const products = [
  Product(
    name: 'Samsung Galaxy S22 128GB',
    price: 'Rs. 68,000',
    location: 'Kathmandu',
    color: Color(0xFFA3AD4F),
  ),
  Product(
    name: 'Dell XPS 13 i7 16GB',
    price: 'Rs. 95,000',
    location: 'Bhaktapur',
    color: Color(0xFF8A2E2B),
  ),
  Product(
    name: 'Canon EOS 200D + lens',
    price: 'Rs. 44,000',
    location: 'Hetauda',
    color: Color(0xFF45100E),
  ),
  Product(
    name: 'Sony WH-1000XM4',
    price: 'Rs. 24,500',
    location: 'Lalitpur',
    color: Color(0xFFCE635F),
  ),
  Product(
    name: 'iPhone 13 128GB',
    price: 'Rs. 62,000',
    location: 'Birgunj',
    color: Color(0xFF4F7CAD),
  ),
  Product(
    name: 'iPad Air 64GB',
    price: 'Rs. 55,000',
    location: 'Pokhara',
    color: Color(0xFFD9A441),
  ),
  Product(
    name: 'MacBook Air M1',
    price: 'Rs. 85,000',
    location: 'Birgunj',
    color: Color(0xFF6B5B95),
  ),
  Product(
    name: 'JBL Flip 5 Speaker',
    price: 'Rs. 9,500',
    location: 'Kalaiya',
    color: Color(0xFF3E6B4F),
  ),
];
