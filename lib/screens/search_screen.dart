
import 'package:flutter/material.dart';
import '../report_data.dart';
import 'item_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String search = '';
  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = reports.where((report) {
      return report['name']
          .toString()
          .toLowerCase()
          .contains(search.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text('Search Items')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(15),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search for items',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),

          ElevatedButton(
            onPressed: () {
              setState(() {
                search = searchController.text;
              });
            },
            child: Text('Search'),
          ),

          Expanded(
            child: ListView(
              children: results.map((report) {
                return ListTile(
                  title: Text(report['name']),
                  subtitle: Text(
                    '${report['type']} - ${report['location']}',
                  ),
                  trailing: Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ItemDetailsScreen(
                          name: report['name'],
                          type: report['type'],
                          location: report['location'],
                          description: report['description'],
                          contact: report['contact'],
                          imagePath: report['imagePath'],
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
