import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';

class AddTaskDialog extends StatefulWidget {
  const AddTaskDialog({super.key});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  String _category = 'Work';
  int _priority = 2;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Task'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'Title')),
          TextField(controller: _descController, decoration: const InputDecoration(labelText: 'Description')),
          DropdownButton<String>(
            value: _category,
            items: ['Work', 'Personal', 'Study'].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
            onChanged: (val) => setState(() => _category = val!),
          ),
          DropdownButton<int>(
            value: _priority,
            items: [1, 2, 3].map((p) => DropdownMenuItem(value: p, child: Text('Priority $p'))).toList(),
            onChanged: (val) => setState(() => _priority = val!),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            final task = Task(
              title: _titleController.text,
              description: _descController.text,
              category: _category,
              priority: _priority,
              createdAt: DateTime.now(),
            );
            Provider.of<TaskProvider>(context, listen: false).addTask(task);
            Navigator.pop(context);
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
