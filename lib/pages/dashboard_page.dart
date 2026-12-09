import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  static const List<_CategoryItem> _categories = [
    _CategoryItem(label: 'Semua', icon: Icons.grid_view_rounded, isSelected: true),
    _CategoryItem(label: 'Elektronik', icon: Icons.devices_other_rounded),
    _CategoryItem(label: 'Fashion', icon: Icons.checkroom_rounded),
    _CategoryItem(label: 'Rumah', icon: Icons.weekend_outlined),
  ];

  static const List<_ProductItem> _products = [
    _ProductItem(
      name: 'Blouse',
      category: 'Fashion',
      price: 'Rp 200.000',
      stock: 0,
      imageAsset: 'assets/images/product_blouse.jpg',
    ),
    _ProductItem(
      name: 'HP Samsung Z Fold',
      category: 'Elektronik',
      price: 'Rp 78.000.000',
      stock: 29,
      placeholderIcon: Icons.devices_other_rounded,
    ),
    _ProductItem(
      name: 'Sukro Original',
      category: 'Elektronik',
      price: 'Rp 12.000',
      stock: 0,
      imageAsset: 'assets/images/product_snack.jpg',
    ),
    _ProductItem(
      name: 'Smartphone Samsung Galaxy A15',
      category: 'Elektronik',
      price: 'Rp 2.999.000',
      stock: 20,
      placeholderIcon: Icons.add,
      placeholderSubtitle: 'Smartphone Samsung Galaxy A15',
      placeholderCaption: 'Gambar dummy produk lokal\nTOKO-INFO - PRODUCT IMAGE',
    ),
    _ProductItem(
      name: 'Sofa Minimalis 2 Seater',
      category: 'Rumah',
      price: 'Rp 3.450.000',
      stock: 8,
      placeholderIcon: Icons.weekend_outlined,
    ),
    _ProductItem(
      name: 'Kemeja Linen Pria',
      category: 'Fashion',
      price: 'Rp 185.000',
      stock: 14,
      placeholderIcon: Icons.checkroom_rounded,
    ),
    _ProductItem(
      name: 'Lampu Meja LED',
      category: 'Rumah',
      price: 'Rp 145.000',
      stock: 12,
      placeholderIcon: Icons.light_outlined,
    ),
    _ProductItem(
      name: 'Headphone Wireless',
      category: 'Elektronik',
      price: 'Rp 450.000',
      stock: 6,
      placeholderIcon: Icons.headphones_rounded,
    ),
    _ProductItem(
      name: 'Jaket Denim Casual',
      category: 'Fashion',
      price: 'Rp 320.000',
      stock: 5,
      placeholderIcon: Icons.checkroom_rounded,
    ),
    _ProductItem(
      name: 'Rak Buku Kayu',
      category: 'Rumah',
      price: 'Rp 520.000',
      stock: 4,
      placeholderIcon: Icons.inventory_2_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F8F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Nama Toko & Ikon Keranjang
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Mola Mart',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0A323A),
                    ),
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFDCE7E7),
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.shopping_cart_outlined,
                      size: 20,
                      color: Color(0xFF0A323A),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Kolom Pencarian (Statis)
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: const Color(0xFFDCE7E7),
                    width: 1,
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.search_rounded,
                      size: 22,
                      color: Color(0xFF5D7277),
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Cari produk...',
                      style: TextStyle(
                        fontSize: 14.5,
                        color: Color(0xFF6B7D83),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Banner Promo
              _buildPromoBanner(),

              const SizedBox(height: 22),

              // Bagian Categories
              const Text(
                'Categories',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0A323A),
                ),
              ),

              const SizedBox(height: 12),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _categories.map((category) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: _buildCategoryCard(category),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 22),

              // Header All Produk + Badge Jumlah
              Row(
                children: [
                  const Text(
                    'All Produk',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0A323A),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFCFFAFD),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      '10 / 14 produk',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0A323A),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Grid Katalog Produk
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  return _buildProductCard(_products[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFF056C7E),
            Color(0xFF199EB2),
            Color(0xFF6ADCE4),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0B7C8E).withValues(alpha: 0.2),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Promo Mola Mart',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            '30% OFF',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Pilihan produk terbaik setiap hari',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF0A323B),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Text(
              'Belanja Sekarang',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(_CategoryItem item) {
    return Container(
      width: 86,
      height: 96,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: item.isSelected ? const Color(0xFF0A323B) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: item.isSelected
              ? const Color(0xFF0A323B)
              : const Color(0xFFDCE7E7),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: item.isSelected
                  ? const Color(0xFF1F4E58)
                  : const Color(0xFFF3F7F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              item.icon,
              size: 20,
              color: item.isSelected
                  ? const Color(0xFF9DF2F8)
                  : const Color(0xFF0A323A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: item.isSelected ? FontWeight.w700 : FontWeight.w500,
              color: item.isSelected ? Colors.white : const Color(0xFF0A323A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(_ProductItem product) {
    final isOutOfStock = product.stock <= 0;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE0EAEA),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar Produk + Badge Stok
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: _buildProductThumbnail(product),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isOutOfStock
                            ? const Color(0xFFFADDDD)
                            : const Color(0xFF134851),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        isOutOfStock ? 'Habis' : 'Stok ${product.stock}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: isOutOfStock
                              ? const Color(0xFFB72424)
                              : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Kategori Produk
          Text(
            product.category,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFF5D7277),
            ),
          ),

          const SizedBox(height: 3),

          // Nama Produk
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0A262C),
            ),
          ),

          const SizedBox(height: 6),

          // Harga Produk
          Text(
            product.price,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0A262C),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductThumbnail(_ProductItem product) {
    if (product.imageAsset != null) {
      return Image.asset(
        product.imageAsset!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildPlaceholderBox(product);
        },
      );
    }
    return _buildPlaceholderBox(product);
  }

  Widget _buildPlaceholderBox(_ProductItem product) {
    final bool hasAddStyle = product.placeholderSubtitle != null;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFECF6F8),
            Color(0xFFCFF4F6),
          ],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: hasAddStyle
                    ? Center(
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: const Color(0xFF5D8389),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.add,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      )
                    : Icon(
                        product.placeholderIcon ?? Icons.devices_other_rounded,
                        size: 24,
                        color: const Color(0xFF0A323A),
                      ),
              ),
              if (product.placeholderSubtitle != null) ...[
                const SizedBox(height: 8),
                Text(
                  product.placeholderSubtitle!,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F383D),
                  ),
                ),
              ],
              if (product.placeholderCaption != null) ...[
                const SizedBox(height: 3),
                Text(
                  product.placeholderCaption!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 6.5,
                    height: 1.3,
                    color: Color(0xFF6B7D83),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryItem {
  const _CategoryItem({
    required this.label,
    required this.icon,
    this.isSelected = false,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
}

class _ProductItem {
  const _ProductItem({
    required this.name,
    required this.category,
    required this.price,
    required this.stock,
    this.imageAsset,
    this.placeholderIcon,
    this.placeholderSubtitle,
    this.placeholderCaption,
  });

  final String name;
  final String category;
  final String price;
  final int stock;
  final String? imageAsset;
  final IconData? placeholderIcon;
  final String? placeholderSubtitle;
  final String? placeholderCaption;
}
