// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class AddTodo extends StatefulWidget {
  final void Function(String) onAdd;
  AddTodo({Key? key, required this.onAdd}) : super(key: key);

  @override
  State<AddTodo> createState() => _AddTodoState();
}

class _AddTodoState extends State<AddTodo> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Row(children: [
        
      ]  
    );
  }
}
