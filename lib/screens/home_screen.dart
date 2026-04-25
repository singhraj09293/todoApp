import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_2/models/todo.dart';
import 'package:flutter_2/screens/todo_detail.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class HomeScreen extends StatefulWidget {
  HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ToDo> item = [];

  void saveTodos() async {
    final pref = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(
      item.map((todo) => todo.toMap()).toList(),
    );
    pref.setString('todos', encoded);
  }

  void loadTodos() async {
    final pref = await SharedPreferences.getInstance();
    final String? data = pref.getString('todos');
    if (data != null) {
      final List decoded = jsonDecode(data);
      setState(() {
        item = decoded.map((todos) => ToDo.fromMap(todos)).toList();
      });
    }
    FlutterNativeSplash.remove();
  }

  void toggleTodo(int id) {
    setState(() {
      final currentItem = item.firstWhere((item) => item.id == id);
      currentItem.isCompleted = !currentItem.isCompleted;
    });
    saveTodos();
  }

  Icon? getCategoryIcon(String category, {Color? color}) {
    if (category == 'study') return Icon(Icons.menu_book, color: color);
    if (category == 'personal') return Icon(Icons.calendar_today, color: color);
    return Icon(Icons.emoji_events, color: color);
  }

  @override
  void initState() {
    super.initState();
    loadTodos();
  }

  @override
  Widget build(BuildContext context) {
    final activeTodos = item
        .where((item) => item.isCompleted == false)
        .toList();
    final completedTodes = item
        .where((item) => item.isCompleted == true)
        .toList();

    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        flexibleSpace: SafeArea(
          child: Column(
            children: [
              Padding(padding: EdgeInsets.all(8.5)),
              Text(
                DateFormat('MMMM dd,yyyy').format(DateTime.now()),
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
              SizedBox(height: 10),
              Text(
                'My Todo List',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(color: Colors.white, fontSize: 24),
              ),
            ],
          ),
        ),
        backgroundColor: Color(0xff4A3780),
        elevation: 3.0,
        toolbarHeight: 100,

        leading: IconButton(
          onPressed: () {
            SystemNavigator.pop();
          },
          icon: Icon(Icons.arrow_back),
          color: Colors.white,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Column(
                  children: [
                    if (activeTodos.isEmpty)
                      Center(
                        child: Text(
                          "No todos yet! Add one 😊",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    else
                      ListView.builder(
                        itemCount: activeTodos.length,

                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return Card(
                            color: Colors.white,
                            margin: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 1,
                            ),
                            child: ListTile(
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 16,
                              ),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => TodoDetail(
                                      toDo: activeTodos[index],
                                      onSave: addTodo,
                                    ),
                                  ),
                                );
                              },

                              leading: CircleAvatar(
                                child: getCategoryIcon(
                                  activeTodos[index].category,
                                ),
                              ),
                              title: Text(activeTodos[index].title),
                              subtitle: Text(activeTodos[index].time),
                              trailing: Checkbox(
                                value: activeTodos[index].isCompleted,
                                onChanged: (Value) {
                                  toggleTodo(activeTodos[index].id);
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    SizedBox(height: 20),
                    if (completedTodes.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'Completed ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,

                            fontSize: 25,
                            color: Color(0xff4A3780),
                          ),
                        ),
                      ),
                    SizedBox(height: 20),
                    ListView.builder(
                      itemCount: completedTodes.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Dismissible(
                          key: Key(completedTodes[index].id.toString()),
                          direction: DismissDirection.endToStart,
                          onDismissed: (direction) {
                            setState(() {
                              item.remove(completedTodes[index]);
                            });
                            saveTodos();
                          },
                          background: Container(
                            color: Color(0xFFAB47BC),
                            alignment: Alignment.centerRight,
                            padding: EdgeInsets.only(right: 20),
                            child: Icon(Icons.delete, color: Colors.white),
                          ),

                          child: Card(
                            color: Colors.white,
                            margin: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 1,
                            ),
                            child: ListTile(
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 16,
                              ),
                              leading: CircleAvatar(
                                backgroundColor: Colors.grey.shade200,
                                child: getCategoryIcon(
                                  completedTodes[index].category,
                                  color: Colors.grey.shade400,
                                ),
                              ),
                              title: Text(
                                completedTodes[index].title,
                                style: TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                ),
                              ),
                              subtitle: Text(completedTodes[index].time),
                              trailing: Checkbox(
                                value: true,
                                activeColor: Color(0xff4A3780),
                                onChanged: (Value) {
                                  toggleTodo(completedTodes[index].id);
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(vertical: 50, horizontal: 25),
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TodoDetail(onSave: addTodo),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff4A3780),
            maximumSize: Size(double.infinity, 60),
            fixedSize: Size(double.infinity, 60),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: Text(
            'Add New Task',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  void addTodo(
    String title,
    String notes,
    String category,
    String time,
    String date,
  ) {
    setState(() {
      item.add(
        ToDo(
          id: item.length,
          title: title,
          notes: notes,
          category: category,
          time: time,
          date: date,
        ),
      );
    });
    saveTodos();
  }
}
