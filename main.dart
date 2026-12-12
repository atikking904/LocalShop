import 'package:flutter/material.dart';

void main() {
  runApp(const LocalShopApp());
}

const Color localShopGreen = Color(0xFF087C50);
const Color localShopOrange = Color(0xFFF5A623);

class LocalShopApp extends StatelessWidget {
  const LocalShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LocalShop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: localShopGreen),
        scaffoldBackgroundColor: const Color(0xFFF5F7F5),
      ),
      home: const LocalShopHomePage(),
    );
  }
}

class LocalShopHomePage extends StatefulWidget {
  const LocalShopHomePage({super.key});

  @override
  State<LocalShopHomePage> createState() => _LocalShopHomePageState();
}

class _LocalShopHomePageState extends State<LocalShopHomePage> {
  int _selectedIndex = 0;
  String _search = '';

  static const List<(String, IconData)> _categories = [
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
    final pages = [
      _homePage(),
      _placeholderPage('ক্যাটাগরি', 'বিভিন্ন ধরনের দোকান এখানে দেখা যাবে।'),
      _placeholderPage('কার্ট', 'আপনার নির্বাচিত পণ্য এখানে থাকবে।'),
      _placeholderPage('অর্ডার', 'আপনার অর্ডারের অবস্থা এখানে দেখা যাবে।'),
      _placeholderPage('প্রোফাইল', 'আপনার অ্যাকাউন্টের তথ্য এখানে থাকবে।'),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: localShopGreen,
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.storefront),
            SizedBox(width: 9),
            Text('LocalShop', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => _showMessage('নোটিফিকেশন পরবর্তী সংস্করণে আসবে।'),
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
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

  Widget _homePage() {
    final visibleCategories = _categories
        .where((item) => item.$1.toLowerCase().contains(_search.toLowerCase()))
        .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: localShopGreen,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'আপনার এলাকার সব দোকান, এক অ্যাপে।',
                style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'কাছের দোকান থেকে প্রয়োজনীয় পণ্য খুঁজে নিন।',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        TextField(
          onChanged: (value) => setState(() => _search = value.trim()),
          decoration: InputDecoration(
            hintText: 'ক্যাটাগরি খুঁজুন',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Text('ক্যাটাগরি', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        if (visibleCategories.isEmpty)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text('কোনো ক্যাটাগরি পাওয়া যায়নি।'),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: visibleCategories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.82,
            ),
            itemBuilder: (context, index) {
              final item = visibleCategories[index];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item.$2, color: localShopGreen, size: 27),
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
        _shopTile('নমুনা মুদি দোকান', 'মুদি দোকান'),
        _shopTile('নমুনা ফ্যাশন হাউস', 'পোশাক'),
        const SizedBox(height: 16),
        const Center(
          child: Text(
            'LocalShop • প্রাথমিক পরীক্ষামূলক সংস্করণ',
            style: TextStyle(color: Colors.black54, fontSize: 11),
          ),
        ),
      ],
    );
  }

  Widget _shopTile(String name, String category) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: localShopGreen.withAlpha(25),
          child: const Icon(Icons.store, color: localShopGreen),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('$category • ডেমো দোকান'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _showMessage('দোকানের বিস্তারিত পরবর্তী সংস্করণে আসবে।'),
      ),
    );
  }

  Widget _placeholderPage(String title, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.construction_outlined, size: 52, color: localShopGreen),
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

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}
