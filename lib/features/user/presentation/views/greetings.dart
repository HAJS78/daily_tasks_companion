import 'package:daily_tasks_companion/features/user/presentation/view_models/user_view_model.dart';
import 'package:daily_tasks_companion/features/user/presentation/views/widget/edit_name_dialog.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class Greetings extends StatelessWidget 
{


  const Greetings({super.key});
  
  @override
  Widget build(BuildContext context) 
  {
  
    
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,children:[
            
             Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
             Text(DateFormat.yMMMd().format(DateTime.now())),
             
             
             Row(
               children: [
                 Consumer<UserViewModel>(builder: (context, model, child) 
                 {
                  final name=model.username ?? UserViewModel.guestName;
                  return  Text('Hello, $name');
                 }),
                 TextButton(onPressed:()=> _showEditNameDialog(context), child: const Text('Edit Name'))
               ],
             )
             
            
             ]),
               
                     
          
    ]);
  }

 void _showEditNameDialog(BuildContext ctx)
 {

showDialog(
    context: ctx,
    builder: (_) => const EditNameDialog());
  

 }
}