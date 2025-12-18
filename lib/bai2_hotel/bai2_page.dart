import 'package:flutter/material.dart';

class Bai2Page extends StatelessWidget {
  const Bai2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> hotels = [
      {
        "name": "aNhill Boutique",
        "rating": 9.5,
        "review": "Xuất sắc · 95 đánh giá",
        "distance": "Cách bạn 0.6km",
        "price": "US\$109",
        "img":
            "https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=320&h=320&q=80",
      },
      {
        "name": "An Nam Hue Boutique",
        "rating": 9.2,
        "review": "Tuyệt hảo · 34 đánh giá",
        "distance": "Cách bạn 0.9km",
        "price": "US\$20",
        "img": "https://picsum.photos/seed/hotel2/300/300",
      },
      {
        "name": "Huế Jade Hill Villa",
        "rating": 8.0,
        "review": "Rất tốt · 1 đánh giá",
        "distance": "Cách bạn 1.3km",
        "price": "US\$285",
        "img": "https://picsum.photos/seed/hotel3/300/300",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF0059B2),
        title: const Text(
          'Danh sách khách sạn',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        toolbarHeight: 80,
      ),

      body: Column(
        children: [
          // ===== Thanh chức năng =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _ActionItem(icon: Icons.sort, text: 'Sắp xếp'),
                _ActionItem(icon: Icons.filter_alt_outlined, text: 'Lọc'),
                _ActionItem(icon: Icons.map_outlined, text: 'Bản đồ'),
              ],
            ),
          ),

          // ===== Danh sách khách sạn =====
          Expanded(
            child: ListView.builder(
              itemCount: hotels.length,
              itemBuilder: (context, index) {
                final hotel = hotels[index];

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            hotel["img"],
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) return child;
                              return SizedBox(
                                width: 100,
                                height: 100,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    value: progress.expectedTotalBytes != null
                                        ? progress.cumulativeBytesLoaded /
                                            progress.expectedTotalBytes!
                                        : null,
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (_, __, ___) => const SizedBox(
                              width: 100,
                              height: 100,
                              child: Icon(Icons.image_not_supported,
                                  color: Colors.grey, size: 40),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // ===== Thông tin =====
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      hotel["name"],
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const Icon(Icons.favorite_border,
                                      color: Colors.grey),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      hotel["rating"].toString(),
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 12),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      hotel["review"],
                                      style:
                                          const TextStyle(color: Colors.black54),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(Icons.location_on_outlined,
                                      size: 14, color: Colors.black54),
                                  const SizedBox(width: 4),
                                  Text(
                                    hotel["distance"],
                                    style: const TextStyle(
                                        color: Colors.black54, fontSize: 12),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                hotel["price"],
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              const Text(
                                'Đã bao gồm thuế và phí',
                                style: TextStyle(
                                    color: Colors.black54, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ================= WIDGET NHỎ =================
class _ActionItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ActionItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.black54),
        const SizedBox(height: 4),
        Text(text, style: const TextStyle(color: Colors.black54)),
      ],
    );
  }
}
