
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../widgets/custom_text_field.dart';

class CreateReportScreen extends StatefulWidget {
  final String reportType;

  const CreateReportScreen({super.key, required this.reportType});

  @override
  State<CreateReportScreen> createState() => _CreateReportScreenState();
}

class _CreateReportScreenState extends State<CreateReportScreen> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final location = TextEditingController();
  final description = TextEditingController();
  final contact = TextEditingController();

  XFile? image;

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (picked != null && mounted) {
      setState(() {
        image = picked;
      });
    }
  }

  @override
  void dispose() {
    for (var c in [name, location, description, contact]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Report ${widget.reportType} Item')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              CustomTextField(
                label: 'Item Name',
                hint: 'Item name',
                icon: Icons.inventory_2,
                controller: name,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Required' : null,
              ),

              SizedBox(height: 15),

             
CustomTextField(
  label: 'Location',
  hint: 'Location',
  icon: Icons.location_on,
  controller: location,
  validator: (v) =>
      v == null || v.trim().isEmpty ? 'Location is required' : null,
),


              SizedBox(height: 15),

             
CustomTextField(
  label: 'Description',
  hint: 'Description',
  icon: Icons.description,
  controller: description,
  validator: (v) =>
      v == null || v.trim().isEmpty ? 'Description is required' : null,
),


              SizedBox(height: 15),

              
CustomTextField(
  label: 'Contact',
  hint: 'Phone or email',
  icon: Icons.phone,
  controller: contact,
  validator: (v) {
    if (v == null || v.trim().isEmpty) {
      return 'Contact is required';
    }
    return null;
  },
),


              SizedBox(height: 20),

              ElevatedButton(
                onPressed: pickImage,
                child: Text('Choose Photo'),
              ),

              if (image != null)
                Image.file(
                  File(image!.path),
                  height: 150,
                ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.pop(context, {
                      'type': widget.reportType,
                      'name': name.text,
                      'location': location.text,
                      'description': description.text,
                      'contact': contact.text,
                      'imagePath': image?.path,
                      'status': 'Active',
                    });
                  }
                },
                child: Text('Publish Report'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
