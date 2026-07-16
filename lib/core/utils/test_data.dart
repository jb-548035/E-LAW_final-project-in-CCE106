import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firebase_service.dart';

class TestData {
  final FirebaseFirestore _firestore = FirebaseService().firestore;

  // Run this once to populate test data
  Future<void> loadTestData() async {
    try {
      await _addCategories();
      await _addSampleProducts();
      print('✅ Test data loaded successfully!');
    } catch (e) {
      print('❌ Error loading test data: $e');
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
      final snapshot = await _firestore
          .collection('categories')
          .where('name', isEqualTo: category)
          .get();

      if (snapshot.docs.isEmpty) {
        await _firestore.collection('categories').add({
          'name': category,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
    }
  }

  Future<void> _addSampleProducts() async {
    final List<Map<String, dynamic>> products = [
      {
        'id': 'sample_001',
        'name': 'Canopy Table Lamp',
        'description':
            'Minimalism & Ambience. Features a sleek, adjustable shade that provides crystal clear, ambient lighting.',
        'price': 500.0,
        'category': 'Table Lamps',
        'images': [
          'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=400&h=400&fit=crop',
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
        'id': 'sample_002',
        'name': 'Black Shade Lamp',
        'description':
            'Modern black shade lamp with contemporary design, perfect for adding sophistication to any room.',
        'price': 1000.0,
        'category': 'Table Lamps',
        'images': [
          'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=400&h=400&fit=crop',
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
        'id': 'sample_003',
        'name': 'Modern Ceiling Light',
        'description':
            'Sleek modern ceiling light with LED technology, providing bright and energy-efficient lighting for any room.',
        'price': 800.0,
        'category': 'Ceiling Lights',
        'images': [
          'https://images.unsplash.com/photo-1565814636199-ae8133055c1c?w=400&h=400&fit=crop',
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

  // Test account creation
  Future<void> createTestAccounts() async {
    final testUsers = [
      {
        'email': 'customer@test.com',
        'password': 'Test123!@#',
        'fullName': 'John Doe',
        'role': 'customer',
      },
      {
        'email': 'staff@test.com',
        'password': 'Test123!@#',
        'fullName': 'Jane Staff',
        'role': 'staff',
      },
      {
        'email': 'admin@test.com',
        'password': 'Test123!@#',
        'fullName': 'Admin User',
        'role': 'admin',
      },
    ];

    print('Test accounts ready:');
    for (final user in testUsers) {
      print('Email: ${user['email']}, Password: ${user['password']}');
    }
  }
}
