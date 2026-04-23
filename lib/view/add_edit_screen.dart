import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';

import '../models/student_model.dart';
import '../view_models/add_edit_view_model.dart';

class AddEditScreen extends StatefulWidget {
  final bool isEditing;
  final dynamic studentKey;
  final StudentModel? student;

  const AddEditScreen({
    super.key,
    required this.isEditing,
    this.studentKey,
    this.student,
  });

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _nameController;
  late TextEditingController _ageController;
  late TextEditingController _classController;
  late TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.student?.name ?? '');
    _ageController = TextEditingController(text: widget.student?.age ?? '');
    _classController = TextEditingController(text: widget.student?.studentClass ?? '');
    _addressController = TextEditingController(text: widget.student?.address ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _classController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _onSave(AddEditViewModel viewModel) {
    if (_formKey.currentState!.validate()) {
      final success = viewModel.saveStudent(
        isEditing: widget.isEditing,
        studentKey: widget.studentKey,
        existingStudent: widget.student,
        name: _nameController.text.trim(),
        age: _ageController.text.trim(),
        studentClass: _classController.text.trim(),
        address: _addressController.text.trim(),
      );

      if (success) {
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final vm = AddEditViewModel();
        if (widget.isEditing && widget.student != null) {
          vm.setImagePath(widget.student!.imagePath);
        }
        return vm;
      },
      child: Consumer<AddEditViewModel>(
        builder: (context, viewModel, child) {
          return Scaffold(
            appBar: AppBar(
              title: Text(widget.isEditing ? 'Edit Student' : 'Add Student'),
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    GestureDetector(
                      onTap: viewModel.pickImage,
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: const Color(0xFF0A3D62).withOpacity(0.05),
                        backgroundImage: viewModel.imagePath.isNotEmpty 
                            ? FileImage(File(viewModel.imagePath)) 
                            : null,
                        child: viewModel.imagePath.isEmpty
                            ? Icon(Icons.camera_alt, size: 50, color: Theme.of(context).primaryColor)
                            : null,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Center(child: Text('Tap to select image', style: TextStyle(color: Theme.of(context).primaryColor))),
                    const SizedBox(height: 32),
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
                      validator: (value) => value == null || value.isEmpty ? 'Please enter a name' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _ageController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Age', border: OutlineInputBorder()),
                      validator: (value) => value == null || value.isEmpty ? 'Please enter age' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _classController,
                      decoration: const InputDecoration(labelText: 'Class', border: OutlineInputBorder()),
                      validator: (value) => value == null || value.isEmpty ? 'Please enter class' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _addressController,
                      maxLines: 3,
                      decoration: const InputDecoration(labelText: 'Address', border: OutlineInputBorder()),
                      validator: (value) => value == null || value.isEmpty ? 'Please enter address' : null,
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => _onSave(viewModel),
                        child: Text(widget.isEditing ? 'Update Student' : 'Add Student', style: const TextStyle(fontSize: 18)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      ),
    );
  }
}