import 'package:flutter/material.dart';

void main() {
  runApp(const DooitApp());
}

class DooitApp extends StatelessWidget {
  const DooitApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Graphik',
      ),
      home: const SearchScreen(),
    );
  }
}

class TodoItem {
  final String title;
  final String category;
  final String date;
  final Color bgColor;

  TodoItem({
    required this.title,
    required this.category,
    required this.date,
    required this.bgColor,
  });
}

class AppTextStyles {
  static const title = TextStyle(
    fontFamily: 'Graphik',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );

  static const body = TextStyle(
    fontFamily: 'Graphik',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  );

  static const small = TextStyle(
    fontFamily: 'Graphik',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Colors.black87,
  );

  static const category = TextStyle(
    fontFamily: 'Graphik',
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController =
  TextEditingController(text: "Daily");

  final List<TodoItem> _allItems = [
    TodoItem(
      title: "Daily To-do's",
      category: "Work",
      date: "13-05-2022",
      bgColor: const Color(0xFFFFF4E6),
    ),
    TodoItem(
      title: "Workout List",
      category: "Other",
      date: "13-05-2022",
      bgColor: const Color(0xFFE6FBEB),
    ),
    TodoItem(
      title: "Expenditure List",
      category: "Finance",
      date: "13-05-2022",
      bgColor: const Color(0xFFF3E5F6),
    ),
  ];

  List<TodoItem> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _filterResults();
    _searchController.addListener(_filterResults);
  }

  void _filterResults() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _searchResults = [];
      } else {
        _searchResults = _allItems
            .where((item) => item.title.toLowerCase().contains(query))
            .toList();
      }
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _buildSearchBar(),
              const SizedBox(height: 24),
              Expanded(
                child: _buildSearchResults(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon:
                const Icon(Icons.search, color: Colors.black87),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.cancel,
                      color: Colors.grey, size: 20),
                  onPressed: () {
                    _searchController.clear();
                  },
                ),
                border: InputBorder.none,
                contentPadding:
                const EdgeInsets.symmetric(vertical: 14),
              ),
              style: const TextStyle(
                fontFamily: 'Graphik',
                fontSize: 16,
                fontWeight: FontWeight.w400,
                decoration: TextDecoration.underline,
                decorationColor: Colors.grey,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Text(
            'Cancel',
            style: TextStyle(
              fontFamily: 'Graphik',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchResults() {
    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final item = _searchResults[index];
        return _buildTodoCard(item);
      },
    );
  }

  Widget _buildTodoCard(TodoItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding:
      const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: item.bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.title, style: AppTextStyles.title),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  item.category,
                  style: AppTextStyles.category,
                ),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.calendar_today_outlined,
                  size: 14, color: Colors.black87),
              const SizedBox(width: 6),
              Text(item.date, style: AppTextStyles.small),
            ],
          ),
        ],
      ),
    );
  }
}