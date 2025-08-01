import 'package:flutter/material.dart';
import 'package:nykaa/home/bottomnavigation.dart';
import 'package:nykaa/home/categories.dart';
import 'package:nykaa/home/search.dart';
import 'package:nykaa/home/sliding.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  TextEditingController _searchController = TextEditingController();

  List<String> Images = [
    'https://is4.revolveassets.com/images/up/2025/July/070425_rw_tiles_sunsetcocktails_1x.jpg',
    'https://static3.azafashions.com//uploads/product_gallery/1725370721759_1.jpg',
    'https://i.pinimg.com/736x/10/43/6f/10436fcd3ed1084e34167d20da5b6081.jpg',
    'https://miraggiolife.com/cdn/shop/files/rafia-1.jpg?v=1750401955&width=1500',
    'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcT6S0oDF2dFWhmI_tty8hqDcmr-KuGJ91g1gDaRO80nEBytvUCg'
  ];

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages.addAll([
      SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            SizedBox(height: 16),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: Images.length,
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(right: 12),
                    width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        Images[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 16),
            SlidingBanner(),
          ],
        ),
      ),
      Center(child: Text('Categories Page')),
      Center(child: Text('Brands Page')),
      Center(child: Text('NFEdit Page')),
      Center(child: Text('Account Page')),
    ]);
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search...',
            hintStyle: TextStyle(color: Colors.grey[600]),
            prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 12.0),
          ),
          onSubmitted: (value) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Searchscreen()),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        toolbarHeight: 60,
        backgroundColor: Colors.white,
        leading: Image.network(
          'https://bananalabs.in/cdn/shop/files/Untitled-2_9c730005-9fc1-492a-8f9a-8650636df136.png?v=1718008127&width=3200',
          width: 100,
        ),
        actions: [
          Icon(Icons.notifications_none),
          SizedBox(width: 16),
          Icon(Icons.favorite_border),
          SizedBox(width: 16),
          Icon(Icons.shopping_bag_outlined),
          SizedBox(width: 10),
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: MyBottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CategoriesPage()),
            );
          } else {
            setState(() {
              _currentIndex = index;
            });
          }
        },
      ),
    );
  }
}