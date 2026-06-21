import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../models/task_model.dart';
import '../providers/task_provider.dart';
import '../widgets/task_status_chip.dart';
import 'edit_task_page.dart';

class TaskDetailPage extends ConsumerStatefulWidget {
  final TaskModel task;

  const TaskDetailPage({super.key, required this.task});

  @override
  ConsumerState<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends ConsumerState<TaskDetailPage> {
  late bool isDone;
  late TaskModel task;

  @override
  void initState() {
    super.initState();
    task = widget.task;
    isDone = widget.task.isDone;
  }

  Future<void> updateStatus(bool value) async {
    await ref
        .read(taskProvider.notifier)
        .updateStatus(id: widget.task.id, isDone: value);

    setState(() {
      isDone = value;
    });

    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Status updated')));
    }
  }

  Future<void> _deleteTask() async {
    try {
      await ref.read(taskProvider.notifier).deleteTask(task.id);

      if (mounted) {
        Navigator.pop(context);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Task deleted')));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _showDeleteDialog() async {
    final result = await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Task'),

          content: const Text('Are you sure you want to delete this task?'),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),

            FilledButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (result == true) {
      await _deleteTask();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Detail'),

        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),

            onPressed: () {
              _showDeleteDialog();
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => EditTaskPage(task: task)),
          );

          if (result is TaskModel) {
            setState(() {
              task = result;
              isDone = result.isDone;
            });
          }
        },
        child: const Icon(Icons.edit),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            task.title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        PopupMenuButton<bool>(
                          initialValue: isDone,
                          onSelected: updateStatus,
                          itemBuilder: (_) => [
                            const PopupMenuItem(
                              value: true,
                              child: Text('Done'),
                            ),
                            const PopupMenuItem(
                              value: false,
                              child: Text('Pending'),
                            ),
                          ],
                          child: TaskStatusChip(isDone: isDone),
                        ),
                      ],
                    ),

                    const Divider(height: 40),

                    const Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      task.description,
                      style: const TextStyle(fontSize: 16, height: 1.6),
                    ),

                    // _buildItem(title: 'Task ID', value: '#${task.id}'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Activity',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: isDone
                              ? const Color(0xFFE8F7EE)
                              : const Color(0xFFFFF4E5),
                          child: Icon(
                            isDone ? Icons.check : Icons.hourglass_empty,
                            color: isDone
                                ? const Color(0xFF1E8E5A)
                                : const Color(0xFFCC7A00),
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isDone
                                    ? 'Task marked as done'
                                    : 'Task marked as pending',
                              ),

                              const SizedBox(height: 4),

                              Text(
                                DateFormat(
                                  'dd MMM yyyy, hh:mm a',
                                ).format(task.updatedAt),
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
