import 'package:flutter/material.dart';
import 'package:nykaa/home/search.dart';
import 'package:nykaa/home/tabs/categorieshome.dart';
import 'package:nykaa/home/tabs/categorieskids.dart';
import 'package:nykaa/home/tabs/categoriesmen.dart';
import 'package:nykaa/home/tabs/categorieswomen.dart';

class CategoriesPage extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Categories', style: TextStyle(color: Colors.black87)),
          backgroundColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.black87),
          actions: [
            IconButton(
              icon: Icon(Icons.search),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context)=>Searchscreen()),
                  );
              },
            ),
            IconButton(
              icon: Icon(Icons.shopping_bag_outlined),
              onPressed: () {},
            ),
          ],
          bottom: PreferredSize(preferredSize:Size.fromHeight(30), child:Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TabBar(
                isScrollable:true,
                tabs: [
                  Tab(text: 'women'),
                  Tab(text: 'Men'),
                  Tab(text: 'Kids'),
                  Tab(text: 'Home'),
                ],)
            ],
          )),
        ),
        body: TabBarView(children: [
          Categorieswomen(),
          Categoriesmen(),
          Categorieskids(),
          Categorieshome(),
        ]),
      ),
    );
  }
}