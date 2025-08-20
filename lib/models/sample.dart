import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class SampleModel {
  String name;
  int age;
  bool isOnline;
  SampleModel({
    required this.name,
    required this.age,
    required this.isOnline,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'age': age,
      'isOnline': isOnline,
    };
  }

  factory SampleModel.fromMap(Map<String, dynamic> map) {
    return SampleModel(
      name: map['name'] as String,
      age: map['age'] as int,
      isOnline: map['isOnline'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory SampleModel.fromJson(String source) =>
      SampleModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
