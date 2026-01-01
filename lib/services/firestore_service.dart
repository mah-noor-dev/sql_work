import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/student_model.dart';

class FirestoreService {
  final CollectionReference students =
  FirebaseFirestore.instance.collection("students");

  Future<void> addStudent(Student student) {
    return students.add(student.toMap());
  }

  Stream<List<Student>> getStudents() {
    return students.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Student.fromMap(doc.data() as Map<String, dynamic>, doc.id)).toList());
  }

  Future<void> updateStudent(Student student) {
    return students.doc(student.id).update(student.toMap());
  }

  Future<void> deleteStudent(String id) {
    return students.doc(id).delete();
  }
}