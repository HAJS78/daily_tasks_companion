import 'package:daily_tasks_companion/features/user/presentation/view_models/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EditNameDialog extends StatefulWidget 
{
  const EditNameDialog({super.key});

  @override
  State<EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<EditNameDialog>
 {
 final TextEditingController _nameController=TextEditingController();
 
  @override
  void initState() 
  {
    super.initState();
    final current = context.read<UserViewModel>().username?? UserViewModel.guestName;
    _nameController.text = current;
    
  }

  @override
  void dispose() 
  {
    _nameController.dispose();
    super.dispose();
  }

  

  @override
  Widget build(BuildContext context)
   {
    return AlertDialog(
      title: const Text('Edit name'),
      content: TextField(
        controller: _nameController,
        autofocus: true,
        maxLength: 20,
        onSubmitted: (_) => _save(),
        decoration: const InputDecoration(labelText: 'Name or nickname'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
           onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }


  Future<void> _save() async 
  {
       await context.read<UserViewModel>().saveUsername(_nameController.text);
      if (mounted) Navigator.pop(context);
   
  }
}