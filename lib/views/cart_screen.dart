import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Hocanın 3. ekran görüntüsündeki sepet elemanları listesi
  List<Map<String, dynamic>> _cartItems = [
    {
      "name": "iPhone 15 Pro",
      "subtitle": "Titanium. So strong. So light. So Pro.",
      "price": 999.0,
      "imageUrl":
          "https://images.unsplash.com/photo-1695048133142-1a20484d2569?q=80&w=400",
    },
    {
      "name": "MacBook Pro 14”",
      "subtitle": "Pro to the max.",
      "price": 1599.0,
      "imageUrl":
          "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?q=80&w=400",
    },
    {
      "name": "iPad Air",
      "subtitle": "Light. Bright. Full of might.",
      "price": 599.0,
      "imageUrl":
          "https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?q=80&w=400",
    },
    {
      "name": "HomePod",
      "subtitle": "Profound sound.",
      "price": 299.0,
      "imageUrl":
          "https://images.unsplash.com/photo-1545454675-3531b543be5d?q=80&w=400",
    },
    {
      "name": "HomePod Mini",
      "subtitle": "Color pop.",
      "price": 99.0,
      "imageUrl":
          "https://images.unsplash.com/photo-1589492477829-5e65395b66cc?q=80&w=400",
    },
  ];

  void _removeItem(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
  }

  void _toggleCartState() {
    setState(() {
      if (_cartItems.isEmpty) {
        // Tekrar doldurma simülasyonu
        _cartItems = [
          {
            "name": "iPhone 15 Pro",
            "subtitle": "Titanium. So strong.",
            "price": 999.0,
            "imageUrl":
                "https://images.unsplash.com/photo-1695048133142-1a20484d2569?q=80&w=400",
          },
          {
            "name": "HomePod Mini",
            "subtitle": "Color pop.",
            "price": 99.0,
            "imageUrl":
                "https://images.unsplash.com/photo-1589492477829-5e65395b66cc?q=80&w=400",
          },
        ];
      } else {
        _cartItems.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Cart',
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
        titleSpacing: 0,
        actions: [
          // Hocaya iki ekranı da gösterebilmen için durum değiştirici buton
          TextButton(
            onPressed: _toggleCartState,
            child: Text(
              _cartItems.isEmpty ? "Doldur" : "Boşalt",
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: _cartItems.isEmpty
          ? _buildEmptyCart() // 4. Ekran: Boş sepet tasarımı
          : _buildCartList(), // 3. Ekran: Dolu sepet tasarımı
    );
  }

  // --- DOLU SEPET GÖRÜNÜMÜ (3. EKRAN) ---
  Widget _buildCartList() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: _cartItems.length,
            itemBuilder: (context, index) {
              final item = _cartItems[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Row(
                  children: [
                    // Ürün Küçük Görseli
                    Container(
                      width: 65,
                      height: 65,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: NetworkImage(item['imageUrl']),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Ürün Detayları
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item['subtitle'],
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 11,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '\$${item['price'].toStringAsFixed(0)}',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Silme / Azaltma İkonu (Görseldeki eksi butonu)
                    IconButton(
                      icon: const Icon(
                        Icons.remove_circle_outline,
                        color: Colors.grey,
                        size: 22,
                      ),
                      onPressed: () => _removeItem(index),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        _buildCheckoutSection(),
      ],
    );
  }

  // --- BOŞ SEPET GÖRÜNÜMÜ (4. EKRAN) ---
  Widget _buildEmptyCart() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        const Icon(Icons.shopping_cart_outlined, size: 48, color: Colors.grey),
        const SizedBox(height: 16),
        const Text(
          'Your cart is empty',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'Add items to start shopping',
          style: TextStyle(color: Colors.grey, fontSize: 12),
        ),
        const Spacer(),
        _buildCheckoutSection(),
      ],
    );
  }

  // En alttaki sabit Bilgi Notu ve Checkout Butonu
  Widget _buildCheckoutSection() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Görseldeki "Lorem Ipsum..." bilgi kutucuğu
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.grey, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Lorem Ipsum is simply dummy text of the printing.',
                      style: TextStyle(color: Colors.grey[600], fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Siyah Buton
            ElevatedButton(
              onPressed: () {
                if (_cartItems.isNotEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sipariş başarıyla alındı!')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Checkout',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
