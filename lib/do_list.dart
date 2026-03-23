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
      title: 'Dooit UI',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Graphik',
      ),
      home: const DooListScreen(),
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

  TodoItem({
    required this.title,
    required this.category,
    required this.date,
    required this.bgColor,
    this.hasBorder = false,
  });
}

class DooListScreen extends StatefulWidget {
  const DooListScreen({Key? key}) : super(key: key);

  @override
  State<DooListScreen> createState() => _DooListScreenState();
}

class _DooListScreenState extends State<DooListScreen> {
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
              child: _selectedTabIndex == 0
                  ? _buildTodoList()
                  : _buildEmptyPinnedState(),
            ),
          ],
        ),
      ),
      floatingActionButton: _selectedTabIndex == 0
          ? FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      )
          : null,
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

  Widget _buildTodoList() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 80),
      itemCount: _todoItems.length,
      itemBuilder: (context, index) {
        final item = _todoItems[index];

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
      },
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