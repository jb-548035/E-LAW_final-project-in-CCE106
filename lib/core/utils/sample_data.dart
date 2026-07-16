import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firebase_service.dart';

class SampleData {
  final FirebaseFirestore _firestore = FirebaseService().firestore;

  Future<void> loadSampleData() async {
    try {
      await _addCategories();
      await _addSampleProducts();
      print('Sample data loaded successfully!');
    } catch (e) {
      print('Error loading sample data: $e');
    }
  }

  Future<void> _addCategories() async {
    final categories = [
      'Ceiling Lights',
      'Wall Lights',
      'Bulbs',
      'Chandeliers',
      'Table Lamps',
      'Outdoor Lights',
      'Electrical Supplies',
    ];

    for (final category in categories) {
      await _firestore.collection('categories').add({
        'name': category,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  Future<void> _addSampleProducts() async {
    final List<Map<String, dynamic>> products = [
      {
        'id': 'prod_001',
        'name': 'Canopy Table Lamp',
        'description':
            'Minimalism & Ambience. The Canopy Table Lamp features a sleek, adjustable shade that provides crystal clear, ambient lighting perfect for any modern space.',
        'price': 500.0,
        'category': 'Table Lamps',
        'images': [
          'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=400&h=400&fit=crop',
          'https://images.unsplash.com/photo-1565814636199-ae8133055c1c?w=400&h=400&fit=crop',
        ],
        'specifications': {
          'dimensions': '12" x 12" x 24"',
          'weight': '2.5 kg',
          'length': '12 inches',
          'height': '24 inches',
          'materials': 'Brass, Glass',
          'itemNumber': 'TL-001',
        },
        'colorOptions': ['Black', 'White', 'Gold'],
        'stockQuantity': 50,
        'isAvailable': true,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'id': 'prod_002',
        'name': 'Black Shade Lamp',
        'description':
            'Modern black shade lamp with contemporary design, perfect for adding sophistication to any room.',
        'price': 1000.0,
        'category': 'Table Lamps',
        'images': [
          'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=400&h=400&fit=crop',
          'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=400&h=400&fit=crop',
        ],
        'specifications': {
          'dimensions': '10" x 10" x 20"',
          'weight': '3.0 kg',
          'length': '10 inches',
          'height': '20 inches',
          'materials': 'Metal, Fabric',
          'itemNumber': 'TL-002',
        },
        'colorOptions': ['Black'],
        'stockQuantity': 30,
        'isAvailable': true,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'id': 'prod_003',
        'name': 'Modern Ceiling Light',
        'description':
            'Sleek modern ceiling light with LED technology, providing bright and energy-efficient lighting for any room.',
        'price': 800.0,
        'category': 'Ceiling Lights',
        'images': [
          'https://images.unsplash.com/photo-1565814636199-ae8133055c1c?w=400&h=400&fit=crop',
          'https://images.unsplash.com/photo-1569253535771-7f55bf0a6cd0?w=400&h=400&fit=crop',
        ],
        'specifications': {
          'dimensions': '18" x 18" x 6"',
          'weight': '4.0 kg',
          'length': '18 inches',
          'height': '6 inches',
          'materials': 'Aluminum, Glass',
          'itemNumber': 'CL-001',
        },
        'colorOptions': ['White', 'Silver', 'Black'],
        'stockQuantity': 25,
        'isAvailable': true,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'id': 'prod_004',
        'name': 'Vintage Wall Lamp',
        'description':
            'Elegant vintage wall lamp with brass finish, adding a touch of classic charm to any space.',
        'price': 650.0,
        'category': 'Wall Lights',
        'images': [
          'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=400&h=400&fit=crop',
          'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=400&h=400&fit=crop',
        ],
        'specifications': {
          'dimensions': '8" x 6" x 12"',
          'weight': '1.8 kg',
          'length': '8 inches',
          'height': '12 inches',
          'materials': 'Brass, Glass',
          'itemNumber': 'WL-001',
        },
        'colorOptions': ['Gold', 'Silver', 'Bronze'],
        'stockQuantity': 40,
        'isAvailable': true,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'id': 'prod_005',
        'name': 'LED Bulb 9W',
        'description':
            'Energy-efficient LED bulb with warm white light, perfect for everyday use.',
        'price': 150.0,
        'category': 'Bulbs',
        'images': [
          'https://images.unsplash.com/photo-1569253535771-7f55bf0a6cd0?w=400&h=400&fit=crop',
        ],
        'specifications': {
          'dimensions': '2.4" x 2.4" x 4.2"',
          'weight': '0.1 kg',
          'length': '2.4 inches',
          'height': '4.2 inches',
          'materials': 'Glass, LED',
          'itemNumber': 'BL-001',
        },
        'colorOptions': ['Warm White', 'Cool White', 'Daylight'],
        'stockQuantity': 100,
        'isAvailable': true,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'id': 'prod_006',
        'name': 'Crystal Chandelier',
        'description':
            'Luxurious crystal chandelier with sparkling glass crystals, perfect for grand spaces and special occasions.',
        'price': 2500.0,
        'category': 'Chandeliers',
        'images': [
          'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=400&h=400&fit=crop',
          'https://images.unsplash.com/photo-1565814636199-ae8133055c1c?w=400&h=400&fit=crop',
        ],
        'specifications': {
          'dimensions': '24" x 24" x 18"',
          'weight': '8.5 kg',
          'length': '24 inches',
          'height': '18 inches',
          'materials': 'Crystal, Metal',
          'itemNumber': 'CH-001',
        },
        'colorOptions': ['Clear Crystal', 'Gold', 'Silver'],
        'stockQuantity': 10,
        'isAvailable': true,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
    ];

    for (final product in products) {
      final docRef = _firestore
          .collection('products')
          .doc(product['id'] as String);
      final doc = await docRef.get();
      if (!doc.exists) {
        await docRef.set(product);
      }
    }
  }
}
