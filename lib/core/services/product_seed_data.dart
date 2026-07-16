import '../../models/product_model.dart';

/// Sample product data mapped to images with 'd' prefix
class ProductSeedData {
  static const List<Map<String, dynamic>> products = [
    // Wall Lamps - 17 products
    {
      'name': 'Mira Surface Mount',
      'price': 1300.00,
      'description':
          'A sculptural form bringing subtle drama to compact spaces. Pairing colored, textured, and patterned glass with a solid wood frame, the Mira Surface Mount makes an understated impact in bathrooms, hallways, and intimate spaces where lighting must be both functional and expressive.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-001.png',
      'dimensions': {
        'Small': '5 in. L × 5 in. W × 3 ⅛ in. H',
        'Medium': '12 ⅜ in. L × 12 ⅜ in. W × 4 ¾ in. H',
        'Large': '5 ¼ in. W × 21 ½ in. H × 3 ⅛ in. D',
      },
      'weight': {'Small': '2 lbs', 'Medium': '12 lbs', 'Linear': '6.5 lbs'},
      'maxWattage': {'Small': '15 W', 'Medium': '40 W', 'Linear': '25 W'},
      'materials': ['Glass', 'Wood'],
    },
    {
      'name': 'Up Down Sconce, Plug-in',
      'price': 775.00,
      'description':
          'Elegant plug-in sconce with dual directional lighting. Features adjustable up/down beam design for customizable ambiance in any room.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-002.png',
      'dimensions': {
        'Small': '4 in. L × 4 in. W × 3 in. H',
        'Medium': '8 in. L × 8 in. W × 5 in. H',
        'Large': '12 in. L × 12 in. W × 6 in. H',
      },
      'weight': {'Small': '1.5 lbs', 'Medium': '4 lbs', 'Linear': '3 lbs'},
      'maxWattage': {'Small': '12 W', 'Medium': '25 W', 'Linear': '15 W'},
      'materials': ['Ceramic', 'Brass'],
    },
    {
      'name': 'Alien Orb Surface Mount',
      'price': 1250.00,
      'description':
          'Contemporary spherical design with unique textured finish. The Alien Orb brings modern sophistication to any wall with its striking geometric form.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-003.png',
      'dimensions': {
        'Small': '6 in. diameter',
        'Medium': '9 in. diameter',
        'Large': '12 in. diameter',
      },
      'weight': {'Small': '3 lbs', 'Medium': '7 lbs', 'Linear': '5 lbs'},
      'maxWattage': {'Small': '20 W', 'Medium': '35 W', 'Linear': '25 W'},
      'materials': ['Glass', 'Steel'],
    },
    {
      'name': 'Arundel Surface Mount',
      'price': 550.00,
      'description':
          'Classic mount design with clean lines. The Arundel offers versatile mounting options and warm illumination perfect for any interior.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-004.png',
      'dimensions': {
        'Small': '4 in. L × 4 in. W × 2.5 in. H',
        'Medium': '6 in. L × 6 in. W × 3 in. H',
        'Large': '8 in. L × 8 in. W × 4 in. H',
      },
      'weight': {'Small': '1 lbs', 'Medium': '2 lbs', 'Linear': '1.5 lbs'},
      'maxWattage': {'Small': '10 W', 'Medium': '20 W', 'Linear': '15 W'},
      'materials': ['Wood', 'Brass'],
    },
    {
      'name': 'Verso Surface Mount',
      'price': 3000.00,
      'description':
          'Premium architectural lighting with premium materials. The Verso Surface Mount features sophisticated design elements and superior craftsmanship.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-005.png',
      'dimensions': {
        'Small': '10 in. L × 10 in. W × 5 in. H',
        'Medium': '15 in. L × 15 in. W × 7 in. H',
        'Large': '20 in. L × 20 in. W × 8 in. H',
      },
      'weight': {'Small': '8 lbs', 'Medium': '18 lbs', 'Linear': '12 lbs'},
      'maxWattage': {'Small': '40 W', 'Medium': '75 W', 'Linear': '50 W'},
      'materials': ['Glass', 'Brass', 'Steel'],
    },
    {
      'name': 'Chromatic Glass Up Down Sconce, Plug-in',
      'price': 1150.00,
      'description':
          'Vibrant colored glass sconce with upward and downward light distribution. Perfect for creating dynamic lighting effects in modern spaces.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-006.png',
      'dimensions': {
        'Small': '5 in. L × 5 in. W × 3.5 in. H',
        'Medium': '9 in. L × 9 in. W × 5 in. H',
        'Large': '13 in. L × 13 in. W × 6.5 in. H',
      },
      'weight': {'Small': '2.5 lbs', 'Medium': '6 lbs', 'Linear': '4 lbs'},
      'maxWattage': {'Small': '20 W', 'Medium': '40 W', 'Linear': '25 W'},
      'materials': ['Glass', 'Ceramic'],
    },
    {
      'name': 'Ceramic Disc Surface Mount',
      'price': 1200.00,
      'description':
          'Sculptural ceramic disc with matte finish. The Ceramic Disc Surface Mount combines artistic appeal with functional lighting.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-007.png',
      'dimensions': {
        'Small': '8 in. diameter × 2 in. depth',
        'Medium': '11 in. diameter × 3 in. depth',
        'Large': '14 in. diameter × 4 in. depth',
      },
      'weight': {'Small': '3.5 lbs', 'Medium': '8 lbs', 'Linear': '5.5 lbs'},
      'maxWattage': {'Small': '25 W', 'Medium': '40 W', 'Linear': '30 W'},
      'materials': ['Ceramic'],
    },
    {
      'name': 'Ceramic Up Down Sconce, Plug-in',
      'price': 1000.00,
      'description':
          'Classic ceramic sconce with bi-directional lighting. Features handcrafted ceramic details and warm interior glow.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-008.png',
      'dimensions': {
        'Small': '4 in. L × 4 in. W × 3 in. H',
        'Medium': '7 in. L × 7 in. W × 4.5 in. H',
        'Large': '10 in. L × 10 in. W × 6 in. H',
      },
      'weight': {'Small': '2 lbs', 'Medium': '5 lbs', 'Linear': '3.5 lbs'},
      'maxWattage': {'Small': '15 W', 'Medium': '30 W', 'Linear': '20 W'},
      'materials': ['Ceramic', 'Brass'],
    },
    {
      'name': 'Strata Surface Mount',
      'price': 1750.00,
      'description':
          'Layered glass construction creates stunning light diffusion. The Strata offers architectural interest and ambient lighting.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-009.png',
      'dimensions': {
        'Small': '6 in. L × 6 in. W × 3 in. H',
        'Medium': '10 in. L × 10 in. W × 4 in. H',
        'Large': '15 in. L × 15 in. W × 5 in. H',
      },
      'weight': {'Small': '4 lbs', 'Medium': '10 lbs', 'Linear': '7 lbs'},
      'maxWattage': {'Small': '30 W', 'Medium': '50 W', 'Linear': '40 W'},
      'materials': ['Glass', 'Steel'],
    },
    {
      'name': 'Glass Up Down Sconce, Plug-in',
      'price': 800.00,
      'description':
          'Simple yet elegant glass sconce with dual beam functionality. Perfect for contemporary and transitional interiors.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-010.png',
      'dimensions': {
        'Small': '4 in. L × 4 in. W × 2.75 in. H',
        'Medium': '6.5 in. L × 6.5 in. W × 4 in. H',
        'Large': '9 in. L × 9 in. W × 5 in. H',
      },
      'weight': {'Small': '1.5 lbs', 'Medium': '3.5 lbs', 'Linear': '2.5 lbs'},
      'maxWattage': {'Small': '12 W', 'Medium': '25 W', 'Linear': '15 W'},
      'materials': ['Glass', 'Brass'],
    },
    {
      'name': 'Disc Surface Mount',
      'price': 2000.00,
      'description':
          'Modern disc fixture with minimalist aesthetic. Provides focused or ambient lighting in contemporary settings.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-011.png',
      'dimensions': {
        'Small': '9 in. diameter × 2.5 in. depth',
        'Medium': '12 in. diameter × 3.5 in. depth',
        'Large': '15 in. diameter × 4.5 in. depth',
      },
      'weight': {'Small': '4.5 lbs', 'Medium': '9 lbs', 'Linear': '6.5 lbs'},
      'maxWattage': {'Small': '35 W', 'Medium': '60 W', 'Linear': '45 W'},
      'materials': ['Steel', 'Glass'],
    },
    {
      'name': 'Alien Surface Mount',
      'price': 1300.00,
      'description':
          'Futuristic design with organic curves. The Alien Surface Mount brings sculptural interest to walls in any room.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-012.png',
      'dimensions': {
        'Small': '7 in. W × 7 in. H × 3 in. D',
        'Medium': '10 in. W × 10 in. H × 4 in. D',
        'Large': '13 in. W × 13 in. H × 5 in. D',
      },
      'weight': {'Small': '3.5 lbs', 'Medium': '8 lbs', 'Linear': '5.5 lbs'},
      'maxWattage': {'Small': '20 W', 'Medium': '40 W', 'Linear': '28 W'},
      'materials': ['Glass', 'Ceramic'],
    },
    {
      'name': 'Fixed Down Sconce',
      'price': 350.00,
      'description':
          'Sturdy fixed downward sconce design. Ideal for directed task lighting over entryways or focal areas.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-013.png',
      'dimensions': {
        'Small': '4 in. L × 4 in. W × 3 in. H',
        'Medium': '5 in. L × 5 in. W × 4 in. H',
        'Large': '6 in. L × 6 in. W × 5 in. H',
      },
      'weight': {'Small': '1 lbs', 'Medium': '1.5 lbs', 'Linear': '1.25 lbs'},
      'maxWattage': {'Small': '10 W', 'Medium': '15 W', 'Linear': '12 W'},
      'materials': ['Brass', 'Steel'],
    },
    {
      'name': 'Spot Surface Mount',
      'price': 450.00,
      'description':
          'Adjustable spotlight fixture for accent lighting. Perfect for highlighting artwork or architectural features.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-014.png',
      'dimensions': {
        'Small': '3.5 in. L × 3.5 in. W × 2.5 in. H',
        'Medium': '5.5 in. L × 5.5 in. W × 3.5 in. H',
        'Large': '7 in. L × 7 in. W × 4.5 in. H',
      },
      'weight': {'Small': '0.75 lbs', 'Medium': '1.5 lbs', 'Linear': '1 lbs'},
      'maxWattage': {'Small': '8 W', 'Medium': '15 W', 'Linear': '10 W'},
      'materials': ['Steel', 'Brass'],
    },
    {
      'name': 'Elio Surface Mount',
      'price': 1300.00,
      'description':
          'Sleek cylindrical form with warm light. The Elio offers architectural simplicity with elegant proportions.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-015.png',
      'dimensions': {
        'Small': '5 in. diameter × 3 in. H',
        'Medium': '7 in. diameter × 4.5 in. H',
        'Large': '9 in. diameter × 6 in. H',
      },
      'weight': {'Small': '2.5 lbs', 'Medium': '6 lbs', 'Linear': '4 lbs'},
      'maxWattage': {'Small': '20 W', 'Medium': '35 W', 'Linear': '25 W'},
      'materials': ['Steel', 'Glass'],
    },
    {
      'name': 'Lyra Sconce',
      'price': 1750.00,
      'description':
          'Musical-inspired design with lyrical curves. The Lyra Sconce brings artistic flair to any space.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-016.png',
      'dimensions': {
        'Small': '8 in. W × 12 in. H × 4 in. D',
        'Medium': '11 in. W × 16 in. H × 5 in. D',
        'Large': '14 in. W × 20 in. H × 6 in. D',
      },
      'weight': {'Small': '4 lbs', 'Medium': '10 lbs', 'Linear': '7 lbs'},
      'maxWattage': {'Small': '30 W', 'Medium': '50 W', 'Linear': '40 W'},
      'materials': ['Brass', 'Glass'],
    },
    {
      'name': 'Onda Sconce',
      'price': 1500.00,
      'description':
          'Wave-inspired form creating flowing lines. The Onda brings organic beauty to modern and traditional interiors.',
      'category': 'Wall Lamps',
      'image': 'assets/images/wall_lamps/wall_lamps_d-017.png',
      'dimensions': {
        'Small': '7 in. W × 10 in. H × 3 in. D',
        'Medium': '10 in. W × 14 in. H × 4 in. D',
        'Large': '13 in. W × 18 in. H × 5 in. D',
      },
      'weight': {'Small': '3.5 lbs', 'Medium': '9 lbs', 'Linear': '6 lbs'},
      'maxWattage': {'Small': '25 W', 'Medium': '45 W', 'Linear': '35 W'},
      'materials': ['Ceramic', 'Brass'],
    },
    // Chandeliers - 2 products
    {
      'name': 'Murano Glass Cosmos Chandelier',
      'price': 8000.00,
      'description':
          'Spectacular hand-blown Murano glass chandelier with cosmic-inspired design. Creates stunning prismatic light effects.',
      'category': 'Chandeliers',
      'image': 'assets/images/chandeliers/chandelier_d-001.webp',
      'dimensions': {
        'Small': '24 in. diameter × 24 in. H',
        'Medium': '36 in. diameter × 36 in. H',
        'Large': '48 in. diameter × 48 in. H',
      },
      'weight': {'Small': '25 lbs', 'Medium': '60 lbs', 'Linear': '40 lbs'},
      'maxWattage': {'Small': '120 W', 'Medium': '300 W', 'Linear': '200 W'},
      'materials': ['Glass', 'Brass'],
    },
    {
      'name': 'Flora Chandelier',
      'price': 13000.00,
      'description':
          'Botanical inspired chandelier with organic branches and delicate glass elements. A stunning focal point for any room.',
      'category': 'Chandeliers',
      'image': 'assets/images/chandeliers/chandelier_d-002.webp',
      'dimensions': {
        'Small': '28 in. diameter × 30 in. H',
        'Medium': '42 in. diameter × 45 in. H',
        'Large': '56 in. diameter × 60 in. H',
      },
      'weight': {'Small': '35 lbs', 'Medium': '85 lbs', 'Linear': '55 lbs'},
      'maxWattage': {'Small': '150 W', 'Medium': '400 W', 'Linear': '250 W'},
      'materials': ['Glass', 'Brass', 'Steel'],
    },
    // Droplights - 19 products (d-002 to d-019 available, but sample has 21 products)
    // Using 19 available images plus 2 repeats
    {
      'name': 'Murano Glass Orb Pendant',
      'price': 2900.00,
      'description':
          'Hand-blown Murano glass orb with rich color variations. Creates beautiful light diffusion in any space.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-002.png',
      'dimensions': {
        'Small': '6 in. diameter',
        'Medium': '9 in. diameter',
        'Large': '12 in. diameter',
      },
      'weight': {'Small': '3 lbs', 'Medium': '8 lbs', 'Linear': '5 lbs'},
      'maxWattage': {'Small': '25 W', 'Medium': '60 W', 'Linear': '40 W'},
      'materials': ['Glass', 'Brass'],
    },
    {
      'name': 'Fazzo Pendant',
      'price': 1850.00,
      'description':
          'Elegant pendant with modern sculptural form. Available in multiple finishes for versatile styling.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-003.png',
      'dimensions': {
        'Small': '5 in. diameter × 7 in. H',
        'Medium': '7 in. diameter × 10 in. H',
        'Large': '9 in. diameter × 13 in. H',
      },
      'weight': {'Small': '2.5 lbs', 'Medium': '6 lbs', 'Linear': '4 lbs'},
      'maxWattage': {'Small': '20 W', 'Medium': '40 W', 'Linear': '30 W'},
      'materials': ['Glass', 'Steel'],
    },
    {
      'name': 'Saga Pendant',
      'price': 5000.00,
      'description':
          'Premium pendant with exceptional craftsmanship. The Saga offers timeless elegance and superior lighting quality.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-004.png',
      'dimensions': {
        'Small': '7 in. diameter × 9 in. H',
        'Medium': '10 in. diameter × 13 in. H',
        'Large': '13 in. diameter × 16 in. H',
      },
      'weight': {'Small': '4 lbs', 'Medium': '10 lbs', 'Linear': '7 lbs'},
      'maxWattage': {'Small': '35 W', 'Medium': '75 W', 'Linear': '50 W'},
      'materials': ['Glass', 'Brass', 'Wood'],
    },
    {
      'name': 'Ceramic Spot Pendant',
      'price': 700.00,
      'description':
          'Minimal ceramic pendant with understated elegance. Perfect for creating focal points over countertops or tables.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-005.png',
      'dimensions': {
        'Small': '4 in. diameter × 5 in. H',
        'Medium': '5.5 in. diameter × 7 in. H',
        'Large': '7 in. diameter × 9 in. H',
      },
      'weight': {'Small': '1.5 lbs', 'Medium': '3 lbs', 'Linear': '2 lbs'},
      'maxWattage': {'Small': '12 W', 'Medium': '20 W', 'Linear': '15 W'},
      'materials': ['Ceramic'],
    },
    {
      'name': 'Gemma Pendant',
      'price': 3500.00,
      'description':
          'Jewel-like pendant with faceted design. The Gemma catches and refracts light beautifully in any room.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-006.png',
      'dimensions': {
        'Small': '5 in. W × 5 in. D × 7 in. H',
        'Medium': '7 in. W × 7 in. D × 10 in. H',
        'Large': '9 in. W × 9 in. D × 13 in. H',
      },
      'weight': {'Small': '2.5 lbs', 'Medium': '6 lbs', 'Linear': '4 lbs'},
      'maxWattage': {'Small': '25 W', 'Medium': '50 W', 'Linear': '35 W'},
      'materials': ['Glass', 'Brass'],
    },
    {
      'name': 'Disc Pendant',
      'price': 3150.00,
      'description':
          'Geometric disc form with contemporary appeal. Features smooth light distribution and sleek profile.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-007.png',
      'dimensions': {
        'Small': '6 in. diameter × 6 in. H',
        'Medium': '8 in. diameter × 8 in. H',
        'Large': '11 in. diameter × 10 in. H',
      },
      'weight': {'Small': '2.5 lbs', 'Medium': '5.5 lbs', 'Linear': '4 lbs'},
      'maxWattage': {'Small': '20 W', 'Medium': '45 W', 'Linear': '30 W'},
      'materials': ['Steel', 'Glass'],
    },
    {
      'name': 'Dome Pendant',
      'price': 2200.00,
      'description':
          'Classic dome shape with timeless appeal. Available in various finishes to complement any décor style.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-008.png',
      'dimensions': {
        'Small': '6 in. diameter × 6 in. H',
        'Medium': '9 in. diameter × 9 in. H',
        'Large': '12 in. diameter × 12 in. H',
      },
      'weight': {'Small': '2 lbs', 'Medium': '5 lbs', 'Linear': '3.5 lbs'},
      'maxWattage': {'Small': '18 W', 'Medium': '40 W', 'Linear': '25 W'},
      'materials': ['Steel', 'Ceramic'],
    },
    {
      'name': 'Arundel Orb Pendant',
      'price': 600.00,
      'description':
          'Affordable spherical pendant with clean design. Perfect for creating cohesive lighting across multiple fixtures.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-009.png',
      'dimensions': {
        'Small': '4 in. diameter',
        'Medium': '6 in. diameter',
        'Large': '8 in. diameter',
      },
      'weight': {'Small': '1 lbs', 'Medium': '2.5 lbs', 'Linear': '1.75 lbs'},
      'maxWattage': {'Small': '10 W', 'Medium': '20 W', 'Linear': '15 W'},
      'materials': ['Glass', 'Brass'],
    },
    {
      'name': 'Calla Pendant',
      'price': 3500.00,
      'description':
          'Flower-inspired design with elegant curves. The Calla brings organic beauty to contemporary and transitional spaces.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-010.png',
      'dimensions': {
        'Small': '5 in. W × 8 in. H',
        'Medium': '7 in. W × 11 in. H',
        'Large': '9 in. W × 14 in. H',
      },
      'weight': {'Small': '2.5 lbs', 'Medium': '6 lbs', 'Linear': '4 lbs'},
      'maxWattage': {'Small': '22 W', 'Medium': '45 W', 'Linear': '30 W'},
      'materials': ['Glass', 'Ceramic'],
    },
    {
      'name': 'Eave Triangle Pendant',
      'price': 650.00,
      'description':
          'Geometric triangle form with modern sensibility. Compact size ideal for tight spaces and small kitchens.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-011.png',
      'dimensions': {
        'Small': '4 in. W × 5 in. H',
        'Medium': '5.5 in. W × 7 in. H',
        'Large': '7 in. W × 9 in. H',
      },
      'weight': {'Small': '1.25 lbs', 'Medium': '3 lbs', 'Linear': '2 lbs'},
      'maxWattage': {'Small': '12 W', 'Medium': '22 W', 'Linear': '15 W'},
      'materials': ['Ceramic', 'Brass'],
    },
    {
      'name': 'Ceramic Disc Pendant',
      'price': 2200.00,
      'description':
          'Artisanal ceramic disc with handcrafted details. Creates warm, diffused lighting with artistic appeal.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-012.png',
      'dimensions': {
        'Small': '6 in. diameter × 5 in. H',
        'Medium': '8 in. diameter × 7 in. H',
        'Large': '10 in. diameter × 9 in. H',
      },
      'weight': {'Small': '2.5 lbs', 'Medium': '5.5 lbs', 'Linear': '4 lbs'},
      'maxWattage': {'Small': '18 W', 'Medium': '35 W', 'Linear': '25 W'},
      'materials': ['Ceramic', 'Steel'],
    },
    {
      'name': 'Double Puck Pendant',
      'price': 575.00,
      'description':
          'Two-tier puck design for layered lighting effects. Compact and modern with contemporary charm.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-013.png',
      'dimensions': {
        'Small': '3.5 in. diameter × 6 in. H',
        'Medium': '5 in. diameter × 8 in. H',
        'Large': '6.5 in. diameter × 10 in. H',
      },
      'weight': {'Small': '1.5 lbs', 'Medium': '3 lbs', 'Linear': '2 lbs'},
      'maxWattage': {'Small': '14 W', 'Medium': '25 W', 'Linear': '18 W'},
      'materials': ['Steel', 'Brass'],
    },
    {
      'name': 'Alien Pendant',
      'price': 1300.00,
      'description':
          'Futuristic pendant with unique organic form. Creates captivating light patterns in any modern or eclectic interior.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-014.png',
      'dimensions': {
        'Small': '5 in. W × 7 in. H',
        'Medium': '7 in. W × 10 in. H',
        'Large': '9 in. W × 13 in. H',
      },
      'weight': {'Small': '2 lbs', 'Medium': '5 lbs', 'Linear': '3.5 lbs'},
      'maxWattage': {'Small': '18 W', 'Medium': '38 W', 'Linear': '25 W'},
      'materials': ['Glass', 'Ceramic'],
    },
    {
      'name': 'Eave Orb Pendant',
      'price': 650.00,
      'description':
          'Simple spherical pendant with understated elegance. Perfect for creating balanced, cohesive lighting schemes.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-015.png',
      'dimensions': {
        'Small': '4.5 in. diameter',
        'Medium': '6.5 in. diameter',
        'Large': '8.5 in. diameter',
      },
      'weight': {'Small': '1.25 lbs', 'Medium': '3 lbs', 'Linear': '2 lbs'},
      'maxWattage': {'Small': '12 W', 'Medium': '22 W', 'Linear': '16 W'},
      'materials': ['Glass'],
    },
    {
      'name': 'Mushroom Pendant',
      'price': 425.00,
      'description':
          'Whimsical mushroom shape with minimalist appeal. Budget-friendly option for casual and eclectic spaces.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-016.png',
      'dimensions': {
        'Small': '4 in. diameter × 4.5 in. H',
        'Medium': '5.5 in. diameter × 6 in. H',
        'Large': '7 in. diameter × 7.5 in. H',
      },
      'weight': {'Small': '1 lbs', 'Medium': '2.5 lbs', 'Linear': '1.75 lbs'},
      'maxWattage': {'Small': '10 W', 'Medium': '18 W', 'Linear': '13 W'},
      'materials': ['Ceramic', 'Steel'],
    },
    {
      'name': 'Arundel Mushroom Pendant',
      'price': 650.00,
      'description':
          'Refined mushroom design with premium materials. Combines whimsy with sophistication for transitional spaces.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-017.png',
      'dimensions': {
        'Small': '5 in. diameter × 6 in. H',
        'Medium': '7 in. diameter × 8 in. H',
        'Large': '9 in. diameter × 10 in. H',
      },
      'weight': {'Small': '2 lbs', 'Medium': '4.5 lbs', 'Linear': '3 lbs'},
      'maxWattage': {'Small': '15 W', 'Medium': '30 W', 'Linear': '20 W'},
      'materials': ['Glass', 'Brass'],
    },
    {
      'name': 'Orb Pendant',
      'price': 375.00,
      'description':
          'Classic spherical pendant offering maximum versatility. Affordable option for multiple-fixture installations.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-018.png',
      'dimensions': {
        'Small': '4 in. diameter',
        'Medium': '5.5 in. diameter',
        'Large': '7 in. diameter',
      },
      'weight': {'Small': '0.75 lbs', 'Medium': '2 lbs', 'Linear': '1.25 lbs'},
      'maxWattage': {'Small': '8 W', 'Medium': '15 W', 'Linear': '10 W'},
      'materials': ['Glass'],
    },
    {
      'name': 'Puck Pendant',
      'price': 450.00,
      'description':
          'Compact puck-shaped pendant with modern profile. Ideal for kitchens, bathrooms, and conversation areas.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-019.png',
      'dimensions': {
        'Small': '3.5 in. diameter × 4 in. H',
        'Medium': '5 in. diameter × 5.5 in. H',
        'Large': '6.5 in. diameter × 7 in. H',
      },
      'weight': {'Small': '1 lbs', 'Medium': '2.5 lbs', 'Linear': '1.75 lbs'},
      'maxWattage': {'Small': '10 W', 'Medium': '20 W', 'Linear': '14 W'},
      'materials': ['Steel', 'Glass'],
    },
    // Premium Droplights (repeating last 2 images for remaining products)
    {
      'name': 'Paloma Pendant',
      'price': 4000.00,
      'description':
          'Designer pendant with bespoke appeal. The Paloma offers elevated aesthetics and superior quality lighting.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-018.png',
      'dimensions': {
        'Small': '8 in. diameter × 10 in. H',
        'Medium': '11 in. diameter × 14 in. H',
        'Large': '14 in. diameter × 18 in. H',
      },
      'weight': {'Small': '5 lbs', 'Medium': '12 lbs', 'Linear': '8 lbs'},
      'maxWattage': {'Small': '40 W', 'Medium': '75 W', 'Linear': '55 W'},
      'materials': ['Glass', 'Brass', 'Wood'],
    },
    {
      'name': 'Cassia Pendant',
      'price': 4000.00,
      'description':
          'Distinctive pendant inspired by botanical forms. Creates artistic focal points with warm ambient lighting.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-019.png',
      'dimensions': {
        'Small': '7 in. W × 11 in. H',
        'Medium': '10 in. W × 15 in. H',
        'Large': '13 in. W × 19 in. H',
      },
      'weight': {'Small': '4 lbs', 'Medium': '10 lbs', 'Linear': '7 lbs'},
      'maxWattage': {'Small': '35 W', 'Medium': '65 W', 'Linear': '48 W'},
      'materials': ['Ceramic', 'Brass'],
    },
    {
      'name': 'Augustus Pendant',
      'price': 4500.00,
      'description':
          'Premium sculptural pendant with architectural importance. Features exceptional craftsmanship and presence.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-018.png',
      'dimensions': {
        'Small': '8 in. W × 12 in. H',
        'Medium': '12 in. W × 16 in. H',
        'Large': '15 in. W × 20 in. H',
      },
      'weight': {'Small': '6 lbs', 'Medium': '14 lbs', 'Linear': '10 lbs'},
      'maxWattage': {'Small': '45 W', 'Medium': '85 W', 'Linear': '60 W'},
      'materials': ['Glass', 'Brass', 'Steel'],
    },
    {
      'name': 'Opaline Orb Pendant, Artist Edition: Hop-Hop & Friends',
      'price': 6000.00,
      'description':
          'Limited edition artist collaboration with unique hand-painted design. A true collector\'s piece for art lovers.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-019.png',
      'dimensions': {
        'Small': '8 in. diameter',
        'Medium': '11 in. diameter',
        'Large': '14 in. diameter',
      },
      'weight': {'Small': '6 lbs', 'Medium': '15 lbs', 'Linear': '10 lbs'},
      'maxWattage': {'Small': '50 W', 'Medium': '100 W', 'Linear': '70 W'},
      'materials': ['Glass', 'Brass'],
    },
    {
      'name': 'Opaline Orb Pendant, Artist Edition: Looking Up',
      'price': 6000.00,
      'description':
          'Limited edition artist series featuring inspirational upward gaze design. Each piece is unique and numbered.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-018.png',
      'dimensions': {
        'Small': '8 in. diameter',
        'Medium': '11 in. diameter',
        'Large': '14 in. diameter',
      },
      'weight': {'Small': '6 lbs', 'Medium': '15 lbs', 'Linear': '10 lbs'},
      'maxWattage': {'Small': '50 W', 'Medium': '100 W', 'Linear': '70 W'},
      'materials': ['Glass', 'Brass'],
    },
    {
      'name': 'Opaline Orb Pendant, Artist Edition: Garden Talk',
      'price': 6000.00,
      'description':
          'Limited edition pendant featuring garden-inspired artwork. A sophisticated collector\'s item for discerning tastes.',
      'category': 'Droplights',
      'image': 'assets/images/droplights/droplights_d-019.png',
      'dimensions': {
        'Small': '8 in. diameter',
        'Medium': '11 in. diameter',
        'Large': '14 in. diameter',
      },
      'weight': {'Small': '6 lbs', 'Medium': '15 lbs', 'Linear': '10 lbs'},
      'maxWattage': {'Small': '50 W', 'Medium': '100 W', 'Linear': '70 W'},
      'materials': ['Glass', 'Brass'],
    },
    // Ceiling Lamps - 9 products
    {
      'name': 'Arundel Flush Mount, Mod. 36',
      'price': 9500.00,
      'description':
          'Premium flush mount with architectural sophistication. The Arundel Mod. 36 offers luxury lighting for statement ceilings.',
      'category': 'Ceiling Lamps',
      'image': 'assets/images/ceiling_lamps/ceiling_lamps_d-001.png',
      'dimensions': {
        'Small': '24 in. diameter × 4 in. H',
        'Medium': '32 in. diameter × 5 in. H',
        'Large': '42 in. diameter × 6 in. H',
      },
      'weight': {'Small': '15 lbs', 'Medium': '30 lbs', 'Linear': '22 lbs'},
      'maxWattage': {'Small': '100 W', 'Medium': '250 W', 'Linear': '175 W'},
      'materials': ['Glass', 'Brass'],
    },
    {
      'name': 'Arundel Mushroom Surface Mount',
      'price': 575.00,
      'description':
          'Affordable mushroom form ceiling fixture. Perfect for adding playful character to contemporary interiors.',
      'category': 'Ceiling Lamps',
      'image': 'assets/images/ceiling_lamps/ceiling_lamps_d-002.png',
      'dimensions': {
        'Small': '6 in. diameter × 5 in. H',
        'Medium': '8 in. diameter × 6.5 in. H',
        'Large': '10 in. diameter × 8 in. H',
      },
      'weight': {'Small': '1.5 lbs', 'Medium': '3 lbs', 'Linear': '2 lbs'},
      'maxWattage': {'Small': '12 W', 'Medium': '25 W', 'Linear': '18 W'},
      'materials': ['Ceramic', 'Steel'],
    },
    {
      'name': 'Fazzo Flush Mount',
      'price': 3850.00,
      'description':
          'Mid-range flush mount with elegant proportions. Features excellent light distribution and timeless design.',
      'category': 'Ceiling Lamps',
      'image': 'assets/images/ceiling_lamps/ceiling_lamps_d-003.png',
      'dimensions': {
        'Small': '16 in. diameter × 3.5 in. H',
        'Medium': '22 in. diameter × 4.5 in. H',
        'Large': '28 in. diameter × 5.5 in. H',
      },
      'weight': {'Small': '8 lbs', 'Medium': '16 lbs', 'Linear': '12 lbs'},
      'maxWattage': {'Small': '60 W', 'Medium': '120 W', 'Linear': '85 W'},
      'materials': ['Glass', 'Steel'],
    },
    {
      'name': 'Cadmus Flush Mount',
      'price': 1950.00,
      'description':
          'Contemporary flush mount with clean lines. Versatile styling works in modern and transitional spaces.',
      'category': 'Ceiling Lamps',
      'image': 'assets/images/ceiling_lamps/ceiling_lamps_d-004.png',
      'dimensions': {
        'Small': '12 in. diameter × 3 in. H',
        'Medium': '16 in. diameter × 4 in. H',
        'Large': '20 in. diameter × 5 in. H',
      },
      'weight': {'Small': '4.5 lbs', 'Medium': '9 lbs', 'Linear': '6.5 lbs'},
      'maxWattage': {'Small': '35 W', 'Medium': '70 W', 'Linear': '50 W'},
      'materials': ['Steel', 'Glass'],
    },
    {
      'name': 'Mushroom Surface Mount',
      'price': 350.00,
      'description':
          'Budget-friendly whimsical ceiling fixture. Adds personality and playful style to any room.',
      'category': 'Ceiling Lamps',
      'image': 'assets/images/ceiling_lamps/ceiling_lamps_d-005.png',
      'dimensions': {
        'Small': '5 in. diameter × 4 in. H',
        'Medium': '7 in. diameter × 5 in. H',
        'Large': '9 in. diameter × 6.5 in. H',
      },
      'weight': {'Small': '1 lbs', 'Medium': '2 lbs', 'Linear': '1.5 lbs'},
      'maxWattage': {'Small': '10 W', 'Medium': '15 W', 'Linear': '12 W'},
      'materials': ['Ceramic'],
    },
    {
      'name': 'Simon Flush Mount',
      'price': 2900.00,
      'description':
          'Sophisticated flush mount with refined details. Creates elegant ambient lighting for formal dining areas.',
      'category': 'Ceiling Lamps',
      'image': 'assets/images/ceiling_lamps/ceiling_lamps_d-006.png',
      'dimensions': {
        'Small': '14 in. diameter × 3.5 in. H',
        'Medium': '19 in. diameter × 4.5 in. H',
        'Large': '24 in. diameter × 5.5 in. H',
      },
      'weight': {'Small': '6 lbs', 'Medium': '13 lbs', 'Linear': '9 lbs'},
      'maxWattage': {'Small': '50 W', 'Medium': '100 W', 'Linear': '70 W'},
      'materials': ['Brass', 'Glass'],
    },
    {
      'name': 'Arundel Orb Surface Mount',
      'price': 525.00,
      'description':
          'Simple orb-shaped ceiling fixture with universal appeal. Compact design perfect for tight ceilings.',
      'category': 'Ceiling Lamps',
      'image': 'assets/images/ceiling_lamps/ceiling_lamps_d-007.png',
      'dimensions': {
        'Small': '5 in. diameter',
        'Medium': '7 in. diameter',
        'Large': '9 in. diameter',
      },
      'weight': {'Small': '1.5 lbs', 'Medium': '3 lbs', 'Linear': '2 lbs'},
      'maxWattage': {'Small': '12 W', 'Medium': '25 W', 'Linear': '18 W'},
      'materials': ['Glass', 'Brass'],
    },
    {
      'name': 'Double Puck Surface Mount',
      'price': 500.00,
      'description':
          'Two-tier puck design for contemporary spaces. Compact fixture creates layered lighting effects.',
      'category': 'Ceiling Lamps',
      'image': 'assets/images/ceiling_lamps/ceiling_lamps_d-008.png',
      'dimensions': {
        'Small': '4 in. diameter × 5 in. H',
        'Medium': '5.5 in. diameter × 6.5 in. H',
        'Large': '7 in. diameter × 8 in. H',
      },
      'weight': {'Small': '1 lbs', 'Medium': '2.5 lbs', 'Linear': '1.75 lbs'},
      'maxWattage': {'Small': '12 W', 'Medium': '22 W', 'Linear': '16 W'},
      'materials': ['Steel', 'Brass'],
    },
    {
      'name': 'Orb Surface Mount',
      'price': 300.00,
      'description':
          'Basic orb ceiling fixture at economical price point. Versatile option for multiple installations.',
      'category': 'Ceiling Lamps',
      'image': 'assets/images/ceiling_lamps/ceiling_lamps_d-009.png',
      'dimensions': {
        'Small': '4.5 in. diameter',
        'Medium': '6 in. diameter',
        'Large': '8 in. diameter',
      },
      'weight': {'Small': '0.75 lbs', 'Medium': '2 lbs', 'Linear': '1.25 lbs'},
      'maxWattage': {'Small': '8 W', 'Medium': '15 W', 'Linear': '10 W'},
      'materials': ['Glass'],
    },
    // New Premium Ceiling Lamp
    {
      'name': 'Murano Glass Orb Surface Mount New!',
      'price': 1700.00,
      'description':
          'Recently released Murano glass ceiling mount with stunning light diffusion. Perfect for statement ceilings.',
      'category': 'Ceiling Lamps',
      'image': 'assets/images/ceiling_lamps/ceiling_lamps_d-009.png',
      'dimensions': {
        'Small': '8 in. diameter',
        'Medium': '11 in. diameter',
        'Large': '14 in. diameter',
      },
      'weight': {'Small': '5 lbs', 'Medium': '12 lbs', 'Linear': '8 lbs'},
      'maxWattage': {'Small': '40 W', 'Medium': '75 W', 'Linear': '55 W'},
      'materials': ['Glass', 'Brass'],
    },
  ];
}
