import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import '../models/student_model.dart';
import '../view_models/home_view_model.dart';
import 'add_edit_screen.dart';

class DetailScreen extends StatelessWidget {
  final dynamic studentKey;
  final StudentModel student;

  const DetailScreen({super.key, required this.studentKey, required this.student});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewModel>(
      builder: (context, viewModel, _) {
        final updatedStudent = viewModel.getStudentByKey(studentKey);

        if (updatedStudent == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Student Details')),
            body: const Center(child: Text('Student not found or has been deleted')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Student Details'),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddEditScreen(
                        isEditing: true,
                        studentKey: studentKey,
                        student: updatedStudent,
                      ),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Delete Student'),
                      content: const Text('Are you sure you want to delete this student?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            viewModel.deleteStudent(studentKey);
                            Navigator.pop(context); // Close dialog
                            Navigator.pop(context); // Close detail screen
                          },
                          child: Text('Delete', style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Hero(
                    tag: 'student_image_${updatedStudent.id}',
                    child: CircleAvatar(
                      radius: 80,
                      backgroundImage: updatedStudent.imagePath.isNotEmpty
                          ? FileImage(File(updatedStudent.imagePath))
                          : null,
                      child: updatedStudent.imagePath.isEmpty
                          ? const Icon(Icons.person, size: 80)
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                _buildInfoRow(Icons.person, 'Name', updatedStudent.name),
                const Divider(),
                _buildInfoRow(Icons.cake, 'Age', updatedStudent.age),
                const Divider(),
                _buildInfoRow(Icons.class_, 'Class', updatedStudent.studentClass),
                const Divider(),
                _buildInfoRow(Icons.location_on, 'Address', updatedStudent.address),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Builder(builder: (context) {
            return Icon(icon, size: 28, color: Theme.of(context).primaryColor);
          }),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
