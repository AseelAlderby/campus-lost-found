
import 'package:flutter/material.dart';
import '../report_data.dart';
import 'create_report_screen.dart';
import 'search_screen.dart';
import 'item_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Future<void> addReport(String type) async {
    final report = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => CreateReportScreen(reportType: type),
      ),
    );

    
if (report != null && mounted) {
  await saveReport(report);

  if (mounted) {
    setState(() {});
  }
}

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Campus Lost & Found')),

      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Text(
            'What did you lose or find today?',
            style: TextStyle(fontSize: 22),
          ),

          SizedBox(height: 20),

          ElevatedButton(
            onPressed: () => addReport('Lost'),
            child: Text('Report Lost'),
          ),

          SizedBox(height: 10),

          ElevatedButton(
            onPressed: () => addReport('Found'),
            child: Text('Report Found'),
          ),

          SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SearchScreen(),
                ),
              );
            },
            child: Text('Search Items'),
          ),

          SizedBox(height: 30),

          Text(
            'Recent Reports',
            style: TextStyle(fontSize: 20),
          ),

          ...reports.map((report) => ListTile(
                title: Text(report['name']),
                subtitle: Text(
                  '${report['type']} - ${report['location']}',
                ),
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
              )),
        ],
      ),
    );
  }
}
