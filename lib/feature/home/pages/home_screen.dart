import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          title: const Text("Home", style: TextStyle(color: Colors.black)),
          centerTitle: true,
          leading: const Icon(Icons.search, color: Colors.black),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(Icons.notifications_none, color: Colors.black),
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(text: "All"),
              Tab(text: "Novels"),
              Tab(text: "Self Love"),
              Tab(text: "Science"),
              Tab(text: "Romantic"),
            ],
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Container(
            decoration: BoxDecoration(border: Border.all(color: Colors.blue)),
            child: ListView(
              children: const [
                BookItem(
                  image: "https://via.placeholder.com/60",
                  title: "In in amet ultrices sit.",
                  price: "\$19.99",
                ),
                Divider(),
                BookItem(
                  image: "https://via.placeholder.com/60",
                  title: "Bibendum facilisis.",
                  price: "\$27.12",
                ),
                Divider(),
                BookItem(
                  image: "https://via.placeholder.com/60",
                  title: "Nulla et diam cras.",
                  price: "\$13.52",
                ),
                Divider(),
                BookItem(
                  image: "https://via.placeholder.com/60",
                  title: "Risus malesuada in.",
                  price: "\$31.00",
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      ),
    );
  }
}

class BookItem extends StatelessWidget {
  final String image;
  final String title;
  final String price;

  const BookItem({
    super.key,
    required this.image,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(image, width: 50, height: 50, fit: BoxFit.cover),
      ),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      subtitle: Text(
        price,
        style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
      ),
    );
  }
}
