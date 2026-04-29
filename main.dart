import 'package:flutter/material.dart';
import 'package:collection/collection.dart';
import 'package:shared_preferences/shared_preferences.dart';
void main(){
    runApp(MaterialApp(home: MyApp(),));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  TextEditingController text1 = TextEditingController();
  TextEditingController text2 = TextEditingController();
  dynamic myText;
  List<String> mylist=[];
  int? editingIndex; 
  @override
  void initState() {
  super.initState();
  loadData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("To Do List"),backgroundColor: Colors.blueAccent,),
        body: Column(
          children: [
              TextField(controller: text1, ),
              Text(""),
              
              Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.cyan,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () { result(); },
                          child: Text("Generate Result"),
                        ),
                        SizedBox(width: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlue,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () { edittext(); },
                          child: Text("Edit"),
                        ),
                      ],
                    ),
                  ),
              
              Expanded(child: 
              ListView.builder(
                  itemCount: mylist.length,
                  itemBuilder: (context,index){
                    return ListTile(
                      title: Text(mylist[index]),
                      leading: CircleAvatar(child: Text("$index"),),
                      
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min, 
                        children: [
                           IconButton( // Using IconButton is cleaner for ListTile actions
                              onPressed: () => edit(index),
                              icon: Icon(Icons.edit, color: Colors.blue),
                            ),
                            IconButton(
                              onPressed: () => delete(index),
                              icon: Icon(Icons.delete_forever, color: Colors.red),
                            ),
                        ],
                      )
                    );
                  },
                ),  
              ),
               
                Text(""),
                Text(""),
                Text(""),
                Text("Created By Saloni",style: TextStyle(fontSize: 16,color: Colors.grey),),     
          ],
        ) 
        
    );
  }
void result() async {
  final prefs = await SharedPreferences.getInstance();

  String sub1 = text1.text;

  mylist.add(sub1);

  await prefs.setStringList('action', mylist);

  setState(() {
    text1.clear();
  });
}
  void delete(int index){
    setState(() {
      mylist.removeAt(index);
    });
  }
  // ignore: strict_top_level_inference
  void edit(index) {
    setState(() {
      text1.text = mylist[index].toString();
      editingIndex = index;
    });
  }
  void edittext() async {
    final prefs = await SharedPreferences.getInstance();

    String sub1 = text1.text;

    setState(() {
      mylist[editingIndex!] = sub1;
      text1.clear();
  });

  await prefs.setStringList('action', mylist);
}

  void loadData() async {
  final prefs = await SharedPreferences.getInstance();

  setState(() {
    mylist = prefs.getStringList('action') ?? [];
  });
}
}