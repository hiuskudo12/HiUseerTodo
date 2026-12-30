import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../models/todo_model.dart';
import '../theme/app_theme.dart';

class TodoTab extends StatelessWidget {
  final List<Todo> todos;
  final Function(String title, DateTime time) onAdd;
  final Function(Todo, bool?) onToggle;
  final Function(Todo) onDelete;
  final Function(Todo) onEdit;

  const TodoTab({
    super.key,
    required this.todos,
    required this.onAdd,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
    required Widget drawer,
  });

  static const Color myColor = AppColors.brand;

  String formatDateTime(DateTime d) {
    return "${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year} - ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}";
  }

  void _showAddDialog(BuildContext context) {
    final TextEditingController _taskController = TextEditingController();
    DateTime selectedDate = DateTime.now();
    DateTime selectedTime = DateTime.now();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              "Thêm công việc mới",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: myColor,
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _taskController,
              autofocus: true,
              decoration: InputDecoration(
                hintText: "Bạn cần làm gì?",
                prefixIcon: const Icon(Icons.edit, color: myColor),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildPickerColumn(
                    "Ngày",
                    CupertinoDatePickerMode.date,
                    (d) => selectedDate = d,
                  ),
                ),
                Expanded(
                  child: _buildPickerColumn(
                    "Giờ",
                    CupertinoDatePickerMode.time,
                    (t) => selectedTime = t,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: myColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (_taskController.text.trim().isNotEmpty) {
                    onAdd(
                      _taskController.text.trim(),
                      DateTime(
                        selectedDate.year,
                        selectedDate.month,
                        selectedDate.day,
                        selectedTime.hour,
                        selectedTime.minute,
                      ),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text(
                  "Thêm công việc",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPickerColumn(
    String label,
    CupertinoDatePickerMode mode,
    Function(DateTime) onChanged,
  ) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
        SizedBox(
          height: 100,
          child: CupertinoDatePicker(
            mode: mode,
            use24hFormat: true,
            onDateTimeChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildSummary(BuildContext context) {
    final done = todos.where((t) => t.done).length;
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 4, 4, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Đã xong $done/${todos.length} công việc",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: done / todos.length,
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context, Todo t) {
    final scheme = Theme.of(context).colorScheme;
    final late = !t.done && t.time.isBefore(DateTime.now());
    final dark = scheme.brightness == Brightness.dark;
    final timeColor = late
        ? (dark ? const Color(0xFFFDBA74) : AppColors.accent)
        : scheme.onSurfaceVariant;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: () => onEdit(t),
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        leading: Checkbox(value: t.done, onChanged: (v) => onToggle(t, v)),
        title: Text(
          t.title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: t.done ? scheme.onSurfaceVariant : scheme.onSurface,
            decoration: t.done ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          "${late ? 'Quá hạn: ' : ''}${formatDateTime(t.time)}",
          style: TextStyle(color: timeColor),
        ),
        trailing: IconButton(
          tooltip: "Xóa công việc",
          icon: Icon(Icons.delete_outline, color: scheme.error),
          onPressed: () => onDelete(t),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: todos.isEmpty
            ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.task_alt, size: 64, color: myColor),
                      SizedBox(height: 16),
                      Text(
                        "Chưa có công việc nào.\nNhấn “Thêm việc” để bắt đầu.",
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                itemCount: todos.length + 1,
                itemBuilder: (context, i) => i == 0
                    ? _buildSummary(context)
                    : _buildItem(context, todos[i - 1]),
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddDialog(context),
        icon: const Icon(Icons.add),
        label: const Text("Thêm việc"),
      ),
    );
  }
}
