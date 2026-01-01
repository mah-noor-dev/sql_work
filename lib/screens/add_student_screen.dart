import 'package:flutter/material.dart';
import '../core/widgets/custom_input.dart';
import '../core/widgets/custom_button.dart';
import '../services/firestore_service.dart';
import '../models/student_model.dart';

class AddStudentScreen extends StatelessWidget {
  final nameC = TextEditingController();
  final rollC = TextEditingController();
  final marksC = TextEditingController();

  final FirestoreService service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Student")),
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
              text: "Save Student",
              onPressed: () {
                if (nameC.text.isEmpty || rollC.text.isEmpty || marksC.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("All fields are required")),
                  );
                  return;
                }

                final student = Student(
                  id: "",
                  name: nameC.text.trim(),
                  rollNo: rollC.text.trim(),
                  marks: int.parse(marksC.text),
                );

                service.addStudent(student);

                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}