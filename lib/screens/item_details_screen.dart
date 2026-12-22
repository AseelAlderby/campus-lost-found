
import 'package:flutter/material.dart';
import 'dart:io';

class ItemDetailsScreen extends StatelessWidget {
  final String name, type, location, description, contact;
  final String? imagePath;

  const ItemDetailsScreen({
    super.key,
    required this.name,
    required this.type,
    required this.location,
    required this.description,
    required this.contact,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Item Details')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imagePath != null)
              Image.file(
                File(imagePath!),
                height: 180,
              )
            else
              Icon(Icons.image, size: 100),

            SizedBox(height: 20),

            Text(name, style: TextStyle(fontSize: 24)),
            Text('Type: $type'),
            Text('Location: $location'),

            SizedBox(height: 20),
            Text('Description: $description'),

            SizedBox(height: 20),
            Text('Contact: $contact'),
          ],
        ),
      ),
    );
  }
}
