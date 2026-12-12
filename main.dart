import 'package:flutter/material.dart';

void main() {
  runApp(const LocalShopApp());
}

const Color brandGreen = Color(0xFF087C50);
const Color brandOrange = Color(0xFFF5A623);

class LocalShopApp extends StatelessWidget {
  const LocalShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LocalShop',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: brandGreen),
        scaffoldBackgroundColor: const Color(0xFFF5F7F5),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  String searchText = '';

  final categories = const [
    ('মুদি দোকান', Icons.shopping_basket_outlined),
    ('ফল ও সবজি', Icons.eco_outlined),
    ('পোশাক', Icons.checkroom_outlined),
    ('ইলেকট্রনিক্স', Icons.devices_outlined),
    ('ফার্মেসি', Icons.local_pharmacy_outlined),
    ('রেস্টুরেন্ট', Icons.restaurant_outlined),
    ('স্টেশনারি', Icons.menu_book_outlined),
    ('অন্যান্য', Icons.storefront_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: brandGreen,
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.storefront, size: 27),
            SizedBox(width: 9),
            Text('LocalShop', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
            tooltip: 'নোটিফিকেশন',
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: [
          _homeContent(),
          _simplePage('ক্যাটাগরি', 'আপনার পছন্দের দোকানের ধরন বেছে নিন।'),
          _simplePage('কার্ট', 'আপনার কার্টে এখনো কোনো পণ্য নেই।'),
          _simplePage('অর্ডার', 'আপনার অর্ডার এখানে দেখা যাবে।'),
          _simplePage('প্রোফাইল', 'লগইন ও অ্যাকাউন্টের তথ্য এখানে থাকবে।'),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) => setState(() => selectedIndex = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'হোম'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), label: 'ক্যাটাগরি'),
          NavigationDestination(icon: Icon(Icons.shopping_cart_outlined), label: 'কার্ট'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'অর্ডার'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'প্রোফাইল'),
        ],
      ),
    );
  }

  Widget _homeContent() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: brandGreen,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('আপনার এলাকার সব দোকান, এক অ্যাপে।',
                  style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('কাছের দোকান থেকে প্রয়োজনীয় পণ্য খুঁজে নিন।',
                  style: TextStyle(color: Colors.white70, fontSize: 14)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        TextField(
          onChanged: (value) => setState(() => searchText = value),
          decoration: InputDecoration(
            hintText: 'দোকান বা পণ্য খুঁজুন',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 22),
        const Text('ক্যাটাগরি', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 12,
            crossAxisSpacing: 10,
            childAspectRatio: .82,
          ),
          itemBuilder: (context, index) {
            final item = categories[index];
            if (searchText.isNotEmpty && !item.$1.toLowerCase().contains(searchText.toLowerCase())) {
              return const SizedBox.shrink();
            }
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item.$2, color: brandGreen, size: 27),
                  const SizedBox(height: 7),
                  Text(item.$1, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11)),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 22),
        const Text('জনপ্রিয় দোকান', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        _shopCard('নমুনা মুদি দোকান', 'মুদি দোকান', 'এটি ডেমো দোকান।'),
        _shopCard('নমুনা ফ্যাশন হাউস', 'পোশাক', 'এটি ডেমো দোকান।'),
        const SizedBox(height: 16),
        const Center(child: Text('LocalShop • প্রাথমিক পরীক্ষামূলক সংস্করণ', style: TextStyle(color: Colors.black54, fontSize: 11))),
      ],
    );
  }

  Widget _shopCard(String name, String category, String subtitle) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: brandGreen.withValues(alpha: .10),
          child: const Icon(Icons.store, color: brandGreen),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('$category • $subtitle'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }

  Widget _simplePage(String title, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.construction_outlined, size: 52, color: brandGreen),
            const SizedBox(height: 14),
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 12),
            const Text('এই অংশটি পরবর্তী ধাপে তৈরি করা হবে।'),
          ],
        ),
      ),
    );
  }
}
