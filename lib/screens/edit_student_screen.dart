import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../services/firestore_service.dart';
import '../core/widgets/custom_button.dart';
import '../core/widgets/custom_input.dart';

class EditStudentScreen extends StatefulWidget {
  final Student student;

  EditStudentScreen({required this.student});

  @override
  _EditStudentScreenState createState() => _EditStudentScreenState();
}

class _EditStudentScreenState extends State<EditStudentScreen> {
  late TextEditingController nameC;
  late TextEditingController rollC;
  late TextEditingController marksC;

  final FirestoreService service = FirestoreService();

  @override
  void initState() {
    super.initState();

    nameC = TextEditingController(text: widget.student.name);
    rollC = TextEditingController(text: widget.student.rollNo);
    marksC = TextEditingController(text: widget.student.marks.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Student")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CustomInput(hint: "Name", controller: nameC),
            SizedBox(height: 12),
            CustomInput(hint: "Roll Number", controller: rollC),
            SizedBox(height: 12),
            CustomInput(
              hint: "Marks",
              controller: marksC,
              keyboard: TextInputType.number,
            ),
            SizedBox(height: 20),
            CustomButton(
              text: "Update Student",
              onPressed: () {
                final updatedStudent = Student(
                  id: widget.student.id,
                  name: nameC.text.trim(),
                  rollNo: rollC.text.trim(),
                  marks: int.parse(marksC.text),
                );

                service.updateStudent(updatedStudent);

                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}