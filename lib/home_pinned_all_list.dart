import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const DooitApp());
}

class DooitApp extends StatelessWidget {
  const DooitApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dooit UI',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Graphik',
      ),
      home: const HomeScreen(),
    );
  }
}

class AppTextStyles {
  static const logo = TextStyle(
    fontFamily: 'Graphik',
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );

  static const title = TextStyle(
    fontFamily: 'Graphik',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );

  static const body = TextStyle(
    fontFamily: 'Graphik',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Colors.black87,
  );

  static const small = TextStyle(
    fontFamily: 'Graphik',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Colors.black87,
  );

  static const label = TextStyle(
    fontFamily: 'Graphik',
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
}

class TodoItem {
  final String title;
  final String category;
  final String date;
  final Color bgColor;
  final bool hasBorder;
  final List<String>? subTasks;

  TodoItem({
    required this.title,
    required this.category,
    required this.date,
    required this.bgColor,
    this.hasBorder = false,
    this.subTasks,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTabIndex = 0;

  final List<TodoItem> _todoItems = [
    TodoItem(
      title: "Daily To-do's",
      category: "Work",
      date: "13-05-2022",
      bgColor: const Color(0xFFFEF3E2),
      hasBorder: true,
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

  final List<TodoItem> _pinnedItems = [
    TodoItem(
      title: "Daily To-do's",
      category: "Work",
      date: "13-05-2022",
      bgColor: const Color(0xFFFFF4E6),
    ),
    TodoItem(
      title: "Self-care List",
      category: "Personal",
      date: "13-05-2022",
      bgColor: const Color(0xFFE6B8B3),
      subTasks: [
        "Stay hydrated",
        "Learn something new and useful",
        "Laugh more",
        "Make a meal at home",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            _buildCustomAppBar(),
            const SizedBox(height: 24),
            _buildSegmentedControl(),
            const SizedBox(height: 16),
            Expanded(
              child: _selectedTabIndex == 0
                  ? _buildListView(_todoItems)
                  : _pinnedItems.isEmpty
                  ? _buildEmptyPinnedState()
                  : _buildListView(_pinnedItems),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _buildCustomAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                'assets/logo.svg',
                width: 28,
                height: 28,
              ),
              const SizedBox(width: 12),
              const Text(
                'Dooit',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.search, size: 28, color: Colors.black),
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentedControl() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            _buildTab(title: 'All List', index: 0),
            _buildTab(title: 'Pinned', index: 1),
          ],
        ),
      ),
    );
  }

  Widget _buildTab({required String title, required int index}) {
    final isSelected = _selectedTabIndex == index;

    return Expanded(
      flex: isSelected ? 5 : 4,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTabIndex = index;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: isSelected ? Colors.black : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              fontFamily: 'Graphik',
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Colors.grey[500],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildListView(List<TodoItem> items) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 80),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return _buildTodoCard(items[index]);
      },
    );
  }

  Widget _buildTodoCard(TodoItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: item.bgColor,
        borderRadius: BorderRadius.circular(16),
        border: item.hasBorder ? Border.all(width: 1.5) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.title, style: AppTextStyles.title),
          if (item.subTasks != null && item.subTasks!.isNotEmpty) ...[
            const SizedBox(height: 16),
            ...item.subTasks!.map(
                  (task) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        border: Border.all(width: 1.5),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(task, style: AppTextStyles.body),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(item.category, style: AppTextStyles.label),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.calendar_today_outlined, size: 14),
              const SizedBox(width: 6),
              Text(item.date, style: AppTextStyles.small),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyPinnedState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 200,
          width: 250,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.manage_search, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                'Empty state',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        const Text(
          'Ooops! No pinned list yet...',
          style: TextStyle(
            fontFamily: 'Graphik',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add, color: Colors.white, size: 18),
          label: const Text(
            'New List',
            style: TextStyle(
              fontFamily: 'Graphik',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}