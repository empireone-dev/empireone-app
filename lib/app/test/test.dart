import 'package:empireone/models/user_mode.dart';
import 'package:flutter/material.dart';

class TestPage extends StatefulWidget {
  const TestPage({super.key});

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  // object
  final UserModel user = UserModel(name: 'Alice', age: 30, isOpen: true);

// array of object
  final List<UserModel> users = [
    UserModel(name: 'Alice', age: 30, isOpen: true),
    UserModel(name: 'Bob', age: 25, isOpen: false),
  ];
  @override
  Widget build(BuildContext context) {
    print('waaa$users');

    return Scaffold(
      appBar: AppBar(title: const Text('User Info')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(user.name),
              subtitle: Text('Age: ${user.age}'),
              trailing: Icon(
                user.isOpen ? Icons.check_circle : Icons.cancel,
                color: user.isOpen ? Colors.green : Colors.red,
              ),
            ),
          );
        },
      ),
    );
  }
}
