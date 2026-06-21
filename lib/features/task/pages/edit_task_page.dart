import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/task_model.dart';
import '../providers/task_provider.dart';
import '../widgets/task_form.dart';

class EditTaskPage extends ConsumerStatefulWidget {
  final TaskModel task;

  const EditTaskPage({super.key, required this.task});

  @override
  ConsumerState<EditTaskPage> createState() => _EditTaskPageState();
}

class _EditTaskPageState extends ConsumerState<EditTaskPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleController;

  late TextEditingController _descriptionController;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController(text: widget.task.title);

    _descriptionController = TextEditingController(
      text: widget.task.description,
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _updateTask() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await ref
          .read(taskProvider.notifier)
          .updateTask(
            id: widget.task.id,
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim(),
          );

      final updatedTask = await ref
          .read(taskProvider.notifier)
          .getTask(widget.task.id);

      if (mounted) {
        Navigator.pop(context, updatedTask);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Task')),

      body: TaskForm(
        formKey: _formKey,
        titleController: _titleController,
        descriptionController: _descriptionController,
        isLoading: _isLoading,
        buttonText: 'Update Task',
        onSubmit: _updateTask,
        onCancel: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}
