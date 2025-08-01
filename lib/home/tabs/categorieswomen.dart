import 'package:flutter/material.dart';

class Categorieswomen extends StatelessWidget {
  const Categorieswomen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> highlights = [
    {'title': 'Sale\n70% Off', 'icon': Icons.local_offer, 'color': Colors.red},
    {'title': 'Best\nSellers', 'icon': Icons.star, 'color': Colors.amber},
    {'title': 'What\'s\nNew', 'icon': Icons.new_releases, 'color': Colors.blue},
    {'title': 'Express\nShipping', 'icon': Icons.local_shipping, 'color': Colors.green},
  ];

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'Indianwear',
      'image': 'https://tse2.mm.bing.net/th/id/OIP.itWGt-vzNWiD5-nJxukCZgHaJ4?pid=Api&P=0&h=220', 
    },
    {
      'name': 'Westernwear',
      'image': 'https://adn-static1.nykaa.com/nykdesignstudio-images/pub/media/catalog/product/g/s/gs2022_1_17d3887c.jpg?rnd=20200526195200&tr=w-900',
    },
    {
      'name': 'Footwear',
      'image': 'https://tse3.mm.bing.net/th/id/OIP.4GASuESZ3d7-o4louaWNXgHaLH?pid=Api&P=0&h=220',
    },
    {
      'name': 'Bags',
      'image': 'https://images-static.nykaa.com/media/catalog/product/9/7/97bdeb2KY_IYKYK00002168_5.jpg',
    },
    {
      'name': 'Sports',
      'image': 'https://images-static.nykaa.com/media/catalog/product/6/a/6a261faNB_NYKDB00008835_7.jpg',
    },
    {
      'name': 'Watches',
      'image': 'https://images-static.nykaa.com/media/catalog/product/6/a/6a261faNB_NYKDB00008835_7.jpg',
    },
  ];
    return SingleChildScrollView(
          child: Column(
            children: [
              
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    itemCount: highlights.length,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: EdgeInsets.only(right: 16),
                        width: 100,
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  highlights[index]['icon'],
                                  color: highlights[index]['color'],
                                  size: 24,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  highlights[index]['title'],
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Shop by Category',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (context, index) {
                  return Card(
                    margin: EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          categories[index]['image'],
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 50,
                              height: 50,
                              color: Colors.grey[200],
                              child: Icon(Icons.image_not_supported),
                            );
                          },
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              width: 50,
                              height: 50,
                              color: Colors.grey[200],
                              child: Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      title: Text(
                        categories[index]['name'],
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      trailing: Icon(Icons.chevron_right),
                      onTap: () {
                      },
                    ),
                  );
                },
              ),
            ],
          ),
    );
  }
}