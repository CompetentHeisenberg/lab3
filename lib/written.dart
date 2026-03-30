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
      home: const ListDetailScreen(),
    );
  }
}

class AppTextStyles {
  static const title = TextStyle(
    fontFamily: 'Graphik',
    fontSize: 28,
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
    color: Colors.black,
  );

  static const label = TextStyle(
    fontFamily: 'Graphik',
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
}

class ListDetailScreen extends StatefulWidget {
  const ListDetailScreen({Key? key}) : super(key: key);

  @override
  State<ListDetailScreen> createState() => _ListDetailScreenState();
}

class _ListDetailScreenState extends State<ListDetailScreen> {
  final List<Map<String, dynamic>> tasks = [
    {'title': 'Stay hydrated', 'isCompleted': false},
    {'title': 'Learn something new and useful', 'isCompleted': false},
    {'title': 'Laugh more', 'isCompleted': false},
    {'title': 'Make a meal at home', 'isCompleted': false},
    {'title': 'Be active, if only for a few minutes', 'isCompleted': true},
  ];

  String selectedLabel = 'Personal';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, size: 28),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.push_pin, size: 12, color: Colors.white),
                        SizedBox(width: 6),
                        Text('Pinned', style: AppTextStyles.label),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text('Self-care List', style: AppTextStyles.title),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: tasks.length + 1,
                  itemBuilder: (context, index) {
                    if (index == tasks.length) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                border: Border.all(width: 2),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Icon(Icons.add, size: 16),
                            ),
                            const SizedBox(width: 16),
                            Text(
                              'To-do',
                              style: AppTextStyles.body.copyWith(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    final task = tasks[index];

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          task['isCompleted'] = !task['isCompleted'];
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                color: task['isCompleted']
                                    ? Colors.black
                                    : Colors.transparent,
                                border: Border.all(width: 2),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: task['isCompleted']
                                  ? const Icon(Icons.check,
                                  size: 16, color: Colors.white)
                                  : null,
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                task['title'],
                                style: AppTextStyles.body.copyWith(
                                  decoration: task['isCompleted']
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const Divider(height: 1),
              const SizedBox(height: 24),
              Text(
                'Choose a label',
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildLabelChip('Personal'),
                  const SizedBox(width: 12),
                  _buildLabelChip('Work'),
                  const SizedBox(width: 12),
                  _buildLabelChip('Finance'),
                  const SizedBox(width: 12),
                  _buildLabelChip('Other'),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabelChip(String label) {
    final isSelected = selectedLabel == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedLabel = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : const Color(0xFF9E9E9E),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(label, style: AppTextStyles.label),
      ),
    );
  }
}