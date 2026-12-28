class Task 
{
  final int?  id;
  final String title;
  final bool isCompleted;

 const Task.create({
    this.id,
    required this.title, 
    this.isCompleted=false, 
    });

const Task.existing({
    required this.id,
    required this.title, 
    required this.isCompleted, 
    });
    
 Task copywith(Task oldtask)
 {

     return Task.existing(id: oldtask.id, title: oldtask.title, isCompleted:oldtask.isCompleted);
 }   


}