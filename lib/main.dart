import 'package:flutter/material.dart';

void main() {
  runApp(const StepFlowApp());
}

class StepFlowApp extends StatelessWidget {
  const StepFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StepFlow Sneaker & Terlik Katalog',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFEA580C),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      ),
      home: const MainShell(),
    );
  }
}

class Sneaker {
  final int id;
  final String brand;
  final String name;
  final String category;
  final double price;
  final double? oldPrice;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final String description;
  final String weight;
  final String sole;
  final String colorName;
  final String topReview;
  final Color cardColor;

  Sneaker({
    required this.id,
    required this.brand,
    required this.name,
    required this.category,
    required this.price,
    this.oldPrice,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.description,
    required this.weight,
    required this.sole,
    required this.colorName,
    required this.topReview,
    required this.cardColor,
  });

  factory Sneaker.fromJson(Map json) {
    return Sneaker(
      id: json['id'] as int,
      brand: json['brand'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      oldPrice: json['oldPrice'] != null
          ? (json['oldPrice'] as num).toDouble()
          : null,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      imageUrl: json['imageUrl'] as String,
      description: json['description'] as String,
      weight: json['weight'] as String,
      sole: json['sole'] as String,
      colorName: json['colorName'] as String,
      topReview: json['topReview'] as String,
      cardColor: Color(json['cardColor'] as int),
    );
  }

  Map toJson() => {
    'id': id,
    'brand': brand,
    'name': name,
    'category': category,
    'price': price,
    'oldPrice': oldPrice,
    'rating': rating,
    'reviewCount': reviewCount,
    'imageUrl': imageUrl,
    'description': description,
    'weight': weight,
    'sole': sole,
    'colorName': colorName,
    'topReview': topReview,
    'cardColor': cardColor.value,
  };
}

final sampleSneakersJson = [
  {
    'id': 1,
    'brand': 'Nike',
    'name': 'Air Zoom Pegasus 41',
    'category': 'Koşu',
    'price': 4290.0,
    'oldPrice': 4890.0,
    'rating': 4.9,
    'reviewCount': 142,
    'imageUrl':
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=600&q=80',
    'description':
        'Hafif file üst yüzey ve çift Air Zoom ünitesiyle günlük koşular için yüksek enerji dönüşü sağlar.',
    'weight': '297 g',
    'sole': 'ReactX Köpük',
    'colorName': 'Kırmızı / Beyaz',
    'topReview': 'Ahmet K.: Çok hafif, uzun yürüyüşlerde bile ayağı yormuyor.',
    'cardColor': 0xFFFFEDD5,
  },
  {
    'id': 2,
    'brand': 'Adidas',
    'name': 'Samba Classic OG',
    'category': 'Günlük',
    'price': 3650.0,
    'oldPrice': null,
    'rating': 4.8,
    'reviewCount': 218,
    'imageUrl':
        'https://images.unsplash.com/photo-1543508282-6319a3e2621f?auto=format&fit=crop&w=600&q=80',
    'description':
        'Zamansız deri üst yüzey ve kauçuk dış taban ile şehir içi günlük kombinlerin vazgeçilmezi.',
    'weight': '340 g',
    'sole': 'Doğal Kauçuk',
    'colorName': 'Siyah / Beyaz',
    'topReview': 'Zeynep T.: Her kıyafetle uyumlu, kalıbı tam.',
    'cardColor': 0xFFE2E8F0,
  },
  {
    'id': 3,
    'brand': 'New Balance',
    'name': '530 Retro Runner',
    'category': 'Günlük',
    'price': 3890.0,
    'oldPrice': 4490.0,
    'rating': 4.7,
    'reviewCount': 96,
    'imageUrl':
        'https://images.unsplash.com/photo-1512374382149-233c42b6a83b?auto=format&fit=crop&w=600&q=80',
    'description':
        '90lar koşu stilini ABZORB orta taban yastıklamasıyla birleştiren konfor odaklı tasarım.',
    'weight': '315 g',
    'sole': 'ABZORB',
    'colorName': 'Beyaz / Gri',
    'topReview':
        'Mert A.: Tabanı çok rahat, gün boyu ayakta duranlar için birebir.',
    'cardColor': 0xFFDBEAFE,
  },
  {
    'id': 4,
    'brand': 'Puma',
    'name': 'Court Rider Chaos',
    'category': 'Basketbol',
    'price': 3490.0,
    'oldPrice': null,
    'rating': 4.6,
    'reviewCount': 74,
    'imageUrl':
        'https://images.unsplash.com/photo-1514989940723-e8e51635b782?auto=format&fit=crop&w=600&q=80',
    'description':
        'Sert zeminlerde yüksek tutuş sunan kauçuk taban ve bilek destekli dinamik bağcık yapısı.',
    'weight': '360 g',
    'sole': 'ProFoam',
    'colorName': 'Siyah / Turuncu',
    'topReview': 'Can Ö.: Salon zemininde kayma yapmıyor, tutuşu harika.',
    'cardColor': 0xFFF3E8FF,
  },
  {
    'id': 5,
    'brand': 'Nike',
    'name': 'Revolution 7 Koşu',
    'category': 'Koşu',
    'price': 3150.0,
    'oldPrice': 3690.0,
    'rating': 4.8,
    'reviewCount': 115,
    'imageUrl':
        'https://images.unsplash.com/photo-1521903062400-b80f2cb8cb9d?auto=format&fit=crop&w=600&q=80',
    'description':
        'Yumuşak köpük orta tabanı ve nefes alabilen üst yüzeyiyle günlük antrenmanlara hazır.',
    'weight': '285 g',
    'sole': 'Phylon Köpük',
    'colorName': 'Gri / Beyaz',
    'topReview': 'Elif Ş.: Koşuda diz ağrımı ciddi şekilde azalttı.',
    'cardColor': 0xFFDCFCE7,
  },
  {
    'id': 6,
    'brand': 'Birkenstock',
    'name': 'Arizona Konfor Terlik',
    'category': 'Terlik',
    'price': 2190.0,
    'oldPrice': 2590.0,
    'rating': 4.9,
    'reviewCount': 189,
    'imageUrl':
        'https://images.unsplash.com/photo-1603487742131-4160ec999306?auto=format&fit=crop&w=600&q=80',
    'description':
        'Anatomik mantar tabanı ve ayarlanabilir çift tokasıyla yaz ve ev kullanımı için üstün rahatlık.',
    'weight': '230 g',
    'sole': 'EVA & Mantar',
    'colorName': 'Taba / Kahverengi',
    'topReview': 'Burak Y.: Ayağın şeklini alıyor, yaz kış vazgeçilmez.',
    'cardColor': 0xFFFEF3C7,
  },
];

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State createState() => _MainShellState();
}

class _MainShellState extends State {
  int _tabIndex = 0;
  late final List _allSneakers;
  final List _cart = [];
  final Set _favorites = {1, 6};

  @override
  void initState() {
    super.initState();
    _allSneakers = sampleSneakersJson.map((e) => Sneaker.fromJson(e)).toList();
  }

  void _addToCart(Sneaker sneaker) {
    setState(() {
      _cart.add(sneaker);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${sneaker.brand} ${sneaker.name} sepete eklendi!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _toggleFavorite(int id) {
    setState(() {
      if (_favorites.contains(id)) {
        _favorites.remove(id);
      } else {
        _favorites.add(id);
      }
    });
  }

  void _removeFromCart(int index) {
    setState(() {
      _cart.removeAt(index);
    });
  }

  void _clearCart() {
    setState(() {
      _cart.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        allSneakers: _allSneakers,
        favorites: _favorites,
        cartCount: _cart.length,
        onToggleFavorite: _toggleFavorite,
        onAddToCart: _addToCart,
        onGoToCart: () => setState(() => _tabIndex = 2),
      ),
      FavoritesScreen(
        allSneakers: _allSneakers,
        favorites: _favorites,
        onToggleFavorite: _toggleFavorite,
        onAddToCart: _addToCart,
      ),
      CartScreen(cart: _cart, onRemove: _removeFromCart, onClear: _clearCart),
    ];

    return Scaffold(
      body: pages[_tabIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Keşfet',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _favorites.isNotEmpty,
              label: Text('${_favorites.length}'),
              child: const Icon(Icons.favorite_border),
            ),
            selectedIcon: Badge(
              isLabelVisible: _favorites.isNotEmpty,
              label: Text('${_favorites.length}'),
              child: const Icon(Icons.favorite, color: Colors.red),
            ),
            label: 'Favoriler',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _cart.isNotEmpty,
              label: Text('${_cart.length}'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: _cart.isNotEmpty,
              label: Text('${_cart.length}'),
              child: const Icon(Icons.shopping_bag),
            ),
            label: 'Sepetim',
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final List allSneakers;
  final Set favorites;
  final int cartCount;
  final void Function(int) onToggleFavorite;
  final void Function(Sneaker) onAddToCart;
  final VoidCallback onGoToCart;

  const HomeScreen({
    super.key,
    required this.allSneakers,
    required this.favorites,
    required this.cartCount,
    required this.onToggleFavorite,
    required this.onAddToCart,
    required this.onGoToCart,
  });

  @override
  State createState() => _HomeScreenState();
}

class _HomeScreenState extends State {
  String _searchQuery = '';
  String _selectedCategory = 'Tümü';

  @override
  Widget build(BuildContext context) {
    final h = widget as HomeScreen;
    final categories = ['Tümü', 'Koşu', 'Günlük', 'Basketbol', 'Terlik'];
    final filtered = h.allSneakers.where((item) {
      final s = item as Sneaker;
      final matchesCat =
          _selectedCategory == 'Tümü' || s.category == _selectedCategory;
      final q = _searchQuery.toLowerCase();
      final matchesSearch =
          s.name.toLowerCase().contains(q) || s.brand.toLowerCase().contains(q);
      return matchesCat && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'StepFlow',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 22),
            ),
            Text(
              'Sneaker & Terlik Mağazası',
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              icon: Badge(
                isLabelVisible: h.cartCount > 0,
                label: Text('${h.cartCount}'),
                child: const Icon(Icons.shopping_bag_outlined, size: 26),
              ),
              onPressed: h.onGoToCart,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: InputDecoration(
                hintText: 'Sneaker, terlik veya marka ara...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'KIŞ SEZONU KAMPANYASI',
                          style: TextStyle(
                            color: Color(0xFFFB923C),
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '2.000 TL Üzeri Ücretsiz Kargo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Aynı gün kargo ve 14 gün iade garantisi',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.local_shipping_outlined,
                    color: Color(0xFFFB923C),
                    size: 34,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (ctx, i) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  final selected = cat == _selectedCategory;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(
                      child: Text('Aradığınız kriterde ürün bulunamadı.'),
                    )
                  : GridView.builder(
                      itemCount: filtered.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.68,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                      itemBuilder: (context, index) {
                        final item = filtered[index] as Sneaker;
                        final isFav = h.favorites.contains(item.id);
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                settings: RouteSettings(arguments: item),
                                builder: (_) => DetailScreen(
                                  sneaker: item,
                                  isFavorite: isFav,
                                  onToggleFavorite: () =>
                                      h.onToggleFavorite(item.id),
                                  onAddToCart: h.onAddToCart,
                                ),
                              ),
                            );
                          },
                          child: Card(
                            color: Colors.white,
                            elevation: 1.5,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          child: Container(
                                            width: double.infinity,
                                            height: double.infinity,
                                            color: item.cardColor,
                                            child: Image.network(
                                              item.imageUrl,
                                              fit: BoxFit.cover,
                                              errorBuilder: (c, e, s) =>
                                                  const Icon(
                                                    Icons.directions_run,
                                                    size: 46,
                                                    color: Color(0xFF0F172A),
                                                  ),
                                            ),
                                          ),
                                        ),
                                        if (item.oldPrice != null)
                                          Positioned(
                                            top: 6,
                                            left: 6,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 6,
                                                    vertical: 2,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: Colors.red.shade600,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: const Text(
                                                'İNDİRİM',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 9,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                        Positioned(
                                          top: 4,
                                          right: 4,
                                          child: GestureDetector(
                                            onTap: () =>
                                                h.onToggleFavorite(item.id),
                                            child: CircleAvatar(
                                              radius: 13,
                                              backgroundColor: Colors.white,
                                              child: Icon(
                                                isFav
                                                    ? Icons.favorite
                                                    : Icons.favorite_border,
                                                size: 15,
                                                color: isFav
                                                    ? Colors.red
                                                    : Colors.grey.shade700,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    item.brand.toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                  Text(
                                    item.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        size: 13,
                                        color: Colors.amber,
                                      ),
                                      const SizedBox(width: 3),
                                      Text(
                                        '${item.rating} (${item.reviewCount})',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Text(
                                        '${item.price.toStringAsFixed(0)} TL',
                                        style: const TextStyle(
                                          color: Color(0xFFEA580C),
                                          fontWeight: FontWeight.w800,
                                          fontSize: 14,
                                        ),
                                      ),
                                      if (item.oldPrice != null) ...[
                                        const SizedBox(width: 6),
                                        Text(
                                          '${item.oldPrice!.toStringAsFixed(0)} TL',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.grey.shade500,
                                            decoration:
                                                TextDecoration.lineThrough,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class FavoritesScreen extends StatelessWidget {
  final List allSneakers;
  final Set favorites;
  final void Function(int) onToggleFavorite;
  final void Function(Sneaker) onAddToCart;

  const FavoritesScreen({
    super.key,
    required this.allSneakers,
    required this.favorites,
    required this.onToggleFavorite,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final favItems = allSneakers
        .where((s) => favorites.contains((s as Sneaker).id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Favorilerim (${favItems.length})',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: favItems.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    'Henüz favori ürününüz yok',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Beğendiğiniz ürünlerdeki kalp ikonuna dokunun.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favItems.length,
              itemBuilder: (context, index) {
                final item = favItems[index] as Sneaker;
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          settings: RouteSettings(arguments: item),
                          builder: (_) => DetailScreen(
                            sneaker: item,
                            isFavorite: true,
                            onToggleFavorite: () => onToggleFavorite(item.id),
                            onAddToCart: onAddToCart,
                          ),
                        ),
                      );
                    },
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SizedBox(
                        width: 56,
                        height: 56,
                        child: Image.network(
                          item.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) =>
                              const Icon(Icons.directions_run),
                        ),
                      ),
                    ),
                    title: Text(
                      '${item.brand} ${item.name}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: Text(
                      '${item.price.toStringAsFixed(0)} TL',
                      style: const TextStyle(
                        color: Color(0xFFEA580C),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.add_shopping_cart,
                            color: Color(0xFF0F172A),
                          ),
                          onPressed: () => onAddToCart(item),
                        ),
                        IconButton(
                          icon: const Icon(Icons.favorite, color: Colors.red),
                          onPressed: () => onToggleFavorite(item.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class DetailScreen extends StatefulWidget {
  final Sneaker sneaker;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final void Function(Sneaker) onAddToCart;

  const DetailScreen({
    super.key,
    required this.sneaker,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onAddToCart,
  });

  @override
  State createState() => _DetailScreenState();
}

class _DetailScreenState extends State {
  int _selectedSize = 42;
  late bool _fav;

  @override
  void initState() {
    super.initState();
    _fav = (widget as DetailScreen).isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    final dWidget = widget as DetailScreen;
    final s = dWidget.sneaker;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          '${s.brand} ${s.name}',
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _fav ? Icons.favorite : Icons.favorite_border,
              color: _fav ? Colors.red : Colors.grey.shade700,
            ),
            onPressed: () {
              dWidget.onToggleFavorite();
              setState(() => _fav = !_fav);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Container(
                height: 210,
                width: double.infinity,
                color: s.cardColor,
                child: Image.network(
                  s.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, st) => const Icon(
                    Icons.directions_run,
                    size: 84,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${s.brand} • ${s.category}',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        s.name,
                        style: const TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 16, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(
                            '${s.rating} (${s.reviewCount} değerlendirme)',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${s.price.toStringAsFixed(0)} TL',
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFEA580C),
                      ),
                    ),
                    if (s.oldPrice != null)
                      Text(
                        '${s.oldPrice!.toStringAsFixed(0)} TL',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade500,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text(
              'Ürün Açıklaması',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 4),
            Text(
              s.description,
              style: TextStyle(color: Colors.grey.shade700, height: 1.4),
            ),
            const SizedBox(height: 14),
            const Text(
              'Numara Seçimi',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            Row(
              children: [40, 41, 42, 43, 44].map((size) {
                final active = size == _selectedSize;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('$size'),
                    selected: active,
                    onSelected: (_) => setState(() => _selectedSize = size),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _specBox('Ağırlık', s.weight),
                const SizedBox(width: 8),
                _specBox('Taban', s.sole),
                const SizedBox(width: 8),
                _specBox('Renk', s.colorName),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Öne Çıkan Müşteri Yorumu',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s.topReview,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0F172A),
                ),
                onPressed: () => dWidget.onAddToCart(s),
                icon: const Icon(Icons.shopping_bag),
                label: Text(
                  'Sepete Ekle (Numara $_selectedSize)',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _specBox(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class CartScreen extends StatelessWidget {
  final List cart;
  final void Function(int) onRemove;
  final VoidCallback onClear;

  const CartScreen({
    super.key,
    required this.cart,
    required this.onRemove,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final subTotal = cart.fold(
      0.0,
      (double sum, item) => sum + (item as Sneaker).price,
    );
    final freeShipping = subTotal >= 2000;
    final shipping = (subTotal == 0 || freeShipping) ? 0.0 : 89.0;
    final total = subTotal + shipping;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Sepetim (${cart.length})',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: cart.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Sepetiniz şu an boş',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Keşfet sekmesinden ürün ekleyebilirsiniz.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: freeShipping
                        ? Colors.green.shade50
                        : Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    freeShipping
                        ? 'Tebrikler! Ücretsiz kargo hakkı kazandınız.'
                        : 'Ücretsiz kargo için ${(2000 - subTotal).toStringAsFixed(0)} TL kaldı.',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: freeShipping
                          ? Colors.green.shade800
                          : Colors.orange.shade900,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final item = cart[index] as Sneaker;
                      return Card(
                        color: Colors.white,
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: SizedBox(
                              width: 48,
                              height: 48,
                              child: Image.network(
                                item.imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (c, e, s) =>
                                    const Icon(Icons.directions_run),
                              ),
                            ),
                          ),
                          title: Text(
                            '${item.brand} ${item.name}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          subtitle: Text('${item.price.toStringAsFixed(0)} TL'),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                            onPressed: () => onRemove(index),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.white,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Kargo',
                            style: TextStyle(color: Colors.grey),
                          ),
                          Text(
                            shipping == 0
                                ? 'Ücretsiz'
                                : '${shipping.toStringAsFixed(0)} TL',
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Toplam Tutar',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${total.toStringAsFixed(0)} TL',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFEA580C),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF0F172A),
                          ),
                          onPressed: () {
                            onClear();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Siparişiniz alındı!'),
                              ),
                            );
                          },
                          child: const Text(
                            'Siparişi Tamamla',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
