import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class MarketplacePage extends StatefulWidget {
  const MarketplacePage({Key? key}) : super(key: key);

  @override
  _MarketplacePageState createState() => _MarketplacePageState();
}

class _MarketplacePageState extends State<MarketplacePage> {
  String _selectedCategory = 'Tous';
  String _searchQuery = '';
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? _buildSearchField()
            : const Text('Marché virtuel local'),
        actions: [
          IconButton(
            icon: _isSearching
                ? const Icon(Icons.close)
                : const Icon(Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchQuery = '';
                  _searchController.clear();
                }
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildCategorySelector(),
          Expanded(
            child: SingleChildScrollView(
              child: Consumer<MarketplaceState>(
                builder: (context, state, child) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildProductSection(
                          'Premium',
                          state.getPremiumProducts(
                              _selectedCategory, _searchQuery)),
                      _buildProductSection(
                          'Sélection du jour',
                          state.getDailySelection(
                              _selectedCategory, _searchQuery)),
                      _buildProductSection(
                          'Tous les produits/services',
                          state.getAllProducts(
                              _selectedCategory, _searchQuery)),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddProductDialog(context),
        child: Icon(Icons.add),
        tooltip: 'Ajouter un produit/service',
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      autofocus: true,
      decoration: InputDecoration(
        hintText: 'Rechercher un produit/service',
        border: InputBorder.none,
        hintStyle: TextStyle(color: Color.fromARGB(179, 0, 0, 0)),
      ),
      style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
      onChanged: (value) {
        setState(() {
          _searchQuery = value;
        });
      },
    );
  }

  Widget _buildCategorySelector() {
    return Consumer<MarketplaceState>(
      builder: (context, state, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              'Tous',
              ...state.categories,
            ].map((category) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: ChoiceChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (selected) {
                    setState(() {
                      _selectedCategory = category;
                    });
                  },
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _buildProductSection(String title, List<Product> products) {
    if (products.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width ~/ 180,
            childAspectRatio: 0.75,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            return ProductCard(product: products[index]);
          },
        ),
      ],
    );
  }

  void _showAddProductDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AddProductDialog();
      },
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      surfaceTintColor: Color.fromARGB(179, 217, 217, 217),
      margin: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailPage(product: product),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: product.isLocalImage
                  ? Image.file(
                      product.image as File,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    )
                  : Image.network(
                      product.image as String,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.price == 0
                        ? 'Gratuit'
                        : '${NumberFormat('#,###').format(product.price)} FCFA',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: product.price == 0 ? Colors.green : Colors.black,
                    ),
                  ),
                  Text(
                    product.name,
                    style: const TextStyle(fontSize: 16),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                product.name,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(1.0, 1.0),
                      blurRadius: 3.0,
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
              background: product.isLocalImage
                  ? Image.file(
                      product.image as File,
                      fit: BoxFit.cover,
                    )
                  : Image.network(
                      product.image as String,
                      fit: BoxFit.cover,
                    ),
            ),
          ),
          SliverList(
          delegate: SliverChildListDelegate([
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    Text(
                      product.price == 0
                          ? 'Gratuit'
                          : '${NumberFormat('#,###').format(product.price)} FCFA',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: product.price == 0 ? Colors.green : Theme.of(context).primaryColor,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Description',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(product.description),
                    SizedBox(height: 16),
                    _buildInfoRow(context, Icons.category, 'Catégorie', product.category),
                    _buildInfoRow(context, Icons.location_on, 'Localisation', product.location),
                    _buildInfoRow(context, Icons.person, 'Vendeur', product.sellerName),
                    _buildInfoRow(context, Icons.phone, 'Contact', product.sellerContact),
                    _buildInfoRow(context, Icons.calendar_today, 'Publié le', 
                    DateFormat('dd/MM/yyyy').format(product.publicationDate)),
                  SizedBox(height: 24),
                  Center(
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.message),
                      label: Text('Contacter le vendeur'),
                      onPressed: () => _showContactConfirmation(context),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ),
      ],
    ),
  );
}

Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Theme.of(context).primaryColor),
        SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

  void _showContactConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirmation'),
          content: Text('Autorisez-vous l\'application à envoyer votre contact au vendeur ?'),
          actions: <Widget>[
            TextButton(
              child: Text('Annuler'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('Autoriser'),
              onPressed: () {
                Navigator.of(context).pop();
                _confirmContactSent(context);
              },
            ),
          ],
        );
      },
    );
  }

  void _confirmContactSent(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Le vendeur a bien reçu votre contact et vous contactera bientôt.'),
        duration: Duration(seconds: 3),
      ),
    );
  }
}

class AddProductDialog extends StatefulWidget {
  @override
  _AddProductDialogState createState() => _AddProductDialogState();
}

class _AddProductDialogState extends State<AddProductDialog> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _description = '';
  double _price = 0;
  String _category = '';
  String _location = '';
  File? _image;
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Ajouter un produit/service'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                decoration:
                    InputDecoration(labelText: 'Nom du produit/service'),
                validator: (value) =>
                    value!.isEmpty ? 'Ce champ est requis' : null,
                onSaved: (value) => _name = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Description'),
                maxLines: 3,
                validator: (value) =>
                    value!.isEmpty ? 'Ce champ est requis' : null,
                onSaved: (value) => _description = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Prix (FCFA)'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'Ce champ est requis' : null,
                onSaved: (value) => _price = double.parse(value!),
              ),
              Consumer<MarketplaceState>(
                builder: (context, state, child) {
                  return DropdownButtonFormField<String>(
                    decoration: InputDecoration(labelText: 'Catégorie'),
                    items: state.categories.map((String category) {
                      return DropdownMenuItem<String>(
                        value: category,
                        child: Text(category),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _category = newValue!;
                      });
                    },
                    validator: (value) =>
                        value == null ? 'Ce champ est requis' : null,
                  );
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Localisation'),
                validator: (value) =>
                    value!.isEmpty ? 'Ce champ est requis' : null,
                onSaved: (value) => _location = value!,
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: _pickImage,
                child: Text('Sélectionner une image'),
              ),
              if (_image != null) ...[
                SizedBox(height: 8),
                Image.file(_image!, height: 100, width: 100, fit: BoxFit.cover),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: _submitForm,
          child: Text('Ajouter'),
        ),
      ],
    );
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() && _image != null) {
      _formKey.currentState!.save();
      final newProduct = Product(
        id: DateTime.now().toString(),
        name: _name,
        description: _description,
        price: _price,
        image: _image, // Utiliser le File directement
        publicationDate: DateTime.now(),
        sellerName:
            'Utilisateur actuel', // À remplacer par le nom réel de l'utilisateur
        sellerContact:
            'Contact de l\'utilisateur', // À remplacer par le contact réel de l'utilisateur
        category: _category,
        location: _location,
      );
      Provider.of<MarketplaceState>(context, listen: false)
          .addProduct(newProduct);
      Navigator.of(context).pop();
    }
  }
}

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final dynamic image; // Peut être String (URL) ou File
  final DateTime publicationDate;
  final String sellerName;
  final String sellerContact;
  final bool isPremium;
  final String category;
  final String location;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.publicationDate,
    required this.sellerName,
    required this.sellerContact,
    required this.category,
    this.isPremium = false,
    required this.location,
  });

  bool get isLocalImage => image is File;
}

class MarketplaceState extends ChangeNotifier {
  final List<Product> _allProducts = [
    Product(
      id: '1',
      name: 'Souris Gaming sans fil',
      description: 'Souris gaming haute performance sans fil',
      price: 0,
      image:
          'https://images.unsplash.com/photo-1527814050087-3793815479db?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1828&q=80',
      publicationDate: DateTime.now().subtract(const Duration(hours: 2)),
      sellerName: 'TechStore Douala',
      sellerContact: '+237 6XX XXX XXX',
      category: 'Électronique',
      location: 'Douala 2e, New bell',
      isPremium: true,
    ),
    Product(
      id: '2',
      name: 'Carte SIM Orange',
      description: 'Nouvelle carte SIM Orange avec forfait data inclus',
      price: 11000,
      image:
          'https://images.unsplash.com/photo-1595941069915-4ebc5197c14a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
      publicationDate: DateTime.now().subtract(const Duration(hours: 5)),
      sellerName: 'Orange Store Akwa',
      sellerContact: '+237 6XX XXX XXX',
      category: 'Télécommunications',
      location: 'Douala 2e, Nkonmondo',
    ),
    Product(
      id: '3',
      name: 'Mini aspirateur USB',
      description: 'Mini aspirateur USB pour nettoyer votre clavier',
      price: 2500,
      image:
          'https://images.unsplash.com/photo-1629363447938-b2a71b727b4b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1828&q=80',
      publicationDate: DateTime.now().subtract(const Duration(days: 1)),
      sellerName: 'GadgetShop Bonanjo',
      sellerContact: '+237 6XX XXX XXX',
      category: 'Électronique',
      location: 'Douala 2e, Mboppi',
    ),
    Product(
      id: '4',
      name: 'Batterie lithium 25.6V 100Ah',
      description: 'Batterie lithium haute capacité pour systèmes solaires',
      price: 250000,
      image:
          'https://images.unsplash.com/photo-1581090700227-1e37b190418e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
      publicationDate: DateTime.now().subtract(const Duration(days: 2)),
      sellerName: 'SolarPower Douala',
      sellerContact: '+237 6XX XXX XXX',
      category: 'Énergie',
      location: 'Douala 2e, Bassa',
      isPremium: true,
    ),
    Product(
      id: '5',
      name: 'Climatiseur portable',
      description: 'Climatiseur portable pour petits espaces',
      price: 150000,
      image:
          'https://images.unsplash.com/photo-1614633833026-0820552978b6?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
      publicationDate: DateTime.now().subtract(const Duration(days: 3)),
      sellerName: 'CoolAir Bonaberi',
      sellerContact: '+237 6XX XXX XXX',
      category: 'Électroménager',
      location: 'Douala 2e, Nkonmondo',
    ),
    // ... Ajoutez les autres produits ici
  ];

  List<String> get categories => [
        'Électronique',
        'Télécommunications',
        'Énergie',
        'Électroménager',
        'Services',
        'Autres'
      ];

  List<Product> getPremiumProducts(String category, String searchQuery) {
    return _filterProducts(
        _allProducts.where((p) => p.isPremium).toList(), category, searchQuery);
  }

  List<Product> getDailySelection(String category, String searchQuery) {
    return _filterProducts(
      _allProducts
          .where((p) => p.publicationDate
              .isAfter(DateTime.now().subtract(const Duration(days: 1))))
          .toList(),
      category,
      searchQuery,
    );
  }

  List<Product> getAllProducts(String category, String searchQuery) {
    return _filterProducts(_allProducts, category, searchQuery);
  }

  List<Product> _filterProducts(
      List<Product> products, String category, String searchQuery) {
    return products.where((p) {
      bool categoryMatch = category == 'Tous' || p.category == category;
      bool searchMatch = searchQuery.isEmpty ||
          p.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          p.description.toLowerCase().contains(searchQuery.toLowerCase());
      return categoryMatch && searchMatch;
    }).toList();
  }

  void addProduct(Product product) {
    _allProducts.add(product);
    notifyListeners();
  }
}

// N'oubliez pas d'enregistrer le MarketplaceState comme Provider dans votre main.dart :
// ChangeNotifierProvider(create: (context) => MarketplaceState()),