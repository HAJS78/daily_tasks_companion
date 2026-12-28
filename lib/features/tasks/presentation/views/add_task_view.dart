
import 'package:daily_tasks_companion/features/tasks/presentation/view_models/add_task_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddTaskFormScreen extends StatefulWidget 
{
  const AddTaskFormScreen({super.key});

  @override
  State<AddTaskFormScreen> createState() => _TaskFormDialogState();
}

class _TaskFormDialogState extends State<AddTaskFormScreen>
{
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController=TextEditingController();
  
  


  @override
  void initState() 
  {
    super.initState();
   
  }

  @override
  void dispose()
  {
    _titleController.dispose();
   
    super.dispose();
  }

  Future<void> _submit() async 
  {
    if (!_formKey.currentState!.validate()) return;
    final provider = context.read<AddTaskViewModel>();
    await provider.addTasks( _titleController.text);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) 
  {
    return AlertDialog(
      title: Text('New Task'),
      content: Form(
        key: _formKey,
        child: TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
              autofocus: true,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(onPressed: _submit, child:  Text('Add Task')),
      ],
    );
  }
}