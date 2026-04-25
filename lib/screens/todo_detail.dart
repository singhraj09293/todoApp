import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_2/models/todo.dart';

class TodoDetail extends StatefulWidget {
  final ToDo? toDo;
  final void Function(
    String title,
    String notes,
    String category,
    String time,
    String date,
  )
  onSave;
  const TodoDetail({super.key, required this.onSave, this.toDo});

  @override
  State<TodoDetail> createState() => _TodoDetailState();
}

class _TodoDetailState extends State<TodoDetail> {
  final titleController = TextEditingController();
  final notesController = TextEditingController();
  @override
  void initState() {
    super.initState();
    if (widget.toDo != null) {
      titleController.text = widget.toDo!.title;
      notesController.text = widget.toDo!.notes;
      selectedCategory = widget.toDo!.category;
    }
  }

  TimeOfDay? selectedTime;
  void pickTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  DateTime? selectedDate;
  void pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2026),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  String selectedCategory = "study";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: SafeArea(
          child: Column(
            children: [
              Padding(padding: EdgeInsets.all(8.5)),
              Text(
                'Add New Task',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),

        backgroundColor: Color(0xff4A3780),
        elevation: 2.0,
        toolbarHeight: 80,
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(CupertinoIcons.xmark),
              color: Color(0xff4A3780),
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              Text(
                'Task Title',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 10),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Task Title',
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    'Category',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  SizedBox(width: 10),
                  CircleAvatar(
                    backgroundColor: selectedCategory == "study"
                        ? Color(0xFF90CAF9)
                        : Color(0xFFDBECF6),

                    radius: 30,
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          selectedCategory = 'study';
                        });
                      },
                      icon: Icon(Icons.menu_book),
                    ),
                  ),
                  SizedBox(width: 10),
                  CircleAvatar(
                    backgroundColor: selectedCategory == 'personal'
                        ? Color(0xFFB39DDB)
                        : Color(0xFFE7E2F3),
                    radius: 30,
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          selectedCategory = 'personal';
                        });
                      },
                      icon: Icon(Icons.calendar_today),
                    ),
                  ),
                  SizedBox(width: 10),
                  CircleAvatar(
                    backgroundColor: selectedCategory == 'sports'
                        ? Color(0xFFFFE082)
                        : Color(0xFFFEF5D3),
                    radius: 30,
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          selectedCategory = 'sports';
                        });
                      },
                      icon: Icon(Icons.emoji_events),
                    ),
                  ),
                  SizedBox(width: 30),
                ],
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => pickDate(),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: Color(0xff4A3780),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        child: Row(
                          children: [
                            Text(
                              selectedDate == null
                                  ? "Select Date"
                                  : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                            ),
                            SizedBox(width: 10),
                            Icon(CupertinoIcons.calendar),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => pickTime(),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: Color(0xff4A3780),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        child: Row(
                          children: [
                            Text(
                              selectedTime == null
                                  ? "Select Time"
                                  : "${selectedTime!.format(context)}",
                            ),
                            SizedBox(width: 10),
                            Icon(CupertinoIcons.clock),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                'Notes',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              TextField(
                controller: notesController,
                maxLines: 10,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Notes',
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 60,
                  horizontal: 20,
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    backgroundColor: Color(0xff4A3780),
                  ),
                  onPressed: () {
                    widget.onSave(
                      titleController.text,
                      notesController.text,
                      selectedCategory,
                      selectedTime == null
                          ? " "
                          : selectedTime!.format(context),
                      selectedDate == null
                          ? ''
                          : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                    );
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Save TODO!',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
