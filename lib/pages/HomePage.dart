import 'package:flutter/material.dart';
import '../models/menu_model.dart';
import 'DetailPage.dart';

class HomePage extends StatefulWidget {
  final String username; // Menerima username dari LoginPage

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Controller untuk search
  final _searchController = TextEditingController();

  // Ambil data game dari model
  final List<MenuModel> _menuList = MenuModel.menuList;

  // List yang sudah difilter
  List<MenuModel> _filteredMenu = [];

  @override
  void initState() {
    super.initState();
    _filteredMenu = _menuList; // Awalnya tampilkan semua

    // Listener untuk search: filter setiap kali text berubah
    _searchController.addListener(_filterMenu);
  }

  void _filterMenu() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      _filteredMenu = _menuList.where((menu) {
        return menu.name.toLowerCase().contains(query) ||
            menu.name.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 91, 200, 41),
        foregroundColor: Colors.white,
        title: Text('Halo, ${widget.username}!'),
        automaticallyImplyLeading: false, // Hilangkan tombol back
      ),
      body: Column(
        children: [
          // Search TextField
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari game...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),

          // List Card Game
          Expanded(
            child: _filteredMenu.isEmpty
                ? const Center(
                    child: Text(
                      'Game tidak ditemukan',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredMenu.length,
                    itemBuilder: (context, index) {
                      final menu = _filteredMenu[index];
                      return _buildMenuCard(menu);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Widget card untuk setiap game
  Widget _buildMenuCard(MenuModel menu) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Navigasi ke DetailPage, kirim data game
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailPage(menu: menu)),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Thumbnail gambar game
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  menu.image,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                  // Placeholder saat loading
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 91, 200, 41),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      ),
                    );
                  },
                  // Fallback jika gambar gagal dimuat
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 91, 200, 41),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.food_bank,
                        color: Colors.white,
                        size: 30,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 14),

              // Info game
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      menu.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      menu.desc,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),

              // Rating
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.amber[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      menu.totalLike.toString(),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
