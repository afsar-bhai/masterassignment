import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('TodoBox');
  runApp(const MasterApp());
}

class MasterApp extends StatelessWidget {
  const MasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Matser App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HiveTodo(),
    );
  }
}
class HiveTodo extends StatefulWidget {
  const HiveTodo({super.key});

  @override
  State<HiveTodo> createState() => _HiveTodoState();
}

class _HiveTodoState extends State<HiveTodo> {
  var titleController = TextEditingController();
  var taskController = TextEditingController();
  var taskbox = Hive.box('TodoBox');
  List<Map<String,dynamic>> ourTask=[];
   createData(Map<String, dynamic> data){
     taskbox.add(data);
     print(taskbox.length);

   }
   readData()async{
    var data = taskbox.keys.map((key){
      var item = taskbox.get(key);
      return {'key':key,'title':item['title'],'task':item['task']};
    }).toList();
    setState(() {
      ourTask = data.reversed;
    });
   }
  showFormModel(context,int? key)async{
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        builder: (context){
          return Padding(
            padding: const EdgeInsets.all(50.0),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    hintText: 'Enter title',
                  ),
                ),
                SizedBox(height: 10,),
                TextField(
                  controller: taskController,
                  decoration: InputDecoration(
                    hintText: 'Enter task',
                  ),
                ),
                SizedBox(height: 10,),
                ElevatedButton(
                    onPressed: (){
                      var data={
                        'title':titleController,
                        'task':taskController
                      };
                      createData(data);
                      Navigator.pop(context);
                    },
                    child: Text("Submit")),
              ],
            ),
          );
        }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("Learning Hive",style: TextStyle(color: Colors.white),),
      ),
      body: Column(
        children: [
          ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
          onPressed: (){
            showFormModel(context,null);
          },
              child: Text("Add ",style: TextStyle(color: Colors.white),),
      ),
    );
  }
}


