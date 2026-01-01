class Student {
  final String id;
  final String name;
  final String rollNo;
  final int marks;

  Student({
    required this.id,
    required this.name,
    required this.rollNo,
    required this.marks,
  });

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "rollNo": rollNo,
      "marks": marks,
    };
  }

  factory Student.fromMap(Map<String, dynamic> data, String id) {
    return Student(
      id: id,
      name: data["name"],
      rollNo: data["rollNo"],
      marks: data["marks"],
    );
  }
}
