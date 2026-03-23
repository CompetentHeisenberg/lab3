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
      home: const PinnedScreen(),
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
    this.hasBorder = true,
    this.subTasks,
  });
}

class PinnedScreen extends StatefulWidget {
  const PinnedScreen({Key? key}) : super(key: key);

  @override
  State<PinnedScreen> createState() => _PinnedScreenState();
}

class _PinnedScreenState extends State<PinnedScreen> {
  int _selectedTabIndex = 1;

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
            _buildAppBar(),
            const SizedBox(height: 24),
            _buildSegmentedControl(),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 80),
                itemCount: _pinnedItems.length,
                itemBuilder: (context, index) {
                  return _buildTodoCard(_pinnedItems[index]);
                },
              ),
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

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  border: Border.all(width: 2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(Icons.check, size: 20),
              ),
              const SizedBox(width: 12),
              const Text('Dooit', style: AppTextStyles.logo),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.search, size: 28),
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
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTabIndex = index;
          });
        },
        child: Container(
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
              color: isSelected ? Colors.white : Colors.grey,
            ),
          ),
        ),
      ),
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
}