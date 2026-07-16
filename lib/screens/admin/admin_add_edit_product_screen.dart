import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/services/cloudinary_service.dart';
import '../../providers/product_provider.dart';
import '../../models/product_model.dart';

class AdminAddEditProductScreen extends StatefulWidget {
  final ProductModel? product;
  final bool isViewOnly;

  const AdminAddEditProductScreen({
    super.key,
    this.product,
    this.isViewOnly = false,
  });

  @override
  State<AdminAddEditProductScreen> createState() =>
      _AdminAddEditProductScreenState();
}

class _AdminAddEditProductScreenState extends State<AdminAddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _categoryController = TextEditingController();
  final _stockController = TextEditingController();

  // Dimensions
  final _dimensionSmallController = TextEditingController();
  final _dimensionMediumController = TextEditingController();
  final _dimensionLargeController = TextEditingController();

  // Weight
  final _weightSmallController = TextEditingController();
  final _weightMediumController = TextEditingController();
  final _weightLinearController = TextEditingController();

  // Max Wattage
  final _wattageSmallController = TextEditingController();
  final _wattageMediumController = TextEditingController();
  final _wattageLinearController = TextEditingController();

  // Materials
  final _materialController = TextEditingController();
  List<String> _materials = [];

  // Colors
  final _colorController = TextEditingController();
  List<String> _colorOptions = [];

  // Images
  List<File> _imageFiles = [];
  List<String> _existingImages = [];
  List<String> _allImageUrls = [];

  bool _isAvailable = true;
  bool _inStock = true;
  bool _isLoading = false;
  final CloudinaryService _cloudinaryService = CloudinaryService();

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      _nameController.text = widget.product!.name;
      _descriptionController.text = widget.product!.description;
      _priceController.text = widget.product!.price.toString();
      _categoryController.text = widget.product!.category;
      _stockController.text = widget.product!.stockQuantity.toString();
      _isAvailable = widget.product!.isAvailable;
      _inStock = widget.product!.inStock;
      _colorOptions = List.from(widget.product!.colorOptions);
      _existingImages = List.from(widget.product!.images);
      _allImageUrls = List.from(widget.product!.images);
      _materials = List.from(widget.product!.materials);

      // Dimensions
      final dimensions =
          widget.product!.dimensions as Map<String, dynamic>? ?? {};
      _dimensionSmallController.text = dimensions['Small'] ?? '';
      _dimensionMediumController.text = dimensions['Medium'] ?? '';
      _dimensionLargeController.text = dimensions['Large'] ?? '';

      // Weight
      final weight = widget.product!.weight as Map<String, dynamic>? ?? {};
      _weightSmallController.text = weight['Small'] ?? '';
      _weightMediumController.text = weight['Medium'] ?? '';
      _weightLinearController.text = weight['Linear'] ?? '';

      // Max Wattage
      final wattage = widget.product!.maxWattage as Map<String, dynamic>? ?? {};
      _wattageSmallController.text = wattage['Small'] ?? '';
      _wattageMediumController.text = wattage['Medium'] ?? '';
      _wattageLinearController.text = wattage['Linear'] ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _categoryController.dispose();
    _stockController.dispose();
    _colorController.dispose();

    // Dimension controllers
    _dimensionSmallController.dispose();
    _dimensionMediumController.dispose();
    _dimensionLargeController.dispose();

    // Weight controllers
    _weightSmallController.dispose();
    _weightMediumController.dispose();
    _weightLinearController.dispose();

    // Wattage controllers
    _wattageSmallController.dispose();
    _wattageMediumController.dispose();
    _wattageLinearController.dispose();

    // Material controller
    _materialController.dispose();

    super.dispose();
  }

  void _addMaterial() {
    final material = _materialController.text.trim();
    if (material.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a material name')),
      );
      return;
    }
    if (_materials.contains(material)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Material already added')));
      return;
    }
    setState(() {
      _materials.add(material);
      _materialController.clear();
    });
  }

  void _removeMaterial(String material) {
    setState(() {
      _materials.remove(material);
    });
  }

  Future<void> _pickImages() async {
    final picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();
    setState(() {
      _imageFiles.addAll(images.map((xFile) => File(xFile.path)));
      // Also add the file paths to _allImageUrls for display
      _allImageUrls.addAll(images.map((xFile) => xFile.path));
    });
  }

  void _removeImage(int index) {
    setState(() {
      if (index < _existingImages.length) {
        _existingImages.removeAt(index);
        _allImageUrls.removeAt(index);
      } else {
        final fileIndex = index - _existingImages.length;
        _imageFiles.removeAt(fileIndex);
      }
    });
  }

  void _addColor() {
    if (_colorController.text.isNotEmpty &&
        !_colorOptions.contains(_colorController.text)) {
      setState(() {
        _colorOptions.add(_colorController.text);
        _colorController.clear();
      });
    }
  }

  void _removeColor(String color) {
    setState(() {
      _colorOptions.remove(color);
    });
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    // Validate materials
    if (_materials.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one material')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final productProvider = context.read<ProductProvider>();

      // Build dimension map
      final dimensions = {
        'Small': _dimensionSmallController.text.trim(),
        'Medium': _dimensionMediumController.text.trim(),
        'Large': _dimensionLargeController.text.trim(),
      };

      // Build weight map
      final weight = {
        'Small': _weightSmallController.text.trim(),
        'Medium': _weightMediumController.text.trim(),
        'Linear': _weightLinearController.text.trim(),
      };

      // Build maxWattage map
      final maxWattage = {
        'Small': _wattageSmallController.text.trim(),
        'Medium': _wattageMediumController.text.trim(),
        'Linear': _wattageLinearController.text.trim(),
      };

      // Combine existing images and new images
      List<dynamic> allImages = [];
      allImages.addAll(_existingImages);
      allImages.addAll(_imageFiles);

      // Build specifications map (keeping old field structure for compatibility)
      final specifications = <String, String>{
        'material_list': _materials.join(', '),
      };

      bool success;

      if (widget.product == null) {
        // Add new product
        success = await productProvider.addProduct(
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          price: double.parse(_priceController.text),
          category: _categoryController.text.trim(),
          colorOptions: _colorOptions,
          specifications: specifications,
          imageFiles: allImages,
          stockQuantity: int.parse(_stockController.text),
          isAvailable: _isAvailable,
          dimensions: dimensions,
          weight: weight,
          maxWattage: maxWattage,
          materials: _materials,
          inStock: _inStock,
        );
      } else {
        // Update existing product
        success = await productProvider.updateProduct(
          productId: widget.product!.id,
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          price: double.parse(_priceController.text),
          category: _categoryController.text.trim(),
          colorOptions: _colorOptions,
          specifications: specifications,
          imageFiles: allImages,
          stockQuantity: int.parse(_stockController.text),
          isAvailable: _isAvailable,
          dimensions: dimensions,
          weight: weight,
          maxWattage: maxWattage,
          materials: _materials,
          inStock: _inStock,
        );
      }

      setState(() => _isLoading = false);

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.product == null
                  ? AppStrings.productAdded
                  : AppStrings.productUpdated,
            ),
            backgroundColor: AppColors.success,
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: AppColors.error),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.product != null;
    final isViewOnly = widget.isViewOnly;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isViewOnly
              ? 'Product Details'
              : (isEditing ? 'Edit Product' : 'Add Product'),
        ),
        actions: [
          if (!isViewOnly)
            IconButton(
              icon: const Icon(Icons.save),
              onPressed: _isLoading ? null : _saveProduct,
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Images
                    Text(
                      'Product Images',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ..._allImageUrls.asMap().entries.map((entry) {
                          final index = entry.key;
                          final imageUrl = entry.value;
                          return Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  width: 80,
                                  height: 80,
                                  color: AppColors.primaryLight.withOpacity(
                                    0.3,
                                  ),
                                  child: imageUrl.startsWith('http')
                                      ? Image.network(
                                          imageUrl,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                return const Icon(
                                                  Icons.broken_image,
                                                );
                                              },
                                        )
                                      : Image.file(
                                          File(imageUrl),
                                          fit: BoxFit.cover,
                                        ),
                                ),
                              ),
                              if (!isViewOnly)
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: GestureDetector(
                                    onTap: () => _removeImage(index),
                                    child: Container(
                                      padding: const EdgeInsets.all(2),
                                      decoration: const BoxDecoration(
                                        color: AppColors.error,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.close,
                                        size: 16,
                                        color: AppColors.primaryWhite,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        }).toList(),
                        if (!isViewOnly && _allImageUrls.length < 5)
                          GestureDetector(
                            onTap: _pickImages,
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.primaryLight,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.add_photo_alternate_outlined,
                                color: AppColors.textLight,
                              ),
                            ),
                          ),
                      ],
                    ),
                    if (_allImageUrls.isEmpty && !isViewOnly)
                      TextButton.icon(
                        onPressed: _pickImages,
                        icon: const Icon(Icons.add_photo_alternate_outlined),
                        label: const Text('Add Images'),
                      ),
                    const SizedBox(height: 24),

                    // Name
                    Text(
                      'Product Name',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _nameController,
                      readOnly: isViewOnly,
                      decoration: const InputDecoration(
                        hintText: 'Enter product name',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Product name is required';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Description
                    Text(
                      'Description',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _descriptionController,
                      readOnly: isViewOnly,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: 'Enter product description',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Description is required';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Price and Stock
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Price',
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _priceController,
                                readOnly: isViewOnly,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: '0.00',
                                  prefixText: '\$',
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Price is required';
                                  }
                                  if (double.tryParse(value) == null) {
                                    return 'Invalid price';
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Stock Quantity',
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _stockController,
                                readOnly: isViewOnly,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: '0',
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Stock is required';
                                  }
                                  if (int.tryParse(value) == null) {
                                    return 'Invalid stock';
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Category
                    Text(
                      'Category',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _categoryController,
                      readOnly: isViewOnly,
                      decoration: const InputDecoration(
                        hintText: 'e.g., Table Lamps',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Category is required';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Color Options
                    Text(
                      'Color Options',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    if (!isViewOnly)
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _colorController,
                              decoration: const InputDecoration(
                                hintText: 'Add color',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: _addColor,
                            icon: const Icon(Icons.add_circle_outline),
                            color: AppColors.primaryBrown,
                          ),
                        ],
                      ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: _colorOptions.map((color) {
                        return Chip(
                          label: Text(color),
                          onDeleted: isViewOnly
                              ? null
                              : () => _removeColor(color),
                          backgroundColor: _getColorFromString(
                            color,
                          ).withOpacity(0.2),
                          deleteIconColor: AppColors.error,
                        );
                      }).toList(),
                    ),
                    if (_colorOptions.isEmpty)
                      Text(
                        isViewOnly
                            ? 'No colors available'
                            : 'No colors added yet',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    const SizedBox(height: 16),

                    // Specifications
                    Text(
                      'Specifications',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),

                    // Dimensions Section
                    Text(
                      'Dimensions',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _dimensionSmallController,
                            readOnly: isViewOnly,
                            decoration: const InputDecoration(
                              labelText: 'Small',
                              hintText: 'Enter small dimension',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _dimensionMediumController,
                            readOnly: isViewOnly,
                            decoration: const InputDecoration(
                              labelText: 'Medium',
                              hintText: 'Enter medium dimension',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _dimensionLargeController,
                            readOnly: isViewOnly,
                            decoration: const InputDecoration(
                              labelText: 'Large',
                              hintText: 'Enter large dimension',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Weight Section
                    Text(
                      'Weight',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _weightSmallController,
                            readOnly: isViewOnly,
                            decoration: const InputDecoration(
                              labelText: 'Small',
                              hintText: 'Enter small weight',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _weightMediumController,
                            readOnly: isViewOnly,
                            decoration: const InputDecoration(
                              labelText: 'Medium',
                              hintText: 'Enter medium weight',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _weightLinearController,
                            readOnly: isViewOnly,
                            decoration: const InputDecoration(
                              labelText: 'Linear',
                              hintText: 'Enter linear weight',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Max Wattage Section
                    Text(
                      'Max Wattage',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _wattageSmallController,
                            readOnly: isViewOnly,
                            decoration: const InputDecoration(
                              labelText: 'Small',
                              hintText: 'Enter small wattage',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _wattageMediumController,
                            readOnly: isViewOnly,
                            decoration: const InputDecoration(
                              labelText: 'Medium',
                              hintText: 'Enter medium wattage',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _wattageLinearController,
                            readOnly: isViewOnly,
                            decoration: const InputDecoration(
                              labelText: 'Linear',
                              hintText: 'Enter linear wattage',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Materials Section
                    Text(
                      'Materials',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    if (!isViewOnly)
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _materialController,
                              decoration: const InputDecoration(
                                labelText: 'Material',
                                hintText: 'Enter material name',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: _addMaterial,
                            icon: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    const SizedBox(height: 8),
                    if (_materials.isNotEmpty)
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _materials
                            .map(
                              (material) => Chip(
                                label: Text(material),
                                onDeleted: () => _removeMaterial(material),
                              ),
                            )
                            .toList(),
                      ),
                    if (_materials.isEmpty)
                      Text(
                        'No materials added yet',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    const SizedBox(height: 16),

                    // Stock Status Section
                    Text(
                      'Stock Status',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    if (!isViewOnly)
                      Row(
                        children: [
                          Expanded(
                            child: RadioListTile<bool>(
                              title: const Text('In Stock'),
                              value: true,
                              groupValue: _inStock,
                              onChanged: (value) {
                                setState(() {
                                  _inStock = value ?? true;
                                });
                              },
                            ),
                          ),
                          Expanded(
                            child: RadioListTile<bool>(
                              title: const Text('Out of Stock'),
                              value: false,
                              groupValue: _inStock,
                              onChanged: (value) {
                                setState(() {
                                  _inStock = value ?? false;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    if (isViewOnly)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          _inStock ? 'In Stock' : 'Out of Stock',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    const SizedBox(height: 16),

                    // Availability
                    if (!isViewOnly)
                      SwitchListTile(
                        title: const Text('Available for purchase'),
                        value: _isAvailable,
                        onChanged: (value) {
                          setState(() {
                            _isAvailable = value;
                          });
                        },
                        activeColor: AppColors.primaryBrown,
                      ),
                    const SizedBox(height: 24),

                    // Save Button (if not view only)
                    if (!isViewOnly)
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: _saveProduct,
                          child: Text(
                            isEditing ? 'Update Product' : 'Add Product',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
    );
  }

  Color _getColorFromString(String colorName) {
    final colorMap = {
      'Black': Colors.black,
      'White': Colors.white,
      'Red': Colors.red,
      'Blue': Colors.blue,
      'Green': Colors.green,
      'Gold': Colors.amber,
      'Silver': Colors.grey,
      'Bronze': Colors.brown,
      'Yellow': Colors.yellow,
      'Pink': Colors.pink,
      'Purple': Colors.purple,
      'Orange': Colors.orange,
    };
    return colorMap[colorName] ?? Colors.grey;
  }
}
