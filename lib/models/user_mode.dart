// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

// 1. generate contractor
// 2. generate JSON serialization
class UserModel {
  String name;
  int age;
  bool isOpen;
  UserModel({
    required this.name,
    required this.age,
    required this.isOpen,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'age': age,
      'isOpen': isOpen,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'] as String,
      age: map['age'] as int,
      isOpen: map['isOpen'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);
      
  @override
  String toString() {
    return 'UserModel(name: $name, age: $age, isOpen: $isOpen)';
  }
}
